/// Threadsafe
const std = @import("std");
const Allocator = std.mem.Allocator;
const Io = std.Io;
const SinglyLinkedList = std.SinglyLinkedList;
const net = Io.net;
const http = std.http;
const linux = std.os.linux;

const lib = @import("./lib.zig");
const v4l2 = lib.v4l2;
const jpeg = lib.jpeg;
const turbojpeg = lib.turbojpeg;

const util = @import("util.zig");
const HaltFlag = util.HaltFlag;
const panicErr = util.panicErr;

const log_scope = .connections;
const log = std.log.scoped(log_scope);

io: Io,
allocator: Allocator,
epollfd: std.posix.fd_t,

mutex: Io.Mutex = .init,
cond: Io.Condition = .init,
ready_list: SinglyLinkedList = .{},
ready_event: Io.Event = .unset,
poll_list: SinglyLinkedList = .{},
poll_event: Io.Event = .unset,
poll_started: bool = false,
poll_fut: ?Io.Future(void) = null,

/// NOT threadsafe. Must only be accessed from one thread at a time
pub const Connection = struct {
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

    pub const RequestContext = struct {
        ptr: ?*anyopaque,
        vtable: *const VTable,

        const VTable = struct {
            deinit: ?*const fn (ctx: ?*anyopaque) void,
        };

        pub fn deinit(self: RequestContext) void {
            if (self.vtable.deinit) |v_deinit| {
                v_deinit(self.ptr);
            }
        }

        pub fn empty() RequestContext {
            return .{
                .ptr = null,
                .vtable = &.{ .deinit = null },
            };
        }
    };

    const read_buffer_size = 8 * 1024;
    const write_buffer_size = 1024;
    const static_memory_size = 256;
    const base_offset = 0;
    const write_buffer_offset = base_offset + read_buffer_size;
    const static_memory_offset = base_offset + read_buffer_size + write_buffer_size;
    const extra_alloc_size = read_buffer_size + write_buffer_size + static_memory_size;

    pub fn init(self: *Connection, allocator: Allocator, io: Io, stream: net.Stream) !void {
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

        log.debug("connect client={f}", .{stream.socket.address});
    }

    pub fn deinit(self: *Connection) void {
        const address = self.reader.stream.socket.address;
        defer log.debug("disconnect client={f}", .{address});

        self.resetRequest();
        self.reader.stream.shutdown(self.io, .both) catch |err| switch (err) {
            error.SocketUnconnected, error.ConnectionAborted, error.ConnectionResetByPeer => {},
            error.Canceled => {
                self.io.recancel();
            },
            else => log.warn("shutdown failed: {t} client={f}", .{ err, address }),
        };
        self.reader.stream.close(self.io);

        self.* = undefined;
    }

    pub fn resetRequest(self: *Connection) void {
        self.resetContext();

        if (self.head) |head| {
            self.allocator.free(head.target);
        }

        self.head = null;
        self.uri = null;
        self.request = null;
    }

    pub fn resetContext(self: *Connection) void {
        if (self.request_context) |ctx| {
            ctx.deinit();
            self.request_context = null;
        }
    }

    pub fn setRequest(self: *Connection, request: http.Server.Request) !void {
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

const Self = @This();

pub fn init(allocator: Allocator, io: Io) !Self {
    var self: Self = .{
        .allocator = allocator,
        .io = io,
        .epollfd = undefined,
    };

    const fd = std.c.epoll_create1(0);
    switch (std.c.errno(fd)) {
        .SUCCESS => {},
        else => |e| util.unexpectedErrno(.err, log_scope, e) catch unreachable,
    }
    self.epollfd = fd;

    return self;
}

pub fn deinit(self: *Self) void {
    if (@atomicLoad(bool, &self.poll_started, .seq_cst)) {
        self.poll_fut.?.cancel(self.io);
    }

    switch (std.c.errno(std.c.close(self.epollfd))) {
        .SUCCESS => {},
        else => |e| util.unexpectedErrno(.err, log_scope, e) catch unreachable,
    }

    while (self.poll_list.popFirst()) |node| {
        const connection: *Connection = @fieldParentPtr("single_node", node);
        self.destroy(connection);
    }

    while (self.ready_list.popFirst()) |node| {
        const connection: *Connection = @fieldParentPtr("single_node", node);
        self.destroy(connection);
    }

    self.* = undefined;
}

pub fn pollConnections(self: *Self) void {
    var events: [1024]std.posix.system.epoll_event = undefined;
    defer log.debug("poll stopped", .{});

    while (true) {
        // Entering pwait with no enabled fds doesnt intr on the
        // signal(s) for some reason?
        {
            self.mutex.lock(self.io) catch break;
            defer self.mutex.unlock(self.io);

            if (self.poll_list.first == null) {
                self.cond.wait(self.io, &self.mutex) catch break;
                continue;
            }
        }

        const res = std.c.epoll_pwait(
            self.epollfd,
            &events,
            events.len,
            -1,
            &HaltFlag.cancel_sigmask,
        );
        switch (std.c.errno(res)) {
            .SUCCESS => {},
            .INTR => break,
            else => |e| util.unexpectedErrno(.err, log_scope, e) catch unreachable,
        }
        const ready: usize = @intCast(res);

        {
            self.mutex.lock(self.io) catch break;
            defer self.mutex.unlock(self.io);

            for (0..ready) |idx| {
                var event = events[idx];
                var connection: *Connection = @ptrFromInt(event.data.ptr);

                switch (std.c.errno(std.c.epoll_ctl(
                    self.epollfd,
                    linux.EPOLL.CTL_DEL,
                    connection.reader.stream.socket.handle,
                    null,
                ))) {
                    .SUCCESS => {},
                    else => |e| util.unexpectedErrno(.err, log_scope, e) catch unreachable,
                }

                self.poll_list.remove(&connection.single_node);
                self.ready_list.prepend(&connection.single_node);
            }
        }
        if (ready > 0) self.cond.broadcast(self.io);
    }
}

pub fn create(self: *Self, stream: net.Stream) Allocator.Error!*Connection {
    const connection = try self.allocator.create(Connection);
    try Connection.init(connection, self.allocator, self.io, stream);
    return connection;
}

pub fn destroy(self: *Self, ptr: *Connection) void {
    ptr.deinit();
    self.allocator.destroy(ptr);
}

pub fn next(self: *Self) Io.Cancelable!*Connection {
    try self.mutex.lock(self.io);
    defer self.mutex.unlock(self.io);

    while (self.ready_list.first == null) {
        try self.cond.wait(self.io, &self.mutex);
    }

    const node = self.ready_list.popFirst();
    return @fieldParentPtr("single_node", node.?);
}

pub fn addPoll(self: *Self, connection: *Connection) Io.Cancelable!void {
    if (@atomicLoad(bool, &self.poll_started, .acquire) == false) {
        try self.mutex.lock(self.io);
        defer self.mutex.unlock(self.io);

        if (!self.poll_started) {
            self.poll_fut = self.io.concurrent(pollConnections, .{self}) catch |err| panicErr(err);
            @atomicStore(bool, &self.poll_started, true, .release);
        }
    }

    {
        try self.mutex.lock(self.io);
        defer self.mutex.unlock(self.io);

        self.poll_list.prepend(&connection.single_node);

        var ev: linux.epoll_event = .{
            .events = linux.EPOLL.IN,
            .data = .{ .ptr = @intFromPtr(connection) },
        };

        switch (std.c.errno(std.c.epoll_ctl(
            self.epollfd,
            linux.EPOLL.CTL_ADD,
            connection.reader.stream.socket.handle,
            &ev,
        ))) {
            .SUCCESS => {},
            else => |e| util.unexpectedErrno(.err, log_scope, e) catch unreachable,
        }
    }

    self.cond.broadcast(self.io);
}

pub fn addReady(self: *Self, connection: *Connection) void {
    self.mutex.lockUncancelable(self.io);
    defer self.mutex.unlock(self.io);

    self.ready_list.prepend(&connection.single_node);
    self.cond.broadcast(self.io);
}
