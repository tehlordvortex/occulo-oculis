const std = @import("std");
const c = @import("c.zig");
const Io = std.Io;
const Allocator = std.mem.Allocator;

const Self = @This();

const log = std.log.scoped(.turbojpeg);

pub const Buffer = struct {
    ptr: ?*anyopaque = null,
    len: usize = 0,

    pub fn bytes(self: *const Buffer) []const u8 {
        std.debug.assert(self.ptr != null);

        const base: [*c]u8 = @ptrCast(self.ptr);
        return base[0..self.len];
    }

    pub fn alloc(size: usize) Allocator.Error!Buffer {
        const ptr = c.tj3Alloc(size);
        if (ptr == null) return error.OutOfMemory;
        return .{ .ptr = ptr, .len = size };
    }

    pub fn deinit(self: *const Buffer) void {
        if (self.ptr != null) {
            c.tj3Free(self.ptr);
        }
    }
};

pub const PixelFormat = enum(c_int) {
    RGB = c.TJPF_RGB,
    GRAY = c.TJPF_GRAY,

    pub fn size(fmt: PixelFormat) u3 {
        return switch (fmt) {
            .RGB => 3,
            .GRAY => 1,
        };
    }
};

pub const DecompressedImage = struct {
    buffer: []u8,
    width: usize,
    height: usize,
};
pub fn decompress(allocator: Allocator, image: []const u8, pixel_format: PixelFormat) !DecompressedImage {
    const handle = c.tj3Init(c.TJINIT_DECOMPRESS);
    defer c.tj3Destroy(handle);

    if (c.tj3DecompressHeader(handle, image.ptr, image.len) != 0) {
        log.err("{s}", .{c.tj3GetErrorStr(handle)});
        return error.DecompressHeaderFailed;
    }

    const width = c.tj3Get(handle, c.TJPARAM_JPEGWIDTH);
    const height = c.tj3Get(handle, c.TJPARAM_JPEGHEIGHT);
    const pitch = pixel_format.size() * width;

    var mem = try allocator.alloc(u8, @intCast(pitch * height));
    errdefer allocator.free(mem);

    if (c.tj3Decompress8(
        handle,
        image.ptr,
        image.len,
        mem.ptr,
        pitch,
        @intFromEnum(pixel_format),
    ) != 0) {
        log.err("{s}", .{c.tj3GetErrorStr(handle)});
        return error.DecompressFailed;
    }

    return .{
        .buffer = mem,
        .width = @intCast(width),
        .height = @intCast(height),
    };
}

pub const CompressOptions = struct {
    width: usize,
    height: usize,
    pixel_format: PixelFormat,
    output_pixel_format: PixelFormat,
    quality: u7 = 95,
    lossless: ?bool = null,
};

pub fn compress(image: []const u8, options: CompressOptions) !Buffer {
    const handle = try initCompress(options);
    defer c.tj3Destroy(handle);

    var output: Buffer = .{};
    const pitch: i32 = @intCast(options.pixel_format.size() * options.width);
    if (c.tj3Compress8(
        handle,
        image.ptr,
        @intCast(options.width),
        pitch,
        @intCast(options.height),
        @intFromEnum(options.pixel_format),
        @ptrCast(&output.ptr),
        &output.len,
    ) != 0) {
        log.err("{s}", .{c.tj3GetErrorStr(handle)});
        return error.CompressFailed;
    }

    if (output.ptr == null) {
        return error.OutOfMemory;
    }

    return output;
}

pub fn compressThenStream(writer: *Io.Writer, image: []const u8, options: CompressOptions) !void {
    var buffer = try compress(image, options);
    defer buffer.deinit();

    try writer.writeAll(buffer.bytes());
}

fn initCompress(options: CompressOptions) !c.tjhandle {
    const handle = c.tj3Init(c.TJINIT_COMPRESS);
    errdefer c.tj3Destroy(handle);

    if (c.tj3Set(handle, c.TJPARAM_SUBSAMP, c.TJSAMP_444) != 0) {
        log.err("{s}", .{c.tj3GetErrorStr(handle)});
        return error.ConfigureSubsamplingFailed;
    }

    if (c.tj3Set(handle, c.TJPARAM_QUALITY, options.quality) != 0) {
        log.err("{s}", .{c.tj3GetErrorStr(handle)});
        return error.InvalidQuality;
    }

    if (options.lossless) |lossless| {
        if (c.tj3Set(handle, c.TJPARAM_LOSSLESS, @intFromBool(lossless)) != 0) {
            log.err("{s}", .{c.tj3GetErrorStr(handle)});
            return error.ConfigureLosslessFailed;
        }
    }

    return handle;
}
