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
pub fn clear(w: *Io.Writer) Io.Writer.Error!void {
    try w.writeAll("\x1b[2J\x1b[3J");
}

pub fn moveCursorHome(w: *Io.Writer) Io.Writer.Error!void {
    try w.writeAll("\x1b[H");
}
pub fn moveCursor(w: *Io.Writer, row: u16, col: u16) Io.Writer.Error!void {
    try w.print("\x1b[{};{}H\x1b[{};{}f", .{ row, col, row, col });
}

pub const KittyImage = struct {
    id: u24,
    buffer: []const u8,
    width: usize,
    height: usize,
    color_space: ColorSpace = .RGB,

    pub const Id = u24;
    pub const ColorSpace = enum {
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

    pub fn nextId() Id {
        var prng = std.Random.DefaultPrng.init(seed: {
            var seed: u64 = undefined;
            std.posix.getrandom(std.mem.asBytes(&seed)) catch |err| util.panicErr(err);
            break :seed seed;
        });
        var rand = prng.random();
        return 1 + rand.uintLessThanBiased(Id, std.math.maxInt(Id));
    }

    pub fn format(self: KittyImage, w: *Io.Writer) Io.Writer.Error!void {
        printKittyImage(w, self, .{}) catch return error.WriteFailed;
    }
};

pub const PrintOptions = struct {
    pub const TransmitMode = enum {
        detect,
        direct,
        shared_memory,

        pub const default = .shared_memory;
    };

    transmit_mode: TransmitMode = .detect,
    use_tmux_passthrough: ?bool = null,
    esc_char: []const u8 = "\x1b",
};

const name_prefix = "occulo-occulis-term-write";
pub fn printKittyImage(w: *Io.Writer, image: KittyImage, options: PrintOptions) !void {
    var new_options = options;
    if (new_options.use_tmux_passthrough == null)
        new_options.use_tmux_passthrough = std.process.hasNonEmptyEnvVarConstant("TMUX");
    if (new_options.use_tmux_passthrough.?)
        new_options.esc_char = "\x1b\x1b";

    return switch (new_options.transmit_mode) {
        .detect => {
            const transmit_mode: PrintOptions.TransmitMode = transmit_mode: {
                var stack = std.heap.stackFallback(256, Allocator.failing);
                const fba = stack.get();
                const env_var = std.process.getEnvVarOwned(fba, "KITTY_TRANSMIT_MODE") catch |err| switch (err) {
                    error.OutOfMemory, error.EnvironmentVariableNotFound => {
                        break :transmit_mode .default;
                    },
                    error.InvalidWtf8 => unreachable, // windows? lolnothx

                };

                if (std.ascii.eqlIgnoreCase(env_var, "direct")) break :transmit_mode .direct;
                if (std.ascii.eqlIgnoreCase(env_var, "shared_memory")) break :transmit_mode .shared_memory;

                log.debug("ignoring unrecognized KITTY_TRANSMIT_MODE={s}", .{env_var});
                break :transmit_mode .default;
            };
            new_options.transmit_mode = transmit_mode;
            return printKittyImage(w, image, new_options);
        },
        .direct => return printDirect(w, image, new_options),
        .shared_memory => return printShm(w, image, new_options),
    };
}

fn printDirect(w: *Io.Writer, image: KittyImage, options: PrintOptions) !void {
    const encode_len = std.base64.standard.Encoder.calcSize(image.buffer.len);
    const num_chunks = std.math.divCeil(usize, encode_len, 4096) catch unreachable;

    var offset: usize = 0;
    var chunk_idx: usize = 0;
    var buffer = image.buffer;
    while (buffer.len > 0) {
        var chunker = std.mem.window(u8, buffer, 3, 3);
        var written: Io.Limit = .limited(4096);
        var temp: [5]u8 = undefined;

        if (options.use_tmux_passthrough.?)
            try w.print("\x1bPtmux;", .{});

        if (chunk_idx == 0) {
            try w.print("{s}_Gi={},f={f},s={},v={},p=1,m=1,q=2;", .{
                options.esc_char,
                image.id,
                image.color_space,
                image.width,
                image.height,
            });
        } else {
            try w.print("{s}_Gm={s},q=2;", .{ options.esc_char, if (chunk_idx < num_chunks - 1) "1" else "0" });
        }

        while (chunker.next()) |chunk| {
            const encoded = std.base64.standard.Encoder.encode(&temp, chunk);
            if (written.subtract(encoded.len)) |new_limit| {
                try w.writeAll(encoded);
                written = new_limit;
                offset += chunk.len;
                continue;
            }

            break;
        }

        try w.print("{s}\\", .{options.esc_char});
        if (options.use_tmux_passthrough.?)
            try w.print("\x1b\\", .{});

        chunk_idx += 1;
        buffer = image.buffer[offset..];
    }

    if (options.use_tmux_passthrough.?)
        try w.print("\x1bPtmux;", .{});

    try w.print("{s}_Ga=p,i={},p=1,q=2;{s}\\", .{ options.esc_char, image.id, options.esc_char });

    if (options.use_tmux_passthrough.?)
        try w.print("\x1b\\", .{});
}

fn printShm(w: *Io.Writer, image: KittyImage, options: PrintOptions) !void {
    var name_buf: [std.Io.Dir.max_name_bytes]u8 = undefined;
    const name = std.fmt.bufPrintZ(&name_buf, name_prefix ++ "-{}", .{image.buffer.len}) catch |err| switch (err) {
        error.NoSpaceLeft => unreachable,
    };

    log.debug("printing kitty image with shm name={s}", .{name});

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
    if (options.use_tmux_passthrough.?)
        try w.print("\x1bPtmux;", .{});

    try w.print("{s}_Ga=T,f={f},i={},s={},v={},t=s,q=2;{b64}{s}\\", .{
        options.esc_char,
        image.color_space,
        image.id,
        image.width,
        image.height,
        name,
        options.esc_char,
    });

    if (options.use_tmux_passthrough.?)
        try w.print("\x1b\\", .{});
}

pub fn deleteKittyImages(w: *Io.Writer) !void {
    try w.writeAll("\x1b_Ga=d,d=A\x1b\\");
}
