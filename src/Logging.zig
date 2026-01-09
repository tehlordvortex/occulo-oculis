const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const assert = std.debug.assert;
const SinglyLinkedList = std.SinglyLinkedList;
const DoublyLinkedList = std.DoublyLinkedList;

const util = @import("util.zig");

var allocator: Allocator = undefined;
var io: Io = undefined;
var file: Io.File = undefined;
var writer: Io.File.Writer = undefined;
var mutex: Io.Mutex = .init;
var cond: Io.Condition = .init;
var mode: Io.Terminal.Mode = .no_color;
var environ_map: std.process.Environ.Map = undefined;

pub fn ScopedWriter(comptime level: std.log.Level, comptime scope: @EnumLiteral()) type {
    return Writer(.{ .level = level, .scope = scope });
}
pub fn DefaultWriter(comptime level: std.log.Level) type {
    return Writer(.{ .level = level });
}

pub const WriterConfig = struct {
    level: std.log.Level,
    scope: @EnumLiteral() = .default,
    logFn: @TypeOf(std.options.logFn) = std.options.logFn,
    logEnabledFn: @TypeOf(std.log.logEnabled) = std.log.logEnabled,
};

/// Fowards written data to the logger, line by line.
/// Buffers data until a newline is encountered.
/// `flush` on the interface is a no-op and is not necessary.
pub fn Writer(comptime config: WriterConfig) type {
    return struct {
        allocating_writer: std.Io.Writer.Allocating,
        interface: Io.Writer = .{
            .buffer = &.{},
            .vtable = &.{
                .drain = drain,
            },
        },

        pub const InitOptions = struct {
            allocator: ?Allocator = null,
        };

        pub fn init(options: InitOptions) @This() {
            return .{
                .allocating_writer = .init(options.allocator orelse allocator),
            };
        }

        /// Asserts that all data has been forwarded to the logFn, or
        /// cleared manually
        pub fn deinit(self: *@This()) void {
            assert(self.allocating_writer.writer.buffer.len == 0); // Left-over data in the buffer not terminated by a newline

            self.allocating_writer.deinit();
            self.* = undefined;
        }

        /// Frees the memory used by the allocating_writer.
        /// Discards any data that hasn't been forwarded to the logFn
        pub fn clear(self: *@This()) void {
            if (self.allocating_writer.writer.buffer.len == 0) return;

            self.allocating_writer.allocator.rawFree(
                self.allocating_writer.writer.buffer,
                self.allocating_writer.alignment,
                @returnAddress(),
            );
            self.allocating_writer.writer.buffer = &.{};
            self.allocating_writer.writer.end = 0;
        }

        /// Sends any remaining data to the logFn, then frees the memory
        /// used by the allocating_writer
        pub fn end(self: *@This()) Io.Writer.Error!void {
            if (self.allocating_writer.writer.buffer.len != 0) {
                try self.interface.writeAll("\n");
            }
        }

        fn drain(ptr: *Io.Writer, data: []const []const u8, splat: usize) Io.Writer.Error!usize {
            const count_splat = Io.Writer.countSplat(data, splat);
            if (!config.logEnabledFn(config.level, config.scope)) return count_splat;

            var w: *@This() = @alignCast(@fieldParentPtr("interface", ptr));

            // constCast here because no-one else is expected to concurrently acccess
            // data, writeSplatAll returns data to its original state,
            // and i dont wanna alloc more memory /shrug
            try w.allocating_writer.writer.writeSplatAll(@constCast(data), splat);
            const bytes_written = w.allocating_writer.written();

            const last_newline = std.mem.findLast(u8, bytes_written, "\n") orelse return count_splat;
            const lines = bytes_written[0..last_newline];
            var it = std.mem.splitScalar(u8, lines, '\n');
            while (it.next()) |line| {
                config.logFn(config.level, config.scope, "{s}", .{line});
            }

            const remaining = bytes_written[last_newline + 1 ..];
            // All that's left is the last \n
            if (remaining.len == 0) {
                w.clear();
                return count_splat;
            }

            var new_buffer_base = w.allocating_writer.allocator.rawAlloc(
                remaining.len,
                w.allocating_writer.alignment,
                @returnAddress(),
            ) orelse return error.WriteFailed;
            const new_buffer = new_buffer_base[0..remaining.len];
            errdefer w.allocating_writer.allocator.rawFree(
                new_buffer,
                w.allocating_writer.alignment,
                @returnAddress(),
            );

            @memcpy(new_buffer, remaining);

            w.clear();
            w.allocating_writer.writer.buffer = new_buffer;
            w.allocating_writer.writer.end = remaining.len;

            return count_splat;
        }
    };
}

