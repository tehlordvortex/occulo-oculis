pub const c = @import("lib/c.zig");

pub const jpeg = @import("lib/jpeg.zig");
pub const v4l2 = @import("lib/v4l2.zig");
pub const tesseract = @import("lib/tess.zig");
pub const turbojpeg = @import("lib/turbojpeg.zig");
pub const leptonica = @import("lib/leptonica.zig");

pub const EPOLL = struct {
    pub const CTL_ADD: u32 = @intCast(c.EPOLL_CTL_ADD);
    pub const CTL_DEL: u32 = @intCast(c.EPOLL_CTL_DEL);

    pub const IN: u32 = @intCast(c.EPOLLIN);
};
