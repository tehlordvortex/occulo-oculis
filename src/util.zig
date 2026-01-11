const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const Alignment = std.mem.Alignment;
const SinglyLinkedList = std.SinglyLinkedList;
const DoublyLinkedList = std.DoublyLinkedList;

const Logging = @import("Logging.zig");

pub fn unexpectedErrno(
    comptime level: std.log.Level,
    comptime scope: @EnumLiteral(),
    err: std.posix.E,
) Io.UnexpectedError!void {
    const logFn = @field(std.log.scoped(scope), @tagName(level));
    logFn("unexpected errno: {}", .{err});

    var log_writer: Logging.ScopedWriter(level, scope) = .init(.{});
    defer log_writer.deinit();

    const t: Io.Terminal = .{ .writer = &log_writer.interface, .mode = std.log.terminalMode() };
    std.debug.writeCurrentStackTrace(.{}, t) catch log_writer.clear();
    log_writer.end() catch log_writer.clear();

    return error.Unexpected;
}

pub fn panicErr(err: anyerror) noreturn {
    std.log.err("panic: {}", .{err});
    @panic(@errorName(err));
}

pub fn lastNonNull(mem: []const u8) usize {
    var idx = mem.len - 1;
    while (idx > 0) {
        if (mem[idx] != 0) {
            break;
        }

        idx -= 1;
    }

    return idx;
}

pub fn environMapContainsUnempty(map: std.process.Environ.Map, key: []const u8) bool {
    var value = map.get(key) orelse return false;
    return value.len != 0;
}

pub const HaltFlag = struct {
    var io: std.Io = undefined;
    var old_io_action: std.posix.Sigaction = undefined;
    var old_pipe_action: std.posix.Sigaction = undefined;
    var action: std.posix.Sigaction = .{
        .handler = .{ .handler = handleSignal },
        .mask = undefined,
        .flags = 0,
    };
    var old_int_action: std.posix.Sigaction = undefined;
    var old_term_action: std.posix.Sigaction = undefined;

    pub var event: std.Io.Event = .unset;
    pub var cancel_sigmask: std.posix.sigset_t = undefined;

    pub fn init(process_init: std.process.Init) void {
        io = process_init.io;

        action.mask = std.posix.sigemptyset();
        std.posix.sigaction(.INT, &action, &old_int_action);
        std.posix.sigaction(.TERM, &action, &old_term_action);

        cancel_sigmask = std.posix.sigemptyset();
        std.posix.sigaddset(&cancel_sigmask, .IO);
        std.posix.sigaddset(&cancel_sigmask, .INT);
        std.posix.sigaddset(&cancel_sigmask, .TERM);
    }

    pub fn deinit() void {
        std.posix.sigaction(.TERM, &old_term_action, null);
        std.posix.sigaction(.INT, &old_int_action, null);

        cancel_sigmask = undefined;
        action.mask = undefined;
        io = undefined;
    }

    fn handleSignal(sig: std.posix.SIG) callconv(.c) void {
        if (!event.isSet()) {
            std.log.info("received signal: SIG{t}, halting", .{sig});
            event.set(io);
        }
    }
};

pub const AtomicSinglyLinkedList = struct {
    pub fn head(list: *SinglyLinkedList) ?*SinglyLinkedList.Node {
        return @atomicLoad(?*SinglyLinkedList.Node, &list.first, .acquire);
    }

    pub fn prepend(list: *SinglyLinkedList, node: *SinglyLinkedList.Node) void {
        var first = @atomicLoad(?*SinglyLinkedList.Node, &list.first, .acquire);
        while (true) {
            node.next = first;

            if (@cmpxchgWeak(
                ?*SinglyLinkedList.Node,
                &list.first,
                first,
                node,
                .acq_rel,
                .acquire,
            )) |cmp| first = cmp else break;
        }
    }

    pub fn popFirst(list: *SinglyLinkedList) ?*SinglyLinkedList.Node {
        var first = @atomicLoad(?*SinglyLinkedList.Node, &list.first, .acquire);
        while (true) {
            if (first == null) break;

            const next = first.?.next;
            if (@cmpxchgWeak(
                ?*SinglyLinkedList.Node,
                &list.first,
                first,
                next,
                .acq_rel,
                .acquire,
            )) |cmp| first = cmp else break;
        }

        return first;
    }

    pub fn remove(list: *SinglyLinkedList, node: *SinglyLinkedList.Node) void {
        var previous: ?*SinglyLinkedList.Node = null;
        var current: ?*SinglyLinkedList.Node = null;

        while (true) {
            current = @atomicLoad(
                ?*SinglyLinkedList.Node,
                if (previous) |previous_node| &previous_node.next else &list.first,
                .acquire,
            );
            if (current == null) break;
            if (current.? != node) {
                previous = current;
                continue;
            }

            const ptr = if (previous) |previous_node| &previous_node.next else &list.first;
            const cmp_res: ??*SinglyLinkedList.Node = @cmpxchgWeak(
                // if (@cmpxchgWeak(
                ?*SinglyLinkedList.Node,
                ptr,
                node,
                node.next,
                .acq_rel,
                .acquire,
                // ) == null) break;
            );
            if (cmp_res == null) {
                break;
            }
            previous = cmp_res.?;
        }
    }
};

