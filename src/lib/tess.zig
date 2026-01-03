const std = @import("std");
const c = @import("c.zig");
const leptonica = @import("leptonica.zig");

handle: ?*c.struct_TessBaseAPI,

const Self = @This();

pub fn init(tessdata_prefix: [:0]const u8) !Self {
    leptonica.init();

    const handle = c.TessBaseAPICreate();
    errdefer c.TessBaseAPIDelete(handle);

    if (c.TessBaseAPIInit3(handle, tessdata_prefix, "eng") != 0) {
        return error.InitFailed;
    }

    return .{ .handle = handle };
}

pub fn deinit(self: *Self) void {
    c.TessBaseAPIEnd(self.handle);
    c.TessBaseAPIDelete(self.handle);
}

pub fn recognize(self: *Self, allocator: std.mem.Allocator, image: []const u8) ![]const u8 {
    var pix = c.pixReadMem(image.ptr, image.len);
    if (pix == null) {
        return error.ReadImageFailed;
    }
    defer c.pixDestroy(&pix);

    c.TessBaseAPISetImage2(self.handle, pix);
    if (c.TessBaseAPIRecognize(self.handle, null) != 0) {
        return error.RecognizeFailed;
    }

    const c_ptr = c.TessBaseAPIGetUTF8Text(self.handle);
    defer c.TessDeleteText(c_ptr);

    const out_str = try allocator.dupe(u8, std.mem.span(c_ptr));
    return out_str;
}
