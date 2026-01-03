const std = @import("std");
const Allocator = std.mem.Allocator;
const Io = std.Io;
const posix = std.posix;

const log_scope = .term;
const log = std.log.scoped(log_scope);
const util = @import("util.zig");

pub const Size = struct {
    var io: Io = undefined;
    var action: posix.Sigaction = .{
        .handler = .{ .handler = handleSignal },
        .mask = undefined,
        .flags = 0,
    };
    var old_action: posix.Sigaction = undefined;
    var dims: std.atomic.Value(Dimensions) = .init(undefined);

    pub const Dimensions = packed struct(u64) {
        rows: u16,
        cols: u16,
        width_px: u16,
        height_px: u16,
    };

    pub fn init(io_: Io) void {
        io = io_;
        action.mask = posix.sigemptyset();
        posix.sigaction(.WINCH, &action, null);
        query();
    }

    pub fn deinit() void {
        posix.sigaction(.WINCH, &old_action, null);
        dims.store(undefined, .release);
        action.mask = undefined;
        io = undefined;
    }

    pub fn get() Dimensions {
        return dims.load(.acquire);
    }

    fn query() void {
        const prev_cancel_prot = io.swapCancelProtection(.blocked);
        defer _ = io.swapCancelProtection(prev_cancel_prot);

        var win_size = std.mem.zeroes(posix.winsize);
        while (true) {
            switch (posix.errno(posix.system.ioctl(
                Io.File.stdin().handle,
                posix.T.IOCGWINSZ,
                @intFromPtr(&win_size),
            ))) {
                .SUCCESS => break,
                .INTR => unreachable, // TODO: can this even happen? do i need to block cancel around all syscalls?
                .AGAIN => continue,
                else => |e| util.unexpectedErrno(log_scope, e) catch unreachable,
            }
        }

        dims.store(.{
            .rows = win_size.row,
            .cols = win_size.col,
            .width_px = win_size.xpixel,
            .height_px = win_size.ypixel,
        }, .release);
    }

    fn handleSignal(sig: posix.SIG) callconv(.c) void {
        _ = sig;

        query();
    }
};

pub fn init() void {
    // prng = std.Random.DefaultPrng.init(seed: {
    //     var buffer: [4]u8 = undefined;
    //     std.posix.getrandom(&buffer) catch |err| util.panicErr(err);
    //     break :seed std.mem.bytesToValue(u64, &buffer);
    // });
    // rand = prng.random();
}

pub fn deinit() void {
    // prng = undefined;
    // rand = undefined;
}

/// Clear screen + scrollback.
pub fn clear(w: *Io.Writer) !void {
    try w.writeAll("\x1B[2J\x1B[3J");
}

pub const KittyImage = struct {
    id: usize,
    buffer: []const u8,
    width: usize,
    height: usize,
    color_space: ColorSpace = .RGB,

    const ColorSpace = enum {
        RGB,

        pub fn byte_size(cs: ColorSpace) u3 {
            return switch (cs) {
                .RGB => 3,
            };
        }

        pub fn bit_size(cs: ColorSpace) u6 {
            return switch (cs) {
                .RGB => 24,
            };
        }

        pub fn format(cs: ColorSpace, w: *Io.Writer) Io.Writer.Error!void {
            try w.print("{}", .{cs.bit_size()});
        }
    };

    // pub const Rect = struct {
    //     x: u16,
    //     y: u16,
    //     rows: ?u16 = null,
    //     cols: ?u16 = null,
    // };

    pub fn nextId() usize {
        var prng = std.Random.DefaultPrng.init(seed: {
            var seed: u64 = undefined;
            std.posix.getrandom(std.mem.asBytes(&seed)) catch |err| util.panicErr(err);
            break :seed seed;
        });
        var rand = prng.random();
        return 1 + rand.int(usize);
    }

    pub fn format(self: KittyImage, w: *Io.Writer) Io.Writer.Error!void {
        printKittyImage(w, self) catch return error.WriteFailed;
    }
};

const name_prefix = "occulo-occulis-term-write";
pub fn printKittyImage(w: *Io.Writer, image: KittyImage) !void {
    var name_buf: [std.Io.Dir.max_name_bytes]u8 = undefined;
    const name = std.fmt.bufPrintZ(&name_buf, name_prefix ++ "-{}", .{image.buffer.len}) catch |err| switch (err) {
        error.NoSpaceLeft => unreachable,
    };

    const fd = posix.system.shm_open(
        name,
        @bitCast(posix.O{
            .ACCMODE = .RDWR,
            .CREAT = true,
        }),
        posix.S.IRUSR | posix.S.IWUSR,
    );
    switch (posix.errno(fd)) {
        .SUCCESS => {},
        else => |e| util.unexpectedErrno(log_scope, e) catch unreachable,
    }
    errdefer switch (posix.errno(posix.system.shm_unlink(name))) {
        .SUCCESS, .NOENT => {},
        else => |e| util.unexpectedErrno(log_scope, e) catch unreachable,
    };
    defer posix.close(fd);

    switch (posix.errno(posix.system.ftruncate(fd, @intCast(image.buffer.len)))) {
        .SUCCESS => {},
        else => |e| util.unexpectedErrno(log_scope, e) catch unreachable,
    }

    const mmap_buffer = try posix.mmap(
        null,
        image.buffer.len,
        posix.PROT.WRITE | posix.PROT.WRITE,
        .{ .TYPE = .SHARED },
        fd,
        0,
    );
    defer posix.munmap(mmap_buffer);
    @memcpy(mmap_buffer, image.buffer);

    // try w.print("\x1b_Ga=T,t=s,f=24,s={},v={},X={},Y={},r={},c={};{b64}\x1b\\", .{
    const use_tmux_passthrough = std.process.hasNonEmptyEnvVarConstant("TMUX");
    const esc_char = if (use_tmux_passthrough) "\x1b\x1b" else "\x1b";
    const write_prefix = if (use_tmux_passthrough) "\x1bPtmux;" else "";
    const write_suffix = if (use_tmux_passthrough) "\x1b\\" else "";

    try w.print("{s}{s}_Ga=T,f={f},i={},s={},v={},t=s;{b64}{s}\\{s}", .{
        write_prefix,
        esc_char,
        image.color_space,
        image.id,
        image.width,
        image.height,
        name,
        esc_char,
        write_suffix,
    });
}

pub fn deleteKittyProtoImages(w: *Io.Writer) !void {
    try w.writeAll("\x1b_Ga=d,d=A\x1b\\");
}
