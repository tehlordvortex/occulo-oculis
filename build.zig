const std = @import("std");
const protobuf = @import("protobuf");

pub fn build(b: *std.Build) void {
    const zig_exe = b.graph.zig_exe;

    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // const grpc_dep = b.dependency("grpc", .{});
    // const protobuf_dep = b.dependency("protobuf", .{
    //     .target = target,
    //     .optimize = optimize,
    // });

    // const gen_proto = b.step("gen-proto", "generates zig files from protocol buffer definitions");
    // const protoc_step = protobuf.RunProtocStep.create(protobuf_dep.builder, target, .{
    //     // out directory for the generated zig files
    //     .destination_directory = b.path("src/proto"),
    //     .source_files = &.{
    //         "proto/camera.proto",
    //     },
    //     .include_directories = &.{},
    // });
    // gen_proto.dependOn(&protoc_step.step);

    // const mod = b.addModule("home_camera", .{
    //     .root_source_file = b.path("src/root.zig"),
    //     .target = target,
    // });
    // mod.addImport("protobuf", protobuf_dep.module("protobuf"));
    // mod.addIncludePath(grpc_dep.path("include"));

    // const cpu_count = std.Thread.getCpuCount() catch 1;
    const target_str = target.result.linuxTriple(b.allocator) catch oom();
    const cpu_str = target.result.cpu.model.name;

    const verbose_cc_opt = b.option(bool, "verbose-cc", "Enable ZIG_VERBOSE_CC");
    b.verbose_cc = verbose_cc_opt orelse false;

    const cc_optimize = switch (optimize) {
        .Debug => "",
        .ReleaseSafe, .ReleaseFast => "-Ofast",
        .ReleaseSmall => "-Os",
    };
    const cc = std.fmt.allocPrint(
        b.allocator,
        "{s};cc;-target;{s};-mcpu={s};{s}",
        .{ zig_exe, target_str, cpu_str, cc_optimize },
    ) catch oom();

    const cxx = std.fmt.allocPrint(
        b.allocator,
        "{s};c++;-target;{s};-mcpu={s};{s};-std=c++17",
        .{ zig_exe, target_str, cpu_str, cc_optimize },
    ) catch oom();

    const ar_path = b.path("bin/ar").getPath3(b, null);
    const rc_path = b.path("bin/rc").getPath3(b, null);
    const ranlib_path = b.path("bin/ranlib").getPath3(b, null);

    const cmake_build_type = switch (optimize) {
        .Debug => "Debug",
        .ReleaseFast, .ReleaseSafe => "Release",
        .ReleaseSmall => "MinSizeRel",
    };
    const cmake_system_name = switch (target.result.os.tag) {
        .linux => "Linux",
        else => std.debug.panic("unsupported platform: {t}", .{target.result.os.tag}),
    };
    const cmake_system_processor = @tagName(target.result.cpu.arch);
    const cmake_defines = [_][]const u8{
        "-DCMAKE_CROSSCOMPILING=True",
        "-DCMAKE_LINK_DEPENDS_USE_LINKER=OFF",
        "-DCMAKE_SYSTEM_VERSION=1",
        std.fmt.allocPrint(b.allocator, "-DCMAKE_INSTALL_PREFIX={s}", .{b.install_prefix}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_PREFIX_PATH={s}", .{b.install_prefix}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_SYSTEM_NAME={s}", .{cmake_system_name}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_SYSTEM_PROCESSOR={s}", .{cmake_system_processor}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_BUILD_TYPE={s}", .{cmake_build_type}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_C_COMPILER={s}", .{cc}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_CXX_COMPILER={s}", .{cxx}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_ASM_COMPILER={s}", .{cc}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_AR={f}", .{ar_path}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_RANLIB={f}", .{ranlib_path}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_RC_COMPILER={f}", .{rc_path}) catch oom(),
    };
    const cmake_build_args = [_][]const u8{};

    const v4l_dep = b.dependency("video4linux", .{});
    const leptonica_dep = b.dependency("leptonica", .{});
    const tesseract_dep = b.dependency("tesseract", .{});
    const libjpeg_turbo_dep = b.dependency("libjpeg-turbo", .{});

    const prepare_build_turbo = b.addSystemCommand(&.{
        "cmake",
        "-DWITH_JPEG8=ON",
        "-DWITH_TURBOJPEG=ON",
        "-DENABLE_SHARED=OFF",
        "-DWITH_TOOLS=OFF",
    });
    prepare_build_turbo.has_side_effects = true;
    prepare_build_turbo.step.name = "cmake prepare libjpeg-turbo";
    prepare_build_turbo.setEnvironmentVariable("ZIG", zig_exe);
    if (b.verbose_cc)
        prepare_build_turbo.setEnvironmentVariable("ZIG_VERBOSE_CC", "1");
    prepare_build_turbo.addArgs(&cmake_defines);
    prepare_build_turbo.addArg("-S");
    prepare_build_turbo.addDirectoryArg(libjpeg_turbo_dep.path(""));
    prepare_build_turbo.addArg("-B");
    const turbo_cmake_dir = prepare_build_turbo.addOutputDirectoryArg("build");

    const build_turbo = b.addSystemCommand(&.{ "cmake", "--build" });
    build_turbo.has_side_effects = true;
    build_turbo.step.name = "cmake build libjpeg-turbo";
    build_turbo.setEnvironmentVariable("ZIG", zig_exe);
    if (b.verbose_cc)
        build_turbo.setEnvironmentVariable("ZIG_VERBOSE_CC", "1");
    build_turbo.addDirectoryArg(turbo_cmake_dir);
    build_turbo.addArgs(&cmake_build_args);
    build_turbo.addArgs(&.{
        "--target",
        "install",
    });
    build_turbo.step.dependOn(&prepare_build_turbo.step);

    const prepare_build_leptonica = b.addSystemCommand(&.{
        "cmake",
        "-DENABLE_ZLIB=OFF",
        "-DENABLE_PNG=OFF",
        "-DENABLE_GIF=OFF",
        "-DENABLE_JPEG=ON",
        "-DENABLE_TIFF=OFF",
        "-DENABLE_WEBP=OFF",
        "-DENABLE_OPENJPEG=OFF",
    });
    prepare_build_leptonica.has_side_effects = true;
    prepare_build_leptonica.step.name = "cmake prepare leptonica";
    prepare_build_leptonica.setEnvironmentVariable("ZIG", zig_exe);
    if (b.verbose_cc)
        prepare_build_leptonica.setEnvironmentVariable("ZIG_VERBOSE_CC", "1");
    prepare_build_leptonica.addArgs(&cmake_defines);
    prepare_build_leptonica.addArg("-S");
    prepare_build_leptonica.addDirectoryArg(leptonica_dep.path(""));
    prepare_build_leptonica.addArg("-B");
    const leptonica_cmake_dir = prepare_build_leptonica.addOutputDirectoryArg("build");
    prepare_build_leptonica.step.dependOn(&build_turbo.step);

    const build_leptonica = b.addSystemCommand(&.{ "cmake", "--build" });
    build_leptonica.has_side_effects = true;
    build_leptonica.step.name = "cmake build leptonica";
    build_leptonica.setEnvironmentVariable("ZIG", zig_exe);
    if (b.verbose_cc)
        build_leptonica.setEnvironmentVariable("ZIG_VERBOSE_CC", "1");
    build_leptonica.addDirectoryArg(leptonica_cmake_dir);
    build_leptonica.addArgs(&cmake_build_args);
    build_leptonica.addArgs(&.{
        "--target",
        "install",
    });
    build_leptonica.step.dependOn(&prepare_build_leptonica.step);

    const prepare_build_tesseract = b.addSystemCommand(&.{
        "cmake",
        "-DDISABLE_TIFF=ON",
        "-DDISABLE_ARCHIVE=ON",
        "-DDISABLE_CURL=ON",
        "-DLEPT_TIFF_RESULT=1",
        "-DBUILD_TRAINING_TOOLS=OFF",
        "-DBUILD_SHARED_LIBS=OFF",
    });
    prepare_build_tesseract.step.name = "cmake prepare tesseract";
    prepare_build_tesseract.has_side_effects = true;
    prepare_build_tesseract.setEnvironmentVariable("ZIG", zig_exe);
    if (b.verbose_cc)
        prepare_build_tesseract.setEnvironmentVariable("ZIG_VERBOSE_CC", "1");
    prepare_build_tesseract.addArgs(&cmake_defines);
    prepare_build_tesseract.addArg("-S");
    prepare_build_tesseract.addDirectoryArg(tesseract_dep.path(""));
    prepare_build_tesseract.addArg("-B");
    const tesseract_cmake_dir = prepare_build_tesseract.addOutputDirectoryArg("build");
    prepare_build_tesseract.step.dependOn(&build_leptonica.step);

    const build_tesseract = b.addSystemCommand(&.{ "cmake", "--build" });
    build_tesseract.has_side_effects = true;
    build_tesseract.step.name = "cmake build tesseract";
    build_tesseract.setEnvironmentVariable("ZIG", zig_exe);
    if (b.verbose_cc)
        build_tesseract.setEnvironmentVariable("ZIG_VERBOSE_CC", "1");
    build_tesseract.addDirectoryArg(tesseract_cmake_dir);
    build_tesseract.addArgs(&cmake_build_args);
    build_tesseract.addArgs(&.{
        "--target",
        "install",
    });
    build_tesseract.step.dependOn(&prepare_build_tesseract.step);

    const common_include_paths = [_]std.Build.LazyPath{
        v4l_dep.path("include"),
        tesseract_dep.path("include"),
        turbo_cmake_dir.path(b, ""),
        libjpeg_turbo_dep.path("src"),
        leptonica_dep.path("src"),
        leptonica_cmake_dir.path(b, "src"),
        .{ .cwd_relative = b.h_dir },
    };

    const translate_c = b.addTranslateC(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .root_source_file = b.path("src/lib/c.h"),
    });
    for (common_include_paths) |path| {
        translate_c.addIncludePath(path);
    }
    translate_c.step.dependOn(&prepare_build_turbo.step);
    translate_c.step.dependOn(&prepare_build_leptonica.step);

    const c_update = b.addUpdateSourceFiles();
    c_update.addCopyFileToSource(translate_c.getOutput(), "src/lib/c.zig");
    c_update.step.dependOn(&translate_c.step);

    const translate_c_step = b.step("translate-c", "Generate C bindings");
    translate_c_step.dependOn(&c_update.step);

    const frame_exporter = b.addExecutable(.{
        .name = "frame_exporter",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/frame_exporter.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });
    frame_exporter.root_module.link_libc = true;
    frame_exporter.root_module.addLibraryPath(.{ .cwd_relative = b.lib_dir });
    const frame_exporter_libs = [_][]const u8{ "jpeg", "turbojpeg" };
    for (frame_exporter_libs) |lib| {
        frame_exporter.root_module.linkSystemLibrary(lib, .{ .preferred_link_mode = .static });
    }
    frame_exporter.step.dependOn(&build_turbo.step);
    frame_exporter.step.dependOn(translate_c_step);
    const frame_exporter_bin = b.addInstallArtifact(frame_exporter, .{});
    b.getInstallStep().dependOn(&frame_exporter_bin.step);

    const frame_exporter_step = b.step("frame_exporter", "Build the frame_exporter binary");
    frame_exporter_step.dependOn(&frame_exporter_bin.step);

    const frame_reader = b.addExecutable(.{
        .name = "frame_reader",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/frame_reader.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });
    frame_reader.root_module.link_libc = true;
    frame_reader.root_module.link_libcpp = true;
    frame_reader.root_module.addLibraryPath(.{ .cwd_relative = b.lib_dir });
    const frame_reader_libs = [_][]const u8{ "jpeg", "turbojpeg", "leptonica", "tesseract" };
    for (frame_reader_libs) |lib| {
        frame_reader.root_module.linkSystemLibrary(lib, .{ .preferred_link_mode = .static });
    }
    frame_reader.step.dependOn(&build_tesseract.step);
    frame_reader.step.dependOn(translate_c_step);
    const frame_reader_bin = b.addInstallArtifact(frame_reader, .{});
    b.getInstallStep().dependOn(&frame_reader_bin.step);

    const frame_reader_step = b.step("frame_reader", "Build the frame_reader binary");
    frame_reader_step.dependOn(&frame_reader_bin.step);

    const all_binaries_step = b.step("binaries", "Build all binaries");
    all_binaries_step.dependOn(&frame_exporter.step);
    all_binaries_step.dependOn(&frame_reader.step);

    const frame_exporter_tests = b.addTest(.{
        .root_module = frame_exporter.root_module,
    });
    const run_frame_exporter_tests = b.addRunArtifact(frame_exporter_tests);

    const frame_reader_tests = b.addTest(.{
        .root_module = frame_reader.root_module,
    });
    const run_frame_reader_tests = b.addRunArtifact(frame_reader_tests);

    const test_step = b.step("test", "Run tests");
    test_step.dependOn(&run_frame_exporter_tests.step);
    test_step.dependOn(&run_frame_reader_tests.step);
}

inline fn oom() noreturn {
    @panic("OOM");
}