var worker_running: std.atomic.Value(bool) = .init(false);
var pending_writes: DoublyLinkedList = .{};
var worker_future: Io.Future(void) = undefined;

const PendingWrite = struct {
    ts: Io.Timestamp,
    tid: std.Thread.Id,
    alloc_len: usize,
    message: []const u8,
    write: *const fn (pw: *const PendingWrite) void,
    node: DoublyLinkedList.Node = .{},

    const alignment: std.mem.Alignment = .of(PendingWrite);

    fn do(self: *PendingWrite) void {
        self.write(self);

        if (self.alloc_len > 0) {
            const base: [*]align(alignment.toByteUnits()) u8 = @ptrCast(self);
            allocator.free(base[0..self.alloc_len]);
        }
    }
};

pub fn logFn(
    comptime level: std.log.Level,
    comptime scope: @EnumLiteral(),
    comptime format: []const u8,
    args: anytype,
) void {
    const tid = std.Thread.getCurrentId();
    const now = Io.Clock.now(.real, io) catch unreachable; // duh (not really but essentially)
    if (worker_running.load(.acquire) == false or util.environMapContainsUnempty(environ_map, "LOG_SYNC")) {
        const prev_cancel_prot = io.swapCancelProtection(.blocked);
        defer _ = io.swapCancelProtection(prev_cancel_prot);

        mutex.lockUncancelable(io);
        defer mutex.unlock(io);

        return logWithFormat(now, tid, level, scope, format, args) catch
            std.log.defaultLog(level, scope, format, args);
    }

    var log_buffer: [4096]u8 = undefined;
    var printed = std.fmt.bufPrint(&log_buffer, format, args) catch {
        const prev_cancel_prot = io.swapCancelProtection(.blocked);
        defer _ = io.swapCancelProtection(prev_cancel_prot);

        mutex.lockUncancelable(io);
        defer mutex.unlock(io);

        return logWithFormat(now, tid, level, scope, format, args) catch
            std.log.defaultLog(level, scope, format, args);
    };

    const WriteCallback = struct {
        fn write(pw: *const PendingWrite) void {
            const prev_cancel_prot = io.swapCancelProtection(.blocked);
            defer _ = io.swapCancelProtection(prev_cancel_prot);

            return logPreformatted(pw.ts, pw.tid, level, scope, pw.message) catch
                std.log.defaultLog(level, scope, "[{}:{}] {s}", .{
                    pw.tid,
                    pw.ts.toMilliseconds(),
                    pw.message,
                });
        }
    };

    const alloc_len = @sizeOf(PendingWrite) + printed.len;
    const bytes = allocator.alignedAlloc(u8, PendingWrite.alignment, alloc_len) catch {
        mutex.lockUncancelable(io);
        defer mutex.unlock(io);

        var pw: PendingWrite = .{
            .ts = now,
            .tid = tid,
            .alloc_len = 0,
            .message = printed,
            .write = &WriteCallback.write,
        };
        return pw.do();
    };
    errdefer allocator.free(bytes);

    const message = bytes[@sizeOf(PendingWrite)..];
    @memcpy(message, printed);

    const pw: *PendingWrite = @ptrCast(@alignCast(bytes.ptr));
    pw.* = .{
        .ts = now,
        .tid = tid,
        .alloc_len = alloc_len,
        .message = message,
        .write = &WriteCallback.write,
    };

    {
        mutex.lockUncancelable(io);
        defer mutex.unlock(io);
        pending_writes.append(&pw.node);
    }
    cond.signal(io);
}

fn logPreformatted(
    now: Io.Timestamp,
    tid: std.Thread.Id,
    comptime level: std.log.Level,
    comptime scope: @EnumLiteral(),
    message: []const u8,
) Io.Writer.Error!void {
    const prev_cancel_prot = io.swapCancelProtection(.blocked);
    defer _ = io.swapCancelProtection(prev_cancel_prot);

    const t: Io.Terminal = .{
        .mode = logTerminalMode(),
        .writer = &writer.interface,
    };

    t.setColor(switch (level) {
        .err => .red,
        .warn => .yellow,
        .info => .green,
        .debug => .magenta,
    }) catch {};
    t.setColor(.bold) catch {};
    try t.writer.writeAll(level.asText());
    t.setColor(.reset) catch {};

    t.setColor(.dim) catch {};
    t.setColor(.bold) catch {};
    if (scope != .default) try t.writer.print("({t})", .{scope});
    try t.writer.print(": [{}:{}] ", .{ tid, now.toMilliseconds() });
    t.setColor(.reset) catch {};

    try t.writer.print("{s}\n", .{message});
}

