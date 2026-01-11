const std = @import("std");
const Build = std.Build;
const Run = std.Build.Step.Run;
const Environ = std.process.Environ;
const BuildConfig = @import("../build.zig").BuildConfig;

pub const PrepareOutput = struct {
    run: *Build.Step.Run,
    build_path: Build.LazyPath,
    leptonica_build_path: Build.LazyPath,
};

pub fn prepare(
    b: *Build,
    build_config: BuildConfig,
    build_turbo_step: *Build.Step,
    tesseract_dep: *Build.Dependency,
    leptonica_dep: *Build.Dependency,
    cmake_args: []const []const u8,
    cmake_build_args: []const []const u8,
) PrepareOutput {
    const prepare_leptonica = b.addSystemCommand(&.{
        "cmake",
        "-DENABLE_ZLIB=OFF",
        "-DENABLE_PNG=OFF",
        "-DENABLE_GIF=OFF",
        "-DENABLE_JPEG=ON",
        "-DENABLE_TIFF=OFF",
        "-DENABLE_WEBP=OFF",
        "-DENABLE_OPENJPEG=OFF",
    });
    prepare_leptonica.has_side_effects = true;
    prepare_leptonica.step.name = "cmake prepare leptonica";
    prepare_leptonica.environ_map = build_config.environ_map;
    prepare_leptonica.addArgs(cmake_args);
    prepare_leptonica.addArg("-S");
    prepare_leptonica.addDirectoryArg(leptonica_dep.path(""));
    prepare_leptonica.addArg("-B");
    const leptonica_build_path = prepare_leptonica.addOutputDirectoryArg(std.fmt.allocPrint(
        b.allocator,
        "build-leptonica-{f}",
        .{
            build_config,
        },
    ) catch @panic("OOM"));
    prepare_leptonica.step.dependOn(build_turbo_step);

    const build_leptonica = b.addSystemCommand(&.{ "cmake", "--build" });
    build_leptonica.has_side_effects = true;
    build_leptonica.step.name = "cmake build leptonica";
    build_leptonica.environ_map = build_config.environ_map;
    build_leptonica.addDirectoryArg(leptonica_build_path);
    build_leptonica.addArgs(cmake_build_args);
    build_leptonica.addArgs(&.{
        "--target",
        "install",
    });
    build_leptonica.step.dependOn(&prepare_leptonica.step);

    const prepare_tesseract = b.addSystemCommand(&.{
        "cmake",
        "-DDISABLE_TIFF=ON",
        "-DDISABLE_ARCHIVE=ON",
        "-DDISABLE_CURL=ON",
        "-DLEPT_TIFF_RESULT=1",
        "-DBUILD_TRAINING_TOOLS=OFF",
        "-DBUILD_SHARED_LIBS=OFF",
    });
    prepare_tesseract.step.name = "cmake prepare tesseract";
    prepare_tesseract.has_side_effects = true;
    prepare_tesseract.environ_map = build_config.environ_map;
    prepare_tesseract.addArgs(cmake_args);
    prepare_tesseract.addArg("-S");
    prepare_tesseract.addDirectoryArg(tesseract_dep.path(""));
    prepare_tesseract.addArg("-B");
    const build_path = prepare_tesseract.addOutputDirectoryArg(std.fmt.allocPrint(
        b.allocator,
        "build-tesseract-{f}",
        .{
            build_config,
        },
    ) catch @panic("OOM"));
    prepare_tesseract.step.dependOn(&build_leptonica.step);

    return .{ .run = prepare_tesseract, .build_path = build_path, .leptonica_build_path = leptonica_build_path };
}

pub fn build(
    b: *Build,
    prepare_output: PrepareOutput,
    cmake_build_args: []const []const u8,
) *Build.Step.Run {
    const build_tesseract = b.addSystemCommand(&.{ "cmake", "--build" });
    build_tesseract.has_side_effects = true;
    build_tesseract.step.name = "cmake build tesseract";
    build_tesseract.environ_map = prepare_output.run.environ_map.?;
    build_tesseract.addDirectoryArg(prepare_output.build_path);
    build_tesseract.addArgs(cmake_build_args);
    build_tesseract.addArgs(&.{
        "--target",
        "install",
    });
    build_tesseract.step.dependOn(&prepare_output.run.step);

    return build_tesseract;
}
