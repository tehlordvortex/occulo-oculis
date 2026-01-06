const std = @import("std");
const linux = std.os.linux;
const posix = std.posix;
const heap = std.heap;
const mem = std.mem;
const Allocator = mem.Allocator;
const Io = std.Io;
const assert = std.debug.assert;

const c = @import("../lib.zig").c;
const util = @import("../util.zig");

const BUFFER_COUNT = 2;
const log_scope = .v4l2;
const log = std.log.scoped(log_scope);
const native_endian = @import("builtin").target.cpu.arch.endian();

allocator: mem.Allocator,
io: std.Io,
file: std.Io.File,
path: []const u8,

cap: c.v4l2_capability = mem.zeroes(c.v4l2_capability),
cropcap: ?c.v4l2_cropcap = null,
all_v4l2_buffers: [BUFFER_COUNT]c.v4l2_buffer = @splat(undefined),
v4l2_buffers: []c.v4l2_buffer = &.{},
all_buffers: [BUFFER_COUNT][]align(heap.page_size_min) const u8 = @splat(undefined),
buffers: [][]align(heap.page_size_min) const u8 = &.{},

const Self = @This();
const PollEnum = enum { file };

pub const FourCC = packed struct(u32) {
    a: u8,
    b: u8,
    c: u8,
    d: u8,

    pub fn fromStr(comptime str: []const u8) FourCC {
        assert(str.len == 4);

        const cc: FourCC = std.mem.bytesToValue(FourCC, str);
        return switch (native_endian) {
            .little => cc,
            .big => @byteSwap(cc),
        };
    }

    pub fn endian(self: FourCC, endianness: std.builtin.Endian) u32 {
        const cc: u32 = @bitCast(self);
        switch (endianness) {
            .little => return cc,
            .big => return @byteSwap(cc),
        }
    }

    pub fn nativeEndian(self: FourCC) u32 {
        return self.endian(native_endian);
    }

    pub fn format(self: FourCC, w: *Io.Writer) Io.Writer.Error!void {
        try w.print("{s}", .{std.mem.asBytes(&self)});
    }
};

pub fn open(allocator: Allocator, io: Io, path: []const u8) !Self {
    var file = try Io.Dir.cwd().openFile(io, path, .{
        .mode = .read_write,
    });
    errdefer file.close(io);

    const owned_path = try allocator.dupe(u8, path);
    errdefer allocator.free(owned_path);

    var self = Self{
        .allocator = allocator,
        .io = io,
        .file = file,
        .path = owned_path,
    };

    try self.xioctl(c.VIDIOC_QUERYCAP, &self.cap);

    if ((self.cap.capabilities & c.V4L2_CAP_VIDEO_CAPTURE) == 0) {
        return error.VideoCaptureUnsupported;
    }

    if ((self.cap.capabilities & c.V4L2_CAP_STREAMING) == 0) {
        return error.StreamingUnsupported;
    }

    check_cropcap: {
        // const prev_cancel_prot = self.io.swapCancelProtection(.blocked);
        // defer _ = self.io.swapCancelProtection(prev_cancel_prot);

        var cropcap = mem.zeroes(c.v4l2_cropcap);
        cropcap.type = c.V4L2_BUF_TYPE_VIDEO_CAPTURE;

        self.xioctl(c.VIDIOC_CROPCAP, &cropcap) catch break :check_cropcap;

        var crop = mem.zeroes(c.v4l2_crop);
        crop.type = c.V4L2_BUF_TYPE_VIDEO_CAPTURE;
        crop.c = cropcap.defrect;
        self.xioctl(c.VIDIOC_S_CROP, &crop) catch break :check_cropcap;

        self.cropcap = cropcap;
    }

    log.debug("opened camera={s} driver={s} version={} card={s} cropcap={any}", .{
        path,
        self.cap.driver,
        self.cap.version,
        self.cap.card,
        self.cropcap,
    });
    return self;
}

pub fn deinit(self: *Self) void {
    self.releaseBuffers();

    self.allocator.free(self.path);
    self.file.close(self.io);
}

// pub const PixelFormat = enum(FourCC) {
//     MJPEG = FourCC.from("MJPG"),
//     YUYV = FourCC.from(""),
//     H264 = c.V4L2_PIX_FMT_H264,

//     pub fn fromRaw(raw: c_uint) !PixelFormat {
//         return switch (raw) {
//             c.V4L2_PIX_FMT_MJPEG, c.V4L2_PIX_FMT_YUYV, c.V4L2_PIX_FMT_H264 => @enumFromInt(raw),
//             else => error.UnknownPixelFormat,
//         };
//     }
// };

pub const FormatDescription = struct {
    pixel_format: FourCC,
    description: []const u8,
    flags: packed struct {
        compressed: bool,
    },
};

