const std = @import("std");
const Build = std.Build;
const Run = std.Build.Step.Run;
const Environ = std.process.Environ;
const OptimizeMode = std.builtin.OptimizeMode;
const BuildConfig = @import("../build.zig").BuildConfig;

pub const PrepareOutput = struct {
    run: *Build.Step.Run,
    build_path: Build.LazyPath,
};

pub fn prepare(
    b: *Build,
    build_config: BuildConfig,
    dep: *Build.Dependency,
    autoconf_args: []const []const u8,
) PrepareOutput {
    const build_dir_name = std.fmt.allocPrint(b.allocator, "build-alsa-lib-{f}", .{
        build_config,
    }) catch @panic("OOM");

    // it's not possible to do out-of-tree builds with ALSA. One
    // cannot tame the ALSA build system, one cannot control it.
    // (configure.ac modifies/expects to build in $srcdir)
    // must also build for different archs in different locations otherwise
    // we may try to link against a different arch's object files
    // release modes also may mean the existing object files include or don't include
    // e.g. UBSan
    const copy_dep_files = b.addSystemCommand(&.{ "cp", "-r" });
    copy_dep_files.addDirectoryArg(dep.path("."));
    const build_path = copy_dep_files.addOutputDirectoryArg(build_dir_name);

    var prev_command: ?*Build.Step.Run = null;
    const precommands = [_][]const []const u8{
        &.{ "libtoolize", "--force", "--copy", "--automake" },
        &.{"aclocal"},
        &.{"autoheader"},
        &.{ "automake", "--foreign", "--copy", "--add-missing" },
        &.{"autoconf"},
    };

    inline for (precommands) |precommand| {
        const command = b.addSystemCommand(precommand);
        defer prev_command = command;

        command.step.name = precommand[0] ++ " alsa-lib";
        command.environ_map = build_config.environ_map;
        command.has_side_effects = true;
        command.setCwd(build_path);

        if (prev_command) |c|
            command.step.dependOn(&c.step)
        else
            command.step.dependOn(&copy_dep_files.step);
    }

    const run_configure = Build.Step.Run.create(b, "configure alsa-lib");
    run_configure.environ_map = build_config.environ_map;
    run_configure.has_side_effects = true;
    run_configure.step.dependOn(&prev_command.?.step);

    run_configure.addFileArg(build_path.path(b, "configure"));
    run_configure.addArgs(autoconf_args);
    run_configure.addArgs(&.{
        "--enable-shared=no",
        "--enable-static=yes",
        "--without-libdl",
        "--disable-python",
    });
    run_configure.setCwd(build_path);

    return .{ .run = run_configure, .build_path = build_path };
}

pub fn build(
    b: *Build,
    run_prepare: *Build.Step.Run,
    make_args: []const []const u8,
) *Build.Step.Run {
    const build_alsa_lib = b.addSystemCommand(&.{
        "make",
        "install",
    });
    build_alsa_lib.step.name = "make alsa-lib";
    build_alsa_lib.has_side_effects = true;
    build_alsa_lib.environ_map = run_prepare.environ_map.?;
    build_alsa_lib.addArgs(make_args);
    build_alsa_lib.setCwd(run_prepare.cwd.?);
    build_alsa_lib.step.dependOn(&run_prepare.step);

    return build_alsa_lib;
}
