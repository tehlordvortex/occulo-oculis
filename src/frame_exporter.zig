const std = @import("std");
const Allocator = std.mem.Allocator;
const Alignment = std.mem.Alignment;
const Io = std.Io;
const Threaded = Io.Threaded;
const SinglyLinkedList = std.SinglyLinkedList;
const DoublyLinkedList = std.DoublyLinkedList;
const net = std.Io.net;
const http = std.http;
const assert = std.debug.assert;

const lib = @import("./lib.zig");
const v4l2 = lib.v4l2;
const jpeg = lib.jpeg;
const turbojpeg = lib.turbojpeg;
const miniaudio = lib.miniaudio;

const util = @import("util.zig");
const EventSource = util.EventSource;
const HaltFlag = util.HaltFlag;
const panicErr = util.panicErr;

const Logging = @import("Logging.zig");
const Connections = @import("Connections.zig");
const Connection = Connections.Connection;

test {
    _ = miniaudio;
    _ = Logging;
    _ = jpeg;
}

var threaded: Threaded = .init_single_threaded;
pub const std_options: std.Options = .{
    .logFn = Logging.logFn,
    .logTerminalMode = Logging.logTerminalMode,
};
pub const std_options_debug_threaded_io = &threaded;
pub const std_options_debug_io = threaded.io();

const MIC_CHANNELS = 2;
const MIC_SAMPLE_RATE = 44100;
const MIC_ENCODING_FORMAT: miniaudio.EncodingFormat = .wav;
const MIC_FORMAT: miniaudio.Format = .f32;

pub fn main(init: std.process.Init.Minimal) !void {
    var gpa: std.heap.GeneralPurposeAllocator(.{}) = .init;
    gpa.backing_allocator = std.heap.c_allocator;
    defer std.debug.assert(gpa.deinit() == .ok);
    const allocator = gpa.allocator();

    const cpu_count = try std.Thread.getCpuCount();
    threaded = .init(allocator, .{
        .environ = init.environ,
        .async_limit = .limited(cpu_count + 6),
    });
    defer threaded = .init_single_threaded;
    defer threaded.deinit();
    const io = threaded.io();

    var arena: std.heap.ArenaAllocator = .init(allocator);
    defer arena.deinit();

    var environ_map = try init.environ.createMap(arena.allocator());
    const full_init: std.process.Init = .{
        .gpa = allocator,
        .io = io,
        .arena = &arena,
        .minimal = init,
        .environ_map = &environ_map,
        .preopens = try .init(arena.allocator()),
    };

    try Logging.init(full_init, .{ .existing_file = Io.File.stderr() });
    defer Logging.deinit();

    HaltFlag.init(full_init);
    defer HaltFlag.deinit();

    var future = try io.concurrent(juicyMain, .{full_init});
    HaltFlag.event.waitUncancelable(io);
    try future.cancel(io);
}

