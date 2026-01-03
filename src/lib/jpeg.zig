const std = @import("std");
const c = @import("c.zig");

const log_scope = .libjpeg;
const log = std.log.scoped(log_scope);

// var jerr: c.jpeg_error_mgr = std.mem.zeroes(c.jpeg_error_mgr);

const Self = @This();

pub const HEADER = [_]u8{ 0xFF, 0xD8 };
pub const TRAILER = [_]u8{ 0xFF, 0xD9 };

const ErrorHandler = struct {
    jerr: c.jpeg_error_mgr = std.mem.zeroes(c.jpeg_error_mgr),
    setjmp_buffer: c.jmp_buf = std.mem.zeroes(c.jmp_buf),

    fn init() ErrorHandler {
        var self: ErrorHandler = .{};
        _ = c.jpeg_std_error(&self.jerr);
        self.jerr.error_exit = &errorExit;
        self.jerr.output_message = &outputMessage;
        return self;
    }

    inline fn checkFatalError(self: *ErrorHandler) bool {
        return c.setjmp(&self.setjmp_buffer) == 1;
    }
};

// TODO: the err log causes this to fail
test ErrorHandler {
    var dc_info = std.mem.zeroes(c.jpeg_decompress_struct);
    var err_handler: ErrorHandler = .init();
    dc_info.err = &err_handler.jerr;
    if (err_handler.checkFatalError()) {
        return;
    }

    errorExit(@ptrCast(&dc_info));
    return error.TestFailed;
}

pub fn init() !void {
    // _ = c.jpeg_std_error(&Self.jerr);
    // Self.jerr.error_exit = &errorExit;
    // Self.jerr.output_message = &outputMessage;
    return;
}

fn errorExit(common: [*c]c.jpeg_common_struct) callconv(.c) void {
    outputMessage(common);

    const jerr: *c.jpeg_error_mgr = @ptrCast(@alignCast(common.*.err));
    const mgr: *ErrorHandler = @fieldParentPtr("jerr", jerr);
    c.longjmp(&mgr.setjmp_buffer, 1);
}

fn outputMessage(common: [*c]c.jpeg_common_struct) callconv(.c) void {
    var msg_buffer: [c.JMSG_LENGTH_MAX]u8 = undefined;
    const formatMessage = common.*.err.*.format_message.?;
    formatMessage(common, &msg_buffer);
    log.err("{s}", .{msg_buffer});
}

pub fn decompress(allocator: std.mem.Allocator, image: []const u8) ![]u8 {
    var dc_info = std.mem.zeroes(c.jpeg_decompress_struct);
    var err_handler: ErrorHandler = .init();
    dc_info.err = &err_handler.jerr;

    var mem: ?[]u8 = null;
    errdefer if (mem) |bytes| allocator.free(bytes);

    c.jpeg_create_decompress(&dc_info);
    defer c.jpeg_destroy_decompress(&dc_info);
    errdefer c.jpeg_abort_decompress(&dc_info);

    // All resources that may need to be cleaned up in case of an error must
    // go above this line
    if (err_handler.checkFatalError()) {
        return error.FatalError;
    }

    c.jpeg_mem_src(&dc_info, image.ptr, image.len);
    if (c.jpeg_read_header(&dc_info, c.TRUE) != c.JPEG_HEADER_OK) {
        return error.ReadHeaderFailed;
    }
    c.jpeg_calc_output_dimensions(&dc_info);

    const scanline_width = dc_info.output_width * @as(c.JDIMENSION, @intCast(dc_info.output_components));
    const num_scanlines = dc_info.output_height;

    mem = try allocator.alloc(u8, scanline_width * num_scanlines);
    if (c.jpeg_start_decompress(&dc_info) != c.TRUE) {
        return error.StartDecompressFailed;
    }

    while (dc_info.output_scanline < num_scanlines) {
        const start = dc_info.output_scanline * scanline_width;
        const end = start + scanline_width;
        const scanline = mem[start..end];
        var scanlines = [_][*c]u8{scanline.ptr};
        if (c.jpeg_read_scanlines(&dc_info, &scanlines, 1) < 1) {
            return error.ReadScanlinesFailed;
        }
    }

    if (c.jpeg_finish_decompress(&dc_info) != c.TRUE) {
        return error.FinishDecompressFailed;
    }

    return mem;
}

pub const ColorSpace = enum(c_uint) {
    RGB = c.JCS_RGB,
    Grayscale = c.JCS_GRAYSCALE,
};

pub const CompressOptions = struct {
    image: []const u8,
    width: usize,
    height: usize,
    input_components: usize = 3,
    input_color_space: ColorSpace = .RGB,
    output_components: ?usize = null,
    output_color_space: ?ColorSpace = null,
};

pub fn compress(allocator: std.mem.Allocator, options: CompressOptions) ![]u8 {
    var mem = try allocator.alloc(u8, options.image.len);
    errdefer allocator.free(mem);

    var c_info = std.mem.zeroes(c.jpeg_compress_struct);
    var err_handler: ErrorHandler = .init();
    c_info.err = &err_handler.jerr;

    c.jpeg_create_compress(&c_info);
    defer c.jpeg_destroy_compress(&c_info);
    errdefer c.jpeg_abort_compress(&c_info);

    // All resources that may need to be cleaned up in case of an error must
    // go above this line
    if (err_handler.checkFatalError()) {
        return error.FatalError;
    }

    var mem_ptr: [*c]u8 = mem.ptr;
    var out_len: usize = undefined;
    c_info.image_width = @intCast(options.width);
    c_info.image_height = @intCast(options.height);
    c_info.input_components = @intCast(options.input_components);
    c_info.in_color_space = @intFromEnum(options.input_color_space);
    c.jpeg_set_defaults(&c_info);

    if (options.output_components) |output_components| {
        c_info.num_components = @intCast(output_components);
    }

    if (options.output_color_space) |output_color_space| {
        c_info.jpeg_color_space = @intFromEnum(output_color_space);
    }

    c.jpeg_mem_dest(&c_info, &mem_ptr, &out_len);
    c.jpeg_start_compress(&c_info, c.TRUE);

    const scanline_width = options.width * options.input_components;
    const num_scanlines = options.height;

    while (c_info.next_scanline < num_scanlines) {
        const start = c_info.next_scanline * scanline_width;
        const end = start + scanline_width;
        const scanline: [*c]u8 = @constCast(options.image[start..end].ptr);
        var scanlines = [_][*c]u8{scanline};
        if (c.jpeg_write_scanlines(&c_info, &scanlines, 1) < 1) {
            return error.WriteScanlinesFailed;
        }
    }

    c.jpeg_finish_compress(&c_info);
    if (!allocator.resize(mem, out_len)) {
        std.log.debug("jpeg.compress: resize failed, reallocating", .{});
        mem = try allocator.realloc(mem, out_len);
    }

    return mem[0..out_len];
}
