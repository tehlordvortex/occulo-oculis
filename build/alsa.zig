const std = @import("std");
const Build = std.Build;
const Environ = std.process.Environ;

pub fn prepare(
    b: *Build,
    dep: *Build.Dependency,
    environ_map: *Environ.Map,
    autoconf_args: []const []const u8,
) *Build.Step.Run {
    const alsa_lib_path = dep.path("");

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

        command.step.name = "automake " ++ precommand[0] ++ " alsa-lib";
        command.has_side_effects = true;
        command.environ_map = environ_map;
        // command.environ_map = cloned_map: {
        //     const arena = b.graph.arena;
        //     const cloned_map = arena.create(Environ.Map) catch @panic("OOM");
        //     cloned_map.* = environ_map.clone(arena) catch @panic("OOM");
        //     break :cloned_map cloned_map;
        // };
        command.setCwd(alsa_lib_path);

        if (prev_command) |c| command.step.dependOn(&c.step);
    }

    const prepare_build_alsa_lib = b.addSystemCommand(&.{
        "./configure",
        "--enable-shared=no",
        "--enable-static=yes",
        "--without-libdl",
        "--disable-python",
    });

    prepare_build_alsa_lib.step.name = "automake configure alsa-lib";
    prepare_build_alsa_lib.has_side_effects = true;
    prepare_build_alsa_lib.environ_map = environ_map;
    // prepare_build_alsa_lib.environ_map = cloned_map: {
    //     const arena = b.graph.arena;
    //     const cloned_map = arena.create(Environ.Map) catch @panic("OOM");
    //     cloned_map.* = environ_map.clone(arena) catch @panic("OOM");
    //     break :cloned_map cloned_map;
    // };

    prepare_build_alsa_lib.addArgs(autoconf_args);
    prepare_build_alsa_lib.setCwd(alsa_lib_path);
    prepare_build_alsa_lib.step.dependOn(&prev_command.?.step);

    return prepare_build_alsa_lib;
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
    // build_alsa_lib.environ_map = cloned_map: {
    //     const arena = b.graph.arena;
    //     const cloned_map = arena.create(Environ.Map) catch @panic("OOM");
    //     cloned_map.* = run_prepare.environ_map.?.clone(arena) catch @panic("OOM");
    //     break :cloned_map cloned_map;
    // };
    build_alsa_lib.addArgs(make_args);
    build_alsa_lib.setCwd(run_prepare.cwd.?);
    build_alsa_lib.step.dependOn(&run_prepare.step);

    return build_alsa_lib;
}