fn juicyMain(init: std.process.Init) !void {
    const allocator, const io = .{ init.gpa, init.io };
    defer HaltFlag.event.set(io);

    const app_config = try loadConfigFromEnv(init.environ_map);
    std.log.debug("loaded config from env config={f}", .{app_config});

    var audio_ctx: miniaudio.Context = undefined;
    try audio_ctx.init();
    defer audio_ctx.deinit();

    const audio_devices = try audio_ctx.getDevices(allocator);
    defer allocator.free(audio_devices);

    const mic_device_info = findAlsaDeviceByPath(audio_devices, app_config.mic_ctrl_dev) orelse {
        std.log.err("failed to find alsa device for {s}, found devices: {any}", .{ app_config.mic_ctrl_dev, audio_devices });
        return error.CaptureDeviceNotFound;
    };

    const address = try net.IpAddress.parse("::", app_config.port);
    var server = try address.listen(io, .{ .reuse_address = true });
    defer server.deinit(io);
    std.log.info("listening addr={f}", .{address});

    var cam = try v4l2.open(allocator, io, app_config.camera_dev);
    defer cam.deinit();

    _ = cam.setFormat(.{
        .pixel_format = .fromStr("MJPG"),
        .width = app_config.width,
        .height = app_config.height,
    }) catch |err| switch (err) {
        error.SetFormatFailed => {
            const formats = try cam.getFormats(allocator);
            defer allocator.free(formats);

            std.log.err("mjpeg format unsupported, supported formats: {any}", .{formats});
            return error.MJPEGUnsupported;
        },
        error.InvalidDimensions => |e| {
            std.log.err("invalid resolution requested width={} height={}", .{ app_config.width, app_config.height });
            return e;
        },
    };

    const controls = try cam.getControls(allocator);
    defer allocator.free(controls);

    _ = try cam.requestAndQueueBuffers();
    defer cam.releaseBuffers();

    var frame_buffer = try allocator.alloc(u8, app_config.raw_frame_size * 2);
    defer allocator.free(frame_buffer);

    var app_ctx: AppContext = .{
        .allocator = allocator,
        .io = io,
        .config = app_config,
        .last_frame = undefined,
        .audio_stream = undefined,
    };

    var connections: Connections = try .init(allocator, io);
    defer connections.deinit();

    var last_frame: SharedFrame = .{
        .allocator = allocator,
        .io = io,
        .app_config = app_config,
        .buffer = frame_buffer[0..app_config.raw_frame_size],
        .event_source = .{ .io = io },
    };
    app_ctx.last_frame = &last_frame;
    defer last_frame.deinit();

    var audio_stream: AudioStream = .{
        .allocator = allocator,
        .io = io,
        .writer = undefined,
        .event_source = .{ .io = io },
    };
    try audio_stream.writer.init(&audio_stream);

    app_ctx.audio_stream = &audio_stream;
    defer audio_stream.deinit();

    var encoder: miniaudio.Encoder = undefined;
    try encoder.init(.{
        .channels = MIC_CHANNELS,
        .sample_rate = MIC_SAMPLE_RATE,
        .encoding_format = MIC_ENCODING_FORMAT,
        .format = MIC_FORMAT,
        .destination = .{ .stream = &audio_stream.writer.interface },
    });
    defer encoder.deinit();

    var mic_device: miniaudio.Device = undefined;
    try mic_device.init(.{
        .id = mic_device_info.id,
        .context = &audio_ctx,
        .type = .{ .capture = &encoder },
    });
    defer mic_device.deinit();

    var start_event: Io.Event = .unset;
    var group: Io.Group = .init;
    defer group.cancel(io);

    try group.concurrent(io, runMic, .{
        &app_ctx,
        &start_event,
        &mic_device,
        &mic_device_info,
    });

    try group.concurrent(io, runCamera, .{
        &app_ctx,
        &start_event,
        &cam,
        frame_buffer[app_config.raw_frame_size..],
    });

    try group.concurrent(io, handleConnections, .{
        &app_ctx,
        &server,
        &connections,
    });

    start_event.set(io);
    group.await(io) catch return;
}

const AppConfig = struct {
    camera_dev: []const u8,
    mic_dev: []const u8,
    mic_ctrl_dev: []const u8,
    raw_frame_size: usize,
    width: u16 = 1280,
    height: u16 = 720,
    port: u16 = 3000,
    quality: u7 = 80,
    log_requests: bool = false,

    pub fn format(self: *const AppConfig, w: *Io.Writer) Io.Writer.Error!void {
        try w.print(".{{.port={}, .camera_dev={s}, .mic_dev={s}, .mic_ctrl_dev={s}, .raw_frame_size={}, .width={}, .height={}, .quality={}, .log_requests={}}}", .{
            self.port,
            self.camera_dev,
            self.mic_dev,
            self.mic_ctrl_dev,
            self.raw_frame_size,
            self.width,
            self.height,
            self.quality,
            self.log_requests,
        });
    }
};

const AppContext = struct {
    io: std.Io,
    allocator: std.mem.Allocator,
    config: AppConfig,
    last_frame: *SharedFrame,
    audio_stream: *AudioStream,
};