pub fn Pool(comptime T: type) type {
    return struct {
        size: usize,
        arena: std.heap.ArenaAllocator,
        concurrent_allocator: ConcurrentAllocator,
        max_size: ?usize = null,
        free_list: SinglyLinkedList = .{},

        const Item = struct {
            owned: bool,
            item: T = undefined,
            node: SinglyLinkedList.Node = .{},
        };

        pub const InitOptions = struct {
            initial_size: ?usize = null,
            max_size: ?usize = null,
        };

        pub fn init(allocator: Allocator, io: Io, options: InitOptions) !*@This() {
            var self = try allocator.create(@This());

            const capacity = options.initial_size orelse std.Thread.getCpuCount() catch 1;
            self.* = .{
                .size = capacity,
                .max_size = options.max_size,
                .arena = std.heap.ArenaAllocator.init(allocator),
                .concurrent_allocator = undefined,
            };
            self.concurrent_allocator = .{ .io = io, .child_allocator = self.arena.allocator() };
            errdefer self.deinit();

            if (self.max_size) |max_size|
                std.debug.assert(max_size >= self.size);

            for (0..capacity) |_| {
                var item = try self.arena.allocator().create(Item);
                item.* = .{ .owned = true };
                self.free_list.prepend(&item.node);
            }

            return self;
        }

        pub fn deinit(self: *@This()) void {
            self.arena.deinit();
            self.arena.child_allocator.destroy(self);
        }

        pub fn create(self: *@This()) Allocator.Error!*T {
            if (AtomicSinglyLinkedList.popFirst(&self.free_list)) |node| {
                const item: *Item = @fieldParentPtr("node", node);
                // std.log.debug("pool({}): alloc free_list {*}", .{ T, &item.item });
                return &item.item;
            }

            if (self.max_size) |max_size| {
                if (@atomicLoad(usize, &self.size, .acquire) >= max_size) {
                    var item = try self.arena.child_allocator.create(Item);
                    item.* = .{ .owned = false };
                    // std.log.debug("pool({}): alloc direct {*}", .{ T, &item.item });
                    return &item.item;
                }
            }

            _ = @atomicRmw(usize, &self.size, .Add, 1, .release);
            errdefer _ = @atomicRmw(usize, &self.size, .Sub, 1, .release);
            var item = try self.concurrent_allocator.allocator().create(Item);
            item.* = .{ .owned = true };
            // std.log.debug("pool({}): alloc arena {*}", .{ T, &item.item });
            return &item.item;
        }

        pub fn destroy(self: *@This(), ptr: *T) void {
            // if (self.max_size) |max_size| {
            //     if (@atomicLoad(usize, &self.size, .acquire) > max_size) {
            //         @atomicRmw(usize, &self.size, .Sub, 1, .release);
            //     }
            // }
            // std.log.debug("pool({}): destroy {*}", .{ T, ptr });
            const item: *Item = @fieldParentPtr("item", ptr);
            if (item.owned)
                AtomicSinglyLinkedList.prepend(&self.free_list, &item.node)
            else
                self.arena.child_allocator.destroy(item);
        }
    };
}

