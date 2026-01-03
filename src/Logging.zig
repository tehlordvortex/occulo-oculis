const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const assert = std.debug.assert;

var allocator: Allocator = undefined;
var io: Io = undefined;
var file: Io.File = undefined;
var writer: Io.File.Writer = undefined;
var mutex: Io.Mutex = .init;
var mode: Io.Terminal.Mode = .no_color;
var path_buf: [std.Io.Dir.max_path_bytes]u8 = undefined;

pub fn ScopedWriter(comptime level: std.log.Level, comptime scope: @EnumLiteral()) type {
    return Writer(level, scope, std.options.logFn);
}
pub fn DefaultWriter(comptime level: std.log.Level) type {
    return ScopedWriter(level, .default);
}

/// Fowards written data to the logger, line by line.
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

        /// Asserts that all data has been forwarded to the logFn, or
        /// cleared manually
        pub fn finish(self: *@This()) void {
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

pub fn logFn(
    comptime level: std.log.Level,
    comptime scope: @EnumLiteral(),
    comptime format: []const u8,
    args: anytype,
) void {
    const now = Io.Clock.now(.real, io) catch unreachable; // duh

    const prev_cancel_prot = io.swapCancelProtection(.blocked);
    defer _ = io.swapCancelProtection(prev_cancel_prot);

    mutex.lockUncancelable(io);
    defer mutex.unlock(io);

    var buffer: [64]u8 = undefined;
    writer.interface.buffer = &buffer;

    const err = err: {
        const terminal: Io.Terminal = .{
            .mode = mode,
            .writer = &writer.interface,
        };
        logFileTerminal(
            terminal,
            now,
            level,
            scope,
            format,
            args,
        ) catch |err| break :err err;
        writer.interface.flush() catch |err| break :err err;

        writer.interface.end = 0;
        writer.interface.buffer = &.{};

        return;
    };
    switch (err) {
        error.WriteFailed => switch (writer.err.?) {
            error.Canceled => unreachable, // cancelation blocked
            else => std.log.defaultLog(level, scope, format, args),
        },
    }
}

fn logFileTerminal(
    t: Io.Terminal,
    now: Io.Timestamp,
    comptime level: std.log.Level,
    comptime scope: @EnumLiteral(),
    comptime format: []const u8,
    args: anytype,
) std.Io.Writer.Error!void {
    try t.writer.print("[{}] ", .{now.toMilliseconds()});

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
    try t.writer.writeAll(": ");
    t.setColor(.reset) catch {};

    try t.writer.print(format ++ "\n", args);
}

pub fn logTerminalMode() Io.Terminal.Mode {
    return mode;
}

/// NOT threadsafe. allocator must be threadsafe, as it is used by default for Writer instances
pub fn init(allocator_: Allocator, io_: Io) !void {
    io = io_;
    allocator = allocator_;

    var fba: std.heap.FixedBufferAllocator = .init(&path_buf);
    const log_file_env: ?[]u8 = std.process.getEnvVarOwned(fba.allocator(), "LOG_FILE") catch |err| switch (err) {
        error.EnvironmentVariableNotFound => null,
        else => return err,
    };
    const log_file_path = log_file_env orelse "frame_reader.log";

    file = try std.Io.Dir.createFileAbsolute(io, log_file_path, .{
        .read = true,
        .truncate = false,
    });
    errdefer file.close(io);

    mode = try .detect(
        io,
        file,
        std.process.hasNonEmptyEnvVarConstant("NO_COLOR"),
        std.process.hasNonEmptyEnvVarConstant("CLICOLOR_FORCE"),
    );

    const length = try file.length(io);
    writer = .{
        .io = io,
        .file = file,
        .interface = Io.File.Writer.initInterface(&.{}),
        .mode = .streaming,
    };
    try writer.seekTo(length);
}

test {
    _ = Writer;
}

test Writer {
    allocator = std.testing.allocator;
    io = std.testing.io;
    std.testing.log_level = .debug;

    const TestLogger = struct {
        var line: []const u8 = undefined;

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
