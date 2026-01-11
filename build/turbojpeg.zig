const std = @import("std");
const Build = std.Build;
const Run = std.Build.Step.Run;
const Environ = std.process.Environ;
const BuildConfig = @import("../build.zig").BuildConfig;

pub const PrepareOutput = struct {
    run: *Build.Step.Run,
    build_path: Build.LazyPath,
};

pub fn prepare(
    b: *Build,
    build_config: BuildConfig,
    dep: *Build.Dependency,
    cmake_args: []const []const u8,
) PrepareOutput {
    const prepare_turbo = b.addSystemCommand(&.{
        "cmake",
        "-DWITH_JPEG8=ON",
        "-DWITH_TURBOJPEG=ON",
        "-DENABLE_SHARED=OFF",
        "-DWITH_TOOLS=OFF",
    });
    prepare_turbo.has_side_effects = true;
    prepare_turbo.step.name = "cmake prepare libjpeg-turbo";
    prepare_turbo.environ_map = build_config.environ_map;
    prepare_turbo.addArgs(cmake_args);
    prepare_turbo.addArg("-S");
    prepare_turbo.addDirectoryArg(dep.path(""));
    prepare_turbo.addArg("-B");
    const build_path = prepare_turbo.addOutputDirectoryArg(std.fmt.allocPrint(
        b.allocator,
        "build-libjpeg-turbo-{f}",
        .{
            build_config,
        },
    ) catch @panic("OOM"));

    return .{
        .run = prepare_turbo,
        .build_path = build_path,
    };
}

pub fn build(
    b: *Build,
    prepare_output: PrepareOutput,
    cmake_build_args: []const []const u8,
) *Build.Step.Run {
    const build_turbo = b.addSystemCommand(&.{ "cmake", "--build" });
    build_turbo.has_side_effects = true;
    build_turbo.step.name = "cmake build libjpeg-turbo";
    build_turbo.environ_map = prepare_output.run.environ_map.?;
    build_turbo.addDirectoryArg(prepare_output.build_path);
    build_turbo.addArgs(cmake_build_args);
    build_turbo.addArgs(&.{
        "--target",
        "install",
    });
    build_turbo.step.dependOn(&prepare_output.run.step);

    return build_turbo;
}