fn loadConfigFromEnv(env_map: *const std.process.Environ.Map) !AppConfig {
    const pixel_format: turbojpeg.PixelFormat = .RGB;

    var config: AppConfig = .{
        .camera_dev = undefined,
        .mic_dev = undefined,
        .mic_ctrl_dev = undefined,
        .raw_frame_size = undefined,
    };
    var camera_str: ?[]const u8 = null;
    var mic_str: ?[]const u8 = null;
    var mic_ctrl_str: ?[]const u8 = null;

    var it = env_map.iterator();
    while (it.next()) |entry| {
        if (std.mem.eql(u8, entry.key_ptr.*, "PORT")) {
            config.port = try std.fmt.parseUnsigned(u16, entry.value_ptr.*, 10);
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "WIDTH")) {
            config.width = try std.fmt.parseUnsigned(u16, entry.value_ptr.*, 10);
            continue;
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "HEIGHT")) {
            config.height = try std.fmt.parseUnsigned(u16, entry.value_ptr.*, 10);
            continue;
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "QUALITY")) {
            config.quality = try std.fmt.parseUnsigned(u7, entry.value_ptr.*, 10);
            continue;
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "CAMERA")) {
            camera_str = entry.value_ptr.*;
            continue;
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "MIC")) {
            mic_str = entry.value_ptr.*;
            continue;
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "MIC_CTRL")) {
            mic_ctrl_str = entry.value_ptr.*;
            continue;
        }

        // Akri
        if (std.mem.startsWith(u8, entry.key_ptr.*, "UDEV_DEVNODE_")) {
            std.log.debug("found akri env name={s} value={s}", .{ entry.key_ptr.*, entry.value_ptr.* });

            if (std.ascii.startsWithIgnoreCase(entry.value_ptr.*, "/dev/video")) {
                // Select the first /dev/video* device (e.g. video0 instead of video1)
                if (camera_str == null or std.ascii.lessThanIgnoreCase(entry.value_ptr.*, camera_str.?)) {
                    camera_str = entry.value_ptr.*;
                }
            } else if (std.ascii.startsWithIgnoreCase(entry.value_ptr.*, "/dev/snd/")) {
                const basename = std.Io.Dir.path.basename(entry.value_ptr.*);
                if (std.ascii.startsWithIgnoreCase(basename, "controlC")) {
                    mic_ctrl_str = entry.value_ptr.*;
                } else if (std.ascii.startsWithIgnoreCase(basename, "pcmC") and std.ascii.endsWithIgnoreCase(basename, "c")) {
                    mic_str = entry.value_ptr.*;
                }
            }

            continue;
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "LOG_REQUESTS") and entry.key_ptr.*.len != 0) {
            config.log_requests = true;
        }
    }

    if (camera_str == null) {
        std.log.err("config: neither CAMERA nor any UDEV_DEVNODE_* containing a /dev/video* path found", .{});
        return error.MissingCameraDevice;
    }

    if (mic_str == null) {
        std.log.err("config: neither MIC nor any UDEV_DEVNODE_* containing a /dev/snd/pcmC*c path found", .{});
        return error.MissingMicrophoneDevice;
    }

    if (mic_ctrl_str == null) {
        std.log.err("config: neither MIC_CTRL nor any UDEV_DEVNODE_* containing a /dev/snd/controlC* path found", .{});
        return error.MissingMicrophoneControlDevice;
    }

    config.camera_dev = camera_str.?;
    config.mic_dev = mic_str.?;
    config.mic_ctrl_dev = mic_ctrl_str.?;
    config.raw_frame_size = @as(usize, @intCast(config.width)) * config.height * pixel_format.size();
    return config;
}

fn findAlsaDeviceByPath(devices: []miniaudio.Context.DeviceInfo, ctrl_path: []const u8) ?miniaudio.Context.DeviceInfo {
    const basename = Io.Dir.path.basename(ctrl_path);
    assert(std.mem.startsWith(u8, basename, "controlC"));
    const ctrl_idx = basename["controlC".len..];

    for (devices) |device| {
        const id_base: [*c]const u8 = @ptrCast(&device.id.alsa);
        // alsa ids are strings of the form :<num>,<num>
        const id = std.mem.trimStart(u8, std.mem.span(id_base), ":");

        var split = std.mem.splitScalar(u8, id, ',');
        const idx = split.next().?;
        if (std.mem.eql(u8, ctrl_idx, idx)) return device;
    }

    return null;
}