pub const ConcurrentAllocator = struct {
    io: std.Io,
    child_allocator: std.mem.Allocator,
    mutex: std.Io.Mutex = .init,

    pub const FixedBuffer = struct {
        fba: std.heap.FixedBufferAllocator,
        concurrent_allocator: ConcurrentAllocator,

        pub fn init(self: *FixedBuffer, io: Io, buffer: []u8) void {
            self.* = .{ .fba = .init(buffer), .concurrent_allocator = undefined };
            self.concurrent_allocator = .{ .io = io, .child_allocator = self.fba.allocator() };
        }

        pub fn allocator(self: *FixedBuffer) Allocator {
            return self.concurrent_allocator.allocator();
        }
    };

    pub fn allocator(self: *ConcurrentAllocator) std.mem.Allocator {
        return .{
            .ptr = self,
            .vtable = &.{
                .alloc = alloc,
                .resize = resize,
                .remap = remap,
                .free = free,
            },
        };
    }

    fn alloc(ctx: *anyopaque, n: usize, alignment: std.mem.Alignment, ra: usize) ?[*]u8 {
        const self: *ConcurrentAllocator = @ptrCast(@alignCast(ctx));

        self.mutex.lockUncancelable(self.io);
        defer self.mutex.unlock(self.io);

        return self.child_allocator.rawAlloc(n, alignment, ra);
    }

    fn resize(ctx: *anyopaque, buf: []u8, alignment: std.mem.Alignment, new_len: usize, ret_addr: usize) bool {
        const self: *ConcurrentAllocator = @ptrCast(@alignCast(ctx));

        self.mutex.lockUncancelable(self.io);
        defer self.mutex.unlock(self.io);

        return self.child_allocator.rawResize(buf, alignment, new_len, ret_addr);
    }

    fn remap(context: *anyopaque, memory: []u8, alignment: std.mem.Alignment, new_len: usize, return_address: usize) ?[*]u8 {
        const self: *ConcurrentAllocator = @ptrCast(@alignCast(context));

        self.mutex.lockUncancelable(self.io);
        defer self.mutex.unlock(self.io);

        return self.child_allocator.rawRemap(memory, alignment, new_len, return_address);
    }

    fn free(ctx: *anyopaque, buf: []u8, alignment: std.mem.Alignment, ret_addr: usize) void {
        const self: *ConcurrentAllocator = @ptrCast(@alignCast(ctx));

        self.mutex.lockUncancelable(self.io);
        defer self.mutex.unlock(self.io);

        return self.child_allocator.rawFree(buf, alignment, ret_addr);
    }
};

/// technically just a ChangeSource tbh, can't do different kinds of events
pub const EventSource = struct {
    const Self = @This();

    io: Io,
    mutex: Io.Mutex = .init,
    pending_callbacks: SinglyLinkedList = .{},

    pub const Callback = struct {
        allocator: std.mem.Allocator,
        func: *const fn (ctx: *anyopaque) void,
        node: SinglyLinkedList.Node = .{},

        const alignment: std.mem.Alignment = .of(Callback);

        pub fn init(allocator: std.mem.Allocator, func: anytype, args: std.meta.ArgsTuple(@TypeOf(func))) !*Callback {
            const Args = @TypeOf(args);

            const run = struct {
                fn run(ctx: *const anyopaque) void {
                    const args_casted: *const Args = @ptrCast(@alignCast(ctx));
                    @call(.auto, func, args_casted.*);
                }
            }.run;

            const ctx: []const u8 = @ptrCast(&args);
            var tail_alloc: *TailAllocation = try .create(Callback, allocator, @sizeOf(Args), .of(Args));
            const self: *Callback = @ptrCast(@alignCast(tail_alloc.ctxPointer()));
            self.* = .{
                .allocator = allocator,
                .func = &run,
            };
            @memcpy(tail_alloc.tail(), ctx);
            return self;
        }

        fn deinit(self: *Callback) void {
            var tail_alloc: *TailAllocation = .get(self);
            tail_alloc.destroy(self.allocator);
        }

        fn call(self: *Callback) void {
            var tail_alloc: *TailAllocation = .get(self);
            self.func(tail_alloc.tailPointer());
        }

        pub fn callAndDeinit(self: *Callback) void {
            self.call();
            self.deinit();
        }
    };

    pub fn deinit(self: *Self) void {
        {
            const prev_cancel_prot = self.io.swapCancelProtection(.blocked);
            defer _ = self.io.swapCancelProtection(prev_cancel_prot);

            self.mutex.lock(self.io) catch |err| switch (err) {
                error.Canceled => unreachable,
            };

            self.notifyLocked() catch |err| switch (err) {
                error.Canceled => unreachable,
            };
        }

        self.* = undefined;
    }

    pub fn onChange(self: *Self, callback: *Callback) void {
        self.mutex.lockUncancelable(self.io);
        defer self.mutex.unlock(self.io);

        self.pending_callbacks.prepend(&callback.node);
    }

    pub fn notify(self: *Self) void {
        const prev_cancel_prot = self.io.swapCancelProtection(.blocked);
        defer _ = self.io.swapCancelProtection(prev_cancel_prot);

        self.mutex.lock(self.io) catch |err| switch (err) {
            error.Canceled => unreachable,
        };
        defer self.mutex.unlock(self.io);

        self.notifyLocked() catch |err| switch (err) {
            error.Canceled => unreachable,
        };
    }

    fn notifyLocked(self: *Self) Io.Cancelable!void {
        var group: Io.Group = .init;
        defer group.cancel(self.io);

        var deinit_list: SinglyLinkedList = .{};
        defer while (deinit_list.popFirst()) |node| {
            const callback: *Callback = @fieldParentPtr("node", node);
            callback.deinit();
        };

        while (self.pending_callbacks.popFirst()) |node| {
            deinit_list.prepend(node);

            const callback: *Callback = @fieldParentPtr("node", node);
            group.async(self.io, Callback.call, .{callback});
        }

        try group.await(self.io);
    }
};

