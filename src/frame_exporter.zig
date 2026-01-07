const std = @import("std");
const Allocator = std.mem.Allocator;
const Alignment = std.mem.Alignment;
const Io = std.Io;
const Threaded = Io.Threaded;
const SinglyLinkedList = std.SinglyLinkedList;
const DoublyLinkedList = std.DoublyLinkedList;
const net = std.Io.net;
const http = std.http;

const lib = @import("./lib.zig");
const v4l2 = lib.v4l2;
const jpeg = lib.jpeg;
const turbojpeg = lib.turbojpeg;

const util = @import("util.zig");
const HaltFlag = util.HaltFlag;
const AtomicSinglyLinkedList = util.AtomicSinglyLinkedList;
const panicErr = util.panicErr;

const Logging = @import("Logging.zig");

test {
    std.testing.refAllDecls(@This());
}

var threaded: Threaded = .init_single_threaded;
pub const std_options: std.Options = .{
    .logFn = Logging.logFn,
    .logTerminalMode = Logging.logTerminalMode,
};
pub const std_options_debug_threaded_io = &threaded;
pub const std_options_debug_io = threaded.io();

pub fn main() !void {
    var gpa: std.heap.GeneralPurposeAllocator(.{}) = .init;
    gpa.backing_allocator = std.heap.c_allocator;
    defer std.debug.assert(gpa.deinit() == .ok);
    const allocator = gpa.allocator();

    threaded = .init(allocator, .{});
    threaded.setAsyncLimit(.limited(threaded.async_limit.toInt().? + 5));
    defer threaded = .init_single_threaded;
    defer threaded.deinit();
    const io = threaded.io();

    try Logging.init(allocator, io, .{ .existing_file = Io.File.stderr() });
    defer Logging.deinit();

    HaltFlag.init(io);
    defer HaltFlag.deinit();

    var future = try io.concurrent(juicyMain, .{ allocator, io });
    HaltFlag.event.waitUncancelable(io);
    try future.cancel(io);
}