const AudioStream = struct {
    allocator: Allocator,
    io: std.Io,
    writer: Writer,
    event_source: EventSource,
    mutex: Io.Mutex = .init,
    sinks: SinglyLinkedList = .{},

    const Sink = struct {
        allocator: Allocator,
        stream: *AudioStream,
        event_source: EventSource,
        writer: ?*Io.Writer = null,
        err: ?Error = null,
        event: Io.Event = .unset,
        node: SinglyLinkedList.Node = .{},

        const Error = Io.Writer.Error || Allocator.Error || error{Stopped};

        fn start(self: *Sink, w: *Io.Writer) !void {
            {
                // Writes the header bytes into the writer
                var encoder: miniaudio.Encoder = undefined;
                try encoder.init(.{
                    .channels = MIC_CHANNELS,
                    .sample_rate = MIC_SAMPLE_RATE,
                    .encoding_format = MIC_ENCODING_FORMAT,
                    .format = MIC_FORMAT,
                    .destination = .{ .stream = w },
                });
                defer encoder.deinit();
            }

            self.writer = w;
        }

        fn waitAndDeinit(self: *Sink) void {
            self.event.waitUncancelable(self.stream.io);
            self.event_source.deinit();
            self.allocator.destroy(self);
        }

        fn enqueue(self: *Sink) !void {
            if (self.writer == null) return error.CannotEnqueueStoppedSink;

            try self.stream.mutex.lock(self.stream.io);
            defer self.stream.mutex.unlock(self.stream.io);

            self.stream.sinks.prepend(&self.node);
            self.event.reset();
        }
    };

    const Writer = struct {
        stream: *AudioStream,
        interface: Io.Writer,
        worker_future: Io.Future(void),
        queue: Io.Queue(*PendingWrite),
        pending_writes: SinglyLinkedList = .{},

        const PendingWrite = struct {
            node: SinglyLinkedList.Node = .{},

            fn create(gpa: Allocator, data: []const []const u8, splat: usize) Allocator.Error!*PendingWrite {
                const count_splat = Io.Writer.countSplat(data, splat);
                var tail_alloc = try util.TailAllocation.create(PendingWrite, gpa, count_splat, .of(u8));
                var tail = tail_alloc.tail();

                var offset: usize = 0;
                for (data[0 .. data.len - 1]) |buf| {
                    @memcpy(tail[offset .. offset + buf.len], buf);
                    offset += buf.len;
                }
                for (0..splat) |_| {
                    const buf = data[data.len - 1];
                    @memcpy(tail[offset .. offset + buf.len], buf);
                    offset += buf.len;
                }
                assert(offset == tail.len);

                const self: *PendingWrite = @ptrCast(@alignCast(tail_alloc.ctxPointer()));
                self.* = .{};
                return self;
            }

            fn buffered(self: *PendingWrite) []const u8 {
                var tail_alloc = util.TailAllocation.get(self);
                return tail_alloc.tail();
            }

            fn deinit(self: *PendingWrite, gpa: Allocator) void {
                var tail_alloc = util.TailAllocation.get(self);
                tail_alloc.destroy(gpa);
            }
        };

        fn init(self: *Writer, stream: *AudioStream) Io.ConcurrentError!void {
            self.* = .{
                .stream = stream,
                .queue = .init(&.{}),
                .worker_future = try stream.io.concurrent(worker, .{self}),
                .interface = .{
                    .buffer = &.{},
                    .vtable = &.{ .drain = drain },
                },
            };
        }

        fn deinit(self: *Writer) void {
            self.queue.close(self.stream.io);
            self.worker_future.cancel(self.stream.io);
            self.* = undefined;
        }

        fn worker(self: *Writer) void {
            while (true) {
                var pw = self.queue.getOne(self.stream.io) catch |err| switch (err) {
                    error.Closed, error.Canceled => return,
                };
                defer pw.deinit(self.stream.allocator);

                const data = pw.buffered();

                // const prev_cancel_prot = aw.stream.io.swapCancelProtection(.blocked);
                // defer _ = aw.stream.io.swapCancelProtection(prev_cancel_prot);

                var group: Io.Group = .init;
                defer group.cancel(self.stream.io);

                {
                    self.stream.mutex.lockUncancelable(self.stream.io);
                    defer self.stream.mutex.unlock(self.stream.io);

                    while (self.stream.sinks.popFirst()) |node| {
                        self.stream.mutex.unlock(self.stream.io);
                        const sink: *Sink = @alignCast(@fieldParentPtr("node", node));
                        group.async(self.stream.io, forwardToSink, .{ self, sink, data });
                        self.stream.mutex.lockUncancelable(self.stream.io);
                    }
                }

                group.await(self.stream.io) catch return;
            }
        }

        fn drain(w: *Io.Writer, data: []const []const u8, splat: usize) Io.Writer.Error!usize {
            const aw: *Writer = @alignCast(@fieldParentPtr("interface", w));

            var pw = PendingWrite.create(aw.stream.allocator, data, splat) catch |err| switch (err) {
                error.OutOfMemory => return error.WriteFailed,
            };
            const count_splat = pw.buffered().len;

            const prev_cancel_prot = aw.stream.io.swapCancelProtection(.blocked);
            defer _ = aw.stream.io.swapCancelProtection(prev_cancel_prot);

            const count = aw.queue.putUncancelable(aw.stream.io, &.{pw}, 0) catch |err| switch (err) {
                error.Closed => {
                    pw.deinit(aw.stream.allocator);
                    return error.WriteFailed;
                },
            };
            if (count == 0) {
                pw.deinit(aw.stream.allocator);
                std.log.debug("audio_stream: dropped data.len={}", .{count_splat});
            }

            return count_splat;
        }

        fn forwardToSink(self: *Writer, sink: *Sink, data: []const u8) void {
            defer sink.event.set(self.stream.io);
            defer sink.event_source.notify();

            sink.writer.?.writeAll(data) catch |err| switch (err) {
                error.WriteFailed => {
                    sink.err = err;
                    return;
                },
            };
        }
    };

    fn deinit(self: *AudioStream) void {
        self.mutex.lockUncancelable(self.io);

        while (self.sinks.popFirst()) |node| {
            var sink: *Sink = @alignCast(@fieldParentPtr("node", node));
            sink.err = error.Stopped;
            sink.event_source.notify();
            sink.event.set(self.io);
        }

        self.writer.deinit();
        self.* = undefined;
    }
};