fn logWithFormat(
    now: Io.Timestamp,
    tid: std.Thread.Id,
    comptime level: std.log.Level,
    comptime scope: @EnumLiteral(),
    comptime format: []const u8,
    args: anytype,
) Io.Writer.Error!void {
    const prev_cancel_prot = io.swapCancelProtection(.blocked);
    defer _ = io.swapCancelProtection(prev_cancel_prot);

    const t: Io.Terminal = .{
        .mode = logTerminalMode(),
        .writer = &writer.interface,
    };

    t.setColor(switch (level) {
        .err => .red,
        .warn => .yellow,
        .info => .green,
        .debug => .magenta,
    }) catch {};
    t.setColor(.bold) catch {};
    try t.writer.writeAll(level.asText());
    t.setColor(.reset) catch {};

    t.setColor(.dim) catch {};
    t.setColor(.bold) catch {};
    if (scope != .default) try t.writer.print("({t})", .{scope});
    try t.writer.print(": [{}:{}] ", .{ tid, now.toMilliseconds() });
    t.setColor(.reset) catch {};

    try t.writer.print(format ++ "\n", args);
}

pub fn logTerminalMode() Io.Terminal.Mode {
    return mode;
}

pub const LogFile = union(enum) {
    path: []const u8,
    existing_file: Io.File,
};

/// NOT threadsafe. allocator must be threadsafe, as it is used by default for Writer instances
pub fn init(process_init: std.process.Init, log_file: LogFile) !void {
    io = process_init.io;
    allocator = process_init.gpa;
    environ_map = try process_init.environ_map.clone(process_init.arena.allocator());

    var chosen_log_file = log_file;
    if (environ_map.get("LOG_FILE")) |log_file_path| {
        chosen_log_file = .{ .path = log_file_path };
    }

    file = switch (chosen_log_file) {
        .path => |path| try std.Io.Dir.createFileAbsolute(io, path, .{
            .truncate = false,
        }),
        .existing_file => |existing_file| existing_file,
    };
    errdefer switch (chosen_log_file) {
        .existing_file => {},
        .path => |_| file.close(io),
    };

    mode = try .detect(
        io,
        file,
        util.environMapContainsUnempty(environ_map, "NO_COLOR"),
        util.environMapContainsUnempty(environ_map, "CLICOLOR_FORCE"),
    );

    const length = file.length(io) catch |err| switch (err) {
        error.Streaming => 0,
        else => return err,
    };
    writer = .{
        .io = io,
        .file = file,
        .interface = Io.File.Writer.initInterface(&.{}),
        .mode = .streaming,
    };
    if (length > 0)
        try writer.seekTo(length);

    worker_future = try io.concurrent(worker, .{});
    worker_running.store(true, .release);
}

/// NOT threadsafe.
pub fn deinit() void {
    worker_future.cancel(io);

    while (pending_writes.popFirst()) |node| {
        var pending_write: *PendingWrite = @alignCast(@fieldParentPtr("node", node));
        pending_write.do();
    }
}

fn worker() void {
    defer worker_running.store(false, .release);

    mutex.lock(io) catch return;
    defer mutex.unlock(io);

    while (true) {
        while (pending_writes.popFirst()) |node| {
            mutex.unlock(io);
            var pending_write: *PendingWrite = @alignCast(@fieldParentPtr("node", node));
            pending_write.do();
            mutex.lockUncancelable(io);
        }

        cond.wait(io, &mutex) catch return;
    }
}

test {
    _ = Writer;
}

test Writer {
    allocator = std.testing.allocator;
    io = std.testing.io;
    std.testing.log_level = .debug;

    const TestLogger = struct {
        fn testLogFn(
            comptime level: std.log.Level,
            comptime scope: @EnumLiteral(),
            comptime format: []const u8,
            args: anytype,
        ) void {
            comptime assert(scope == .default);
            comptime assert(level == .info);
            comptime assert(std.mem.eql(u8, format, "{s}"));

            std.testing.expectEqualStrings("line broken over multiple writes", args.@"0") catch unreachable;
        }
    };

    var log_writer: Writer(.{
        .level = .info,
        .logFn = TestLogger.testLogFn,
    }) = .init(.{});
    defer log_writer.deinit();

    try log_writer.interface.writeAll("line broken over ");
    try log_writer.interface.writeAll("multiple writes");
    try log_writer.interface.writeAll("\nline broken");
    try log_writer.interface.writeAll(" over multiple writes\n");
}
