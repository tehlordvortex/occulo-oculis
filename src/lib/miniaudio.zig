const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const assert = std.debug.assert;

const c = @import("../lib.zig").c;

const log_scope = .miniaudio;
const log = std.log.scoped(log_scope);

pub const Error = Io.UnexpectedError || Allocator.Error || error{
    Io,
    NotImplemented,
    InvalidOperation,
    InitBackendFailed,
    OpenBackendDeviceFailed,
    StartBackendDeviceFailed,
    StopBackendDeviceFailed,
};

pub const Format = enum(c_uint) {
    unknown = c.ma_format_unknown,
    u8 = c.ma_format_u8,
    s16 = c.ma_format_s16,
    s24 = c.ma_format_s24,
    s32 = c.ma_format_s32,
    f32 = c.ma_format_f32,
};

pub const EncodingFormat = enum(c_uint) {
    unknown = c.ma_encoding_format_unknown,
    wav = c.ma_encoding_format_wav,
    flac = c.ma_encoding_format_flac,
    mp3 = c.ma_encoding_format_mp3,
    vorbis = c.ma_encoding_format_vorbis,
};

pub const Context = struct {
    handle: c.ma_context = std.mem.zeroes(c.ma_context),

    pub const DeviceInfo = struct {
        id: Device.Id,
        type: Device.Type.Tag,
        name: []const u8,
        is_default: bool,
        native_data_formats: []const DataFormat,

        /// matches the memory layout of c.ma_device_info.nativeDataFormats
        pub const DataFormat = extern struct {
            format: Format,
            channels: u32,
            sample_rate: u32,
            flags: u32,
        };

        fn fromRaw(type_: Device.Type.Tag, info: *const c.ma_device_info) DeviceInfo {
            const name_base: [*c]const u8 = @ptrCast(&info.name);
            const data_formats_base: [*c]const DataFormat = @ptrCast(&info.nativeDataFormats);

            return .{
                .id = info.id,
                .type = type_,
                .name = std.mem.span(name_base),
                .is_default = info.isDefault != 0,
                .native_data_formats = data_formats_base[0..info.nativeDataFormatCount],
            };
        }
    };

    pub fn init(self: *Context) Error!void {
        self.* = .{};
        try check(c.ma_context_init(null, 0, null, &self.handle));
    }

    pub fn getDevices(self: *Context, gpa: Allocator) Error![]DeviceInfo {
        var playback_infos_base: [*c]c.ma_device_info = null;
        var playback_infos_len: u32 = 0;
        var capture_infos_base: [*c]c.ma_device_info = null;
        var capture_infos_len: u32 = 0;

        try check(c.ma_context_get_devices(
            &self.handle,
            &playback_infos_base,
            &playback_infos_len,
            &capture_infos_base,
            &capture_infos_len,
        ));

        const playback_infos = if (playback_infos_len > 0) playback_infos_base[0..playback_infos_len] else &.{};
        const capture_infos = if (capture_infos_len > 0) capture_infos_base[0..capture_infos_len] else &.{};

        var device_idx: usize = 0;
        var devices = try gpa.alloc(DeviceInfo, playback_infos_len + capture_infos_len);
        errdefer gpa.free(devices);

        for (playback_infos) |*info| {
            devices[device_idx] = .fromRaw(.playback, info);
            device_idx += 1;
        }

        for (capture_infos) |*info| {
            devices[device_idx] = .fromRaw(.capture, info);
            device_idx += 1;
        }

        for (devices) |device| {
            log.debug("found device type={} name={s} default={} formats={}", .{
                device.type,
                device.name,
                device.is_default,
                device.native_data_formats.len,
            });
        }

        return devices;
    }

    pub fn deinit(self: *Context) void {
        assert(resultToError(c.ma_context_uninit(&self.handle)) == null);
    }
};

pub const SeekOrigin = enum(c_uint) {
    start = c.ma_seek_origin_start,
    current = c.ma_seek_origin_current,
    end = c.ma_seek_origin_end,
};