const SharedFrame = struct {
    allocator: Allocator,
    io: std.Io,
    buffer: []u8,
    app_config: AppConfig,
    event_source: EventSource,
    image: ?[]const u8 = null,
    mutex: Io.Mutex = .init,
    jpeg_buffer: ?turbojpeg.Buffer = null,

    fn deinit(self: *SharedFrame) void {
        self.mutex.lockUncancelable(self.io);

        if (self.jpeg_buffer) |buffer| {
            buffer.deinit();
        }

        self.event_source.deinit();
        self.* = undefined;
    }

    /// The raw MJPEG frames might be missing Huffman tables,
    /// and that causes many programs using older libjpeg versions to just blow
    /// up on them, so we recompress the frame to avoid that.
    fn recompressAndCopy(self: *SharedFrame, allocator: Allocator) !?[]u8 {
        try self.mutex.lock(self.io);
        defer self.mutex.unlock(self.io);

        if (self.jpeg_buffer) |buffer| {
            return try allocator.dupe(u8, buffer.bytes());
        }

        if (self.image) |image| {
            var decompressed = try turbojpeg.decompress(allocator, image, .RGB);
            defer allocator.free(decompressed.buffer);

            self.jpeg_buffer = try turbojpeg.compress(decompressed.buffer, .{
                .width = self.app_config.width,
                .height = self.app_config.height,
                .quality = self.app_config.quality,
                .pixel_format = .RGB,
                .output_pixel_format = .RGB,
            });
            return try allocator.dupe(u8, self.jpeg_buffer.?.bytes());
        }

        return null;
    }
};

fn runMic(
    app_ctx: *AppContext,
    start_event: *Io.Event,
    mic_device: *miniaudio.Device,
    mic_device_info: *const miniaudio.Context.DeviceInfo,
) Io.Cancelable!void {
    try start_event.wait(app_ctx.io);

    mic_device.start() catch |err| panicErr(err);
    defer mic_device.stop() catch |err| panicErr(err);

    std.log.info("audio streaming mic={s} path={s}", .{
        mic_device_info.name,
        app_ctx.config.mic_ctrl_dev,
    });

    try HaltFlag.event.wait(app_ctx.io);
}

