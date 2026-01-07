const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const assert = std.debug.assert;
const SinglyLinkedList = std.SinglyLinkedList;
const DoublyLinkedList = std.DoublyLinkedList;

const util = @import("util.zig");
const AtomicSinglyLinkedList = util.AtomicSinglyLinkedList;

var allocator: Allocator = undefined;
var io: Io = undefined;
var file: Io.File = undefined;
var writer: Io.File.Writer = undefined;
var mutex: Io.Mutex = .init;
var cond: Io.Condition = .init;
var mode: Io.Terminal.Mode = .no_color;

pub fn ScopedWriter(comptime level: std.log.Level, comptime scope: @EnumLiteral()) type {
    return Writer(level, scope, std.options.logFn);
}
pub fn DefaultWriter(comptime level: std.log.Level) type {
    return ScopedWriter(level, .default);
}

/// Fowards written data to the logger, line by line.
/// Buffers data until a newline is encountered.
/// `flush` on the interface is a no-op and is not necessary.
pub fn Writer(
    comptime level: std.log.Level,
    comptime scope: @EnumLiteral(),
    comptime logFunc: @TypeOf(std.options.logFn),
) type {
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

        /// Asserts that all data has been forwarded to the logFunc, or
        /// cleared manually
        pub fn finish(self: *@This()) void {
            assert(self.allocating_writer.writer.buffer.len == 0); // Left-over data in the buffer not terminated by a newline
            self.allocating_writer.deinit();
            self.* = undefined;
        }

        /// Frees the memory used by the allocating_writer.
        /// Discards any data that hasn't been forwarded to the logFunc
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

        fn drain(ptr: *Io.Writer, data: []const []const u8, splat: usize) Io.Writer.Error!usize {
            var w: *@This() = @alignCast(@fieldParentPtr("interface", ptr));

            // constCast here because no-one else is expected to concurrently acccess
            // data, writeSplatAll returns data to its original state,
            // and i dont wanna alloc more memory /shrug
            try w.allocating_writer.writer.writeSplatAll(@constCast(data), splat);
            const bytes_written = w.allocating_writer.written();
            const count_splat = Io.Writer.countSplat(data, splat);

            const last_newline = std.mem.findLast(u8, bytes_written, "\n") orelse return count_splat;
            const lines = bytes_written[0..last_newline];
            var it = std.mem.splitScalar(u8, lines, '\n');
            while (it.next()) |line| {
                logFunc(level, scope, "{s}", .{line});
            }

            const remaining = bytes_written[last_newline..];
            // All that's left is the last \n
            if (remaining.len == 1) {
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
            w.allocating_writer.writer.buffer = new_buffer;
            w.allocating_writer.writer.end = 0;

            return count_splat;
        }
    };
}

var worker_running: std.atomic.Value(bool) = .init(false);
var pending_writes: DoublyLinkedList = .{};
var worker_future: Io.Future(void) = undefined;

const PendingWrite = struct {
    ts: Io.Timestamp,
    alloc_len: usize,
    node: DoublyLinkedList.Node = .{},
    write: *const fn (pw: *const PendingWrite) void,

    const alignment: std.mem.Alignment = .of(PendingWrite);

    fn do(self: *PendingWrite) void {
        self.write(self);

        const base: [*]align(alignment.toByteUnits()) u8 = @ptrCast(self);
        allocator.free(base[0..self.alloc_len]);
    }

    fn message(self: *const PendingWrite) []const u8 {
        const base: [*]const u8 = @ptrCast(self);
        return (base + @sizeOf(PendingWrite))[0 .. self.alloc_len - @sizeOf(PendingWrite)];
    }
};