pub fn getFormats(self: *Self, allocator: mem.Allocator) ![]FormatDescription {
    var list: std.ArrayList(FormatDescription) = .empty;
    errdefer list.deinit(allocator);

    var idx: c_uint = 0;
    while (true) {
        defer idx += 1;

        var desc = mem.zeroes(c.v4l2_fmtdesc);
        desc.type = c.V4L2_BUF_TYPE_VIDEO_CAPTURE;
        desc.index = idx;

        self.xioctl(c.VIDIOC_ENUM_FMT, &desc) catch break;
        if (desc.pixelformat <= 0) {
            // Sometimes, the iooctl fails, othertimes it just doesn't.
            // i dont know why.
            break;
        }

        const desc_ptr: [*:0]u8 = @ptrCast(@alignCast(&desc.description));
        const fd: FormatDescription = .{
            .pixel_format = @bitCast(desc.pixelformat),
            .description = std.mem.span(desc_ptr),
            .flags = .{
                .compressed = (desc.flags & c.V4L2_FMT_FLAG_COMPRESSED) != 0,
            },
        };
        try list.append(allocator, fd);

        log.debug("discovered format: {f} camera={s} desc={s} flags={}", .{
            fd.pixel_format,
            self.path,
            fd.description,
            fd.flags,
        });
    }

    return list.toOwnedSlice(allocator);
}

pub const FormatRequest = struct {
    pixel_format: FourCC,
    width: usize,
    height: usize,
};

pub fn setFormat(self: *Self, req: FormatRequest) !FormatRequest {
    var fmt = mem.zeroes(c.v4l2_format);
    fmt.type = c.V4L2_BUF_TYPE_VIDEO_CAPTURE;
    fmt.fmt.pix.pixelformat = @bitCast(req.pixel_format);
    fmt.fmt.pix.width = @intCast(req.width);
    fmt.fmt.pix.height = @intCast(req.height);
    fmt.fmt.pix.field = c.V4L2_FIELD_INTERLACED;

    self.xioctl(c.VIDIOC_S_FMT, &fmt) catch return error.SetFormatFailed;
    if (fmt.fmt.pix.width != req.width or fmt.fmt.pix.height != req.height) {
        return error.InvalidDimensions;
    }

    var out_req = req;
    out_req.width = @intCast(fmt.fmt.pix.width);
    out_req.height = @intCast(fmt.fmt.pix.height);
    return out_req;
}

pub fn requestAndQueueBuffers(self: *Self) !c_uint {
    var buffer_count: c_uint = BUFFER_COUNT;
    var rq_buffers = mem.zeroes(c.v4l2_requestbuffers);
    rq_buffers.type = c.V4L2_BUF_TYPE_VIDEO_CAPTURE;
    rq_buffers.count = buffer_count;
    rq_buffers.memory = c.V4L2_MEMORY_MMAP;
    self.xioctl(c.VIDIOC_REQBUFS, &rq_buffers) catch return error.RequestBuffersFailed;
    buffer_count = rq_buffers.count;
    errdefer self.releaseBuffers();

    for (0..buffer_count) |idx| {
        var v_buffer = mem.zeroes(c.v4l2_buffer);
        v_buffer.type = c.V4L2_BUF_TYPE_VIDEO_CAPTURE;
        v_buffer.memory = c.V4L2_MEMORY_MMAP;
        v_buffer.index = @intCast(idx);

        self.xioctl(c.VIDIOC_QUERYBUF, &v_buffer) catch return error.QueryBufferFailed;
        self.all_buffers[idx] = try posix.mmap(
            null,
            v_buffer.length,
            posix.PROT.READ | posix.PROT.WRITE,
            .{ .TYPE = .SHARED },
            self.file.handle,
            v_buffer.m.offset,
        );
        self.all_v4l2_buffers[idx] = v_buffer;

        self.buffers = self.all_buffers[0 .. idx + 1];
        self.v4l2_buffers = self.all_v4l2_buffers[0 .. idx + 1];
    }

    for (self.v4l2_buffers) |v_buffer| {
        try self.queueBuffer(v_buffer);
    }

    return buffer_count;
}

fn queueBuffer(self: *Self, v_buffer: c.v4l2_buffer) !void {
    self.xioctl(c.VIDIOC_QBUF, @constCast(&v_buffer)) catch return error.QueueBufferFailed;
}

fn dequeueBuffer(self: *Self) !c.v4l2_buffer {
    var v_buffer = mem.zeroes(c.v4l2_buffer);
    v_buffer.type = c.V4L2_BUF_TYPE_VIDEO_CAPTURE;
    v_buffer.memory = c.V4L2_MEMORY_MMAP;
    self.xioctl(c.VIDIOC_DQBUF, &v_buffer) catch return error.DequeueBufferFailed;
    return v_buffer;
}