fn runCamera(app_ctx: *AppContext, start_event: *Io.Event, cam: *v4l2, frame_buffer: []u8) Io.Cancelable!void {
    const io, var last_frame = .{ app_ctx.io, app_ctx.last_frame };
    try start_event.wait(io);

    cam.startStreaming() catch |err| panicErr(err);
    defer cam.stopStreaming() catch |err| panicErr(err);

    std.log.info("video streaming camera={s} n_buffers={} format={f} width={} height={}", .{
        cam.path,
        cam.buffers.len,
        v4l2.FourCC.fromStr("MJPG"),
        app_ctx.config.width,
        app_ctx.config.height,
    });

    while (true) {
        var jpeg_frame = jpeg_frame: {
            var frame = cam.nextFrame() catch |err| switch (err) {
                error.Canceled => return error.Canceled,
                else => panicErr(err),
            };
            defer frame.deinit();

            const frame_start = std.mem.indexOfPos(u8, frame.buffer, 0, &jpeg.HEADER) orelse continue;
            const frame_end = std.mem.indexOfPos(u8, frame.buffer, frame_start, &jpeg.TRAILER).? + jpeg.TRAILER.len;
            const len = frame_end - frame_start;
            const jpeg_frame = frame_buffer[0..len];
            @memcpy(jpeg_frame, frame.buffer[frame_start..][0..len]);
            break :jpeg_frame jpeg_frame;
        };

        var jpeg_buffer: ?turbojpeg.Buffer = null;
        defer if (jpeg_buffer) |buffer| buffer.deinit();

        {
            last_frame.mutex.lock(io) catch |err| return err;
            defer last_frame.mutex.unlock(io);

            const buffer = last_frame.buffer[0..jpeg_frame.len];
            @memcpy(buffer, jpeg_frame);
            last_frame.image = buffer;
            if (last_frame.jpeg_buffer) |j_buffer| {
                jpeg_buffer = j_buffer;
                last_frame.jpeg_buffer = null;
            }

            last_frame.event_source.notify();
        }
    }
}

fn handleConnections(app_ctx: *AppContext, server: *net.Server, connections: *Connections) Io.Cancelable!void {
    const io = app_ctx.io;

    var group: Io.Group = .init;
    defer group.cancel(io);

    var new_fut: ?Io.Future(net.Server.AcceptError!net.Stream) = null;
    defer if (new_fut != null) {
        var stream: ?net.Stream = new_fut.?.cancel(io) catch null;
        if (stream != null) stream.?.close(io);
    };

    var existing_fut: ?Io.Future(Io.Cancelable!*Connection) = null;
    defer if (existing_fut != null) {
        const connection: ?*Connection = existing_fut.?.cancel(io) catch null;
        if (connection) |conn| connections.destroy(conn);
    };

    while (true) {
        if (new_fut == null) {
            new_fut = io.concurrent(
                net.Server.accept,
                .{
                    server,
                    io,
                },
            ) catch |err| panicErr(err);
        }

        if (existing_fut == null) {
            existing_fut = io.concurrent(
                Connections.next,
                .{
                    connections,
                },
            ) catch |err| panicErr(err);
        }

        const res = try io.select(.{
            .new = &new_fut.?,
            .existing = &existing_fut.?,
        });

        var connection: *Connection = undefined;
        switch (res) {
            .existing => |existing_res| {
                connection = try existing_res;
                existing_fut = null;

                group.async(io, handleConnection, .{ app_ctx, connections, connection });
            },
            .new => |new_res| {
                const stream: net.Stream = new_res catch |err| switch (err) {
                    error.Canceled => return error.Canceled,
                    else => std.debug.panic("accept failed: {t}", .{err}),
                };
                new_fut = null;

                connection = connections.create(stream) catch |err| panicErr(err);
                connections.addPoll(connection) catch |err| {
                    connections.destroy(connection);
                    return err;
                };
            },
        }
    }
}

fn ignore(func: anytype, args: anytype) void {
    _ = @call(.auto, func, args);
}

fn handleConnection(app_ctx: *AppContext, connections: *Connections, connection: *Connection) Io.Cancelable!void {
    var destroy_connection = false;
    defer if (destroy_connection) connections.destroy(connection);

    handleConnectionFallible(
        app_ctx,
        connections,
        connection,
    ) catch |err| {
        destroy_connection = true;

        switch (err) {
            error.HttpConnectionClosing => {},
            error.Canceled => return error.Canceled,
            else => {
                if (connection.reader.err) |read_err| switch (read_err) {
                    error.Canceled => return error.Canceled,
                    else => {},
                };

                if (connection.writer.err) |write_err| switch (write_err) {
                    error.Canceled => return error.Canceled,
                    else => {},
                };

                const format = "{t} version={s} method={s} target={s} client={f} io_error={?}";
                const args = .{
                    err,
                    if (connection.head) |h| @tagName(h.version) else "?",
                    if (connection.head) |h| @tagName(h.method) else "?",
                    if (connection.head) |h| h.target else "?",
                    connection.reader.stream.socket.address,
                    if (err == error.WriteFailed) connection.writer.err else connection.reader.err,
                };

                std.log.err(format, args);
                return;
            },
        }
    };
}