pub fn logFn(
    comptime level: std.log.Level,
    comptime scope: @EnumLiteral(),
    comptime format: []const u8,
    args: anytype,
) void {
    const now = Io.Clock.now(.real, io) catch unreachable; // duh (not really but essentially)
    if (std.process.hasNonEmptyEnvVarConstant("LOG_SYNC") or worker_running.load(.acquire) == false) {
        mutex.lockUncancelable(io);
        defer mutex.unlock(io);

        return logWithFormat(now, level, scope, format, args) catch
            std.log.defaultLog(level, scope, format, args);
    }

    const WriteCallback = struct {
        fn write(pw: *const PendingWrite) void {
            return logPreformatted(pw.ts, level, scope, pw.message()) catch
                std.log.defaultLog(level, scope, "[{}] {s}", .{ pw.ts.toMilliseconds(), pw.message() });
        }
    };

    var log_buf: [32 * 1024]u8 = undefined;
    var printed = std.fmt.bufPrint(&log_buf, format, args) catch {
        mutex.lockUncancelable(io);
        defer mutex.unlock(io);

        return logWithFormat(now, level, scope, format, args) catch
            std.log.defaultLog(level, scope, format, args);
    };

    const alloc_len = @sizeOf(PendingWrite) + printed.len;
    const bytes = allocator.alignedAlloc(u8, PendingWrite.alignment, alloc_len) catch {
        mutex.lockUncancelable(io);
        defer mutex.unlock(io);

        return logPreformatted(now, level, scope, printed) catch
            std.log.defaultLog(level, scope, "[{}] {s}", .{ now.toMilliseconds(), printed });
    };
    errdefer allocator.free(bytes);

    const message = bytes[@sizeOf(PendingWrite)..];
    @memcpy(message, printed);

    const pw: *PendingWrite = @ptrCast(@alignCast(bytes.ptr));
    pw.* = .{
        .ts = now,
        .alloc_len = alloc_len,
        .write = &WriteCallback.write,
    };

    {
        mutex.lockUncancelable(io);
        defer mutex.unlock(io);
        pending_writes.append(&pw.node);
    }
    cond.signal(io);
}

fn logPreformatted(now: Io.Timestamp, comptime level: std.log.Level, comptime scope: @EnumLiteral(), str: []const u8) Io.Writer.Error!void {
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
    try t.writer.print(": [{}] ", .{now.toMilliseconds()});
    t.setColor(.reset) catch {};

    try t.writer.print("{s}\n", .{str});
}

fn logWithFormat(
    now: Io.Timestamp,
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
    try t.writer.print(": [{}] ", .{now.toMilliseconds()});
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
pub fn init(allocator_: Allocator, io_: Io, log_file: LogFile) !void {
    io = io_;
    allocator = allocator_;
    var chosen_log_file = log_file;

    var path_buf: [std.Io.Dir.max_path_bytes]u8 = undefined;
    var fba: std.heap.FixedBufferAllocator = .init(&path_buf);
    const log_file_env: ?[]u8 = std.process.getEnvVarOwned(fba.allocator(), "LOG_FILE") catch |err| switch (err) {
        error.EnvironmentVariableNotFound => null,
        else => return err,
    };

    file = file: {
        if (log_file_env) |path| {
            chosen_log_file = .{ .path = path };
        }

        switch (chosen_log_file) {
            .path => |path| break :file try std.Io.Dir.createFileAbsolute(io, path, .{
                .truncate = false,
            }),
            .existing_file => |existing_file| break :file existing_file,
        }
    };
    errdefer switch (chosen_log_file) {
        .existing_file => {},
        .path => |_| file.close(io),
    };

    mode = try .detect(
        io,
        file,
        std.process.hasNonEmptyEnvVarConstant("NO_COLOR"),
        std.process.hasNonEmptyEnvVarConstant("CLICOLOR_FORCE"),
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
    worker_running.store(true, .release);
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

            std.testing.expectEqualStrings(args.@"0", "line broken over multiple writes") catch unreachable;
        }
    };

    var log_writer: Writer(.info, .default, TestLogger.testLogFn) = .init(.{});
    defer log_writer.finish();

    try log_writer.interface.writeAll("line broken over ");
    try log_writer.interface.writeAll("multiple writes");
    try log_writer.interface.writeAll("\n");
}