pub const Encoder = struct {
    destination: Destination,
    config: c.ma_encoder_config,
    handle: c.ma_encoder = std.mem.zeroes(c.ma_encoder),

    pub const Destination = union(enum) {
        file: *Io.File.Writer,
        stream: *Io.Writer,
    };

    pub const InitOptions = struct {
        destination: Destination,
        format: Format,
        channels: u32,
        sample_rate: u32,
        encoding_format: EncodingFormat,
    };

    pub fn init(self: *Encoder, options: InitOptions) Error!void {
        self.* = .{
            .destination = options.destination,
            .config = c.ma_encoder_config_init(
                @intFromEnum(options.encoding_format),
                @intFromEnum(options.format),
                options.channels,
                options.sample_rate,
            ),
        };

        try check(c.ma_encoder_init(
            &onWrite,
            &onSeek,
            self,
            &self.config,
            &self.handle,
        ));
    }

    /// Don't forget to flush before this!
    pub fn deinit(self: *Encoder) void {
        c.ma_encoder_uninit(&self.handle);
        self.* = undefined;
    }

    fn writePcmFrames(self: *Encoder, frames: ?*const anyopaque, frame_count: u64) Error!u64 {
        var frames_written: c_ulonglong = 0;
        try check(c.ma_encoder_write_pcm_frames(&self.handle, frames, frame_count, &frames_written));
        return @intCast(frames_written);
    }

    fn doWrite(self: *Encoder, data: ?*const anyopaque, to_write: usize) Error!usize {
        const base: [*]const u8 = @ptrCast(data);
        const bytes = base[0..to_write];

        const w = switch (self.destination) {
            .file => |file| &file.interface,
            .stream => |stream| stream,
        };

        const err = err: {
            w.writeAll(bytes) catch |err| break :err err;
            return to_write;
        };
        return switch (err) {
            error.WriteFailed => error.Io,
        };
    }

    fn doSeek(self: *Encoder, offset: i64, origin: SeekOrigin) Error!void {
        switch (self.destination) {
            .stream => return error.NotImplemented,
            .file => |file| {
                const new_pos = new: {
                    switch (origin) {
                        .start => break :new @max(0, offset),
                        .current => {
                            const current = file.logicalPos();
                            const abs_offset = std.math.cast(
                                u64,
                                if (offset < 0) offset * -1 else offset,
                            ) orelse return error.InvalidOperation;
                            break :new std.math.sub(u64, current, abs_offset) catch |err| switch (err) {
                                error.Overflow => return error.InvalidOperation,
                            };
                        },
                        .end => return error.NotImplemented,
                    }
                };

                file.seekTo(new_pos) catch |err| return switch (err) {
                    error.Unseekable => error.NotImplemented,
                    error.WriteFailed, error.AccessDenied => error.Io,
                    error.Unexpected => error.Unexpected,
                    error.Canceled => @panic("todo"),
                };

                log.debug("seek destination={} offset={} origin={} new_pos={}", .{
                    self.destination,
                    offset,
                    origin,
                    new_pos,
                });
            },
        }
    }

    fn onWrite(
        ptr: [*c]c.ma_encoder,
        data: ?*const anyopaque,
        to_write: usize,
        written: [*c]usize,
    ) callconv(.c) c.ma_result {
        var self: *Encoder = @ptrCast(@alignCast(ptr.*.pUserData));
        written.* = self.doWrite(data, to_write) catch |err| return errorToResult(err);
        return c.MA_SUCCESS;
    }

    fn onSeek(ptr: [*c]c.ma_encoder, offset: i64, origin: c.ma_seek_origin) callconv(.c) c.ma_result {
        var self: *Encoder = @ptrCast(@alignCast(ptr.*.pUserData));
        self.doSeek(offset, @enumFromInt(origin)) catch |err| return errorToResult(err);
        return c.MA_SUCCESS;
    }
};