fn juicyMain(allocator: Allocator, io: Io) !void {
    defer HaltFlag.event.set(io);

    var env_map = try std.process.getEnvMap(allocator);
    defer env_map.deinit();

    const app_config = try loadConfigFromEnv(env_map);

    const address = try net.IpAddress.parse("::", app_config.port);
    var server = try address.listen(io, .{ .reuse_address = true });
    defer server.deinit(io);
    std.log.info("listening addr={f}", .{address});

    var cam = try v4l2.open(allocator, io, app_config.camera);
    defer cam.deinit();

    const cam_fmt = cam.setFormat(.{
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

    // const controls = try cam.getControls(allocator);
    // defer allocator.free(controls);

    const buf_count = try cam.requestAndQueueBuffers();
    defer cam.releaseBuffers();

    var frame_buffer = try allocator.alloc(u8, app_config.raw_frame_size * 2);
    defer allocator.free(frame_buffer);

    var app_ctx: AppContext = .{
        .allocator = allocator,
        .io = io,
        .config = app_config,
        .last_frame = undefined,
    };

    var connections: Connections = try .init(allocator, io);
    defer connections.deinit();

    var last_frame: SharedFrame = .{
        .allocator = allocator,
        .io = io,
        .app_config = app_config,
        .buffer = frame_buffer[0..app_config.raw_frame_size],
    };
    app_ctx.last_frame = &last_frame;
    defer last_frame.deinit();

    var group: Io.Group = .init;
    defer group.cancel(io);

    try group.concurrent(io, runCamera, .{
        &app_ctx,
        &cam,
        frame_buffer[app_config.raw_frame_size..],
    });

    try group.concurrent(io, handleConnections, .{
        &app_ctx,
        &server,
        &connections,
    });

    try cam.startStreaming();
    std.log.info("streaming camera={s} n_buffers={} format={f} width={} height={}", .{
        app_config.camera,
        buf_count,
        cam_fmt.pixel_format,
        app_config.width,
        app_config.height,
    });

    group.await(io) catch return;
}

const AppConfig = struct {
    camera: []const u8,
    raw_frame_size: usize,
    width: u16 = 1280,
    height: u16 = 720,
    port: u16 = 3000,
    log_requests: bool = false,
};

const AppContext = struct {
    io: std.Io,
    allocator: std.mem.Allocator,
    config: AppConfig,
    last_frame: *SharedFrame,
    // connections: *Connections,
};

fn loadConfigFromEnv(env_map: std.process.EnvMap) !AppConfig {
    const pixel_format: turbojpeg.PixelFormat = .RGB;

    var config: AppConfig = .{
        .camera = undefined,
        .raw_frame_size = undefined,
    };
    var camera_str: ?[]const u8 = null;

    var it = env_map.iterator();
    while (it.next()) |entry| {
        if (std.mem.eql(u8, entry.key_ptr.*, "PORT")) {
            config.port = try std.fmt.parseInt(u16, entry.value_ptr.*, 10);
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "WIDTH")) {
            config.width = try std.fmt.parseInt(u16, entry.value_ptr.*, 10);
            continue;
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "HEIGHT")) {
            config.height = try std.fmt.parseInt(u16, entry.value_ptr.*, 10);
            continue;
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "CAMERA")) {
            camera_str = entry.value_ptr.*;
            config.camera = entry.value_ptr.*;
            continue;
        }

        // Akri
        if (camera_str == null and std.mem.startsWith(u8, entry.key_ptr.*, "UDEV_DEVNODE_")) {
            camera_str = entry.value_ptr.*;
            config.camera = entry.value_ptr.*;
            continue;
        }

        if (std.mem.eql(u8, entry.key_ptr.*, "LOG_REQUESTS")) {
            config.log_requests = true;
        }
    }

    if (camera_str == null) {
        std.log.err("config: neither CAMERA nor UDEV_DEVNODE_* found", .{});
        return error.MissingCameraPath;
    }

    config.raw_frame_size = @as(usize, @intCast(config.width)) * config.height * pixel_format.size();
    return config;
}

const SharedFrame = struct {
    allocator: Allocator,
    io: std.Io,
    buffer: []u8,
    app_config: AppConfig,
    image: ?[]const u8 = null,
    mutex: Io.Mutex = .init,
    pending_callbacks: SinglyLinkedList = .{},
    jpeg_buffer: ?turbojpeg.Buffer = null,

    fn deinit(self: *SharedFrame) void {
        if (self.jpeg_buffer) |buffer| {
            buffer.deinit();
        }

        self.notify();
        self.* = undefined;
    }

    fn onChange(self: *SharedFrame, callback: *util.Callback) void {
        AtomicSinglyLinkedList.prepend(&self.pending_callbacks, &callback.node);
    }

    fn notify(self: *SharedFrame) void {
        var deinit_list: std.SinglyLinkedList = .{};
        defer while (deinit_list.popFirst()) |node| {
            const callback: *util.Callback = @fieldParentPtr("node", node);
            callback.deinit();
        };

        {
            const prev_cancel_prot = self.io.swapCancelProtection(.blocked);
            defer _ = self.io.swapCancelProtection(prev_cancel_prot);

            var group: Io.Group = .init;

            while (AtomicSinglyLinkedList.popFirst(&self.pending_callbacks)) |node| {
                deinit_list.prepend(node);

                const callback: *util.Callback = @fieldParentPtr("node", node);
                group.async(self.io, util.Callback.call, .{callback});
            }

            group.await(self.io) catch unreachable;
        }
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
                .quality = 90,
                .pixel_format = .RGB,
                .output_pixel_format = .RGB,
            });
            return try allocator.dupe(u8, self.jpeg_buffer.?.bytes());
        }

        return null;
    }
};

const ConnQueue = Io.Queue(net.Stream);

