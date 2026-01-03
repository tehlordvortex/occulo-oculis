const std = @import("std");
const c = @import("../lib.zig").c;

const log = std.log.scoped(.leptonica);

var init_once = std.once(struct {
    fn init() void {
        c.leptSetStderrHandler(&leptStderrHandler);
    }
}.init);

/// Threadsafe
pub fn init() void {
    init_once.call();
}

fn leptStderrHandler(msg: [*c]const u8) callconv(.c) void {
    const str = std.mem.span(msg);
    log.err("{s}", .{std.mem.trimEnd(u8, str, "\n")});
}
