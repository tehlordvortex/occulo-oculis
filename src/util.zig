const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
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
    defer log_writer.finish();

    const t: Io.Terminal = .{ .writer = &log_writer.interface, .mode = std.log.terminalMode() };
    std.debug.writeCurrentStackTrace(.{}, t) catch log_writer.clear();
    if (log_writer.allocating_writer.writer.buffer.len != 0)
        log_writer.interface.writeAll("\n") catch log_writer.clear();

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

pub fn Futures(Result: type) type {
    return struct {
        io: std.Io,
        allocator: std.mem.Allocator,
        worker_started: bool = false,
        worker_notify: std.Io.Event = .unset,
        worker_fut: ?std.Io.Future(void) = null,
        linked_list: SinglyLinkedList = .{},
        mutex: std.Io.Mutex = .init,

        pub const Future = std.Io.Future(Result);

        const Item = struct {
            future: Future,
            node: SinglyLinkedList.Node = .{},
        };
        const Self = Futures(Result);

        const log = std.log.scoped(.futures);

        pub fn cancel(self: *Self) void {
            if (@atomicLoad(bool, &self.worker_started, .seq_cst)) {
                self.mutex.lockUncancelable(self.io);
                defer self.mutex.unlock(self.io);

                self.worker_fut.?.cancel(self.io);
            }

            // while (AtomicSinglyLinkedList.popFirst(&self.linked_list)) |node| {
            //     const item: *Item = @fieldParentPtr("node", node);
            //     _ = item.future.cancel(self.io);
            //     self.allocator.destroy(item);
            // }

            self.* = undefined;
        }

        pub fn add(self: *Self, future: Future) Allocator.Error!void {
            if (@atomicLoad(bool, &self.worker_started, .acquire) == false) {
                self.mutex.lockUncancelable(self.io);
                defer self.mutex.unlock(self.io);

                if (!self.worker_started) {
                    self.worker_fut = self.io.concurrent(worker, .{self}) catch |err| panicErr(err);
                    @atomicStore(bool, &self.worker_started, true, .release);
                }
            }

            const item = try self.allocator.create(Item);
            item.* = .{ .future = future };
            errdefer self.allocator.destroy(item);

            AtomicSinglyLinkedList.prepend(&self.linked_list, &item.node);
            self.worker_notify.set(self.io);
        }

        fn worker(self: *Self) void {
            defer log.debug("worker stopped result_type={}", .{Result});

            defer while (self.linked_list.popFirst()) |node| {
                const item: *Item = @fieldParentPtr("node", node);
                self.cancelItem(item);
            };

            var pool = std.Io.Threaded.init(self.allocator, .{});
            defer pool.deinit();

            while (true) {
                {
                    var group: std.Io.Group = .init;
                    defer group.cancel(pool.io());

                    while (AtomicSinglyLinkedList.popFirst(&self.linked_list)) |node| {
                        const item: *Item = @fieldParentPtr("node", node);
                        group.async(pool.io(), awaitItem, .{ self, item });
                    }

                    group.await(pool.io()) catch return;
                }

                self.worker_notify.wait(self.io) catch return;
                self.worker_notify.reset();
            }
        }

        fn awaitItem(self: *Self, item: *Item) void {
            _ = item.future.await(self.io);
            self.allocator.destroy(item);
        }

        fn cancelItem(self: *Self, item: *Item) void {
            _ = item.future.cancel(self.io);
            self.allocator.destroy(item);
        }
    };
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

// pub fn atomicAppend(list: *std.DoublyLinkedList, node: *std.DoublyLinkedList.Node) void {
//     while (true) {
//         const last = @atomicLoad(?*std.DoublyLinkedList.Node, &list.last, .acquire);
//         @atomicStore(?*std.DoublyLinkedList.Node, &node.prev, last, .release);
//         if (@cmpxchgWoleak(
//             ?*std.DoublyLinkedList.Node,
//             &list.last,
//             last,
//             node,
//             .release,
//             .acquire,
//         ) == null) break;
//     }
//
// }
//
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

pub const Callback = struct {
    allocator: std.mem.Allocator,
    func: *const fn (ctx: *anyopaque) void,
    node: SinglyLinkedList.Node = .{},
    alloc_len: usize,
    ctx_alignment: std.mem.Alignment,

    const alignment: std.mem.Alignment = .of(Callback);

    pub fn init(allocator: std.mem.Allocator, func: anytype, args: std.meta.ArgsTuple(@TypeOf(func))) !*Callback {
        const Args = @TypeOf(args);
        const args_alignment: std.mem.Alignment = .of(Args);

        const run = struct {
            fn run(ctx: *const anyopaque) void {
                const args_casted: *const Args = @ptrCast(@alignCast(ctx));
                @call(.auto, func, args_casted.*);
            }
        }.run;

        const ctx: []const u8 = @ptrCast(&args);
        const alloc_len = args_alignment.forward(@sizeOf(Callback) + @sizeOf(Args));
        const self: *Callback = @ptrCast(@alignCast(try allocator.alignedAlloc(u8, alignment, alloc_len)));
        self.* = .{
            .allocator = allocator,
            .func = &run,
            .alloc_len = alloc_len,
            .ctx_alignment = args_alignment,
        };
        @memcpy(self.ctxPointer()[0..ctx.len], ctx);
        return self;
    }

    pub fn deinit(self: *Callback) void {
        const base: [*]align(alignment.toByteUnits()) u8 = @ptrCast(self);
        self.allocator.free(base[0..self.alloc_len]);
    }

    pub fn call(self: *Callback) void {
        self.func(self.ctxPointer());
    }

    fn ctxPointer(self: *Callback) [*]u8 {
        const base: [*]u8 = @ptrCast(self);
        const ctx_offset = self.ctx_alignment.forward(@intFromPtr(self) + @sizeOf(Callback)) - @intFromPtr(self);
        return base + ctx_offset;
    }
};