pub fn releaseBuffers(self: *Self) void {
    for (self.buffers) |buffer| {
        posix.munmap(buffer);
    }
    self.buffers = &.{};
    self.all_buffers = @splat(undefined);

    var rq_buffers = mem.zeroes(c.v4l2_requestbuffers);
    rq_buffers.type = c.V4L2_BUF_TYPE_VIDEO_CAPTURE;
    rq_buffers.count = 0;
    rq_buffers.memory = c.V4L2_MEMORY_MMAP;
    self.xioctl(c.VIDIOC_REQBUFS, &rq_buffers) catch @panic("failed to release buffers");
}

pub fn startStreaming(self: *Self) !void {
    self.xioctl(c.VIDIOC_STREAMON, @constCast(&c.V4L2_BUF_TYPE_VIDEO_CAPTURE)) catch return error.StartStreamFailed;
    log.debug("started streaming camera={s}", .{self.path});
}

pub fn stopStreaming(self: *Self) !void {
    self.xioctl(c.VIDIOC_STREAMOFF, @constCast(&c.V4L2_BUF_TYPE_VIDEO_CAPTURE)) catch return error.StopStreamFailed;
    log.debug("stopped streaming camera={s}", .{self.path});
}

pub const Frame = struct {
    v4l: *Self,
    v_buffer: c.struct_v4l2_buffer,
    buffer: []const u8,

    pub fn deinit(self: *Frame) void {
        self.v4l.queueBuffer(self.v_buffer) catch |err| @panic(@errorName(err));
    }
};

pub fn nextFrame(self: *Self) !Frame {
    try self.io.checkCancel();

    var fds = [_]posix.pollfd{.{
        .fd = self.file.handle,
        .events = posix.POLL.IN,
        .revents = 0,
    }};

    {
        // const old_cancel_protect = self.io.swapCancelProtection(.blocked);
        // defer _ = self.io.swapCancelProtection(old_cancel_protect);

        _ = std.posix.ppoll(&fds, null, &util.HaltFlag.cancel_sigmask) catch |err| switch (err) {
            error.SignalInterrupt => return error.Canceled,
            else => std.debug.panic("v4l2: ppoll: unexpected error: {t}", .{err}),
        };
    }

    const v_buffer = try self.dequeueBuffer();
    const buffer = self.buffers[v_buffer.index];

    return .{ .v4l = self, .v_buffer = v_buffer, .buffer = buffer };
}

pub const Control = struct {
    query: c.v4l2_query_ext_ctrl,
    name: []const u8,
    disabled: bool,
};

pub fn getControls(self: *Self, allocator: Allocator) ![]Control {
    var list: std.ArrayList(Control) = .empty;
    errdefer list.deinit(allocator);

    var query_ctrl = mem.zeroes(c.v4l2_query_ext_ctrl);
    // query_ctrl.id = c.V4L2_CTRL_FLAG_NEXT_CTRL | c.V4L2_CTRL_FLAG_NEXT_COMPOUND;
    while (true) {
        log.debug("pre id={}", .{query_ctrl.id});
        query_ctrl.id |= c.V4L2_CTRL_FLAG_NEXT_CTRL;
        query_ctrl.id |= c.V4L2_CTRL_FLAG_NEXT_COMPOUND;
        log.debug("post id={}", .{query_ctrl.id});
        self.xioctl(c.VIDIOC_QUERY_EXT_CTRL, &query_ctrl) catch break;

        const name_ptr: [*:0]u8 = @ptrCast(@alignCast(&query_ctrl.name));
        const ctrl: Control = .{
            .query = query_ctrl,
            .name = std.mem.span(name_ptr),
            .disabled = query_ctrl.flags & c.V4L2_CTRL_FLAG_DISABLED != 0,
        };
        log.debug("found control camera={s} name={s} ctrl={}", .{ self.path, ctrl.name, ctrl });

        try list.append(allocator, ctrl);
    }

    return list.toOwnedSlice(allocator);
}

const IoctlError = error{IoctlFailed};

fn xioctl(self: *Self, request: u32, arg: *anyopaque) IoctlError!void {
    while (true) {
        // Did you know GNU libc and musl libc define ioctl differently, and
        // V4L2 ioctl requests don't fit within the `int` type musl expects?
        // Fun!
        // Need to use the syscall here.
        switch (posix.errno(linux.ioctl(self.file.handle, request, @intFromPtr(arg)))) {
            .SUCCESS => return,
            .INTR => continue,
            .AGAIN => continue,
            else => |e| return util.unexpectedErrno(log_scope, e) catch |err| switch (err) {
                error.Unexpected => return error.IoctlFailed,
            },
        }
    }
}
