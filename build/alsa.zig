const std = @import("std");
const Build = std.Build;
const Run = std.Build.Step.Run;
const Environ = std.process.Environ;

pub const PrepareOutput = struct {
    run: *Build.Step.Run,
    build_path: Build.LazyPath,
};

pub fn prepare(
    b: *Build,
    target_triple: []const u8,
    dep: *Build.Dependency,
    environ_map: *Environ.Map,
    autoconf_args: []const []const u8,
) PrepareOutput {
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
        command.has_side_effects = true;
        command.environ_map = environ_map;
        command.setCwd(dep.path(""));

        if (prev_command) |c| command.step.dependOn(&c.step);
    }

    const create_build_path = b.addSystemCommand(&.{ "mkdir", "-p" });
    const build_dir_name = std.fmt.allocPrint(b.allocator, "build-alsa-lib-{s}", .{target_triple}) catch @panic("OOM");
    const build_path = create_build_path.addOutputDirectoryArg(build_dir_name);

    const run_configure = Build.Step.Run.create(b, "configure alsa-lib");
    run_configure.environ_map = cloned_map: {
        const arena = b.graph.arena;
        const cloned_map = arena.create(std.process.Environ.Map) catch @panic("OOM");
        cloned_map.* = environ_map.clone(arena) catch @panic("OOM");
        break :cloned_map cloned_map;
    };
    run_configure.setEnvironmentVariable("TARGET", "native");
    run_configure.setEnvironmentVariable("MCPU", "native");
    run_configure.has_side_effects = true;
    run_configure.step.dependOn(&prev_command.?.step);
    run_configure.step.dependOn(&create_build_path.step);

    run_configure.addFileArg(dep.path("configure"));
    run_configure.addArgs(&.{
        "--enable-shared=no",
        "--enable-static=yes",
        "--without-libdl",
        "--disable-python",
    });
    run_configure.addArgs(autoconf_args);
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