fn runCamera(app_ctx: *AppContext, cam: *v4l2, frame_buffer: []u8) void {
    defer std.log.debug("runCamera finished", .{});
    defer cam.stopStreaming() catch |err| panicErr(err);

    const io, var last_frame = .{ app_ctx.io, app_ctx.last_frame };

    while (true) {
        var jpeg_frame = jpeg_frame: {
            var frame = cam.nextFrame() catch |err| switch (err) {
                error.Canceled => break,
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
            last_frame.mutex.lock(io) catch break;
            defer last_frame.mutex.unlock(io);

            const buffer = last_frame.buffer[0..jpeg_frame.len];
            @memcpy(buffer, jpeg_frame);
            last_frame.image = buffer;
            if (last_frame.jpeg_buffer) |j_buffer| {
                jpeg_buffer = j_buffer;
                last_frame.jpeg_buffer = null;
            }
        }
        last_frame.notify();
        std.log.debug("last_frame.notify frame.len={}", .{jpeg_frame.len});

        // var fba = std.heap.FixedBufferAllocator.init(frame_buffer);
        // const raw_frame = turbojpeg.decompress(
        //     fba.allocator(),
        //     jpeg_frame,
        //     .RGB,
        // ) catch |err| panicErr(err);

        // {
        //     last_frame.mutex.lock(io) catch break;
        //     defer last_frame.mutex.unlock(io);

        //     @memcpy(last_frame.buffer, raw_frame.buffer);
        //     last_frame.image = last_frame.buffer;
        //     if (last_frame.jpeg_buffer) |buffer| {
        //         jpeg_buffer = buffer;
        //         last_frame.jpeg_buffer = null;
        //     }
        // }
    }
}

const RequestContext = struct {
    ptr: ?*anyopaque,
    vtable: *const VTable,

    const VTable = struct {
        deinit: ?*const fn (ctx: ?*anyopaque) void,
    };

    fn deinit(self: RequestContext) void {
        if (self.vtable.deinit) |v_deinit| {
            v_deinit(self.ptr);
        }
    }

    fn empty() RequestContext {
        return .{
            .ptr = null,
            .vtable = &.{ .deinit = null },
        };
    }
};

const Connection = struct {
    io: Io,
    allocator: Allocator,
    reader: net.Stream.Reader,
    writer: net.Stream.Writer,
    server: http.Server,
    fba: std.heap.FixedBufferAllocator,
    concurrent_allocator: util.ConcurrentAllocator,
    request: ?http.Server.Request = null,
    head: ?http.Server.Request.Head = null,
    uri: ?std.Uri = null,
    request_context: ?RequestContext = null,
    single_node: SinglyLinkedList.Node = .{},
    buffer: [extra_alloc_size]u8 = undefined,

    // const alignment: Alignment = .of(Connection);
    const read_buffer_size = 8 * 1024;
    const write_buffer_size = 1024;
    const static_memory_size = 256;
    // const base_offset = @sizeOf(Connection);
    const base_offset = 0;
    const write_buffer_offset = base_offset + read_buffer_size;
    const static_memory_offset = base_offset + read_buffer_size + write_buffer_size;
    const extra_alloc_size = read_buffer_size + write_buffer_size + static_memory_size;
    // const alloc_size = alignment.forward(@sizeOf(Connection) + extra_alloc_size);

    fn init(self: *Connection, allocator: Allocator, io: Io, stream: net.Stream) !void {
        // const timeout_val: std.posix.timeval = .{ .sec = 5, .usec = 0 };
        // try std.posix.setsockopt(
        //     stream.socket.handle,
        //     std.posix.SOL.SOCKET,
        //     std.posix.SO.RCVTIMEO,
        //     @ptrCast(@alignCast(&timeout_val)),
        // );

        // try std.posix.setsockopt(
        //     stream.socket.handle,
        //     std.posix.SOL.SOCKET,
        //     std.posix.SO.SNDTIMEO,
        //     @ptrCast(@alignCast(&timeout_val)),
        // );

        // const buffer = try allocator.alignedAlloc(u8, alignment, alloc_size);
        // errdefer allocator.free(buffer);

        self.* = .{
            .io = io,
            .allocator = allocator,
            .reader = undefined,
            .writer = undefined,
            .server = undefined,
            .fba = undefined,
            .concurrent_allocator = undefined,
        };

        self.reader = stream.reader(io, self.buffer[base_offset..write_buffer_offset]);
        self.writer = stream.writer(io, self.buffer[write_buffer_offset..static_memory_offset]);
        self.server = .init(&self.reader.interface, &self.writer.interface);
        self.fba = std.heap.FixedBufferAllocator.init(self.buffer[static_memory_offset..]);
        self.concurrent_allocator = .{ .io = io, .child_allocator = self.fba.allocator() };

        std.log.debug("connect client={f} ptr={*}", .{ stream.socket.address, self });
    }

    fn deinit(self: *Connection) void {
        const address = self.reader.stream.socket.address;
        defer std.log.debug("disconnect client={f} ptr={*}", .{ address, self });

        self.resetRequest();
        self.reader.stream.shutdown(self.io, .both) catch |err| switch (err) {
            error.SocketUnconnected, error.ConnectionAborted, error.ConnectionResetByPeer => {},
            error.Canceled => {
                self.io.recancel();
            },
            else => std.log.warn("shutdown failed: {t} client={f}", .{ err, address }),
        };
        self.reader.stream.close(self.io);

        self.* = undefined;
    }

    fn resetRequest(self: *Connection) void {
        self.resetContext();

        if (self.head) |head| {
            self.allocator.free(head.target);
        }

        self.head = null;
        self.uri = null;
        self.request = null;
    }

    fn resetContext(self: *Connection) void {
        if (self.request_context) |ctx| {
            ctx.deinit();
            self.request_context = null;
        }
    }

    fn setRequest(self: *Connection, request: http.Server.Request) !void {
        const target = try self.allocator.dupe(u8, request.head.target);
        errdefer self.allocator.free(target);
        const uri: std.Uri = try .parseAfterScheme("", target);

        self.resetRequest();

        self.uri = uri;
        self.head = request.head;
        self.head.?.target = target;
        self.request = request;
    }
};

const Connections = struct {
    io: Io,
    allocator: Allocator,
    epollfd: std.posix.fd_t,

    mutex: Io.Mutex = .init,
    ready_list: SinglyLinkedList = .{},
    ready_event: Io.Event = .unset,
    poll_list: SinglyLinkedList = .{},
    poll_event: Io.Event = .unset,
    poll_started: bool = false,
    poll_fut: ?Io.Future(void) = null,

    const Self = @This();

    fn init(allocator: Allocator, io: Io) !Self {
        var self: Self = .{
            .allocator = allocator,
            .io = io,
            .epollfd = undefined,
        };

        self.epollfd = try std.posix.epoll_create1(0);
        errdefer std.posix.close(self.epollfd);

        // self.cancelfds = try std.posix.pipe2(.{});
        // errdefer for (self.cancelfds) |fd| std.posix.close(fd);

        // var ev: std.posix.system.epoll_event = .{
        //     .events = 0,
        //     .data = .{ .ptr = @intFromPtr(sentinel_connection) },
        // };
        // std.posix.epoll_ctl(self.epollfd, std.posix.system.EPOLL.CTL_ADD, self.cancelfds[0], &ev) catch |err| panicErr(err);

        return self;
    }

    fn deinit(self: *Self) void {
        if (@atomicLoad(bool, &self.poll_started, .seq_cst)) {
            self.mutex.lockUncancelable(self.io);
            defer self.mutex.unlock(self.io);

            self.poll_fut.?.cancel(self.io);
        }
        std.posix.close(self.epollfd);

        while (self.poll_list.popFirst()) |node| {
            var connection: *Connection = @fieldParentPtr("single_node", node);
            connection.deinit();
            self.destroy(connection);
        }

        while (self.ready_list.popFirst()) |node| {
            var connection: *Connection = @fieldParentPtr("single_node", node);
            connection.deinit();
            self.destroy(connection);
        }

        self.* = undefined;
    }

    fn pollConnections(self: *Self) void {
        var events: [1024]std.posix.system.epoll_event = undefined;
        defer std.log.debug("connections: poll stopped", .{});

        while (true) {
            // Entering pwait with no enabled fds doesnt intr on the
            // signal(s) for some reason?
            if (AtomicSinglyLinkedList.head(&self.poll_list) == null) {
                self.poll_event.wait(self.io) catch break;
                self.poll_event.reset();
                continue;
            }

            const res = std.posix.system.epoll_pwait(
                self.epollfd,
                &events,
                events.len,
                -1,
                &HaltFlag.cancel_sigmask,
            );
            std.debug.assert(res != 0);

            if (res < 0) {
                const e: std.posix.E = @enumFromInt(res * -1);
                switch (e) {
                    .INTR => break,
                    else => |err| {
                        std.debug.panic("epoll_pwait: {t}", .{err});
                    },
                    // .BADF => unreachable,
                    // .FAULT => unreachable,
                    // .INVAL => unreachable,
                    // else => unreachable,
                }
            }
            const ready: usize = @intCast(res);

            for (0..ready) |idx| {
                var event = events[idx];
                var connection: *Connection = @ptrFromInt(event.data.ptr);
                std.posix.epoll_ctl(
                    self.epollfd,
                    lib.EPOLL.CTL_DEL,
                    connection.reader.stream.socket.handle,
                    null,
                ) catch |err| panicErr(err);
                AtomicSinglyLinkedList.remove(&self.poll_list, &connection.single_node);
                AtomicSinglyLinkedList.prepend(&self.ready_list, &connection.single_node);
            }
            self.ready_event.set(self.io);
        }
    }

    fn create(self: *Self) Allocator.Error!*Connection {
        return self.allocator.create(Connection);
    }

    fn destroy(self: *Self, ptr: *Connection) void {
        self.allocator.destroy(ptr);
    }

    fn next(self: *Self) Io.Cancelable!*Connection {
        var node: ?*SinglyLinkedList.Node = AtomicSinglyLinkedList.popFirst(&self.ready_list);
        while (node == null) {
            try self.ready_event.wait(self.io);
            self.ready_event.reset();
            node = AtomicSinglyLinkedList.popFirst(&self.ready_list);
        }

        return @fieldParentPtr("single_node", node.?);
    }

    fn addPoll(self: *Self, connection: *Connection) Io.Cancelable!void {
        if (@atomicLoad(bool, &self.poll_started, .acquire) == false) {
            try self.mutex.lock(self.io);
            defer self.mutex.unlock(self.io);

            if (!self.poll_started) {
                self.poll_fut = self.io.concurrent(pollConnections, .{self}) catch |err| panicErr(err);
                @atomicStore(bool, &self.poll_started, true, .release);
            }
        }

        AtomicSinglyLinkedList.prepend(&self.poll_list, &connection.single_node);
        var ev: std.posix.system.epoll_event = .{
            .events = lib.EPOLL.IN,
            .data = .{ .ptr = @intFromPtr(connection) },
        };
        std.posix.epoll_ctl(self.epollfd, lib.EPOLL.CTL_ADD, connection.reader.stream.socket.handle, &ev) catch |err| panicErr(err);
        self.poll_event.set(self.io);
    }

    fn addReady(self: *Self, connection: *Connection) void {
        AtomicSinglyLinkedList.prepend(&self.ready_list, &connection.single_node);
        self.ready_event.set(self.io);
    }
};

fn handleConnections(app_ctx: *AppContext, server: *net.Server, connections: *Connections) void {
    const io, const allocator = .{ app_ctx.io, app_ctx.allocator };

    defer std.log.debug("handleConnections finished", .{});

    var futures: util.Futures(void) = .{ .allocator = allocator, .io = io };
    defer futures.cancel();

    var new_fut: ?Io.Future(net.Server.AcceptError!net.Stream) = null;
    defer if (new_fut != null) {
        var stream: ?net.Stream = new_fut.?.cancel(io) catch null;
        if (stream != null) stream.?.close(io);
    };

    var existing_fut: ?Io.Future(Io.Cancelable!*Connection) = null;
    defer if (existing_fut != null) {
        const connection: ?*Connection = existing_fut.?.cancel(io) catch null;
        if (connection) |conn| {
            conn.deinit();
            connections.destroy(conn);
        }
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

        const res = io.select(.{
            .new = &new_fut.?,
            .existing = &existing_fut.?,
        }) catch break;

        var connection: *Connection = undefined;
        switch (res) {
            .existing => |existing_res| {
                connection = existing_res catch break;
                existing_fut = null;

                futures.add(io.async(
                    handleConnection,
                    .{ app_ctx, connections, connection },
                )) catch |err| panicErr(err);
            },
            .new => |new_res| {
                const stream: net.Stream = new_res catch |err| {
                    if (err != error.Canceled) {
                        std.debug.panic("accept failed: {t}", .{err});
                    }

                    break;
                };
                new_fut = null;

                connection = connections.create() catch |err| panicErr(err);
                connection.init(allocator, io, stream) catch |err| panicErr(err);
                // connection = Connection.init(allocator, io, stream) catch |err| panicErr(err);
                connections.addPoll(connection) catch {
                    connection.deinit();
                    connections.destroy(connection);
                    break;
                };
            },
        }
    }
}

fn ignore(func: anytype, args: anytype) void {
    _ = @call(.auto, func, args);
}

fn handleConnection(app_ctx: *AppContext, connections: *Connections, connection: *Connection) void {
    // _ = conn_queue;
    // _ = return_queue;
    // _ = group;

    var destroy_connection = false;
    var connection_closed = false;
    var recancel = false;
    // defer if (recancel) app_ctx.io.recancel();
    defer if (destroy_connection) {
        connection.deinit();
        connections.destroy(connection);
    };

    handleConnectionFallible(
        app_ctx,
        connections,
        connection,
    ) catch |err| {
        destroy_connection = true;

        switch (err) {
            error.HttpConnectionClosing => {
                connection_closed = true;
            },
            error.Canceled => {},
            else => {
                if (connection.writer.err) |write_err| if (write_err == error.Canceled) {
                    recancel = true;
                };
                if (connection.reader.err) |read_err| if (read_err == error.Canceled) {
                    recancel = true;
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
    state: union(enum) {
        initial,
        streaming: struct { body_writer: std.http.BodyWriter },
    },

    fn deinit(ptr: ?*anyopaque) void {
        const self: *StreamRequestContext = @ptrCast(@alignCast(ptr));
        self.allocator.destroy(self);
    }

    fn fromContext(allocator: Allocator, ctx: ?RequestContext) !*StreamRequestContext {
        if (ctx) |context| {
            return @ptrCast(@alignCast(context.ptr));
        }

        const context = try allocator.create(StreamRequestContext);
        context.* = .{ .allocator = allocator, .state = .initial };
        return context;
    }

    fn toContext(self: *StreamRequestContext) RequestContext {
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
    _ = io;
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
        const callback = try util.Callback.init(
            connection.concurrent_allocator.allocator(),
            Connections.addReady,
            .{ connections, connection },
        );
        last_frame.onChange(callback);
        return;
    } else if (method == .GET and std.mem.eql(u8, path, "/stream")) {
        var ctx: *StreamRequestContext = try StreamRequestContext.fromContext(
            connection.concurrent_allocator.allocator(),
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
                        return error.Canceled;
                    };

                    std.log.debug("sent frame frame.len={} client={f}", .{ image.len, connection.reader.stream.socket.address });
                }

                const args = .{ connections, connection };
                const callback = try util.Callback.init(
                    connection.concurrent_allocator.allocator(),
                    Connections.addReady,
                    args,
                );
                last_frame.onChange(callback);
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