fn handleConnectionFallible(app_ctx: *AppContext, connections: *Connections, connection: *Connection) !void {
    if (connection.request_context == null) {
        const request = try connection.server.receiveHead();
        try connection.setRequest(request);
    }

    try handleRequest(
        app_ctx,
        connections,
        connection,
    );
}

const StreamRequestContext = struct {
    allocator: std.mem.Allocator,
    state: State,

    const State = union(enum) {
        initial,
        streaming: Streaming,

        const Streaming = struct { body_writer: std.http.BodyWriter };
    };

    fn deinit(ptr: ?*anyopaque) void {
        const self: *StreamRequestContext = @ptrCast(@alignCast(ptr));
        self.allocator.destroy(self);
    }

    fn fromContext(allocator: Allocator, ctx: ?Connection.RequestContext) !*StreamRequestContext {
        if (ctx) |context| {
            return @ptrCast(@alignCast(context.ptr));
        }

        const context = try allocator.create(StreamRequestContext);
        context.* = .{ .allocator = allocator, .state = .initial };
        return context;
    }

    fn toContext(self: *StreamRequestContext) Connection.RequestContext {
        return .{
            .ptr = self,
            .vtable = &.{ .deinit = deinit },
        };
    }
};

const AudioStreamRequestContext = struct {
    allocator: std.mem.Allocator,
    state: State,

    const State = union(enum) {
        initial,
        streaming: Streaming,

        const Streaming = struct {
            sink: ?*AudioStream.Sink = null,
            body_writer: std.http.BodyWriter,
        };
    };

    fn deinit(ptr: ?*anyopaque) void {
        const self: *@This() = @ptrCast(@alignCast(ptr));
        switch (self.state) {
            .initial => {},
            .streaming => |state| {
                if (state.sink) |sink| {
                    sink.waitAndDeinit();
                }
            },
        }
        self.allocator.destroy(self);
    }

    fn fromContext(allocator: Allocator, ctx: ?Connection.RequestContext) !*@This() {
        if (ctx) |context| {
            return @ptrCast(@alignCast(context.ptr));
        }

        const context = try allocator.create(@This());
        context.* = .{ .allocator = allocator, .state = .initial };
        return context;
    }

    fn toContext(self: *@This()) Connection.RequestContext {
        return .{
            .ptr = self,
            .vtable = &.{ .deinit = deinit },
        };
    }
};