pub const Device = struct {
    type: Type,
    context: ?*Context,
    handle: c.ma_device = std.mem.zeroes(c.ma_device),
    config: c.ma_device_config = undefined,

    pub const Id = c.ma_device_id;

    pub const Type = union(Tag) {
        playback,
        capture: *Encoder,

        pub const Tag = enum(c_uint) {
            playback = c.ma_device_type_playback,
            capture = c.ma_device_type_capture,
        };
    };

    pub const InitOptions = struct {
        id: ?Id = null,
        type: Type,
        context: ?*Context = null,
    };

    pub fn init(self: *Device, options: InitOptions) Error!void {
        self.* = .{
            .type = options.type,
            .context = options.context,
            .config = c.ma_device_config_init(@intFromEnum(options.type)),
        };
        self.config.dataCallback = &onData;
        self.config.pUserData = self;

        switch (options.type) {
            .playback => return error.NotImplemented,
            .capture => |encoder| {
                if (options.id) |id| {
                    self.config.capture.pDeviceID = &id;
                }

                self.config.capture.format = encoder.config.format;
                self.config.capture.channels = encoder.config.channels;
                self.config.sampleRate = encoder.config.sampleRate;
            },
        }

        try check(c.ma_device_init(
            if (self.context) |ctx| &ctx.handle else null,
            &self.config,
            &self.handle,
        ));
    }

    pub fn deinit(self: *Device) void {
        c.ma_device_uninit(&self.handle);
        self.* = undefined;
    }

    pub fn start(self: *Device) Error!void {
        try check(c.ma_device_start(&self.handle));
        log.debug("started device={*}", .{self});
    }

    pub fn stop(self: *Device) Error!void {
        try check(c.ma_device_stop(&self.handle));
        log.debug("stopped device={*}", .{self});
    }

    pub fn idEql(a: Id, b: Id) bool {
        return c.ma_device_id_equal(&a, &b);
    }

    fn dataCallback(self: *Device, output: ?*anyopaque, input: ?*const anyopaque, frame_count: usize) Error!void {
        _ = output;

        switch (self.type) {
            .playback => unreachable, // unimplemented
            .capture => |encoder| {
                _ = try encoder.writePcmFrames(input, frame_count);
            },
        }
    }

    fn onData(ptr: [*c]c.ma_device, output: ?*anyopaque, input: ?*const anyopaque, frame_count: c_uint) callconv(.c) void {
        var self: *Device = @ptrCast(@alignCast(ptr.*.pUserData));
        self.dataCallback(output, input, frame_count) catch |err| {
            std.debug.panic("Device({t}).onData failed: {}\n", .{ self.type, err });
        };
    }
};

const KnownError = Io.Reader.Error || Io.Writer.Error || Error;
fn errorToResult(err: KnownError) c.ma_result {
    return switch (err) {
        error.OutOfMemory => c.MA_OUT_OF_MEMORY,
        error.Unexpected => c.MA_ERROR,
        error.NotImplemented => c.MA_NOT_IMPLEMENTED,
        error.Io => c.MA_IO_ERROR,
        error.WriteFailed => c.MA_IO_ERROR,
        error.ReadFailed => c.MA_IO_ERROR,
        error.EndOfStream => c.MA_IO_ERROR,
        error.InvalidOperation => c.MA_INVALID_OPERATION,
        error.InitBackendFailed => c.MA_FAILED_TO_INIT_BACKEND,
        error.OpenBackendDeviceFailed => c.MA_FAILED_TO_OPEN_BACKEND_DEVICE,
        error.StartBackendDeviceFailed => c.MA_FAILED_TO_START_BACKEND_DEVICE,
        error.StopBackendDeviceFailed => c.MA_FAILED_TO_STOP_BACKEND_DEVICE,
    };
}

fn resultToError(result: c.ma_result) ?Error {
    return switch (result) {
        c.MA_SUCCESS => null,
        c.MA_ERROR => error.Unexpected,
        c.MA_OUT_OF_MEMORY => error.OutOfMemory,
        c.MA_NOT_IMPLEMENTED => error.NotImplemented,
        c.MA_IO_ERROR => error.Io,
        c.MA_INVALID_OPERATION => error.InvalidOperation,
        c.MA_FAILED_TO_INIT_BACKEND => error.InitBackendFailed,
        c.MA_FAILED_TO_OPEN_BACKEND_DEVICE => error.OpenBackendDeviceFailed,
        c.MA_FAILED_TO_START_BACKEND_DEVICE => error.StartBackendDeviceFailed,
        c.MA_FAILED_TO_STOP_BACKEND_DEVICE => error.StopBackendDeviceFailed,
        else => {
            std.debug.print("unknown error code: {}\n", .{result});
            return error.Unexpected;
        },
    };
}

fn check(result: c.ma_result) Error!void {
    if (resultToError(result)) |e|
        return e;
}

test "captures with encoder" {
    const io = std.testing.io;

    var context: Context = undefined;
    try context.init();
    defer context.deinit();

    var discarding: Io.Writer.Discarding = .init(&.{});

    var encoder: Encoder = undefined;
    try encoder.init(.{
        .channels = 1,
        .sample_rate = 44100,
        .encoding_format = .wav,
        .format = .u8,
        .destination = .{ .stream = &discarding.writer },
    });
    defer encoder.deinit();

    var device: Device = undefined;
    try device.init(.{
        .type = .{ .capture = &encoder },
        .context = &context,
    });
    defer device.deinit();

    try device.start();

    try io.sleep(.fromMilliseconds(500), .real);

    try device.stop();

    try std.testing.expect(discarding.fullCount() != 0);
}

test "Context.getDevices" {
    std.testing.log_level = .debug;
    const gpa = std.testing.allocator;

    var context: Context = undefined;
    try context.init();
    defer context.deinit();

    const devices = try context.getDevices(gpa);
    defer gpa.free(devices);
}
