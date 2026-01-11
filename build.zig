const std = @import("std");
const Build = std.Build;

const alsa = @import("build/alsa.zig");
const tesseract = @import("build/tesseract.zig");
const turbojpeg = @import("build/turbojpeg.zig");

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

    const cpu_count = std.Thread.getCpuCount() catch 1;
    const target_triple = target.result.linuxTriple(b.allocator) catch oom();
    const cpu_str = target.result.cpu.model.name;

    // const ld_path = b.path("bin/ld.lld").getPath3(b, null);
    const ar_path = b.path("bin/ar").getPath3(b, null);
    const rc_path = b.path("bin/rc").getPath3(b, null);
    const ranlib_path = b.path("bin/ranlib").getPath3(b, null);

    const v4l_dep = b.dependency("video4linux", .{});
    const leptonica_dep = b.dependency("leptonica", .{});
    const tesseract_dep = b.dependency("tesseract", .{});
    const libjpeg_turbo_dep = b.dependency("libjpeg-turbo", .{});
    const alsa_lib_dep = b.dependency("alsa-lib", .{});
    const miniaudio_dep = b.dependency("miniaudio", .{});

    const verbose_cc_opt = b.option(bool, "verbose-cc", "Enable ZIG_VERBOSE_CC");
    b.verbose_cc = verbose_cc_opt orelse false;

    var base_environ_map = cloned_map: {
        const arena = b.graph.arena;
        const cloned_map = arena.create(std.process.Environ.Map) catch @panic("OOM");
        cloned_map.* = b.graph.environ_map.clone(arena) catch @panic("OOM");
        break :cloned_map cloned_map;
    };
    base_environ_map.put("AR", std.fmt.allocPrint(b.allocator, "{f}", .{ar_path}) catch oom()) catch oom();
    base_environ_map.put("RC", std.fmt.allocPrint(b.allocator, "{f}", .{rc_path}) catch oom()) catch oom();
    base_environ_map.put("RANLIB", std.fmt.allocPrint(b.allocator, "{f}", .{ranlib_path}) catch oom()) catch oom();
    base_environ_map.put("ZIG", zig_exe) catch oom();
    if (b.verbose_cc)
        base_environ_map.put("ZIG_VERBOSE_CC", "1") catch oom();

    const cc_optimize = switch (optimize) {
        .Debug => "",
        .ReleaseSafe, .ReleaseFast => "-Ofast",
        .ReleaseSmall => "-Os",
    };
    const cc = std.fmt.allocPrint(
        b.allocator,
        "{s} cc -target {s} -mcpu={s} {s}",
        .{ zig_exe, target_triple, cpu_str, cc_optimize },
    ) catch oom();
    const cc_cmake = std.mem.replaceOwned(u8, b.allocator, cc, " ", ";") catch oom();

    const cxx = std.fmt.allocPrint(
        b.allocator,
        "{s} c++ -target {s} -mcpu={s} {s} -std=c++17",
        .{ zig_exe, target_triple, cpu_str, cc_optimize },
    ) catch oom();
    const cxx_cmake = std.mem.replaceOwned(u8, b.allocator, cxx, " ", ";") catch oom();

    const common_include_paths = [_]std.Build.LazyPath{
        v4l_dep.path("include"),
        miniaudio_dep.path(""),
        .{ .cwd_relative = b.h_dir },
    };
    const common_lib_paths = [_]std.Build.LazyPath{.{ .cwd_relative = b.lib_dir }};

    const autoconf_env_map = cloned_map: {
        const arena = b.graph.arena;
        const cloned_map = arena.create(std.process.Environ.Map) catch @panic("OOM");
        cloned_map.* = base_environ_map.clone(arena) catch @panic("OOM");
        break :cloned_map cloned_map;
    };
    autoconf_env_map.put("LD", cc) catch oom();

    const cflags = std.fmt.allocPrint(b.allocator, "-I{s}", .{b.h_dir}) catch oom();
    const ldflags = std.fmt.allocPrint(b.allocator, "-L{s}", .{b.lib_dir}) catch oom();
    const autoconf_vars = [_][2][]const u8{
        .{ "CC", cc },
        .{ "CXX", cc },
        .{ "CFLAGS", cflags },
        .{ "CPPFLAGS", cflags },
        .{ "LDFLAGS", ldflags },
    };
    for (autoconf_vars) |pair| {
        autoconf_env_map.put(pair[0], pair[1]) catch oom();
    }

    var autoconf_args = [_][]const u8{
        std.fmt.allocPrint(b.allocator, "--host={s}", .{target_triple}) catch oom(),
        std.fmt.allocPrint(b.allocator, "--prefix={s}", .{b.install_prefix}) catch oom(),
    };

    var make_args = [_][]const u8{
        std.fmt.allocPrint(b.allocator, "-j{}", .{cpu_count}) catch oom(),
    };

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
        std.fmt.allocPrint(b.allocator, "-DCMAKE_C_COMPILER={s}", .{cc_cmake}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_CXX_COMPILER={s}", .{cxx_cmake}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_ASM_COMPILER={s}", .{cc_cmake}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_AR={f}", .{ar_path}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_RANLIB={f}", .{ranlib_path}) catch oom(),
        std.fmt.allocPrint(b.allocator, "-DCMAKE_RC_COMPILER={f}", .{rc_path}) catch oom(),
    };
    const cmake_build_args = [_][]const u8{
        std.fmt.allocPrint(b.allocator, "--parallel={}", .{cpu_count}) catch oom(),
    };

    const cmake_build_config: BuildConfig = .{
        .target = target,
        .optimize = optimize,
        .environ_map = base_environ_map,
    };
    const autoconf_build_config: BuildConfig = .{
        .target = target,
        .optimize = optimize,
        .environ_map = autoconf_env_map,
    };

    const prepare_turbo = turbojpeg.prepare(
        b,
        cmake_build_config,
        libjpeg_turbo_dep,
        &cmake_defines,
    );
    const build_turbo = turbojpeg.build(b, prepare_turbo, &cmake_build_args);

    const prepare_tesseract = tesseract.prepare(
        b,
        cmake_build_config,
        &build_turbo.step,
        tesseract_dep,
        leptonica_dep,
        &cmake_defines,
        &cmake_build_args,
    );
    const build_tesseract = tesseract.build(b, prepare_tesseract, &cmake_build_args);

    const prepare_alsa_lib = alsa.prepare(
        b,
        autoconf_build_config,
        alsa_lib_dep,
        &autoconf_args,
    );
    const build_alsa_lib = alsa.build(b, prepare_alsa_lib.run, &make_args);

    const miniaudio_c: std.Build.Module.CSourceFile = .{ .file = miniaudio_dep.path("miniaudio.c") };
    const miniaudio_macros = [_][2][]const u8{
        .{ "MA_NO_RUNTIME_LINKING", "1" },
        .{ "MA_ENABLE_ONLY_SPECIFIC_BACKENDS", "1" },
        .{ "MA_ENABLE_ALSA", "1" },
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
    for (miniaudio_macros) |macro| {
        translate_c.defineCMacro(macro[0], macro[1]);
    }
    translate_c.step.dependOn(&build_turbo.step);
    translate_c.step.dependOn(&build_tesseract.step);
    translate_c.step.dependOn(&build_alsa_lib.step);

    const c_update = b.addUpdateSourceFiles();
    c_update.addCopyFileToSource(translate_c.getOutput(), "src/lib/c.zig");
    c_update.step.dependOn(&translate_c.step);

    const translate_c_step = b.step("translate-c", "Translate C headers to Zig");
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
    for (common_lib_paths) |path| {
        frame_exporter.root_module.addLibraryPath(path);
    }
    for (common_include_paths) |path| {
        frame_exporter.root_module.addIncludePath(path);
    }

    const frame_exporter_libs = [_][]const u8{ "jpeg", "turbojpeg", "asound" };
    for (frame_exporter_libs) |lib| {
        frame_exporter.root_module.linkSystemLibrary(lib, .{ .preferred_link_mode = .static });
    }

    frame_exporter.root_module.addCSourceFile(miniaudio_c);
    for (miniaudio_macros) |macro| {
        frame_exporter.root_module.addCMacro(macro[0], macro[1]);
    }
    frame_exporter.step.dependOn(&build_turbo.step);
    frame_exporter.step.dependOn(&build_alsa_lib.step);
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
    for (common_lib_paths) |path| {
        frame_reader.root_module.addLibraryPath(path);
    }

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

    const binaries_step = b.step("binaries", "Build all binaries");
    binaries_step.dependOn(frame_exporter_step);
    binaries_step.dependOn(frame_reader_step);

    const frame_exporter_tests = b.addTest(.{
        .root_module = frame_exporter.root_module,
    });
    frame_exporter_tests.step.dependOn(&frame_exporter.step);

    const run_frame_exporter_tests = b.addRunArtifact(frame_exporter_tests);
    const frame_exporter_tests_bin = b.addInstallArtifact(frame_exporter_tests, .{
        .dest_sub_path = "test:frame_exporter",
    });

    const frame_reader_tests = b.addTest(.{
        .root_module = frame_reader.root_module,
    });
    frame_reader_tests.step.dependOn(&frame_reader.step);

    const run_frame_reader_tests = b.addRunArtifact(frame_reader_tests);
    const frame_reader_tests_bin = b.addInstallArtifact(frame_reader_tests, .{
        .dest_sub_path = "test:frame_reader",
    });

    const test_step = b.step("test", "Run tests");
    test_step.dependOn(&run_frame_exporter_tests.step);
    test_step.dependOn(&run_frame_reader_tests.step);

    const test_binaries_step = b.step("binaries:test", "Build the test binaries");
    test_binaries_step.dependOn(&frame_exporter_tests_bin.step);
    test_binaries_step.dependOn(&frame_reader_tests_bin.step);
}

pub inline fn oom() noreturn {
    @panic("OOM");
}

pub const BuildConfig = struct {
    target: Build.ResolvedTarget,
    optimize: std.builtin.OptimizeMode,
    environ_map: *std.process.Environ.Map,

    pub fn format(self: BuildConfig, w: *std.Io.Writer) !void {
        try w.print("{s}-{t}-{t}-{t}-{t}", .{
            self.target.result.cpu.model.name,
            self.target.result.cpu.arch,
            self.target.result.os.tag,
            self.target.result.abi,
            self.optimize,
        });
    }
};