fn logRequest(connection: *Connection, status: http.Status) void {
    if (connection.request_context == null) {
        std.log.info("handled method={t} target={s} status={} client={f} ", .{
            connection.head.?.method,
            connection.head.?.target,
            @intFromEnum(status),
            connection.reader.stream.socket.address,
        });
    }
}
fn handleRequest(app_ctx: *AppContext, connections: *Connections, connection: *Connection) !void {
    defer if (app_ctx.config.log_requests and connection.request_context == null) {};

    const io, var last_frame = .{ app_ctx.io, app_ctx.last_frame };
    const allocator = connection.allocator;
    const method = connection.head.?.method;
    const path = connection.uri.?.path.percent_encoded;

    if (method == .GET and std.mem.eql(u8, path, "/last_frame")) {
        if (try last_frame.recompressAndCopy(allocator)) |image| {
            defer allocator.free(image);

            const headers = [_]http.Header{
                .{ .name = "content-type", .value = "image/jpeg" },
            };
            var body_writer = try connection.request.?.respondStreaming(&.{}, .{
                .content_length = image.len,
                .respond_options = .{
                    .keep_alive = connection.head.?.keep_alive,
                    .extra_headers = &headers,
                },
            });

            try body_writer.writer.writeAll(image);
            try body_writer.end();

            connection.resetContext();
            if (app_ctx.config.log_requests) logRequest(connection, .ok);
            try connections.addPoll(connection);
            return;
        }

        connection.resetContext();
        connection.request_context = .empty();
        const callback = try EventSource.Callback.init(
            allocator,
            Connections.addReady,
            .{ connections, connection },
        );
        last_frame.event_source.onChange(callback);
        return;
    } else if (method == .GET and std.mem.eql(u8, path, "/stream")) {
        var ctx = try StreamRequestContext.fromContext(
            connection.concurrent_fb.allocator(),
            connection.request_context,
        );
        connection.request_context = ctx.toContext();

        switch (ctx.state) {
            .initial => {
                const headers = [_]http.Header{
                    .{ .name = "content-type", .value = "multipart/x-mixed-replace; boundary=frame" },
                };
                var body_writer = try connection.request.?.respondStreaming(&.{}, .{
                    .respond_options = .{
                        .keep_alive = connection.head.?.keep_alive,
                        .extra_headers = &headers,
                    },
                });
                if (body_writer.isEliding()) {
                    try body_writer.end();

                    connection.resetContext();
                    if (app_ctx.config.log_requests) logRequest(connection, .ok);
                    try connections.addPoll(connection);
                    return;
                }

                try connection.server.out.flush();
                ctx.state = .{ .streaming = .{ .body_writer = body_writer } };
                return try handleRequest(app_ctx, connections, connection);
            },
            .streaming => {
                if (try last_frame.recompressAndCopy(allocator)) |image| {
                    defer allocator.free(image);

                    var fmt_buf: [128]u8 = undefined;
                    const boundary = try std.fmt.bufPrint(
                        &fmt_buf,
                        "content-type: image/jpeg\r\ncontent-length: {}\r\n\r\n",
                        .{image.len},
                    );

                    var state = &ctx.state.streaming;
                    const result = write: {
                        state.body_writer.writer.writeAll(boundary) catch |err| break :write err;
                        state.body_writer.writer.writeAll(image) catch |err| break :write err;
                        state.body_writer.writer.writeAll("\r\n--frame\r\n") catch |err| break :write err;
                        state.body_writer.flush() catch |err| break :write err;
                    };
                    result catch {
                        connection.resetContext();
                        if (app_ctx.config.log_requests) logRequest(connection, .ok);
                        return error.HttpConnectionClosing;
                    };
                }

                const callback = try EventSource.Callback.init(
                    allocator,
                    Connections.addReady,
                    .{ connections, connection },
                );
                last_frame.event_source.onChange(callback);
                return;
            },
        }
    } else if (method == .GET and std.mem.eql(u8, path, "/stream/audio")) {
        var ctx = try AudioStreamRequestContext.fromContext(
            connection.concurrent_fb.allocator(),
            connection.request_context,
        );
        connection.request_context = ctx.toContext();

        switch (ctx.state) {
            .initial => {
                const headers = [_]http.Header{
                    .{ .name = "content-type", .value = "audio/wav" },
                };

                ctx.state = .{
                    .streaming = .{
                        .body_writer = try connection.request.?.respondStreaming(&.{}, .{
                            .respond_options = .{
                                .keep_alive = connection.head.?.keep_alive,
                                .extra_headers = &headers,
                            },
                        }),
                    },
                };
                var state = &ctx.state;

                if (state.streaming.body_writer.isEliding()) {
                    try state.streaming.body_writer.end();

                    connection.resetContext();
                    if (app_ctx.config.log_requests) logRequest(connection, .ok);
                    try connections.addPoll(connection);
                    return;
                }

                var sink = try ctx.allocator.create(AudioStream.Sink);
                sink.* = .{
                    .allocator = ctx.allocator,
                    .stream = app_ctx.audio_stream,
                    .event_source = .{ .io = io },
                };
                state.streaming.sink = sink;
                errdefer sink.event.set(io); // Ensure we can deinit

                const callback = try EventSource.Callback.init(
                    allocator,
                    Connections.addReady,
                    .{ connections, connection },
                );
                sink.event_source.onChange(callback);

                try sink.start(&state.streaming.body_writer.writer);
                try state.streaming.body_writer.flush();
                try sink.enqueue();

                return;
            },
            .streaming => |*state| {
                if (state.sink.?.err) |err| {
                    connection.resetContext();
                    if (app_ctx.config.log_requests) logRequest(connection, .ok);

                    return switch (err) {
                        error.WriteFailed => error.HttpConnectionClosing,
                        else => err,
                    };
                }

                const callback = try EventSource.Callback.init(
                    allocator,
                    Connections.addReady,
                    .{ connections, connection },
                );
                state.sink.?.event_source.onChange(callback);

                try state.body_writer.flush();
                try state.sink.?.enqueue();

                return;
            },
        }
    }

    try connection.request.?.respond(&.{}, .{
        .status = .not_found,
        .keep_alive = connection.head.?.keep_alive,
    });
    connection.resetContext();
    if (app_ctx.config.log_requests) logRequest(connection, .not_found);
    try connections.addPoll(connection);
}
