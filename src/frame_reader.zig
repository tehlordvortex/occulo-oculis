const std = @import("std");
const Allocator = std.mem.Allocator;
const Io = std.Io;
const Threaded = Io.Threaded;
const net = std.Io.net;
const http = std.http;
const assert = std.debug.assert;

const lib = @import("./lib.zig");
const v4l = lib.v4l;
const turbojpeg = lib.turbojpeg;

const util = @import("util.zig");
const HaltFlag = util.HaltFlag;
const panicErr = util.panicErr;

const Logging = @import("Logging.zig");
const Term = @import("Term.zig");

test {
    _ = lib;
    _ = util;
    _ = Logging;
    _ = Term;
}

var threaded: Threaded = .init_single_threaded;
pub const std_options: std.Options = .{
    .logFn = Logging.logFn,
    .logTerminalMode = Logging.logTerminalMode,
};
pub const std_options_debug_threaded_io = &threaded;
pub const std_options_debug_io = threaded.io();

pub fn main(init: std.process.Init.Minimal) !void {
    var gpa: std.heap.GeneralPurposeAllocator(.{}) = .init;
    gpa.backing_allocator = std.heap.c_allocator;
    defer std.debug.assert(gpa.deinit() == .ok);
    const allocator = gpa.allocator();

    threaded = .init(allocator, .{
        .environ = init.environ,
    });
    defer threaded = .init_single_threaded;
    defer threaded.deinit();
    const io = threaded.io();

    var arena: std.heap.ArenaAllocator = .init(allocator);
    defer arena.deinit();

    var environ_map = try init.environ.createMap(arena.allocator());
    const full_init: std.process.Init = .{
        .gpa = allocator,
        .io = io,
        .arena = &arena,
        .minimal = init,
        .environ_map = &environ_map,
        .preopens = try .init(arena.allocator()),
    };

    try Logging.init(full_init, .{ .path = "frame_reader.log" });

    defer Logging.deinit();

    HaltFlag.init(full_init);
    defer HaltFlag.deinit();

    try Term.init(full_init);
    defer Term.deinit();

    var future = try io.concurrent(juicyMain, .{full_init});
    HaltFlag.event.waitUncancelable(io);
    try future.cancel(io);
}

fn juicyMain(init: std.process.Init) !void {
    const allocator, const io = .{ init.gpa, init.io };
    defer HaltFlag.event.set(io);

    const tessdata_prefix = init.environ_map.get("TESSDATA_PREFIX") orelse return error.MissingTessdataPrefix;
    const tessdata_prefix_z = try init.arena.allocator().dupeZ(u8, tessdata_prefix);
    const exporter_url = init.environ_map.get("EXPORTER_URL") orelse return error.MissingExporterUrl;

    var tesseract = try lib.tesseract.init(tessdata_prefix_z);
    defer tesseract.deinit();

    var client: http.Client = .{ .allocator = allocator, .io = io };
    defer client.deinit();

    try client.initDefaultProxies(init.arena.allocator(), init.environ_map);

    var future = io.async(
        runClient,
        .{
            allocator,
            io,
            &client,
            &tesseract,
            exporter_url,
        },
    );
    try future.await(io);
}

fn runClient(
    allocator: Allocator,
    io: Io,
    client: *http.Client,
    tesseract: *lib.tesseract,
    exporter_url: []const u8,
) !void {
    _ = tesseract;

    defer HaltFlag.event.set(io);

    var redir_buffer: [8 * 1024]u8 = undefined;
    var stream_buffer: [8 * 1024]u8 = undefined;
    var stdout_buffer: [1024]u8 = undefined;

    var stdout = Io.File.stdout().writer(io, &stdout_buffer);

    const stream_url = try std.fmt.allocPrint(allocator, "{s}/stream", .{exporter_url});
    defer allocator.free(stream_url);
    const stream_uri = try std.Uri.parse(stream_url);

    // var resizable_buffer: std.Io.Writer.Allocating = try .initCapacity(allocator, stream_buffer.len);
    // defer resizable_buffer.deinit();
    var req = try client.request(.GET, stream_uri, .{});
    defer req.deinit();
    try req.sendBodiless();

    var res = try req.receiveHead(&redir_buffer);
    var reader = res.reader(&stream_buffer);
    if (res.head.status != .ok) {
        const body = try reader.allocRemaining(allocator, .unlimited);
        defer allocator.free(body);

        std.log.err("request failed uri={f} status={t} body={s}", .{ stream_uri, res.head.status, body });
        return error.RequestFailed;
    }

    std.log.info("connected to stream uri={f}", .{stream_uri});

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();

    defer {
        const prev_cancel_prot = io.swapCancelProtection(.blocked);
        defer _ = io.swapCancelProtection(prev_cancel_prot);

        Term.deleteKittyImages(&stdout.interface) catch unreachable;
        stdout.interface.flush() catch unreachable;
    }

    const image_id = Term.KittyImage.nextId(io);
    try Term.clear(&stdout.interface);

    while (true) {
        defer _ = arena.reset(.retain_capacity);

        var buffer: std.ArrayList(u8) = .empty;
        var head_size: usize = 0;
        var head_parser: std.http.HeadParser = .{};
        while (head_parser.state != .finished) {
            try reader.fillMore();
            const size = head_parser.feed(reader.buffered());
            const bytes = reader.take(size) catch unreachable; // at least size bytes are available to read
            try buffer.appendSlice(arena.allocator(), bytes);
            head_size += size;
        }
        const header_buffer = buffer.items;

        var split = std.mem.splitSequence(u8, header_buffer, "\r\n");
        const content_length = content_length: {
            var length: ?usize = null;

            while (split.next()) |line| {
                if (line.len == 0) break :content_length length;

                var header_split = std.mem.splitScalar(u8, line, ':');
                const name = header_split.first();
                var value = header_split.next() orelse {
                    std.log.err("header value missing header={s}", .{name});
                    return error.InvalidHeadersReceived;
                };
                value = std.mem.trim(u8, value, " \t");

                if (std.ascii.eqlIgnoreCase(name, "content-type")) {
                    if (!std.ascii.eqlIgnoreCase(value, "image/jpeg")) {
                        std.log.err("unexpected content-type={s}", .{value});
                        return error.InvalidContentType;
                    }
                    continue;
                }

                if (std.ascii.eqlIgnoreCase(name, "content-length")) {
                    length = try std.fmt.parseUnsigned(usize, value, 10);
                    continue;
                }
            }

            return error.InvalidHeaders; // missing final empty line
        };
        if (content_length == null) return error.ContentLengthMissing;

        const expected_end_delimiter = "\r\n--frame\r\n";
        const frame = try reader.readAlloc(arena.allocator(), content_length.?);
        const end = try reader.take(expected_end_delimiter.len);
        if (!std.mem.eql(u8, end, expected_end_delimiter)) {
            std.log.err("received unexpected frame delimiter expected={s} received={s}", .{ expected_end_delimiter, end });
            return error.MissingFrameDelimiter;
        }

        const image = try turbojpeg.decompress(arena.allocator(), frame, .RGB);

        const kitty_image: Term.KittyImage = .{ .id = image_id, .buffer = image.buffer, .width = image.width, .height = image.height };
        try Term.moveCursorHome(&stdout.interface);
        try Term.printKittyImage(&stdout.interface, kitty_image, .{});
        try stdout.interface.flush();
    }
}