pub const TailAllocation = packed struct {
    alloc_len: usize,
    ctx_alloc_len: usize,
    ctx_alignment: Alignment,
    tail_alignment: Alignment,

    const Self = @This();

    pub fn create(comptime T: type, gpa: Allocator, len: usize, alignment: Alignment) Allocator.Error!*Self {
        const ctx_alignment: Alignment = .of(T);
        const ctx_alloc_len = ctx_alignment.forward(@sizeOf(Self) + @sizeOf(T));
        const alloc_len = alignment.forward(ctx_alloc_len + len);
        const self: *Self = @ptrCast(@alignCast(try gpa.alignedAlloc(u8, .of(Self), alloc_len)));
        self.* = .{
            .alloc_len = alloc_len,
            .ctx_alloc_len = ctx_alloc_len,
            .ctx_alignment = ctx_alignment,
            .tail_alignment = alignment,
        };
        return self;
    }

    /// ptr must be allocated with create
    pub fn get(ptr: anytype) *Self {
        const alignment: Alignment = .of(Self);
        const ptr_base: [*]u8 = @ptrCast(ptr);
        const self_offset = @intFromPtr(ptr_base) - alignment.backward(@intFromPtr(ptr_base) - @sizeOf(Self));
        return @ptrCast(@alignCast(ptr_base - self_offset));
    }

    pub fn destroy(self: *Self, gpa: Allocator) void {
        const alignment: Alignment = .of(Self);
        const base: [*]align(alignment.toByteUnits()) u8 = @ptrCast(self);
        gpa.free(base[0..self.alloc_len]);
    }

    pub fn ctxPointer(self: *Self) [*]u8 {
        const base: [*]u8 = @ptrCast(self);
        const ctx_offset = self.ctx_alignment.forward(@intFromPtr(self) + @sizeOf(Self)) - @intFromPtr(self);
        return base + ctx_offset;
    }

    pub fn ctx(self: *Self) []u8 {
        const ctx_len = self.ctx_alloc_len - @sizeOf(Self);
        return self.ctxPointer()[0..ctx_len];
    }

    pub fn tailPointer(self: *Self) [*]u8 {
        const base: [*]u8 = @ptrCast(self);
        const tail_offset = self.tail_alignment.forward(@intFromPtr(self) + self.ctx_alloc_len) - @intFromPtr(self);
        return base + tail_offset;
    }

    pub fn tail(self: *Self) []u8 {
        const tail_len = self.alloc_len - self.ctx_alloc_len;
        return self.tailPointer()[0..tail_len];
    }
};
