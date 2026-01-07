const __root = @This();
pub const __builtin = @import("std").zig.c_translation.builtins;
pub const __helpers = @import("std").zig.c_translation.helpers;

pub const off_t = c_long;
pub const struct__IO_FILE = opaque {
    pub const fclose = __root.fclose;
    pub const feof = __root.feof;
    pub const ferror = __root.ferror;
    pub const fflush = __root.fflush;
    pub const clearerr = __root.clearerr;
    pub const fseek = __root.fseek;
    pub const ftell = __root.ftell;
    pub const rewind = __root.rewind;
    pub const fgetpos = __root.fgetpos;
    pub const fsetpos = __root.fsetpos;
    pub const fgetc = __root.fgetc;
    pub const getc = __root.getc;
    pub const fprintf = __root.fprintf;
    pub const vfprintf = __root.vfprintf;
    pub const fscanf = __root.fscanf;
    pub const vfscanf = __root.vfscanf;
    pub const setvbuf = __root.setvbuf;
    pub const setbuf = __root.setbuf;
    pub const pclose = __root.pclose;
    pub const fileno = __root.fileno;
    pub const fseeko = __root.fseeko;
    pub const ftello = __root.ftello;
    pub const flockfile = __root.flockfile;
    pub const ftrylockfile = __root.ftrylockfile;
    pub const funlockfile = __root.funlockfile;
    pub const getc_unlocked = __root.getc_unlocked;
    pub const setlinebuf = __root.setlinebuf;
    pub const setbuffer = __root.setbuffer;
    pub const fgetc_unlocked = __root.fgetc_unlocked;
    pub const fflush_unlocked = __root.fflush_unlocked;
    pub const clearerr_unlocked = __root.clearerr_unlocked;
    pub const feof_unlocked = __root.feof_unlocked;
    pub const ferror_unlocked = __root.ferror_unlocked;
    pub const fileno_unlocked = __root.fileno_unlocked;
    pub const getw = __root.getw;
    pub const fgetln = __root.fgetln;
    pub const pixReadStreamBmp = __root.pixReadStreamBmp;
    pub const pixWriteStreamBmp = __root.pixWriteStreamBmp;
    pub const boxaaReadStream = __root.boxaaReadStream;
    pub const boxaaWriteStream = __root.boxaaWriteStream;
    pub const boxaReadStream = __root.boxaReadStream;
    pub const boxaWriteStream = __root.boxaWriteStream;
    pub const boxPrintStreamInfo = __root.boxPrintStreamInfo;
    pub const l_byteaInitFromStream = __root.l_byteaInitFromStream;
    pub const l_byteaWriteStream = __root.l_byteaWriteStream;
    pub const ccbaWriteStream = __root.ccbaWriteStream;
    pub const ccbaReadStream = __root.ccbaReadStream;
    pub const pixcmapReadStream = __root.pixcmapReadStream;
    pub const pixcmapWriteStream = __root.pixcmapWriteStream;
    pub const dewarpReadStream = __root.dewarpReadStream;
    pub const dewarpWriteStream = __root.dewarpWriteStream;
    pub const dewarpaReadStream = __root.dewarpaReadStream;
    pub const dewarpaWriteStream = __root.dewarpaWriteStream;
    pub const dewarpaInfo = __root.dewarpaInfo;
    pub const l_dnaReadStream = __root.l_dnaReadStream;
    pub const l_dnaWriteStream = __root.l_dnaWriteStream;
    pub const l_dnaaReadStream = __root.l_dnaaReadStream;
    pub const l_dnaaWriteStream = __root.l_dnaaWriteStream;
    pub const fpixReadStream = __root.fpixReadStream;
    pub const fpixWriteStream = __root.fpixWriteStream;
    pub const dpixReadStream = __root.dpixReadStream;
    pub const dpixWriteStream = __root.dpixWriteStream;
    pub const fpixPrintStream = __root.fpixPrintStream;
    pub const pixReadStreamGif = __root.pixReadStreamGif;
    pub const pixWriteStreamGif = __root.pixWriteStreamGif;
    pub const lheapPrint = __root.lheapPrint;
    pub const freadHeaderJp2k = __root.freadHeaderJp2k;
    pub const fgetJp2kResolution = __root.fgetJp2kResolution;
    pub const pixReadStreamJp2k = __root.pixReadStreamJp2k;
    pub const pixWriteStreamJp2k = __root.pixWriteStreamJp2k;
    pub const pixReadStreamJpeg = __root.pixReadStreamJpeg;
    pub const freadHeaderJpeg = __root.freadHeaderJpeg;
    pub const fgetJpegResolution = __root.fgetJpegResolution;
    pub const fgetJpegComment = __root.fgetJpegComment;
    pub const pixWriteStreamJpeg = __root.pixWriteStreamJpeg;
    pub const kernelReadStream = __root.kernelReadStream;
    pub const kernelWriteStream = __root.kernelWriteStream;
    pub const numaReadStream = __root.numaReadStream;
    pub const numaWriteStream = __root.numaWriteStream;
    pub const numaaReadStream = __root.numaaReadStream;
    pub const numaaWriteStream = __root.numaaWriteStream;
    pub const pixWriteStreamPdf = __root.pixWriteStreamPdf;
    pub const pixPrintStreamInfo = __root.pixPrintStreamInfo;
    pub const pixaWriteStreamInfo = __root.pixaWriteStreamInfo;
    pub const pixaReadStream = __root.pixaReadStream;
    pub const pixaWriteStream = __root.pixaWriteStream;
    pub const pixaaReadStream = __root.pixaaReadStream;
    pub const pixaaWriteStream = __root.pixaaWriteStream;
    pub const pixacompReadStream = __root.pixacompReadStream;
    pub const pixacompWriteStream = __root.pixacompWriteStream;
    pub const pixacompWriteStreamInfo = __root.pixacompWriteStreamInfo;
    pub const pixcompWriteStreamInfo = __root.pixcompWriteStreamInfo;
    pub const pixReadStreamPng = __root.pixReadStreamPng;
    pub const freadHeaderPng = __root.freadHeaderPng;
    pub const fgetPngResolution = __root.fgetPngResolution;
    pub const fgetPngColormapInfo = __root.fgetPngColormapInfo;
    pub const pixWriteStreamPng = __root.pixWriteStreamPng;
    pub const pixReadStreamPnm = __root.pixReadStreamPnm;
    pub const freadHeaderPnm = __root.freadHeaderPnm;
    pub const pixWriteStreamPnm = __root.pixWriteStreamPnm;
    pub const pixWriteStreamAsciiPnm = __root.pixWriteStreamAsciiPnm;
    pub const pixWriteStreamPam = __root.pixWriteStreamPam;
    pub const pixWriteStreamPS = __root.pixWriteStreamPS;
    pub const ptaReadStream = __root.ptaReadStream;
    pub const ptaWriteStream = __root.ptaWriteStream;
    pub const ptaaReadStream = __root.ptaaReadStream;
    pub const ptaaWriteStream = __root.ptaaWriteStream;
    pub const lqueuePrint = __root.lqueuePrint;
    pub const l_rbtreePrint = __root.l_rbtreePrint;
    pub const pixReadStream = __root.pixReadStream;
    pub const findFileFormatStream = __root.findFileFormatStream;
    pub const fileFormatIsTiff = __root.fileFormatIsTiff;
    pub const recogReadStream = __root.recogReadStream;
    pub const recogWriteStream = __root.recogWriteStream;
    pub const recogShowContent = __root.recogShowContent;
    pub const sarrayReadStream = __root.sarrayReadStream;
    pub const sarrayWriteStream = __root.sarrayWriteStream;
    pub const selaReadStream = __root.selaReadStream;
    pub const selReadStream = __root.selReadStream;
    pub const selaWriteStream = __root.selaWriteStream;
    pub const selWriteStream = __root.selWriteStream;
    pub const pixReadStreamSpix = __root.pixReadStreamSpix;
    pub const freadHeaderSpix = __root.freadHeaderSpix;
    pub const pixWriteStreamSpix = __root.pixWriteStreamSpix;
    pub const lstackPrint = __root.lstackPrint;
    pub const pixReadStreamTiff = __root.pixReadStreamTiff;
    pub const pixWriteStreamTiff = __root.pixWriteStreamTiff;
    pub const pixWriteStreamTiffWA = __root.pixWriteStreamTiffWA;
    pub const fprintTiffInfo = __root.fprintTiffInfo;
    pub const tiffGetCount = __root.tiffGetCount;
    pub const getTiffResolution = __root.getTiffResolution;
    pub const freadHeaderTiff = __root.freadHeaderTiff;
    pub const findTiffCompression = __root.findTiffCompression;
    pub const l_binaryReadStream = __root.l_binaryReadStream;
    pub const l_binaryReadSelectStream = __root.l_binaryReadSelectStream;
    pub const fnbytesInFile = __root.fnbytesInFile;
    pub const lept_fclose = __root.lept_fclose;
    pub const pixaWriteStreamWebPAnim = __root.pixaWriteStreamWebPAnim;
    pub const pixReadStreamWebP = __root.pixReadStreamWebP;
    pub const pixWriteStreamWebP = __root.pixWriteStreamWebP;
    pub const pixWriteStream = __root.pixWriteStream;
    pub const unlocked = __root.getc_unlocked;
    pub const byteaInitFromStream = __root.l_byteaInitFromStream;
    pub const byteaWriteStream = __root.l_byteaWriteStream;
    pub const dnaReadStream = __root.l_dnaReadStream;
    pub const dnaWriteStream = __root.l_dnaWriteStream;
    pub const dnaaReadStream = __root.l_dnaaReadStream;
    pub const dnaaWriteStream = __root.l_dnaaWriteStream;
    pub const rbtreePrint = __root.l_rbtreePrint;
    pub const binaryReadStream = __root.l_binaryReadStream;
    pub const binaryReadSelectStream = __root.l_binaryReadSelectStream;
};
pub const FILE = struct__IO_FILE;
pub const struct___va_list_tag_1 = extern struct {
    unnamed_0: c_uint = 0,
    unnamed_1: c_uint = 0,
    unnamed_2: ?*anyopaque = null,
    unnamed_3: ?*anyopaque = null,
};
pub const __builtin_va_list = [1]struct___va_list_tag_1;
pub const va_list = __builtin_va_list;
pub const __isoc_va_list = __builtin_va_list;
pub const union__G_fpos64_t = extern union {
    __opaque: [16]u8,
    __lldata: c_longlong,
    __align: f64,
};
pub const fpos_t = union__G_fpos64_t;
pub extern const stdin: ?*FILE;
pub extern const stdout: ?*FILE;
pub extern const stderr: ?*FILE;
pub extern fn fopen(noalias [*c]const u8, noalias [*c]const u8) ?*FILE;
pub extern fn freopen(noalias [*c]const u8, noalias [*c]const u8, noalias ?*FILE) ?*FILE;
pub extern fn fclose(?*FILE) c_int;
pub extern fn remove([*c]const u8) c_int;
pub extern fn rename([*c]const u8, [*c]const u8) c_int;
pub extern fn feof(?*FILE) c_int;
pub extern fn ferror(?*FILE) c_int;
pub extern fn fflush(?*FILE) c_int;
pub extern fn clearerr(?*FILE) void;
pub extern fn fseek(?*FILE, c_long, c_int) c_int;
pub extern fn ftell(?*FILE) c_long;
pub extern fn rewind(?*FILE) void;
pub extern fn fgetpos(noalias ?*FILE, noalias [*c]fpos_t) c_int;
pub extern fn fsetpos(?*FILE, [*c]const fpos_t) c_int;
pub extern fn fread(noalias ?*anyopaque, usize, usize, noalias ?*FILE) usize;
pub extern fn fwrite(noalias ?*const anyopaque, usize, usize, noalias ?*FILE) usize;
pub extern fn fgetc(?*FILE) c_int;
pub extern fn getc(?*FILE) c_int;
pub extern fn getchar() c_int;
pub extern fn ungetc(c_int, ?*FILE) c_int;
pub extern fn fputc(c_int, ?*FILE) c_int;
pub extern fn putc(c_int, ?*FILE) c_int;
pub extern fn putchar(c_int) c_int;
pub extern fn fgets(noalias [*c]u8, c_int, noalias ?*FILE) [*c]u8;
pub extern fn fputs(noalias [*c]const u8, noalias ?*FILE) c_int;
pub extern fn puts([*c]const u8) c_int;
pub extern fn printf(noalias [*c]const u8, ...) c_int;
pub extern fn fprintf(noalias ?*FILE, noalias [*c]const u8, ...) c_int;
pub extern fn sprintf(noalias [*c]u8, noalias [*c]const u8, ...) c_int;
pub extern fn snprintf(noalias [*c]u8, usize, noalias [*c]const u8, ...) c_int;
pub extern fn vprintf(noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vfprintf(noalias ?*FILE, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsprintf(noalias [*c]u8, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsnprintf(noalias [*c]u8, usize, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn scanf(noalias [*c]const u8, ...) c_int;
pub extern fn fscanf(noalias ?*FILE, noalias [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias [*c]const u8, noalias [*c]const u8, ...) c_int;
pub extern fn vscanf(noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vfscanf(noalias ?*FILE, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn vsscanf(noalias [*c]const u8, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn perror([*c]const u8) void;
pub extern fn setvbuf(noalias ?*FILE, noalias [*c]u8, c_int, usize) c_int;
pub extern fn setbuf(noalias ?*FILE, noalias [*c]u8) void;
pub extern fn tmpnam([*c]u8) [*c]u8;
pub extern fn tmpfile() ?*FILE;
pub extern fn fmemopen(noalias ?*anyopaque, usize, noalias [*c]const u8) ?*FILE;
pub extern fn open_memstream([*c][*c]u8, [*c]usize) ?*FILE;
pub extern fn fdopen(c_int, [*c]const u8) ?*FILE;
pub extern fn popen([*c]const u8, [*c]const u8) ?*FILE;
pub extern fn pclose(?*FILE) c_int;
pub extern fn fileno(?*FILE) c_int;
pub extern fn fseeko(?*FILE, off_t, c_int) c_int;
pub extern fn ftello(?*FILE) off_t;
pub extern fn dprintf(c_int, noalias [*c]const u8, ...) c_int;
pub extern fn vdprintf(c_int, noalias [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub extern fn flockfile(?*FILE) void;
pub extern fn ftrylockfile(?*FILE) c_int;
pub extern fn funlockfile(?*FILE) void;
pub extern fn getc_unlocked(?*FILE) c_int;
pub extern fn getchar_unlocked() c_int;
pub extern fn putc_unlocked(c_int, ?*FILE) c_int;
pub extern fn putchar_unlocked(c_int) c_int;
pub extern fn getdelim(noalias [*c][*c]u8, noalias [*c]usize, c_int, noalias ?*FILE) isize;
pub extern fn getline(noalias [*c][*c]u8, noalias [*c]usize, noalias ?*FILE) isize;
pub extern fn renameat(c_int, [*c]const u8, c_int, [*c]const u8) c_int;
pub extern fn ctermid([*c]u8) [*c]u8;
pub extern fn tempnam([*c]const u8, [*c]const u8) [*c]u8;
pub extern fn cuserid([*c]u8) [*c]u8;
pub extern fn setlinebuf(?*FILE) void;
pub extern fn setbuffer(?*FILE, [*c]u8, usize) void;
pub extern fn fgetc_unlocked(?*FILE) c_int;
pub extern fn fputc_unlocked(c_int, ?*FILE) c_int;
pub extern fn fflush_unlocked(?*FILE) c_int;
pub extern fn fread_unlocked(?*anyopaque, usize, usize, ?*FILE) usize;
pub extern fn fwrite_unlocked(?*const anyopaque, usize, usize, ?*FILE) usize;
pub extern fn clearerr_unlocked(?*FILE) void;
pub extern fn feof_unlocked(?*FILE) c_int;
pub extern fn ferror_unlocked(?*FILE) c_int;
pub extern fn fileno_unlocked(?*FILE) c_int;
pub extern fn getw(?*FILE) c_int;
pub extern fn putw(c_int, ?*FILE) c_int;
pub extern fn fgetln(?*FILE, [*c]usize) [*c]u8;
pub extern fn asprintf([*c][*c]u8, [*c]const u8, ...) c_int;
pub extern fn vasprintf([*c][*c]u8, [*c]const u8, [*c]struct___va_list_tag_1) c_int;
pub const JSAMPLE = u8;
pub const J12SAMPLE = c_short;
pub const J16SAMPLE = c_ushort;
pub const JCOEF = c_short;
pub const JOCTET = u8;
pub const UINT8 = u8;
pub const UINT16 = c_ushort;
pub const INT16 = c_short;
pub const INT32 = c_long;
pub const JDIMENSION = c_uint;
pub const boolean = c_int;
pub const JSAMPROW = [*c]JSAMPLE;
pub const JSAMPARRAY = [*c]JSAMPROW;
pub const JSAMPIMAGE = [*c]JSAMPARRAY;
pub const J12SAMPROW = [*c]J12SAMPLE;
pub const J12SAMPARRAY = [*c]J12SAMPROW;
pub const J12SAMPIMAGE = [*c]J12SAMPARRAY;
pub const J16SAMPROW = [*c]J16SAMPLE;
pub const J16SAMPARRAY = [*c]J16SAMPROW;
pub const J16SAMPIMAGE = [*c]J16SAMPARRAY;
pub const JBLOCK = [64]JCOEF;
pub const JBLOCKROW = [*c]JBLOCK;
pub const JBLOCKARRAY = [*c]JBLOCKROW;
pub const JBLOCKIMAGE = [*c]JBLOCKARRAY;
pub const JCOEFPTR = [*c]JCOEF;
pub const JQUANT_TBL = extern struct {
    quantval: [64]UINT16 = @import("std").mem.zeroes([64]UINT16),
    sent_table: boolean = 0,
};
pub const JHUFF_TBL = extern struct {
    bits: [17]UINT8 = @import("std").mem.zeroes([17]UINT8),
    huffval: [256]UINT8 = @import("std").mem.zeroes([256]UINT8),
    sent_table: boolean = 0,
};
pub const jpeg_component_info = extern struct {
    component_id: c_int = 0,
    component_index: c_int = 0,
    h_samp_factor: c_int = 0,
    v_samp_factor: c_int = 0,
    quant_tbl_no: c_int = 0,
    dc_tbl_no: c_int = 0,
    ac_tbl_no: c_int = 0,
    width_in_blocks: JDIMENSION = 0,
    height_in_blocks: JDIMENSION = 0,
    DCT_h_scaled_size: c_int = 0,
    DCT_v_scaled_size: c_int = 0,
    downsampled_width: JDIMENSION = 0,
    downsampled_height: JDIMENSION = 0,
    component_needed: boolean = 0,
    MCU_width: c_int = 0,
    MCU_height: c_int = 0,
    MCU_blocks: c_int = 0,
    MCU_sample_width: c_int = 0,
    last_col_width: c_int = 0,
    last_row_height: c_int = 0,
    quant_table: [*c]JQUANT_TBL = null,
    dct_table: ?*anyopaque = null,
};
pub const jpeg_scan_info = extern struct {
    comps_in_scan: c_int = 0,
    component_index: [4]c_int = @import("std").mem.zeroes([4]c_int),
    Ss: c_int = 0,
    Se: c_int = 0,
    Ah: c_int = 0,
    Al: c_int = 0,
};
pub const struct_jpeg_marker_struct = extern struct {
    next: jpeg_saved_marker_ptr = null,
    marker: UINT8 = 0,
    original_length: c_uint = 0,
    data_length: c_uint = 0,
    data: [*c]JOCTET = null,
};
pub const jpeg_saved_marker_ptr = [*c]struct_jpeg_marker_struct;
pub const JCS_UNKNOWN: c_int = 0;
pub const JCS_GRAYSCALE: c_int = 1;
pub const JCS_RGB: c_int = 2;
pub const JCS_YCbCr: c_int = 3;
pub const JCS_CMYK: c_int = 4;
pub const JCS_YCCK: c_int = 5;
pub const JCS_EXT_RGB: c_int = 6;
pub const JCS_EXT_RGBX: c_int = 7;
pub const JCS_EXT_BGR: c_int = 8;
pub const JCS_EXT_BGRX: c_int = 9;
pub const JCS_EXT_XBGR: c_int = 10;
pub const JCS_EXT_XRGB: c_int = 11;
pub const JCS_EXT_RGBA: c_int = 12;
pub const JCS_EXT_BGRA: c_int = 13;
pub const JCS_EXT_ABGR: c_int = 14;
pub const JCS_EXT_ARGB: c_int = 15;
pub const JCS_RGB565: c_int = 16;
pub const J_COLOR_SPACE = c_uint;
pub const JDCT_ISLOW: c_int = 0;
pub const JDCT_IFAST: c_int = 1;
pub const JDCT_FLOAT: c_int = 2;
pub const J_DCT_METHOD = c_uint;
pub const JDITHER_NONE: c_int = 0;
pub const JDITHER_ORDERED: c_int = 1;
pub const JDITHER_FS: c_int = 2;
pub const J_DITHER_MODE = c_uint;
pub const j_common_ptr = [*c]struct_jpeg_common_struct;
const union_unnamed_2 = extern union {
    i: [8]c_int,
    s: [80]u8,
};
pub const struct_jpeg_error_mgr = extern struct {
    error_exit: ?*const fn (cinfo: j_common_ptr) callconv(.c) void = null,
    emit_message: ?*const fn (cinfo: j_common_ptr, msg_level: c_int) callconv(.c) void = null,
    output_message: ?*const fn (cinfo: j_common_ptr) callconv(.c) void = null,
    format_message: ?*const fn (cinfo: j_common_ptr, buffer: [*c]u8) callconv(.c) void = null,
    reset_error_mgr: ?*const fn (cinfo: j_common_ptr) callconv(.c) void = null,
    msg_code: c_int = 0,
    msg_parm: union_unnamed_2 = @import("std").mem.zeroes(union_unnamed_2),
    trace_level: c_int = 0,
    num_warnings: c_long = 0,
    jpeg_message_table: [*c]const [*c]const u8 = null,
    last_jpeg_message: c_int = 0,
    addon_message_table: [*c]const [*c]const u8 = null,
    first_addon_message: c_int = 0,
    last_addon_message: c_int = 0,
    pub const jpeg_std_error = __root.jpeg_std_error;
    pub const @"error" = __root.jpeg_std_error;
};
pub const struct_jvirt_sarray_control = opaque {};
pub const jvirt_sarray_ptr = ?*struct_jvirt_sarray_control;
pub const struct_jvirt_barray_control = opaque {};
pub const jvirt_barray_ptr = ?*struct_jvirt_barray_control;
pub const struct_jpeg_memory_mgr = extern struct {
    alloc_small: ?*const fn (cinfo: j_common_ptr, pool_id: c_int, sizeofobject: usize) callconv(.c) ?*anyopaque = null,
    alloc_large: ?*const fn (cinfo: j_common_ptr, pool_id: c_int, sizeofobject: usize) callconv(.c) ?*anyopaque = null,
    alloc_sarray: ?*const fn (cinfo: j_common_ptr, pool_id: c_int, samplesperrow: JDIMENSION, numrows: JDIMENSION) callconv(.c) JSAMPARRAY = null,
    alloc_barray: ?*const fn (cinfo: j_common_ptr, pool_id: c_int, blocksperrow: JDIMENSION, numrows: JDIMENSION) callconv(.c) JBLOCKARRAY = null,
    request_virt_sarray: ?*const fn (cinfo: j_common_ptr, pool_id: c_int, pre_zero: boolean, samplesperrow: JDIMENSION, numrows: JDIMENSION, maxaccess: JDIMENSION) callconv(.c) jvirt_sarray_ptr = null,
    request_virt_barray: ?*const fn (cinfo: j_common_ptr, pool_id: c_int, pre_zero: boolean, blocksperrow: JDIMENSION, numrows: JDIMENSION, maxaccess: JDIMENSION) callconv(.c) jvirt_barray_ptr = null,
    realize_virt_arrays: ?*const fn (cinfo: j_common_ptr) callconv(.c) void = null,
    access_virt_sarray: ?*const fn (cinfo: j_common_ptr, ptr: jvirt_sarray_ptr, start_row: JDIMENSION, num_rows: JDIMENSION, writable: boolean) callconv(.c) JSAMPARRAY = null,
    access_virt_barray: ?*const fn (cinfo: j_common_ptr, ptr: jvirt_barray_ptr, start_row: JDIMENSION, num_rows: JDIMENSION, writable: boolean) callconv(.c) JBLOCKARRAY = null,
    free_pool: ?*const fn (cinfo: j_common_ptr, pool_id: c_int) callconv(.c) void = null,
    self_destruct: ?*const fn (cinfo: j_common_ptr) callconv(.c) void = null,
    max_memory_to_use: c_long = 0,
    max_alloc_chunk: c_long = 0,
};
pub const struct_jpeg_progress_mgr = extern struct {
    progress_monitor: ?*const fn (cinfo: j_common_ptr) callconv(.c) void = null,
    pass_counter: c_long = 0,
    pass_limit: c_long = 0,
    completed_passes: c_int = 0,
    total_passes: c_int = 0,
};
pub const struct_jpeg_common_struct = extern struct {
    err: [*c]struct_jpeg_error_mgr = null,
    mem: [*c]struct_jpeg_memory_mgr = null,
    progress: [*c]struct_jpeg_progress_mgr = null,
    client_data: ?*anyopaque = null,
    is_decompressor: boolean = 0,
    global_state: c_int = 0,
    pub const jpeg_alloc_quant_table = __root.jpeg_alloc_quant_table;
    pub const jpeg_alloc_huff_table = __root.jpeg_alloc_huff_table;
    pub const jpeg_abort = __root.jpeg_abort;
    pub const jpeg_destroy = __root.jpeg_destroy;
    pub const table = __root.jpeg_alloc_quant_table;
    pub const abort = __root.jpeg_abort;
    pub const destroy = __root.jpeg_destroy;
};
pub const struct_jpeg_destination_mgr = extern struct {
    next_output_byte: [*c]JOCTET = null,
    free_in_buffer: usize = 0,
    init_destination: ?*const fn (cinfo: j_compress_ptr) callconv(.c) void = null,
    empty_output_buffer: ?*const fn (cinfo: j_compress_ptr) callconv(.c) boolean = null,
    term_destination: ?*const fn (cinfo: j_compress_ptr) callconv(.c) void = null,
};
pub const struct_jpeg_comp_master_3 = opaque {};
pub const struct_jpeg_c_main_controller_4 = opaque {};
pub const struct_jpeg_c_prep_controller_5 = opaque {};
pub const struct_jpeg_c_coef_controller_6 = opaque {};
pub const struct_jpeg_marker_writer_7 = opaque {};
pub const struct_jpeg_color_converter_8 = opaque {};
pub const struct_jpeg_downsampler_9 = opaque {};
pub const struct_jpeg_forward_dct_10 = opaque {};
pub const struct_jpeg_entropy_encoder_11 = opaque {};
pub const struct_jpeg_compress_struct = extern struct {
    err: [*c]struct_jpeg_error_mgr = null,
    mem: [*c]struct_jpeg_memory_mgr = null,
    progress: [*c]struct_jpeg_progress_mgr = null,
    client_data: ?*anyopaque = null,
    is_decompressor: boolean = 0,
    global_state: c_int = 0,
    dest: [*c]struct_jpeg_destination_mgr = null,
    image_width: JDIMENSION = 0,
    image_height: JDIMENSION = 0,
    input_components: c_int = 0,
    in_color_space: J_COLOR_SPACE = @import("std").mem.zeroes(J_COLOR_SPACE),
    input_gamma: f64 = 0,
    scale_num: c_uint = 0,
    scale_denom: c_uint = 0,
    jpeg_width: JDIMENSION = 0,
    jpeg_height: JDIMENSION = 0,
    data_precision: c_int = 0,
    num_components: c_int = 0,
    jpeg_color_space: J_COLOR_SPACE = @import("std").mem.zeroes(J_COLOR_SPACE),
    comp_info: [*c]jpeg_component_info = null,
    quant_tbl_ptrs: [4][*c]JQUANT_TBL = @import("std").mem.zeroes([4][*c]JQUANT_TBL),
    q_scale_factor: [4]c_int = @import("std").mem.zeroes([4]c_int),
    dc_huff_tbl_ptrs: [4][*c]JHUFF_TBL = @import("std").mem.zeroes([4][*c]JHUFF_TBL),
    ac_huff_tbl_ptrs: [4][*c]JHUFF_TBL = @import("std").mem.zeroes([4][*c]JHUFF_TBL),
    arith_dc_L: [16]UINT8 = @import("std").mem.zeroes([16]UINT8),
    arith_dc_U: [16]UINT8 = @import("std").mem.zeroes([16]UINT8),
    arith_ac_K: [16]UINT8 = @import("std").mem.zeroes([16]UINT8),
    num_scans: c_int = 0,
    scan_info: [*c]const jpeg_scan_info = null,
    raw_data_in: boolean = 0,
    arith_code: boolean = 0,
    optimize_coding: boolean = 0,
    CCIR601_sampling: boolean = 0,
    do_fancy_downsampling: boolean = 0,
    smoothing_factor: c_int = 0,
    dct_method: J_DCT_METHOD = @import("std").mem.zeroes(J_DCT_METHOD),
    restart_interval: c_uint = 0,
    restart_in_rows: c_int = 0,
    write_JFIF_header: boolean = 0,
    JFIF_major_version: UINT8 = 0,
    JFIF_minor_version: UINT8 = 0,
    density_unit: UINT8 = 0,
    X_density: UINT16 = 0,
    Y_density: UINT16 = 0,
    write_Adobe_marker: boolean = 0,
    next_scanline: JDIMENSION = 0,
    progressive_mode: boolean = 0,
    max_h_samp_factor: c_int = 0,
    max_v_samp_factor: c_int = 0,
    min_DCT_h_scaled_size: c_int = 0,
    min_DCT_v_scaled_size: c_int = 0,
    total_iMCU_rows: JDIMENSION = 0,
    comps_in_scan: c_int = 0,
    cur_comp_info: [4][*c]jpeg_component_info = @import("std").mem.zeroes([4][*c]jpeg_component_info),
    MCUs_per_row: JDIMENSION = 0,
    MCU_rows_in_scan: JDIMENSION = 0,
    blocks_in_MCU: c_int = 0,
    MCU_membership: [10]c_int = @import("std").mem.zeroes([10]c_int),
    Ss: c_int = 0,
    Se: c_int = 0,
    Ah: c_int = 0,
    Al: c_int = 0,
    block_size: c_int = 0,
    natural_order: [*c]const c_int = null,
    lim_Se: c_int = 0,
    master: ?*struct_jpeg_comp_master_3 = null,
    main: ?*struct_jpeg_c_main_controller_4 = null,
    prep: ?*struct_jpeg_c_prep_controller_5 = null,
    coef: ?*struct_jpeg_c_coef_controller_6 = null,
    marker: ?*struct_jpeg_marker_writer_7 = null,
    cconvert: ?*struct_jpeg_color_converter_8 = null,
    downsample: ?*struct_jpeg_downsampler_9 = null,
    fdct: ?*struct_jpeg_forward_dct_10 = null,
    entropy: ?*struct_jpeg_entropy_encoder_11 = null,
    script_space: [*c]jpeg_scan_info = null,
    script_space_size: c_int = 0,
    pub const jpeg_CreateCompress = __root.jpeg_CreateCompress;
    pub const jpeg_destroy_compress = __root.jpeg_destroy_compress;
    pub const jpeg_stdio_dest = __root.jpeg_stdio_dest;
    pub const jpeg_mem_dest = __root.jpeg_mem_dest;
    pub const jpeg_set_defaults = __root.jpeg_set_defaults;
    pub const jpeg_set_colorspace = __root.jpeg_set_colorspace;
    pub const jpeg_default_colorspace = __root.jpeg_default_colorspace;
    pub const jpeg_set_quality = __root.jpeg_set_quality;
    pub const jpeg_set_linear_quality = __root.jpeg_set_linear_quality;
    pub const jpeg_default_qtables = __root.jpeg_default_qtables;
    pub const jpeg_add_quant_table = __root.jpeg_add_quant_table;
    pub const jpeg_enable_lossless = __root.jpeg_enable_lossless;
    pub const jpeg_simple_progression = __root.jpeg_simple_progression;
    pub const jpeg_suppress_tables = __root.jpeg_suppress_tables;
    pub const jpeg_start_compress = __root.jpeg_start_compress;
    pub const jpeg_write_scanlines = __root.jpeg_write_scanlines;
    pub const jpeg12_write_scanlines = __root.jpeg12_write_scanlines;
    pub const jpeg16_write_scanlines = __root.jpeg16_write_scanlines;
    pub const jpeg_finish_compress = __root.jpeg_finish_compress;
    pub const jpeg_calc_jpeg_dimensions = __root.jpeg_calc_jpeg_dimensions;
    pub const jpeg_write_raw_data = __root.jpeg_write_raw_data;
    pub const jpeg12_write_raw_data = __root.jpeg12_write_raw_data;
    pub const jpeg_write_marker = __root.jpeg_write_marker;
    pub const jpeg_write_m_header = __root.jpeg_write_m_header;
    pub const jpeg_write_m_byte = __root.jpeg_write_m_byte;
    pub const jpeg_write_tables = __root.jpeg_write_tables;
    pub const jpeg_write_icc_profile = __root.jpeg_write_icc_profile;
    pub const jpeg_write_coefficients = __root.jpeg_write_coefficients;
    pub const jpeg_abort_compress = __root.jpeg_abort_compress;
    pub const CreateCompress = __root.jpeg_CreateCompress;
    pub const compress = __root.jpeg_destroy_compress;
    pub const defaults = __root.jpeg_set_defaults;
    pub const colorspace = __root.jpeg_set_colorspace;
    pub const quality = __root.jpeg_set_quality;
    pub const qtables = __root.jpeg_default_qtables;
    pub const table = __root.jpeg_add_quant_table;
    pub const lossless = __root.jpeg_enable_lossless;
    pub const progression = __root.jpeg_simple_progression;
    pub const tables = __root.jpeg_suppress_tables;
    pub const scanlines = __root.jpeg_write_scanlines;
    pub const dimensions = __root.jpeg_calc_jpeg_dimensions;
    pub const data = __root.jpeg_write_raw_data;
    pub const header = __root.jpeg_write_m_header;
    pub const byte = __root.jpeg_write_m_byte;
    pub const profile = __root.jpeg_write_icc_profile;
    pub const coefficients = __root.jpeg_write_coefficients;
};
pub const j_compress_ptr = [*c]struct_jpeg_compress_struct;
pub const struct_jpeg_source_mgr = extern struct {
    next_input_byte: [*c]const JOCTET = null,
    bytes_in_buffer: usize = 0,
    init_source: ?*const fn (cinfo: j_decompress_ptr) callconv(.c) void = null,
    fill_input_buffer: ?*const fn (cinfo: j_decompress_ptr) callconv(.c) boolean = null,
    skip_input_data: ?*const fn (cinfo: j_decompress_ptr, num_bytes: c_long) callconv(.c) void = null,
    resync_to_restart: ?*const fn (cinfo: j_decompress_ptr, desired: c_int) callconv(.c) boolean = null,
    term_source: ?*const fn (cinfo: j_decompress_ptr) callconv(.c) void = null,
};
pub const struct_jpeg_decomp_master_12 = opaque {};
pub const struct_jpeg_d_main_controller_13 = opaque {};
pub const struct_jpeg_d_coef_controller_14 = opaque {};
pub const struct_jpeg_d_post_controller_15 = opaque {};
pub const struct_jpeg_input_controller_16 = opaque {};
pub const struct_jpeg_marker_reader_17 = opaque {};
pub const struct_jpeg_entropy_decoder_18 = opaque {};
pub const struct_jpeg_inverse_dct_19 = opaque {};
pub const struct_jpeg_upsampler_20 = opaque {};
pub const struct_jpeg_color_deconverter_21 = opaque {};
pub const struct_jpeg_color_quantizer_22 = opaque {};
pub const struct_jpeg_decompress_struct = extern struct {
    err: [*c]struct_jpeg_error_mgr = null,
    mem: [*c]struct_jpeg_memory_mgr = null,
    progress: [*c]struct_jpeg_progress_mgr = null,
    client_data: ?*anyopaque = null,
    is_decompressor: boolean = 0,
    global_state: c_int = 0,
    src: [*c]struct_jpeg_source_mgr = null,
    image_width: JDIMENSION = 0,
    image_height: JDIMENSION = 0,
    num_components: c_int = 0,
    jpeg_color_space: J_COLOR_SPACE = @import("std").mem.zeroes(J_COLOR_SPACE),
    out_color_space: J_COLOR_SPACE = @import("std").mem.zeroes(J_COLOR_SPACE),
    scale_num: c_uint = 0,
    scale_denom: c_uint = 0,
    output_gamma: f64 = 0,
    buffered_image: boolean = 0,
    raw_data_out: boolean = 0,
    dct_method: J_DCT_METHOD = @import("std").mem.zeroes(J_DCT_METHOD),
    do_fancy_upsampling: boolean = 0,
    do_block_smoothing: boolean = 0,
    quantize_colors: boolean = 0,
    dither_mode: J_DITHER_MODE = @import("std").mem.zeroes(J_DITHER_MODE),
    two_pass_quantize: boolean = 0,
    desired_number_of_colors: c_int = 0,
    enable_1pass_quant: boolean = 0,
    enable_external_quant: boolean = 0,
    enable_2pass_quant: boolean = 0,
    output_width: JDIMENSION = 0,
    output_height: JDIMENSION = 0,
    out_color_components: c_int = 0,
    output_components: c_int = 0,
    rec_outbuf_height: c_int = 0,
    actual_number_of_colors: c_int = 0,
    colormap: JSAMPARRAY = null,
    output_scanline: JDIMENSION = 0,
    input_scan_number: c_int = 0,
    input_iMCU_row: JDIMENSION = 0,
    output_scan_number: c_int = 0,
    output_iMCU_row: JDIMENSION = 0,
    coef_bits: [*c][64]c_int = null,
    quant_tbl_ptrs: [4][*c]JQUANT_TBL = @import("std").mem.zeroes([4][*c]JQUANT_TBL),
    dc_huff_tbl_ptrs: [4][*c]JHUFF_TBL = @import("std").mem.zeroes([4][*c]JHUFF_TBL),
    ac_huff_tbl_ptrs: [4][*c]JHUFF_TBL = @import("std").mem.zeroes([4][*c]JHUFF_TBL),
    data_precision: c_int = 0,
    comp_info: [*c]jpeg_component_info = null,
    is_baseline: boolean = 0,
    progressive_mode: boolean = 0,
    arith_code: boolean = 0,
    arith_dc_L: [16]UINT8 = @import("std").mem.zeroes([16]UINT8),
    arith_dc_U: [16]UINT8 = @import("std").mem.zeroes([16]UINT8),
    arith_ac_K: [16]UINT8 = @import("std").mem.zeroes([16]UINT8),
    restart_interval: c_uint = 0,
    saw_JFIF_marker: boolean = 0,
    JFIF_major_version: UINT8 = 0,
    JFIF_minor_version: UINT8 = 0,
    density_unit: UINT8 = 0,
    X_density: UINT16 = 0,
    Y_density: UINT16 = 0,
    saw_Adobe_marker: boolean = 0,
    Adobe_transform: UINT8 = 0,
    CCIR601_sampling: boolean = 0,
    marker_list: jpeg_saved_marker_ptr = null,
    max_h_samp_factor: c_int = 0,
    max_v_samp_factor: c_int = 0,
    min_DCT_h_scaled_size: c_int = 0,
    min_DCT_v_scaled_size: c_int = 0,
    total_iMCU_rows: JDIMENSION = 0,
    sample_range_limit: [*c]JSAMPLE = null,
    comps_in_scan: c_int = 0,
    cur_comp_info: [4][*c]jpeg_component_info = @import("std").mem.zeroes([4][*c]jpeg_component_info),
    MCUs_per_row: JDIMENSION = 0,
    MCU_rows_in_scan: JDIMENSION = 0,
    blocks_in_MCU: c_int = 0,
    MCU_membership: [10]c_int = @import("std").mem.zeroes([10]c_int),
    Ss: c_int = 0,
    Se: c_int = 0,
    Ah: c_int = 0,
    Al: c_int = 0,
    block_size: c_int = 0,
    natural_order: [*c]const c_int = null,
    lim_Se: c_int = 0,
    unread_marker: c_int = 0,
    master: ?*struct_jpeg_decomp_master_12 = null,
    main: ?*struct_jpeg_d_main_controller_13 = null,
    coef: ?*struct_jpeg_d_coef_controller_14 = null,
    post: ?*struct_jpeg_d_post_controller_15 = null,
    inputctl: ?*struct_jpeg_input_controller_16 = null,
    marker: ?*struct_jpeg_marker_reader_17 = null,
    entropy: ?*struct_jpeg_entropy_decoder_18 = null,
    idct: ?*struct_jpeg_inverse_dct_19 = null,
    upsample: ?*struct_jpeg_upsampler_20 = null,
    cconvert: ?*struct_jpeg_color_deconverter_21 = null,
    cquantize: ?*struct_jpeg_color_quantizer_22 = null,
    pub const jpeg_CreateDecompress = __root.jpeg_CreateDecompress;
    pub const jpeg_destroy_decompress = __root.jpeg_destroy_decompress;
    pub const jpeg_stdio_src = __root.jpeg_stdio_src;
    pub const jpeg_mem_src = __root.jpeg_mem_src;
    pub const jpeg_read_header = __root.jpeg_read_header;
    pub const jpeg_start_decompress = __root.jpeg_start_decompress;
    pub const jpeg_read_scanlines = __root.jpeg_read_scanlines;
    pub const jpeg12_read_scanlines = __root.jpeg12_read_scanlines;
    pub const jpeg16_read_scanlines = __root.jpeg16_read_scanlines;
    pub const jpeg_skip_scanlines = __root.jpeg_skip_scanlines;
    pub const jpeg12_skip_scanlines = __root.jpeg12_skip_scanlines;
    pub const jpeg_crop_scanline = __root.jpeg_crop_scanline;
    pub const jpeg12_crop_scanline = __root.jpeg12_crop_scanline;
    pub const jpeg_finish_decompress = __root.jpeg_finish_decompress;
    pub const jpeg_read_raw_data = __root.jpeg_read_raw_data;
    pub const jpeg12_read_raw_data = __root.jpeg12_read_raw_data;
    pub const jpeg_has_multiple_scans = __root.jpeg_has_multiple_scans;
    pub const jpeg_start_output = __root.jpeg_start_output;
    pub const jpeg_finish_output = __root.jpeg_finish_output;
    pub const jpeg_input_complete = __root.jpeg_input_complete;
    pub const jpeg_new_colormap = __root.jpeg_new_colormap;
    pub const jpeg_consume_input = __root.jpeg_consume_input;
    pub const jpeg_core_output_dimensions = __root.jpeg_core_output_dimensions;
    pub const jpeg_calc_output_dimensions = __root.jpeg_calc_output_dimensions;
    pub const jpeg_save_markers = __root.jpeg_save_markers;
    pub const jpeg_set_marker_processor = __root.jpeg_set_marker_processor;
    pub const jpeg_read_coefficients = __root.jpeg_read_coefficients;
    pub const jpeg_copy_critical_parameters = __root.jpeg_copy_critical_parameters;
    pub const jpeg_abort_decompress = __root.jpeg_abort_decompress;
    pub const jpeg_resync_to_restart = __root.jpeg_resync_to_restart;
    pub const jpeg_read_icc_profile = __root.jpeg_read_icc_profile;
    pub const CreateDecompress = __root.jpeg_CreateDecompress;
    pub const decompress = __root.jpeg_destroy_decompress;
    pub const header = __root.jpeg_read_header;
    pub const scanlines = __root.jpeg_read_scanlines;
    pub const scanline = __root.jpeg_crop_scanline;
    pub const data = __root.jpeg_read_raw_data;
    pub const scans = __root.jpeg_has_multiple_scans;
    pub const output = __root.jpeg_start_output;
    pub const complete = __root.jpeg_input_complete;
    pub const input = __root.jpeg_consume_input;
    pub const dimensions = __root.jpeg_core_output_dimensions;
    pub const markers = __root.jpeg_save_markers;
    pub const processor = __root.jpeg_set_marker_processor;
    pub const coefficients = __root.jpeg_read_coefficients;
    pub const parameters = __root.jpeg_copy_critical_parameters;
    pub const restart = __root.jpeg_resync_to_restart;
    pub const profile = __root.jpeg_read_icc_profile;
};
pub const j_decompress_ptr = [*c]struct_jpeg_decompress_struct;
pub const jpeg_marker_parser_method = ?*const fn (cinfo: j_decompress_ptr) callconv(.c) boolean;
pub extern fn jpeg_std_error(err: [*c]struct_jpeg_error_mgr) [*c]struct_jpeg_error_mgr;
pub extern fn jpeg_CreateCompress(cinfo: j_compress_ptr, version: c_int, structsize: usize) void;
pub extern fn jpeg_CreateDecompress(cinfo: j_decompress_ptr, version: c_int, structsize: usize) void;
pub extern fn jpeg_destroy_compress(cinfo: j_compress_ptr) void;
pub extern fn jpeg_destroy_decompress(cinfo: j_decompress_ptr) void;
pub extern fn jpeg_stdio_dest(cinfo: j_compress_ptr, outfile: ?*FILE) void;
pub extern fn jpeg_stdio_src(cinfo: j_decompress_ptr, infile: ?*FILE) void;
pub extern fn jpeg_mem_dest(cinfo: j_compress_ptr, outbuffer: [*c][*c]u8, outsize: [*c]c_ulong) void;
pub extern fn jpeg_mem_src(cinfo: j_decompress_ptr, inbuffer: [*c]const u8, insize: c_ulong) void;
pub extern fn jpeg_set_defaults(cinfo: j_compress_ptr) void;
pub extern fn jpeg_set_colorspace(cinfo: j_compress_ptr, colorspace: J_COLOR_SPACE) void;
pub extern fn jpeg_default_colorspace(cinfo: j_compress_ptr) void;
pub extern fn jpeg_set_quality(cinfo: j_compress_ptr, quality: c_int, force_baseline: boolean) void;
pub extern fn jpeg_set_linear_quality(cinfo: j_compress_ptr, scale_factor: c_int, force_baseline: boolean) void;
pub extern fn jpeg_default_qtables(cinfo: j_compress_ptr, force_baseline: boolean) void;
pub extern fn jpeg_add_quant_table(cinfo: j_compress_ptr, which_tbl: c_int, basic_table: [*c]const c_uint, scale_factor: c_int, force_baseline: boolean) void;
pub extern fn jpeg_quality_scaling(quality: c_int) c_int;
pub extern fn jpeg_enable_lossless(cinfo: j_compress_ptr, predictor_selection_value: c_int, point_transform: c_int) void;
pub extern fn jpeg_simple_progression(cinfo: j_compress_ptr) void;
pub extern fn jpeg_suppress_tables(cinfo: j_compress_ptr, suppress: boolean) void;
pub extern fn jpeg_alloc_quant_table(cinfo: j_common_ptr) [*c]JQUANT_TBL;
pub extern fn jpeg_alloc_huff_table(cinfo: j_common_ptr) [*c]JHUFF_TBL;
pub extern fn jpeg_start_compress(cinfo: j_compress_ptr, write_all_tables: boolean) void;
pub extern fn jpeg_write_scanlines(cinfo: j_compress_ptr, scanlines: JSAMPARRAY, num_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg12_write_scanlines(cinfo: j_compress_ptr, scanlines: J12SAMPARRAY, num_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg16_write_scanlines(cinfo: j_compress_ptr, scanlines: J16SAMPARRAY, num_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg_finish_compress(cinfo: j_compress_ptr) void;
pub extern fn jpeg_calc_jpeg_dimensions(cinfo: j_compress_ptr) void;
pub extern fn jpeg_write_raw_data(cinfo: j_compress_ptr, data: JSAMPIMAGE, num_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg12_write_raw_data(cinfo: j_compress_ptr, data: J12SAMPIMAGE, num_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg_write_marker(cinfo: j_compress_ptr, marker: c_int, dataptr: [*c]const JOCTET, datalen: c_uint) void;
pub extern fn jpeg_write_m_header(cinfo: j_compress_ptr, marker: c_int, datalen: c_uint) void;
pub extern fn jpeg_write_m_byte(cinfo: j_compress_ptr, val: c_int) void;
pub extern fn jpeg_write_tables(cinfo: j_compress_ptr) void;
pub extern fn jpeg_write_icc_profile(cinfo: j_compress_ptr, icc_data_ptr: [*c]const JOCTET, icc_data_len: c_uint) void;
pub extern fn jpeg_read_header(cinfo: j_decompress_ptr, require_image: boolean) c_int;
pub extern fn jpeg_start_decompress(cinfo: j_decompress_ptr) boolean;
pub extern fn jpeg_read_scanlines(cinfo: j_decompress_ptr, scanlines: JSAMPARRAY, max_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg12_read_scanlines(cinfo: j_decompress_ptr, scanlines: J12SAMPARRAY, max_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg16_read_scanlines(cinfo: j_decompress_ptr, scanlines: J16SAMPARRAY, max_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg_skip_scanlines(cinfo: j_decompress_ptr, num_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg12_skip_scanlines(cinfo: j_decompress_ptr, num_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg_crop_scanline(cinfo: j_decompress_ptr, xoffset: [*c]JDIMENSION, width: [*c]JDIMENSION) void;
pub extern fn jpeg12_crop_scanline(cinfo: j_decompress_ptr, xoffset: [*c]JDIMENSION, width: [*c]JDIMENSION) void;
pub extern fn jpeg_finish_decompress(cinfo: j_decompress_ptr) boolean;
pub extern fn jpeg_read_raw_data(cinfo: j_decompress_ptr, data: JSAMPIMAGE, max_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg12_read_raw_data(cinfo: j_decompress_ptr, data: J12SAMPIMAGE, max_lines: JDIMENSION) JDIMENSION;
pub extern fn jpeg_has_multiple_scans(cinfo: j_decompress_ptr) boolean;
pub extern fn jpeg_start_output(cinfo: j_decompress_ptr, scan_number: c_int) boolean;
pub extern fn jpeg_finish_output(cinfo: j_decompress_ptr) boolean;
pub extern fn jpeg_input_complete(cinfo: j_decompress_ptr) boolean;
pub extern fn jpeg_new_colormap(cinfo: j_decompress_ptr) void;
pub extern fn jpeg_consume_input(cinfo: j_decompress_ptr) c_int;
pub extern fn jpeg_core_output_dimensions(cinfo: j_decompress_ptr) void;
pub extern fn jpeg_calc_output_dimensions(cinfo: j_decompress_ptr) void;
pub extern fn jpeg_save_markers(cinfo: j_decompress_ptr, marker_code: c_int, length_limit: c_uint) void;
pub extern fn jpeg_set_marker_processor(cinfo: j_decompress_ptr, marker_code: c_int, routine: jpeg_marker_parser_method) void;
pub extern fn jpeg_read_coefficients(cinfo: j_decompress_ptr) [*c]jvirt_barray_ptr;
pub extern fn jpeg_write_coefficients(cinfo: j_compress_ptr, coef_arrays: [*c]jvirt_barray_ptr) void;
pub extern fn jpeg_copy_critical_parameters(srcinfo: j_decompress_ptr, dstinfo: j_compress_ptr) void;
pub extern fn jpeg_abort_compress(cinfo: j_compress_ptr) void;
pub extern fn jpeg_abort_decompress(cinfo: j_decompress_ptr) void;
pub extern fn jpeg_abort(cinfo: j_common_ptr) void;
pub extern fn jpeg_destroy(cinfo: j_common_ptr) void;
pub extern fn jpeg_resync_to_restart(cinfo: j_decompress_ptr, desired: c_int) boolean;
pub extern fn jpeg_read_icc_profile(cinfo: j_decompress_ptr, icc_data_ptr: [*c][*c]JOCTET, icc_data_len: [*c]c_uint) boolean;
pub const ptrdiff_t = c_long;
pub const wchar_t = c_int;
pub const max_align_t = extern struct {
    __aro_max_align_ll: c_longlong = 0,
    __aro_max_align_ld: c_longdouble = 0,
};
pub const TJINIT_COMPRESS: c_int = 0;
pub const TJINIT_DECOMPRESS: c_int = 1;
pub const TJINIT_TRANSFORM: c_int = 2;
pub const enum_TJINIT = c_uint;
pub const TJSAMP_444: c_int = 0;
pub const TJSAMP_422: c_int = 1;
pub const TJSAMP_420: c_int = 2;
pub const TJSAMP_GRAY: c_int = 3;
pub const TJSAMP_440: c_int = 4;
pub const TJSAMP_411: c_int = 5;
pub const TJSAMP_441: c_int = 6;
pub const TJSAMP_UNKNOWN: c_int = -1;
pub const enum_TJSAMP = c_int;
pub const tjMCUWidth: [7]c_int = [7]c_int{
    8,
    16,
    16,
    8,
    8,
    32,
    8,
};
pub const tjMCUHeight: [7]c_int = [7]c_int{
    8,
    8,
    16,
    8,
    16,
    8,
    32,
};
pub const TJPF_RGB: c_int = 0;
pub const TJPF_BGR: c_int = 1;
pub const TJPF_RGBX: c_int = 2;
pub const TJPF_BGRX: c_int = 3;
pub const TJPF_XBGR: c_int = 4;
pub const TJPF_XRGB: c_int = 5;
pub const TJPF_GRAY: c_int = 6;
pub const TJPF_RGBA: c_int = 7;
pub const TJPF_BGRA: c_int = 8;
pub const TJPF_ABGR: c_int = 9;
pub const TJPF_ARGB: c_int = 10;
pub const TJPF_CMYK: c_int = 11;
pub const TJPF_UNKNOWN: c_int = -1;
pub const enum_TJPF = c_int;
pub const tjRedOffset: [12]c_int = [12]c_int{
    0,
    2,
    0,
    2,
    3,
    1,
    -@as(c_int, 1),
    0,
    2,
    3,
    1,
    -@as(c_int, 1),
};
pub const tjGreenOffset: [12]c_int = [12]c_int{
    1,
    1,
    1,
    1,
    2,
    2,
    -@as(c_int, 1),
    1,
    1,
    2,
    2,
    -@as(c_int, 1),
};
pub const tjBlueOffset: [12]c_int = [12]c_int{
    2,
    0,
    2,
    0,
    1,
    3,
    -@as(c_int, 1),
    2,
    0,
    1,
    3,
    -@as(c_int, 1),
};
pub const tjAlphaOffset: [12]c_int = [12]c_int{
    -@as(c_int, 1),
    -@as(c_int, 1),
    -@as(c_int, 1),
    -@as(c_int, 1),
    -@as(c_int, 1),
    -@as(c_int, 1),
    -@as(c_int, 1),
    3,
    3,
    0,
    0,
    -@as(c_int, 1),
};
pub const tjPixelSize: [12]c_int = [12]c_int{
    3,
    3,
    4,
    4,
    4,
    4,
    1,
    4,
    4,
    4,
    4,
    4,
};
pub const TJCS_RGB: c_int = 0;
pub const TJCS_YCbCr: c_int = 1;
pub const TJCS_GRAY: c_int = 2;
pub const TJCS_CMYK: c_int = 3;
pub const TJCS_YCCK: c_int = 4;
pub const enum_TJCS = c_uint;
pub const TJPARAM_STOPONWARNING: c_int = 0;
pub const TJPARAM_BOTTOMUP: c_int = 1;
pub const TJPARAM_NOREALLOC: c_int = 2;
pub const TJPARAM_QUALITY: c_int = 3;
pub const TJPARAM_SUBSAMP: c_int = 4;
pub const TJPARAM_JPEGWIDTH: c_int = 5;
pub const TJPARAM_JPEGHEIGHT: c_int = 6;
pub const TJPARAM_PRECISION: c_int = 7;
pub const TJPARAM_COLORSPACE: c_int = 8;
pub const TJPARAM_FASTUPSAMPLE: c_int = 9;
pub const TJPARAM_FASTDCT: c_int = 10;
pub const TJPARAM_OPTIMIZE: c_int = 11;
pub const TJPARAM_PROGRESSIVE: c_int = 12;
pub const TJPARAM_SCANLIMIT: c_int = 13;
pub const TJPARAM_ARITHMETIC: c_int = 14;
pub const TJPARAM_LOSSLESS: c_int = 15;
pub const TJPARAM_LOSSLESSPSV: c_int = 16;
pub const TJPARAM_LOSSLESSPT: c_int = 17;
pub const TJPARAM_RESTARTBLOCKS: c_int = 18;
pub const TJPARAM_RESTARTROWS: c_int = 19;
pub const TJPARAM_XDENSITY: c_int = 20;
pub const TJPARAM_YDENSITY: c_int = 21;
pub const TJPARAM_DENSITYUNITS: c_int = 22;
pub const TJPARAM_MAXMEMORY: c_int = 23;
pub const TJPARAM_MAXPIXELS: c_int = 24;
pub const TJPARAM_SAVEMARKERS: c_int = 25;
pub const enum_TJPARAM = c_uint;
pub const TJERR_WARNING: c_int = 0;
pub const TJERR_FATAL: c_int = 1;
pub const enum_TJERR = c_uint;
pub const TJXOP_NONE: c_int = 0;
pub const TJXOP_HFLIP: c_int = 1;
pub const TJXOP_VFLIP: c_int = 2;
pub const TJXOP_TRANSPOSE: c_int = 3;
pub const TJXOP_TRANSVERSE: c_int = 4;
pub const TJXOP_ROT90: c_int = 5;
pub const TJXOP_ROT180: c_int = 6;
pub const TJXOP_ROT270: c_int = 7;
pub const enum_TJXOP = c_uint;
pub const tjscalingfactor = extern struct {
    num: c_int = 0,
    denom: c_int = 0,
};
pub const tjregion = extern struct {
    x: c_int = 0,
    y: c_int = 0,
    w: c_int = 0,
    h: c_int = 0,
};
pub const TJUNCROPPED: tjregion = tjregion{
    .x = 0,
    .y = 0,
    .w = 0,
    .h = 0,
};
pub const struct_tjtransform = extern struct {
    r: tjregion = @import("std").mem.zeroes(tjregion),
    op: c_int = 0,
    options: c_int = 0,
    data: ?*anyopaque = null,
    customFilter: ?*const fn (coeffs: [*c]c_short, arrayRegion: tjregion, planeRegion: tjregion, componentID: c_int, transformID: c_int, transform: [*c]struct_tjtransform) callconv(.c) c_int = null,
};
pub const tjtransform = struct_tjtransform;
pub const tjhandle = ?*anyopaque;
pub const TJUNSCALED: tjscalingfactor = tjscalingfactor{
    .num = 1,
    .denom = 1,
};
pub extern fn tj3Init(initType: c_int) tjhandle;
pub extern fn tj3Destroy(handle: tjhandle) void;
pub extern fn tj3GetErrorStr(handle: tjhandle) [*c]u8;
pub extern fn tj3GetErrorCode(handle: tjhandle) c_int;
pub extern fn tj3Set(handle: tjhandle, param: c_int, value: c_int) c_int;
pub extern fn tj3Get(handle: tjhandle, param: c_int) c_int;
pub extern fn tj3Alloc(bytes: usize) ?*anyopaque;
pub extern fn tj3Free(buffer: ?*anyopaque) void;
pub extern fn tj3JPEGBufSize(width: c_int, height: c_int, jpegSubsamp: c_int) usize;
pub extern fn tj3YUVBufSize(width: c_int, @"align": c_int, height: c_int, subsamp: c_int) usize;
pub extern fn tj3YUVPlaneSize(componentID: c_int, width: c_int, stride: c_int, height: c_int, subsamp: c_int) usize;
pub extern fn tj3YUVPlaneWidth(componentID: c_int, width: c_int, subsamp: c_int) c_int;
pub extern fn tj3YUVPlaneHeight(componentID: c_int, height: c_int, subsamp: c_int) c_int;
pub extern fn tj3SetICCProfile(handle: tjhandle, iccBuf: [*c]u8, iccSize: usize) c_int;
pub extern fn tj3Compress8(handle: tjhandle, srcBuf: [*c]const u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, jpegBuf: [*c][*c]u8, jpegSize: [*c]usize) c_int;
pub extern fn tj3Compress12(handle: tjhandle, srcBuf: [*c]const c_short, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, jpegBuf: [*c][*c]u8, jpegSize: [*c]usize) c_int;
pub extern fn tj3Compress16(handle: tjhandle, srcBuf: [*c]const c_ushort, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, jpegBuf: [*c][*c]u8, jpegSize: [*c]usize) c_int;
pub extern fn tj3CompressFromYUVPlanes8(handle: tjhandle, srcPlanes: [*c]const [*c]const u8, width: c_int, strides: [*c]const c_int, height: c_int, jpegBuf: [*c][*c]u8, jpegSize: [*c]usize) c_int;
pub extern fn tj3CompressFromYUV8(handle: tjhandle, srcBuf: [*c]const u8, width: c_int, @"align": c_int, height: c_int, jpegBuf: [*c][*c]u8, jpegSize: [*c]usize) c_int;
pub extern fn tj3EncodeYUVPlanes8(handle: tjhandle, srcBuf: [*c]const u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, dstPlanes: [*c][*c]u8, strides: [*c]c_int) c_int;
pub extern fn tj3EncodeYUV8(handle: tjhandle, srcBuf: [*c]const u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, dstBuf: [*c]u8, @"align": c_int) c_int;
pub extern fn tj3DecompressHeader(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: usize) c_int;
pub extern fn tj3GetICCProfile(handle: tjhandle, iccBuf: [*c][*c]u8, iccSize: [*c]usize) c_int;
pub extern fn tj3GetScalingFactors(numScalingFactors: [*c]c_int) [*c]tjscalingfactor;
pub extern fn tj3SetScalingFactor(handle: tjhandle, scalingFactor: tjscalingfactor) c_int;
pub extern fn tj3SetCroppingRegion(handle: tjhandle, croppingRegion: tjregion) c_int;
pub extern fn tj3Decompress8(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: usize, dstBuf: [*c]u8, pitch: c_int, pixelFormat: c_int) c_int;
pub extern fn tj3Decompress12(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: usize, dstBuf: [*c]c_short, pitch: c_int, pixelFormat: c_int) c_int;
pub extern fn tj3Decompress16(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: usize, dstBuf: [*c]c_ushort, pitch: c_int, pixelFormat: c_int) c_int;
pub extern fn tj3DecompressToYUVPlanes8(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: usize, dstPlanes: [*c][*c]u8, strides: [*c]c_int) c_int;
pub extern fn tj3DecompressToYUV8(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: usize, dstBuf: [*c]u8, @"align": c_int) c_int;
pub extern fn tj3DecodeYUVPlanes8(handle: tjhandle, srcPlanes: [*c]const [*c]const u8, strides: [*c]const c_int, dstBuf: [*c]u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int) c_int;
pub extern fn tj3DecodeYUV8(handle: tjhandle, srcBuf: [*c]const u8, @"align": c_int, dstBuf: [*c]u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int) c_int;
pub extern fn tj3TransformBufSize(handle: tjhandle, transform: [*c]const tjtransform) usize;
pub extern fn tj3Transform(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: usize, n: c_int, dstBufs: [*c][*c]u8, dstSizes: [*c]usize, transforms: [*c]const tjtransform) c_int;
pub extern fn tj3LoadImage8(handle: tjhandle, filename: [*c]const u8, width: [*c]c_int, @"align": c_int, height: [*c]c_int, pixelFormat: [*c]c_int) [*c]u8;
pub extern fn tj3LoadImage12(handle: tjhandle, filename: [*c]const u8, width: [*c]c_int, @"align": c_int, height: [*c]c_int, pixelFormat: [*c]c_int) [*c]c_short;
pub extern fn tj3LoadImage16(handle: tjhandle, filename: [*c]const u8, width: [*c]c_int, @"align": c_int, height: [*c]c_int, pixelFormat: [*c]c_int) [*c]c_ushort;
pub extern fn tj3SaveImage8(handle: tjhandle, filename: [*c]const u8, buffer: [*c]const u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int) c_int;
pub extern fn tj3SaveImage12(handle: tjhandle, filename: [*c]const u8, buffer: [*c]const c_short, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int) c_int;
pub extern fn tj3SaveImage16(handle: tjhandle, filename: [*c]const u8, buffer: [*c]const c_ushort, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int) c_int;
pub extern fn TJBUFSIZE(width: c_int, height: c_int) c_ulong;
pub extern fn tjCompress(handle: tjhandle, srcBuf: [*c]u8, width: c_int, pitch: c_int, height: c_int, pixelSize: c_int, dstBuf: [*c]u8, compressedSize: [*c]c_ulong, jpegSubsamp: c_int, jpegQual: c_int, flags: c_int) c_int;
pub extern fn tjDecompress(handle: tjhandle, jpegBuf: [*c]u8, jpegSize: c_ulong, dstBuf: [*c]u8, width: c_int, pitch: c_int, height: c_int, pixelSize: c_int, flags: c_int) c_int;
pub extern fn tjDecompressHeader(handle: tjhandle, jpegBuf: [*c]u8, jpegSize: c_ulong, width: [*c]c_int, height: [*c]c_int) c_int;
pub extern fn tjDestroy(handle: tjhandle) c_int;
pub extern fn tjGetErrorStr() [*c]u8;
pub extern fn tjInitCompress() tjhandle;
pub extern fn tjInitDecompress() tjhandle;
pub extern fn TJBUFSIZEYUV(width: c_int, height: c_int, jpegSubsamp: c_int) c_ulong;
pub extern fn tjDecompressHeader2(handle: tjhandle, jpegBuf: [*c]u8, jpegSize: c_ulong, width: [*c]c_int, height: [*c]c_int, jpegSubsamp: [*c]c_int) c_int;
pub extern fn tjDecompressToYUV(handle: tjhandle, jpegBuf: [*c]u8, jpegSize: c_ulong, dstBuf: [*c]u8, flags: c_int) c_int;
pub extern fn tjEncodeYUV(handle: tjhandle, srcBuf: [*c]u8, width: c_int, pitch: c_int, height: c_int, pixelSize: c_int, dstBuf: [*c]u8, subsamp: c_int, flags: c_int) c_int;
pub extern fn tjAlloc(bytes: c_int) [*c]u8;
pub extern fn tjBufSize(width: c_int, height: c_int, jpegSubsamp: c_int) c_ulong;
pub extern fn tjBufSizeYUV(width: c_int, height: c_int, subsamp: c_int) c_ulong;
pub extern fn tjCompress2(handle: tjhandle, srcBuf: [*c]const u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, jpegBuf: [*c][*c]u8, jpegSize: [*c]c_ulong, jpegSubsamp: c_int, jpegQual: c_int, flags: c_int) c_int;
pub extern fn tjDecompress2(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: c_ulong, dstBuf: [*c]u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, flags: c_int) c_int;
pub extern fn tjEncodeYUV2(handle: tjhandle, srcBuf: [*c]u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, dstBuf: [*c]u8, subsamp: c_int, flags: c_int) c_int;
pub extern fn tjFree(buffer: [*c]u8) void;
pub extern fn tjGetScalingFactors(numscalingfactors: [*c]c_int) [*c]tjscalingfactor;
pub extern fn tjInitTransform() tjhandle;
pub extern fn tjTransform(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: c_ulong, n: c_int, dstBufs: [*c][*c]u8, dstSizes: [*c]c_ulong, transforms: [*c]tjtransform, flags: c_int) c_int;
pub extern fn tjBufSizeYUV2(width: c_int, @"align": c_int, height: c_int, subsamp: c_int) c_ulong;
pub extern fn tjCompressFromYUV(handle: tjhandle, srcBuf: [*c]const u8, width: c_int, @"align": c_int, height: c_int, subsamp: c_int, jpegBuf: [*c][*c]u8, jpegSize: [*c]c_ulong, jpegQual: c_int, flags: c_int) c_int;
pub extern fn tjCompressFromYUVPlanes(handle: tjhandle, srcPlanes: [*c][*c]const u8, width: c_int, strides: [*c]const c_int, height: c_int, subsamp: c_int, jpegBuf: [*c][*c]u8, jpegSize: [*c]c_ulong, jpegQual: c_int, flags: c_int) c_int;
pub extern fn tjDecodeYUV(handle: tjhandle, srcBuf: [*c]const u8, @"align": c_int, subsamp: c_int, dstBuf: [*c]u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, flags: c_int) c_int;
pub extern fn tjDecodeYUVPlanes(handle: tjhandle, srcPlanes: [*c][*c]const u8, strides: [*c]const c_int, subsamp: c_int, dstBuf: [*c]u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, flags: c_int) c_int;
pub extern fn tjDecompressHeader3(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: c_ulong, width: [*c]c_int, height: [*c]c_int, jpegSubsamp: [*c]c_int, jpegColorspace: [*c]c_int) c_int;
pub extern fn tjDecompressToYUV2(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: c_ulong, dstBuf: [*c]u8, width: c_int, @"align": c_int, height: c_int, flags: c_int) c_int;
pub extern fn tjDecompressToYUVPlanes(handle: tjhandle, jpegBuf: [*c]const u8, jpegSize: c_ulong, dstPlanes: [*c][*c]u8, width: c_int, strides: [*c]c_int, height: c_int, flags: c_int) c_int;
pub extern fn tjEncodeYUV3(handle: tjhandle, srcBuf: [*c]const u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, dstBuf: [*c]u8, @"align": c_int, subsamp: c_int, flags: c_int) c_int;
pub extern fn tjEncodeYUVPlanes(handle: tjhandle, srcBuf: [*c]const u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, dstPlanes: [*c][*c]u8, strides: [*c]c_int, subsamp: c_int, flags: c_int) c_int;
pub extern fn tjPlaneHeight(componentID: c_int, height: c_int, subsamp: c_int) c_int;
pub extern fn tjPlaneSizeYUV(componentID: c_int, width: c_int, stride: c_int, height: c_int, subsamp: c_int) c_ulong;
pub extern fn tjPlaneWidth(componentID: c_int, width: c_int, subsamp: c_int) c_int;
pub extern fn tjGetErrorCode(handle: tjhandle) c_int;
pub extern fn tjGetErrorStr2(handle: tjhandle) [*c]u8;
pub extern fn tjLoadImage(filename: [*c]const u8, width: [*c]c_int, @"align": c_int, height: [*c]c_int, pixelFormat: [*c]c_int, flags: c_int) [*c]u8;
pub extern fn tjSaveImage(filename: [*c]const u8, buffer: [*c]u8, width: c_int, pitch: c_int, height: c_int, pixelFormat: c_int, flags: c_int) c_int;
pub extern fn atoi([*c]const u8) c_int;
pub extern fn atol([*c]const u8) c_long;
pub extern fn atoll([*c]const u8) c_longlong;
pub extern fn atof([*c]const u8) f64;
pub extern fn strtof(noalias [*c]const u8, noalias [*c][*c]u8) f32;
pub extern fn strtod(noalias [*c]const u8, noalias [*c][*c]u8) f64;
pub extern fn strtold(noalias [*c]const u8, noalias [*c][*c]u8) c_longdouble;
pub extern fn strtol(noalias [*c]const u8, noalias [*c][*c]u8, c_int) c_long;
pub extern fn strtoul(noalias [*c]const u8, noalias [*c][*c]u8, c_int) c_ulong;
pub extern fn strtoll(noalias [*c]const u8, noalias [*c][*c]u8, c_int) c_longlong;
pub extern fn strtoull(noalias [*c]const u8, noalias [*c][*c]u8, c_int) c_ulonglong;
pub extern fn rand() c_int;
pub extern fn srand(c_uint) void;
pub extern fn malloc(usize) ?*anyopaque;
pub extern fn calloc(usize, usize) ?*anyopaque;
pub extern fn realloc(?*anyopaque, usize) ?*anyopaque;
pub extern fn free(?*anyopaque) void;
pub extern fn aligned_alloc(usize, usize) ?*anyopaque;
pub extern fn abort() noreturn;
pub extern fn atexit(?*const fn () callconv(.c) void) c_int;
pub extern fn exit(c_int) noreturn;
pub extern fn _Exit(c_int) noreturn;
pub extern fn at_quick_exit(?*const fn () callconv(.c) void) c_int;
pub extern fn quick_exit(c_int) noreturn;
pub extern fn getenv([*c]const u8) [*c]u8;
pub extern fn system([*c]const u8) c_int;
pub extern fn bsearch(?*const anyopaque, ?*const anyopaque, usize, usize, ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) ?*anyopaque;
pub extern fn qsort(?*anyopaque, usize, usize, ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int) void;
pub extern fn abs(c_int) c_int;
pub extern fn labs(c_long) c_long;
pub extern fn llabs(c_longlong) c_longlong;
pub const div_t = extern struct {
    quot: c_int = 0,
    rem: c_int = 0,
};
pub const ldiv_t = extern struct {
    quot: c_long = 0,
    rem: c_long = 0,
};
pub const lldiv_t = extern struct {
    quot: c_longlong = 0,
    rem: c_longlong = 0,
};
pub extern fn div(c_int, c_int) div_t;
pub extern fn ldiv(c_long, c_long) ldiv_t;
pub extern fn lldiv(c_longlong, c_longlong) lldiv_t;
pub extern fn mblen([*c]const u8, usize) c_int;
pub extern fn mbtowc(noalias [*c]wchar_t, noalias [*c]const u8, usize) c_int;
pub extern fn wctomb([*c]u8, wchar_t) c_int;
pub extern fn mbstowcs(noalias [*c]wchar_t, noalias [*c]const u8, usize) usize;
pub extern fn wcstombs(noalias [*c]u8, noalias [*c]const wchar_t, usize) usize;
pub extern fn __ctype_get_mb_cur_max() usize;
pub extern fn posix_memalign([*c]?*anyopaque, usize, usize) c_int;
pub extern fn setenv([*c]const u8, [*c]const u8, c_int) c_int;
pub extern fn unsetenv([*c]const u8) c_int;
pub extern fn mkstemp([*c]u8) c_int;
pub extern fn mkostemp([*c]u8, c_int) c_int;
pub extern fn mkdtemp([*c]u8) [*c]u8;
pub extern fn getsubopt([*c][*c]u8, [*c]const [*c]u8, [*c][*c]u8) c_int;
pub extern fn rand_r([*c]c_uint) c_int;
pub extern fn realpath(noalias [*c]const u8, noalias [*c]u8) [*c]u8;
pub extern fn random() c_long;
pub extern fn srandom(c_uint) void;
pub extern fn initstate(c_uint, [*c]u8, usize) [*c]u8;
pub extern fn setstate([*c]u8) [*c]u8;
pub extern fn putenv([*c]u8) c_int;
pub extern fn posix_openpt(c_int) c_int;
pub extern fn grantpt(c_int) c_int;
pub extern fn unlockpt(c_int) c_int;
pub extern fn ptsname(c_int) [*c]u8;
pub extern fn l64a(c_long) [*c]u8;
pub extern fn a64l([*c]const u8) c_long;
pub extern fn setkey([*c]const u8) void;
pub extern fn drand48() f64;
pub extern fn erand48([*c]c_ushort) f64;
pub extern fn lrand48() c_long;
pub extern fn nrand48([*c]c_ushort) c_long;
pub extern fn mrand48() c_long;
pub extern fn jrand48([*c]c_ushort) c_long;
pub extern fn srand48(c_long) void;
pub extern fn seed48([*c]c_ushort) [*c]c_ushort;
pub extern fn lcong48([*c]c_ushort) void;
pub extern fn alloca(usize) ?*anyopaque;
pub extern fn mktemp([*c]u8) [*c]u8;
pub extern fn mkstemps([*c]u8, c_int) c_int;
pub extern fn mkostemps([*c]u8, c_int, c_int) c_int;
pub extern fn valloc(usize) ?*anyopaque;
pub extern fn memalign(usize, usize) ?*anyopaque;
pub extern fn getloadavg([*c]f64, c_int) c_int;
pub extern fn clearenv() c_int;
pub extern fn reallocarray(?*anyopaque, usize, usize) ?*anyopaque;
pub extern fn qsort_r(?*anyopaque, usize, usize, ?*const fn (?*const anyopaque, ?*const anyopaque, ?*anyopaque) callconv(.c) c_int, ?*anyopaque) void;
pub const __gnuc_va_list = __builtin_va_list;
pub const intmax_t = c_long;
pub const uintmax_t = c_ulong;
pub const int_fast8_t = i8;
pub const int_fast64_t = i64;
pub const int_least8_t = i8;
pub const int_least16_t = i16;
pub const int_least32_t = i32;
pub const int_least64_t = i64;
pub const uint_fast8_t = u8;
pub const uint_fast64_t = u64;
pub const uint_least8_t = u8;
pub const uint_least16_t = u16;
pub const uint_least32_t = u32;
pub const uint_least64_t = u64;
pub const int_fast16_t = i32;
pub const int_fast32_t = i32;
pub const uint_fast16_t = u32;
pub const uint_fast32_t = u32;
pub const memory_order_relaxed: c_int = 0;
pub const memory_order_consume: c_int = 1;
pub const memory_order_acquire: c_int = 2;
pub const memory_order_release: c_int = 3;
pub const memory_order_acq_rel: c_int = 4;
pub const memory_order_seq_cst: c_int = 5;
pub const enum_memory_order = c_uint;
pub const memory_order = enum_memory_order;
pub extern fn atomic_thread_fence(memory_order) void;
pub extern fn atomic_signal_fence(memory_order) void; // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:97:37: warning: TODO support atomic type: '_Atomic(_Bool)'
pub const atomic_bool = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:97:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:99:37: warning: TODO support atomic type: '_Atomic(char)'
pub const atomic_char = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:99:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:100:37: warning: TODO support atomic type: '_Atomic(signed char)'
pub const atomic_schar = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:100:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:101:37: warning: TODO support atomic type: '_Atomic(unsigned char)'
pub const atomic_uchar = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:101:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:102:37: warning: TODO support atomic type: '_Atomic(short)'
pub const atomic_short = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:102:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:103:37: warning: TODO support atomic type: '_Atomic(unsigned short)'
pub const atomic_ushort = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:103:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:104:37: warning: TODO support atomic type: '_Atomic(int)'
pub const atomic_int = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:104:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:105:37: warning: TODO support atomic type: '_Atomic(unsigned int)'
pub const atomic_uint = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:105:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:106:37: warning: TODO support atomic type: '_Atomic(long)'
pub const atomic_long = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:106:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:107:37: warning: TODO support atomic type: '_Atomic(unsigned long)'
pub const atomic_ulong = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:107:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:108:37: warning: TODO support atomic type: '_Atomic(long long)'
pub const atomic_llong = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:108:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:109:37: warning: TODO support atomic type: '_Atomic(unsigned long long)'
pub const atomic_ullong = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:109:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:113:37: warning: TODO support atomic type: '_Atomic(unsigned short)'
pub const atomic_char16_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:113:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:114:37: warning: TODO support atomic type: '_Atomic(unsigned int)'
pub const atomic_char32_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:114:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:115:37: warning: TODO support atomic type: '_Atomic(int)'
pub const atomic_wchar_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:115:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:116:37: warning: TODO support atomic type: '_Atomic(signed char)'
pub const atomic_int_least8_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:116:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:117:37: warning: TODO support atomic type: '_Atomic(unsigned char)'
pub const atomic_uint_least8_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:117:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:118:37: warning: TODO support atomic type: '_Atomic(short)'
pub const atomic_int_least16_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:118:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:119:37: warning: TODO support atomic type: '_Atomic(unsigned short)'
pub const atomic_uint_least16_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:119:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:120:37: warning: TODO support atomic type: '_Atomic(int)'
pub const atomic_int_least32_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:120:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:121:37: warning: TODO support atomic type: '_Atomic(unsigned int)'
pub const atomic_uint_least32_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:121:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:122:37: warning: TODO support atomic type: '_Atomic(long)'
pub const atomic_int_least64_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:122:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:123:37: warning: TODO support atomic type: '_Atomic(unsigned long)'
pub const atomic_uint_least64_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:123:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:124:37: warning: TODO support atomic type: '_Atomic(signed char)'
pub const atomic_int_fast8_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:124:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:125:37: warning: TODO support atomic type: '_Atomic(unsigned char)'
pub const atomic_uint_fast8_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:125:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:126:37: warning: TODO support atomic type: '_Atomic(int)'
pub const atomic_int_fast16_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:126:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:127:37: warning: TODO support atomic type: '_Atomic(unsigned int)'
pub const atomic_uint_fast16_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:127:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:128:37: warning: TODO support atomic type: '_Atomic(int)'
pub const atomic_int_fast32_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:128:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:129:37: warning: TODO support atomic type: '_Atomic(unsigned int)'
pub const atomic_uint_fast32_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:129:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:130:37: warning: TODO support atomic type: '_Atomic(long)'
pub const atomic_int_fast64_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:130:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:131:37: warning: TODO support atomic type: '_Atomic(unsigned long)'
pub const atomic_uint_fast64_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:131:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:132:37: warning: TODO support atomic type: '_Atomic(long)'
pub const atomic_intptr_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:132:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:133:37: warning: TODO support atomic type: '_Atomic(unsigned long)'
pub const atomic_uintptr_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:133:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:134:37: warning: TODO support atomic type: '_Atomic(unsigned long)'
pub const atomic_size_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:134:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:135:37: warning: TODO support atomic type: '_Atomic(long)'
pub const atomic_ptrdiff_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:135:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:136:37: warning: TODO support atomic type: '_Atomic(long)'
pub const atomic_intmax_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:136:37
// /home/vrtx/code/zig/zig/lib/include/stdatomic.h:137:37: warning: TODO support atomic type: '_Atomic(unsigned long)'
pub const atomic_uintmax_t = @compileError("unable to resolve typedef child type"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:137:37
pub const struct_atomic_flag = extern struct {
    _Value: atomic_bool = @import("std").mem.zeroes(atomic_bool),
    pub const atomic_flag_test_and_set = __root.atomic_flag_test_and_set;
    pub const atomic_flag_test_and_set_explicit = __root.atomic_flag_test_and_set_explicit;
    pub const atomic_flag_clear = __root.atomic_flag_clear;
    pub const atomic_flag_clear_explicit = __root.atomic_flag_clear_explicit;
    pub const set = __root.atomic_flag_test_and_set;
    pub const explicit = __root.atomic_flag_test_and_set_explicit;
    pub const clear = __root.atomic_flag_clear;
};
pub const atomic_flag = struct_atomic_flag;
pub extern fn atomic_flag_test_and_set([*c]volatile atomic_flag) bool;
pub extern fn atomic_flag_test_and_set_explicit([*c]volatile atomic_flag, memory_order) bool;
pub extern fn atomic_flag_clear([*c]volatile atomic_flag) void;
pub extern fn atomic_flag_clear_explicit([*c]volatile atomic_flag, memory_order) void;
pub const l_atomic = atomic_int;
pub const l_intptr_t = isize;
pub const l_uintptr_t = usize;
pub const l_ok = c_int;
pub const l_int8 = i8;
pub const l_uint8 = u8;
pub const l_int16 = c_short;
pub const l_uint16 = c_ushort;
pub const l_int32 = c_int;
pub const l_uint32 = c_uint;
pub const l_float32 = f32;
pub const l_float64 = f64;
pub const l_int64 = c_longlong;
pub const l_uint64 = c_ulonglong;
pub extern var LeptDebugOK: l_int32;
pub const L_NOT_FOUND: c_int = 0;
pub const L_FOUND: c_int = 1;
const enum_unnamed_23 = c_uint;
pub const UNIX_PATH_SEPCHAR: c_int = 0;
pub const WIN_PATH_SEPCHAR: c_int = 1;
const enum_unnamed_24 = c_uint;
pub const L_TIMER = ?*anyopaque;
pub const struct_L_WallTimer = extern struct {
    start_sec: l_int32 = 0,
    start_usec: l_int32 = 0,
    stop_sec: l_int32 = 0,
    stop_usec: l_int32 = 0,
};
pub const L_WALLTIMER = struct_L_WallTimer;
pub const L_SEVERITY_EXTERNAL: c_int = 0;
pub const L_SEVERITY_ALL: c_int = 1;
pub const L_SEVERITY_DEBUG: c_int = 2;
pub const L_SEVERITY_INFO: c_int = 3;
pub const L_SEVERITY_WARNING: c_int = 4;
pub const L_SEVERITY_ERROR: c_int = 5;
pub const L_SEVERITY_NONE: c_int = 6;
const enum_unnamed_25 = c_uint;
pub extern var LeptMsgSeverity: l_int32;
pub const struct_Numa = opaque {
    pub const numaConvertToDna = __root.numaConvertToDna;
    pub const gplotSimple1 = __root.gplotSimple1;
    pub const gplotSimple2 = __root.gplotSimple2;
    pub const gplotSimplePix1 = __root.gplotSimplePix1;
    pub const gplotSimplePix2 = __root.gplotSimplePix2;
    pub const gplotSimpleXY1 = __root.gplotSimpleXY1;
    pub const gplotSimpleXY2 = __root.gplotSimpleXY2;
    pub const gplotSimpleXYN = __root.gplotSimpleXYN;
    pub const gplotGeneralPix1 = __root.gplotGeneralPix1;
    pub const gplotGeneralPix2 = __root.gplotGeneralPix2;
    pub const gplotGeneralPixN = __root.gplotGeneralPixN;
    pub const makePlotPtaFromNuma = __root.makePlotPtaFromNuma;
    pub const makePlotPtaFromNumaGen = __root.makePlotPtaFromNumaGen;
    pub const makeGrayQuantTableArb = __root.makeGrayQuantTableArb;
    pub const numaCopy = __root.numaCopy;
    pub const numaClone = __root.numaClone;
    pub const numaEmpty = __root.numaEmpty;
    pub const numaAddNumber = __root.numaAddNumber;
    pub const numaInsertNumber = __root.numaInsertNumber;
    pub const numaRemoveNumber = __root.numaRemoveNumber;
    pub const numaReplaceNumber = __root.numaReplaceNumber;
    pub const numaGetCount = __root.numaGetCount;
    pub const numaSetCount = __root.numaSetCount;
    pub const numaGetFValue = __root.numaGetFValue;
    pub const numaGetIValue = __root.numaGetIValue;
    pub const numaSetValue = __root.numaSetValue;
    pub const numaShiftValue = __root.numaShiftValue;
    pub const numaGetIArray = __root.numaGetIArray;
    pub const numaGetFArray = __root.numaGetFArray;
    pub const numaGetParameters = __root.numaGetParameters;
    pub const numaSetParameters = __root.numaSetParameters;
    pub const numaCopyParameters = __root.numaCopyParameters;
    pub const numaConvertToSarray = __root.numaConvertToSarray;
    pub const numaWriteStderr = __root.numaWriteStderr;
    pub const numaArithOp = __root.numaArithOp;
    pub const numaLogicalOp = __root.numaLogicalOp;
    pub const numaInvert = __root.numaInvert;
    pub const numaSimilar = __root.numaSimilar;
    pub const numaAddToNumber = __root.numaAddToNumber;
    pub const numaGetMin = __root.numaGetMin;
    pub const numaGetMax = __root.numaGetMax;
    pub const numaGetSum = __root.numaGetSum;
    pub const numaGetPartialSums = __root.numaGetPartialSums;
    pub const numaGetSumOnInterval = __root.numaGetSumOnInterval;
    pub const numaHasOnlyIntegers = __root.numaHasOnlyIntegers;
    pub const numaGetMean = __root.numaGetMean;
    pub const numaGetMeanAbsval = __root.numaGetMeanAbsval;
    pub const numaSubsample = __root.numaSubsample;
    pub const numaMakeDelta = __root.numaMakeDelta;
    pub const numaMakeAbsval = __root.numaMakeAbsval;
    pub const numaAddBorder = __root.numaAddBorder;
    pub const numaAddSpecifiedBorder = __root.numaAddSpecifiedBorder;
    pub const numaRemoveBorder = __root.numaRemoveBorder;
    pub const numaCountNonzeroRuns = __root.numaCountNonzeroRuns;
    pub const numaGetNonzeroRange = __root.numaGetNonzeroRange;
    pub const numaGetCountRelativeToZero = __root.numaGetCountRelativeToZero;
    pub const numaClipToInterval = __root.numaClipToInterval;
    pub const numaMakeThresholdIndicator = __root.numaMakeThresholdIndicator;
    pub const numaUniformSampling = __root.numaUniformSampling;
    pub const numaReverse = __root.numaReverse;
    pub const numaLowPassIntervals = __root.numaLowPassIntervals;
    pub const numaThresholdEdges = __root.numaThresholdEdges;
    pub const numaGetSpanValues = __root.numaGetSpanValues;
    pub const numaGetEdgeValues = __root.numaGetEdgeValues;
    pub const numaInterpolateArbxVal = __root.numaInterpolateArbxVal;
    pub const numaInterpolateArbxInterval = __root.numaInterpolateArbxInterval;
    pub const numaFitMax = __root.numaFitMax;
    pub const numaDifferentiateInterval = __root.numaDifferentiateInterval;
    pub const numaIntegrateInterval = __root.numaIntegrateInterval;
    pub const numaSortGeneral = __root.numaSortGeneral;
    pub const numaSortAutoSelect = __root.numaSortAutoSelect;
    pub const numaSortIndexAutoSelect = __root.numaSortIndexAutoSelect;
    pub const numaChooseSortType = __root.numaChooseSortType;
    pub const numaSort = __root.numaSort;
    pub const numaBinSort = __root.numaBinSort;
    pub const numaGetSortIndex = __root.numaGetSortIndex;
    pub const numaGetBinSortIndex = __root.numaGetBinSortIndex;
    pub const numaSortByIndex = __root.numaSortByIndex;
    pub const numaIsSorted = __root.numaIsSorted;
    pub const numaSortPair = __root.numaSortPair;
    pub const numaInvertMap = __root.numaInvertMap;
    pub const numaAddSorted = __root.numaAddSorted;
    pub const numaFindSortedLoc = __root.numaFindSortedLoc;
    pub const numaRandomPermutation = __root.numaRandomPermutation;
    pub const numaGetRankValue = __root.numaGetRankValue;
    pub const numaGetMedian = __root.numaGetMedian;
    pub const numaGetBinnedMedian = __root.numaGetBinnedMedian;
    pub const numaGetMeanDevFromMedian = __root.numaGetMeanDevFromMedian;
    pub const numaGetMedianDevFromMedian = __root.numaGetMedianDevFromMedian;
    pub const numaGetMode = __root.numaGetMode;
    pub const numaJoin = __root.numaJoin;
    pub const numaErode = __root.numaErode;
    pub const numaDilate = __root.numaDilate;
    pub const numaOpen = __root.numaOpen;
    pub const numaClose = __root.numaClose;
    pub const numaTransform = __root.numaTransform;
    pub const numaSimpleStats = __root.numaSimpleStats;
    pub const numaWindowedStats = __root.numaWindowedStats;
    pub const numaWindowedMean = __root.numaWindowedMean;
    pub const numaWindowedMeanSquare = __root.numaWindowedMeanSquare;
    pub const numaWindowedVariance = __root.numaWindowedVariance;
    pub const numaWindowedMedian = __root.numaWindowedMedian;
    pub const numaConvertToInt = __root.numaConvertToInt;
    pub const numaMakeHistogram = __root.numaMakeHistogram;
    pub const numaMakeHistogramAuto = __root.numaMakeHistogramAuto;
    pub const numaMakeHistogramClipped = __root.numaMakeHistogramClipped;
    pub const numaRebinHistogram = __root.numaRebinHistogram;
    pub const numaNormalizeHistogram = __root.numaNormalizeHistogram;
    pub const numaGetStatsUsingHistogram = __root.numaGetStatsUsingHistogram;
    pub const numaGetHistogramStats = __root.numaGetHistogramStats;
    pub const numaGetHistogramStatsOnInterval = __root.numaGetHistogramStatsOnInterval;
    pub const numaHistogramGetRankFromVal = __root.numaHistogramGetRankFromVal;
    pub const numaHistogramGetValFromRank = __root.numaHistogramGetValFromRank;
    pub const numaDiscretizeSortedInBins = __root.numaDiscretizeSortedInBins;
    pub const numaDiscretizeHistoInBins = __root.numaDiscretizeHistoInBins;
    pub const numaGetRankBinValues = __root.numaGetRankBinValues;
    pub const numaSplitDistribution = __root.numaSplitDistribution;
    pub const numaEarthMoverDistance = __root.numaEarthMoverDistance;
    pub const numaFindPeaks = __root.numaFindPeaks;
    pub const numaFindExtrema = __root.numaFindExtrema;
    pub const numaFindLocForThreshold = __root.numaFindLocForThreshold;
    pub const numaCountReversals = __root.numaCountReversals;
    pub const numaSelectCrossingThreshold = __root.numaSelectCrossingThreshold;
    pub const numaCrossingsByThreshold = __root.numaCrossingsByThreshold;
    pub const numaCrossingsByPeaks = __root.numaCrossingsByPeaks;
    pub const numaEvalBestHaarParameters = __root.numaEvalBestHaarParameters;
    pub const numaEvalHaarSum = __root.numaEvalHaarSum;
    pub const ptaCreateFromNuma = __root.ptaCreateFromNuma;
    pub const numaConvertToPta1 = __root.numaConvertToPta1;
    pub const numaConvertToPta2 = __root.numaConvertToPta2;
    pub const numaQuantizeCrossingsByWidth = __root.numaQuantizeCrossingsByWidth;
    pub const numaQuantizeCrossingsByWindow = __root.numaQuantizeCrossingsByWindow;
};
pub const NUMA = struct_Numa;
pub const struct_Numaa = opaque {
    pub const numaaCompareImagesByBoxes = __root.numaaCompareImagesByBoxes;
    pub const compareTilesByHisto = __root.compareTilesByHisto;
    pub const l_compressGrayHistograms = __root.l_compressGrayHistograms;
    pub const gplotSimpleN = __root.gplotSimpleN;
    pub const gplotSimplePixN = __root.gplotSimplePixN;
    pub const numaaTruncate = __root.numaaTruncate;
    pub const numaaAddNuma = __root.numaaAddNuma;
    pub const numaaGetCount = __root.numaaGetCount;
    pub const numaaGetNumaCount = __root.numaaGetNumaCount;
    pub const numaaGetNumberCount = __root.numaaGetNumberCount;
    pub const numaaGetPtrArray = __root.numaaGetPtrArray;
    pub const numaaGetNuma = __root.numaaGetNuma;
    pub const numaaReplaceNuma = __root.numaaReplaceNuma;
    pub const numaaGetValue = __root.numaaGetValue;
    pub const numaaAddNumber = __root.numaaAddNumber;
    pub const numaaJoin = __root.numaaJoin;
    pub const numaaFlattenToNuma = __root.numaaFlattenToNuma;
    pub const grayHistogramsToEMD = __root.grayHistogramsToEMD;
    pub const grayInterHistogramStats = __root.grayInterHistogramStats;
    pub const compressGrayHistograms = __root.l_compressGrayHistograms;
};
pub const NUMAA = struct_Numaa;
pub const struct_L_Dna = opaque {
    pub const l_dnaCopy = __root.l_dnaCopy;
    pub const l_dnaClone = __root.l_dnaClone;
    pub const l_dnaEmpty = __root.l_dnaEmpty;
    pub const l_dnaAddNumber = __root.l_dnaAddNumber;
    pub const l_dnaInsertNumber = __root.l_dnaInsertNumber;
    pub const l_dnaRemoveNumber = __root.l_dnaRemoveNumber;
    pub const l_dnaReplaceNumber = __root.l_dnaReplaceNumber;
    pub const l_dnaGetCount = __root.l_dnaGetCount;
    pub const l_dnaSetCount = __root.l_dnaSetCount;
    pub const l_dnaGetDValue = __root.l_dnaGetDValue;
    pub const l_dnaGetIValue = __root.l_dnaGetIValue;
    pub const l_dnaSetValue = __root.l_dnaSetValue;
    pub const l_dnaShiftValue = __root.l_dnaShiftValue;
    pub const l_dnaGetIArray = __root.l_dnaGetIArray;
    pub const l_dnaGetDArray = __root.l_dnaGetDArray;
    pub const l_dnaGetParameters = __root.l_dnaGetParameters;
    pub const l_dnaSetParameters = __root.l_dnaSetParameters;
    pub const l_dnaCopyParameters = __root.l_dnaCopyParameters;
    pub const l_dnaWriteStderr = __root.l_dnaWriteStderr;
    pub const l_dnaJoin = __root.l_dnaJoin;
    pub const l_dnaSelectRange = __root.l_dnaSelectRange;
    pub const l_dnaConvertToNuma = __root.l_dnaConvertToNuma;
    pub const l_asetCreateFromDna = __root.l_asetCreateFromDna;
    pub const l_dnaRemoveDupsByAset = __root.l_dnaRemoveDupsByAset;
    pub const l_dnaUnionByAset = __root.l_dnaUnionByAset;
    pub const l_dnaIntersectionByAset = __root.l_dnaIntersectionByAset;
    pub const l_hmapCreateFromDna = __root.l_hmapCreateFromDna;
    pub const l_dnaRemoveDupsByHmap = __root.l_dnaRemoveDupsByHmap;
    pub const l_dnaUnionByHmap = __root.l_dnaUnionByHmap;
    pub const l_dnaIntersectionByHmap = __root.l_dnaIntersectionByHmap;
    pub const l_dnaMakeHistoByHmap = __root.l_dnaMakeHistoByHmap;
    pub const l_dnaDiffAdjValues = __root.l_dnaDiffAdjValues;
    pub const dnaCopy = __root.l_dnaCopy;
    pub const dnaClone = __root.l_dnaClone;
    pub const dnaEmpty = __root.l_dnaEmpty;
    pub const dnaAddNumber = __root.l_dnaAddNumber;
    pub const dnaInsertNumber = __root.l_dnaInsertNumber;
    pub const dnaRemoveNumber = __root.l_dnaRemoveNumber;
    pub const dnaReplaceNumber = __root.l_dnaReplaceNumber;
    pub const dnaGetCount = __root.l_dnaGetCount;
    pub const dnaSetCount = __root.l_dnaSetCount;
    pub const dnaGetDValue = __root.l_dnaGetDValue;
    pub const dnaGetIValue = __root.l_dnaGetIValue;
    pub const dnaSetValue = __root.l_dnaSetValue;
    pub const dnaShiftValue = __root.l_dnaShiftValue;
    pub const dnaGetIArray = __root.l_dnaGetIArray;
    pub const dnaGetDArray = __root.l_dnaGetDArray;
    pub const dnaGetParameters = __root.l_dnaGetParameters;
    pub const dnaSetParameters = __root.l_dnaSetParameters;
    pub const dnaCopyParameters = __root.l_dnaCopyParameters;
    pub const dnaWriteStderr = __root.l_dnaWriteStderr;
    pub const dnaJoin = __root.l_dnaJoin;
    pub const dnaSelectRange = __root.l_dnaSelectRange;
    pub const dnaConvertToNuma = __root.l_dnaConvertToNuma;
    pub const asetCreateFromDna = __root.l_asetCreateFromDna;
    pub const dnaRemoveDupsByAset = __root.l_dnaRemoveDupsByAset;
    pub const dnaUnionByAset = __root.l_dnaUnionByAset;
    pub const dnaIntersectionByAset = __root.l_dnaIntersectionByAset;
    pub const hmapCreateFromDna = __root.l_hmapCreateFromDna;
    pub const dnaRemoveDupsByHmap = __root.l_dnaRemoveDupsByHmap;
    pub const dnaUnionByHmap = __root.l_dnaUnionByHmap;
    pub const dnaIntersectionByHmap = __root.l_dnaIntersectionByHmap;
    pub const dnaMakeHistoByHmap = __root.l_dnaMakeHistoByHmap;
    pub const dnaDiffAdjValues = __root.l_dnaDiffAdjValues;
};
pub const L_DNA = struct_L_Dna;
pub const struct_L_Dnaa = opaque {
    pub const l_dnaaTruncate = __root.l_dnaaTruncate;
    pub const l_dnaaAddDna = __root.l_dnaaAddDna;
    pub const l_dnaaGetCount = __root.l_dnaaGetCount;
    pub const l_dnaaGetDnaCount = __root.l_dnaaGetDnaCount;
    pub const l_dnaaGetNumberCount = __root.l_dnaaGetNumberCount;
    pub const l_dnaaGetDna = __root.l_dnaaGetDna;
    pub const l_dnaaReplaceDna = __root.l_dnaaReplaceDna;
    pub const l_dnaaGetValue = __root.l_dnaaGetValue;
    pub const l_dnaaAddNumber = __root.l_dnaaAddNumber;
    pub const l_dnaaFlattenToDna = __root.l_dnaaFlattenToDna;
    pub const dnaaTruncate = __root.l_dnaaTruncate;
    pub const dnaaAddDna = __root.l_dnaaAddDna;
    pub const dnaaGetCount = __root.l_dnaaGetCount;
    pub const dnaaGetDnaCount = __root.l_dnaaGetDnaCount;
    pub const dnaaGetNumberCount = __root.l_dnaaGetNumberCount;
    pub const dnaaGetDna = __root.l_dnaaGetDna;
    pub const dnaaReplaceDna = __root.l_dnaaReplaceDna;
    pub const dnaaGetValue = __root.l_dnaaGetValue;
    pub const dnaaAddNumber = __root.l_dnaaAddNumber;
    pub const dnaaFlattenToDna = __root.l_dnaaFlattenToDna;
};
pub const L_DNAA = struct_L_Dnaa;
pub const struct_L_DnaHash = opaque {
    pub const l_dnaHashGetDna = __root.l_dnaHashGetDna;
    pub const l_dnaHashAdd = __root.l_dnaHashAdd;
    pub const dnaHashGetDna = __root.l_dnaHashGetDna;
    pub const dnaHashAdd = __root.l_dnaHashAdd;
};
pub const L_DNAHASH = struct_L_DnaHash;
pub const struct_Sarray = opaque {
    pub const morphSequenceVerify = __root.morphSequenceVerify;
    pub const compressFilesToPdf = __root.compressFilesToPdf;
    pub const cropFilesToPdf = __root.cropFilesToPdf;
    pub const cleanTo1bppFilesToPdf = __root.cleanTo1bppFilesToPdf;
    pub const saConvertFilesToPdf = __root.saConvertFilesToPdf;
    pub const saConvertFilesToPdfData = __root.saConvertFilesToPdfData;
    pub const saConvertUnscaledFilesToPdf = __root.saConvertUnscaledFilesToPdf;
    pub const saConvertUnscaledFilesToPdfData = __root.saConvertUnscaledFilesToPdfData;
    pub const saConcatenatePdf = __root.saConcatenatePdf;
    pub const saConcatenatePdfToData = __root.saConcatenatePdfToData;
    pub const pixacompCreateFromSA = __root.pixacompCreateFromSA;
    pub const sarrayConvertFilesToPS = __root.sarrayConvertFilesToPS;
    pub const sarrayConvertFilesFittedToPS = __root.sarrayConvertFilesFittedToPS;
    pub const pixaReadFilesSA = __root.pixaReadFilesSA;
    pub const pixReadIndexed = __root.pixReadIndexed;
    pub const sarrayCopy = __root.sarrayCopy;
    pub const sarrayClone = __root.sarrayClone;
    pub const sarrayAddString = __root.sarrayAddString;
    pub const sarrayRemoveString = __root.sarrayRemoveString;
    pub const sarrayReplaceString = __root.sarrayReplaceString;
    pub const sarrayClear = __root.sarrayClear;
    pub const sarrayGetCount = __root.sarrayGetCount;
    pub const sarrayGetArray = __root.sarrayGetArray;
    pub const sarrayGetString = __root.sarrayGetString;
    pub const sarrayToString = __root.sarrayToString;
    pub const sarrayToStringRange = __root.sarrayToStringRange;
    pub const sarrayConcatUniformly = __root.sarrayConcatUniformly;
    pub const sarrayJoin = __root.sarrayJoin;
    pub const sarrayAppendRange = __root.sarrayAppendRange;
    pub const sarrayPadToSameSize = __root.sarrayPadToSameSize;
    pub const sarrayConvertWordsToLines = __root.sarrayConvertWordsToLines;
    pub const sarraySplitString = __root.sarraySplitString;
    pub const sarraySelectBySubstring = __root.sarraySelectBySubstring;
    pub const sarraySelectRange = __root.sarraySelectRange;
    pub const sarrayParseRange = __root.sarrayParseRange;
    pub const sarrayWriteStderr = __root.sarrayWriteStderr;
    pub const convertSortedToNumberedPathnames = __root.convertSortedToNumberedPathnames;
    pub const sarraySort = __root.sarraySort;
    pub const sarraySortByIndex = __root.sarraySortByIndex;
    pub const l_asetCreateFromSarray = __root.l_asetCreateFromSarray;
    pub const sarrayRemoveDupsByAset = __root.sarrayRemoveDupsByAset;
    pub const sarrayUnionByAset = __root.sarrayUnionByAset;
    pub const sarrayIntersectionByAset = __root.sarrayIntersectionByAset;
    pub const l_hmapCreateFromSarray = __root.l_hmapCreateFromSarray;
    pub const sarrayRemoveDupsByHmap = __root.sarrayRemoveDupsByHmap;
    pub const sarrayUnionByHmap = __root.sarrayUnionByHmap;
    pub const sarrayIntersectionByHmap = __root.sarrayIntersectionByHmap;
    pub const sarrayLookupCSKV = __root.sarrayLookupCSKV;
    pub const writeMultipageTiffSA = __root.writeMultipageTiffSA;
    pub const asetCreateFromSarray = __root.l_asetCreateFromSarray;
    pub const hmapCreateFromSarray = __root.l_hmapCreateFromSarray;
};
pub const SARRAY = struct_Sarray;
pub const struct_L_Bytea = opaque {
    pub const l_byteaCopy = __root.l_byteaCopy;
    pub const l_byteaGetSize = __root.l_byteaGetSize;
    pub const l_byteaGetData = __root.l_byteaGetData;
    pub const l_byteaCopyData = __root.l_byteaCopyData;
    pub const l_byteaAppendData = __root.l_byteaAppendData;
    pub const l_byteaAppendString = __root.l_byteaAppendString;
    pub const l_byteaJoin = __root.l_byteaJoin;
    pub const l_byteaSplit = __root.l_byteaSplit;
    pub const l_byteaFindEachSequence = __root.l_byteaFindEachSequence;
    pub const byteaCopy = __root.l_byteaCopy;
    pub const byteaGetSize = __root.l_byteaGetSize;
    pub const byteaGetData = __root.l_byteaGetData;
    pub const byteaCopyData = __root.l_byteaCopyData;
    pub const byteaAppendData = __root.l_byteaAppendData;
    pub const byteaAppendString = __root.l_byteaAppendString;
    pub const byteaJoin = __root.l_byteaJoin;
    pub const byteaSplit = __root.l_byteaSplit;
    pub const byteaFindEachSequence = __root.l_byteaFindEachSequence;
};
pub const L_BYTEA = struct_L_Bytea;
pub const L_LINEAR_INTERP: c_int = 1;
pub const L_QUADRATIC_INTERP: c_int = 2;
const enum_unnamed_26 = c_uint;
pub const L_CONTINUED_BORDER: c_int = 1;
pub const L_SLOPE_BORDER: c_int = 2;
pub const L_MIRRORED_BORDER: c_int = 3;
const enum_unnamed_27 = c_uint;
pub const L_INTEGER_VALUE: c_int = 1;
pub const L_FLOAT_VALUE: c_int = 2;
const enum_unnamed_28 = c_uint;
pub const struct_L_ByteBuffer = extern struct {
    nalloc: l_int32 = 0,
    n: l_int32 = 0,
    nwritten: l_int32 = 0,
    array: [*c]l_uint8 = null,
    pub const bbufferRead = __root.bbufferRead;
    pub const bbufferReadStream = __root.bbufferReadStream;
    pub const bbufferExtendArray = __root.bbufferExtendArray;
    pub const bbufferWrite = __root.bbufferWrite;
    pub const bbufferWriteStream = __root.bbufferWriteStream;
};
pub const L_BBUFFER = struct_L_ByteBuffer;
pub const struct_L_Hashitem = extern struct {
    key: l_uint64 = 0,
    val: l_uint64 = 0,
    count: l_int32 = 0,
    next: [*c]struct_L_Hashitem = null,
};
pub const struct_L_Hashmap = extern struct {
    nitems: l_int32 = 0,
    ntogo: l_int32 = 0,
    maxocc: l_int32 = 0,
    hashtab: [*c][*c]struct_L_Hashitem = null,
    tabsize: l_int32 = 0,
    pub const l_hmapLookup = __root.l_hmapLookup;
    pub const l_hmapRehash = __root.l_hmapRehash;
    pub const hmapLookup = __root.l_hmapLookup;
    pub const hmapRehash = __root.l_hmapRehash;
};
pub const L_HASHMAP = struct_L_Hashmap;
pub const L_HASHITEM = struct_L_Hashitem;
pub const L_UNDEFINED: c_int = 0;
pub const L_HMAP_CHECK: c_int = 1;
pub const L_HMAP_CREATE: c_int = 2;
const enum_unnamed_29 = c_uint;
pub const struct_L_Heap = extern struct {
    nalloc: l_int32 = 0,
    n: l_int32 = 0,
    array: [*c]?*anyopaque = null,
    direction: l_int32 = 0,
    pub const lheapAdd = __root.lheapAdd;
    pub const lheapRemove = __root.lheapRemove;
    pub const lheapGetCount = __root.lheapGetCount;
    pub const lheapGetElement = __root.lheapGetElement;
    pub const lheapSort = __root.lheapSort;
    pub const lheapSortStrictOrder = __root.lheapSortStrictOrder;
};
pub const L_HEAP = struct_L_Heap;
pub const struct_DoubleLinkedList = extern struct {
    prev: [*c]struct_DoubleLinkedList = null,
    next: [*c]struct_DoubleLinkedList = null,
    data: ?*anyopaque = null,
    pub const listFindElement = __root.listFindElement;
    pub const listFindTail = __root.listFindTail;
    pub const listGetCount = __root.listGetCount;
};
pub const DLLIST = struct_DoubleLinkedList;
pub extern const MaxInitPtraSize: l_uint32;
pub const struct_L_Ptra = extern struct {
    nalloc: l_int32 = 0,
    imax: l_int32 = 0,
    nactual: l_int32 = 0,
    array: [*c]?*anyopaque = null,
    pub const ptraConcatenatePdf = __root.ptraConcatenatePdf;
    pub const ptraConcatenatePdfToData = __root.ptraConcatenatePdfToData;
    pub const ptraAdd = __root.ptraAdd;
    pub const ptraInsert = __root.ptraInsert;
    pub const ptraRemove = __root.ptraRemove;
    pub const ptraRemoveLast = __root.ptraRemoveLast;
    pub const ptraReplace = __root.ptraReplace;
    pub const ptraSwap = __root.ptraSwap;
    pub const ptraCompactArray = __root.ptraCompactArray;
    pub const ptraReverse = __root.ptraReverse;
    pub const ptraJoin = __root.ptraJoin;
    pub const ptraGetMaxIndex = __root.ptraGetMaxIndex;
    pub const ptraGetActualCount = __root.ptraGetActualCount;
    pub const ptraGetPtrToItem = __root.ptraGetPtrToItem;
};
pub const L_PTRA = struct_L_Ptra;
pub const struct_L_Ptraa = extern struct {
    nalloc: l_int32 = 0,
    ptra: [*c][*c]struct_L_Ptra = null,
    pub const ptraaGetSize = __root.ptraaGetSize;
    pub const ptraaInsertPtra = __root.ptraaInsertPtra;
    pub const ptraaGetPtra = __root.ptraaGetPtra;
    pub const ptraaFlattenToPtra = __root.ptraaFlattenToPtra;
};
pub const L_PTRAA = struct_L_Ptraa;
pub const L_NO_COMPACTION: c_int = 1;
pub const L_COMPACTION: c_int = 2;
const enum_unnamed_30 = c_uint;
pub const L_AUTO_DOWNSHIFT: c_int = 0;
pub const L_MIN_DOWNSHIFT: c_int = 1;
pub const L_FULL_DOWNSHIFT: c_int = 2;
const enum_unnamed_31 = c_uint;
pub const L_HANDLE_ONLY: c_int = 0;
pub const L_REMOVE: c_int = 1;
const enum_unnamed_32 = c_uint;
pub const struct_L_Stack = extern struct {
    nalloc: l_int32 = 0,
    n: l_int32 = 0,
    array: [*c]?*anyopaque = null,
    auxstack: [*c]struct_L_Stack = null,
    pub const lstackAdd = __root.lstackAdd;
    pub const lstackRemove = __root.lstackRemove;
    pub const lstackGetCount = __root.lstackGetCount;
};
pub const struct_L_Queue = extern struct {
    nalloc: l_int32 = 0,
    nhead: l_int32 = 0,
    nelem: l_int32 = 0,
    array: [*c]?*anyopaque = null,
    stack: [*c]struct_L_Stack = null,
    pub const lqueueAdd = __root.lqueueAdd;
    pub const lqueueRemove = __root.lqueueRemove;
    pub const lqueueGetCount = __root.lqueueGetCount;
};
pub const L_QUEUE = struct_L_Queue;
pub const L_INT_TYPE: c_int = 1;
pub const L_UINT_TYPE: c_int = 2;
pub const L_FLOAT_TYPE: c_int = 3;
const enum_unnamed_33 = c_uint;
pub const union_Rb_Type = extern union {
    itype: l_int64,
    utype: l_uint64,
    ftype: l_float64,
    ptype: ?*anyopaque,
};
pub const RB_TYPE = union_Rb_Type;
pub const struct_L_Rbtree_Node = extern struct {
    key: union_Rb_Type = @import("std").mem.zeroes(union_Rb_Type),
    value: union_Rb_Type = @import("std").mem.zeroes(union_Rb_Type),
    left: [*c]struct_L_Rbtree_Node = null,
    right: [*c]struct_L_Rbtree_Node = null,
    parent: [*c]struct_L_Rbtree_Node = null,
    color: l_int32 = 0,
    pub const l_amapGetNext = __root.l_amapGetNext;
    pub const l_amapGetPrev = __root.l_amapGetPrev;
    pub const l_asetGetNext = __root.l_asetGetNext;
    pub const l_asetGetPrev = __root.l_asetGetPrev;
    pub const l_rbtreeGetNext = __root.l_rbtreeGetNext;
    pub const l_rbtreeGetPrev = __root.l_rbtreeGetPrev;
    pub const amapGetNext = __root.l_amapGetNext;
    pub const amapGetPrev = __root.l_amapGetPrev;
    pub const asetGetNext = __root.l_asetGetNext;
    pub const asetGetPrev = __root.l_asetGetPrev;
    pub const rbtreeGetNext = __root.l_rbtreeGetNext;
    pub const rbtreeGetPrev = __root.l_rbtreeGetPrev;
};
pub const struct_L_Rbtree = extern struct {
    root: [*c]struct_L_Rbtree_Node = null,
    keytype: l_int32 = 0,
    pub const l_amapFind = __root.l_amapFind;
    pub const l_amapInsert = __root.l_amapInsert;
    pub const l_amapDelete = __root.l_amapDelete;
    pub const l_amapGetFirst = __root.l_amapGetFirst;
    pub const l_amapGetLast = __root.l_amapGetLast;
    pub const l_amapSize = __root.l_amapSize;
    pub const l_asetFind = __root.l_asetFind;
    pub const l_asetInsert = __root.l_asetInsert;
    pub const l_asetDelete = __root.l_asetDelete;
    pub const l_asetGetFirst = __root.l_asetGetFirst;
    pub const l_asetGetLast = __root.l_asetGetLast;
    pub const l_asetSize = __root.l_asetSize;
    pub const amapGetCountForColor = __root.amapGetCountForColor;
    pub const l_rbtreeLookup = __root.l_rbtreeLookup;
    pub const l_rbtreeInsert = __root.l_rbtreeInsert;
    pub const l_rbtreeDelete = __root.l_rbtreeDelete;
    pub const l_rbtreeGetFirst = __root.l_rbtreeGetFirst;
    pub const l_rbtreeGetLast = __root.l_rbtreeGetLast;
    pub const l_rbtreeGetCount = __root.l_rbtreeGetCount;
    pub const amapFind = __root.l_amapFind;
    pub const amapInsert = __root.l_amapInsert;
    pub const amapDelete = __root.l_amapDelete;
    pub const amapGetFirst = __root.l_amapGetFirst;
    pub const amapGetLast = __root.l_amapGetLast;
    pub const amapSize = __root.l_amapSize;
    pub const asetFind = __root.l_asetFind;
    pub const asetInsert = __root.l_asetInsert;
    pub const asetDelete = __root.l_asetDelete;
    pub const asetGetFirst = __root.l_asetGetFirst;
    pub const asetGetLast = __root.l_asetGetLast;
    pub const asetSize = __root.l_asetSize;
    pub const rbtreeLookup = __root.l_rbtreeLookup;
    pub const rbtreeInsert = __root.l_rbtreeInsert;
    pub const rbtreeDelete = __root.l_rbtreeDelete;
    pub const rbtreeGetFirst = __root.l_rbtreeGetFirst;
    pub const rbtreeGetLast = __root.l_rbtreeGetLast;
    pub const rbtreeGetCount = __root.l_rbtreeGetCount;
};
pub const L_RBTREE = struct_L_Rbtree;
pub const L_AMAP = struct_L_Rbtree;
pub const L_ASET = struct_L_Rbtree;
pub const L_RBTREE_NODE = struct_L_Rbtree_Node;
pub const L_AMAP_NODE = struct_L_Rbtree_Node;
pub const L_ASET_NODE = struct_L_Rbtree_Node;
pub const L_STACK = struct_L_Stack;
pub const SPLIT_ON_LEADING_WHITE: c_int = 1;
pub const SPLIT_ON_BLANK_LINE: c_int = 2;
pub const SPLIT_ON_BOTH: c_int = 3;
const enum_unnamed_34 = c_uint;
pub const struct_Pixa_35 = opaque {
    pub const pixaDisplayBoxaa = __root.pixaDisplayBoxaa;
    pub const pixaThinConnected = __root.pixaThinConnected;
    pub const pixaComparePhotoRegionsByHisto = __root.pixaComparePhotoRegionsByHisto;
    pub const jbTemplatesFromComposites = __root.jbTemplatesFromComposites;
    pub const pixaMorphSequenceByComponent = __root.pixaMorphSequenceByComponent;
    pub const pixaExtendByMorph = __root.pixaExtendByMorph;
    pub const pixaExtendByScaling = __root.pixaExtendByScaling;
    pub const pixaCentroids = __root.pixaCentroids;
    pub const pixaConvertToPdf = __root.pixaConvertToPdf;
    pub const pixaConvertToPdfData = __root.pixaConvertToPdfData;
    pub const pixaCountPixels = __root.pixaCountPixels;
    pub const pixaGetAlignedStats = __root.pixaGetAlignedStats;
    pub const pixaExtractColumnFromEachPix = __root.pixaExtractColumnFromEachPix;
    pub const pixaFindDimensions = __root.pixaFindDimensions;
    pub const pixaFindPerimToAreaRatio = __root.pixaFindPerimToAreaRatio;
    pub const pixaFindPerimSizeRatio = __root.pixaFindPerimSizeRatio;
    pub const pixaFindAreaFraction = __root.pixaFindAreaFraction;
    pub const pixaFindAreaFractionMasked = __root.pixaFindAreaFractionMasked;
    pub const pixaFindWidthHeightRatio = __root.pixaFindWidthHeightRatio;
    pub const pixaFindWidthHeightProduct = __root.pixaFindWidthHeightProduct;
    pub const pixaCopy = __root.pixaCopy;
    pub const pixaAddPix = __root.pixaAddPix;
    pub const pixaAddBox = __root.pixaAddBox;
    pub const pixaExtendArrayToSize = __root.pixaExtendArrayToSize;
    pub const pixaGetCount = __root.pixaGetCount;
    pub const pixaGetPix = __root.pixaGetPix;
    pub const pixaGetPixDimensions = __root.pixaGetPixDimensions;
    pub const pixaGetBoxa = __root.pixaGetBoxa;
    pub const pixaGetBoxaCount = __root.pixaGetBoxaCount;
    pub const pixaGetBox = __root.pixaGetBox;
    pub const pixaGetBoxGeometry = __root.pixaGetBoxGeometry;
    pub const pixaSetBoxa = __root.pixaSetBoxa;
    pub const pixaGetPixArray = __root.pixaGetPixArray;
    pub const pixaVerifyDepth = __root.pixaVerifyDepth;
    pub const pixaVerifyDimensions = __root.pixaVerifyDimensions;
    pub const pixaIsFull = __root.pixaIsFull;
    pub const pixaCountText = __root.pixaCountText;
    pub const pixaSetText = __root.pixaSetText;
    pub const pixaGetLinePtrs = __root.pixaGetLinePtrs;
    pub const pixaReplacePix = __root.pixaReplacePix;
    pub const pixaInsertPix = __root.pixaInsertPix;
    pub const pixaRemovePix = __root.pixaRemovePix;
    pub const pixaRemovePixAndSave = __root.pixaRemovePixAndSave;
    pub const pixaRemoveSelected = __root.pixaRemoveSelected;
    pub const pixaInitFull = __root.pixaInitFull;
    pub const pixaClear = __root.pixaClear;
    pub const pixaJoin = __root.pixaJoin;
    pub const pixaInterleave = __root.pixaInterleave;
    pub const pixaaCreateFromPixa = __root.pixaaCreateFromPixa;
    pub const pixaSelectBySize = __root.pixaSelectBySize;
    pub const pixaMakeSizeIndicator = __root.pixaMakeSizeIndicator;
    pub const pixaSelectByPerimToAreaRatio = __root.pixaSelectByPerimToAreaRatio;
    pub const pixaSelectByPerimSizeRatio = __root.pixaSelectByPerimSizeRatio;
    pub const pixaSelectByAreaFraction = __root.pixaSelectByAreaFraction;
    pub const pixaSelectByArea = __root.pixaSelectByArea;
    pub const pixaSelectByWidthHeightRatio = __root.pixaSelectByWidthHeightRatio;
    pub const pixaSelectByNumConnComp = __root.pixaSelectByNumConnComp;
    pub const pixaSelectWithIndicator = __root.pixaSelectWithIndicator;
    pub const pixaSelectWithString = __root.pixaSelectWithString;
    pub const pixaSort = __root.pixaSort;
    pub const pixaBinSort = __root.pixaBinSort;
    pub const pixaSortByIndex = __root.pixaSortByIndex;
    pub const pixaSort2dByIndex = __root.pixaSort2dByIndex;
    pub const pixaSelectRange = __root.pixaSelectRange;
    pub const pixaScaleToSize = __root.pixaScaleToSize;
    pub const pixaScaleToSizeRel = __root.pixaScaleToSizeRel;
    pub const pixaScale = __root.pixaScale;
    pub const pixaScaleBySampling = __root.pixaScaleBySampling;
    pub const pixaRotate = __root.pixaRotate;
    pub const pixaRotateOrth = __root.pixaRotateOrth;
    pub const pixaTranslate = __root.pixaTranslate;
    pub const pixaAddBorderGeneral = __root.pixaAddBorderGeneral;
    pub const pixaSizeRange = __root.pixaSizeRange;
    pub const pixaClipToPix = __root.pixaClipToPix;
    pub const pixaClipToForeground = __root.pixaClipToForeground;
    pub const pixaGetRenderingDepth = __root.pixaGetRenderingDepth;
    pub const pixaHasColor = __root.pixaHasColor;
    pub const pixaAnyColormaps = __root.pixaAnyColormaps;
    pub const pixaGetDepthInfo = __root.pixaGetDepthInfo;
    pub const pixaConvertToSameDepth = __root.pixaConvertToSameDepth;
    pub const pixaConvertToGivenDepth = __root.pixaConvertToGivenDepth;
    pub const pixaEqual = __root.pixaEqual;
    pub const pixaSetFullSizeBoxa = __root.pixaSetFullSizeBoxa;
    pub const pixaDisplay = __root.pixaDisplay;
    pub const pixaDisplayRandomCmap = __root.pixaDisplayRandomCmap;
    pub const pixaDisplayLinearly = __root.pixaDisplayLinearly;
    pub const pixaDisplayOnLattice = __root.pixaDisplayOnLattice;
    pub const pixaDisplayUnsplit = __root.pixaDisplayUnsplit;
    pub const pixaDisplayTiled = __root.pixaDisplayTiled;
    pub const pixaDisplayTiledInRows = __root.pixaDisplayTiledInRows;
    pub const pixaDisplayTiledInColumns = __root.pixaDisplayTiledInColumns;
    pub const pixaDisplayTiledAndScaled = __root.pixaDisplayTiledAndScaled;
    pub const pixaDisplayTiledWithText = __root.pixaDisplayTiledWithText;
    pub const pixaDisplayTiledByIndex = __root.pixaDisplayTiledByIndex;
    pub const pixaDisplayPairTiledInColumns = __root.pixaDisplayPairTiledInColumns;
    pub const pixaConvertTo1 = __root.pixaConvertTo1;
    pub const pixaConvertTo8 = __root.pixaConvertTo8;
    pub const pixaConvertTo8Colormap = __root.pixaConvertTo8Colormap;
    pub const pixaConvertTo32 = __root.pixaConvertTo32;
    pub const pixaConstrainedSelect = __root.pixaConstrainedSelect;
    pub const pixaSelectToPdf = __root.pixaSelectToPdf;
    pub const pixaMakeFromTiledPixa = __root.pixaMakeFromTiledPixa;
    pub const pixaDisplayMultiTiled = __root.pixaDisplayMultiTiled;
    pub const pixaSplitIntoFiles = __root.pixaSplitIntoFiles;
    pub const pixaConvertToNUpPixa = __root.pixaConvertToNUpPixa;
    pub const pixaCompareInPdf = __root.pixaCompareInPdf;
    pub const pixacompCreateFromPixa = __root.pixacompCreateFromPixa;
    pub const pixaWriteCompressedToPS = __root.pixaWriteCompressedToPS;
    pub const pixReadBarcodes = __root.pixReadBarcodes;
    pub const recogCreateFromPixa = __root.recogCreateFromPixa;
    pub const recogCreateFromPixaNoFinish = __root.recogCreateFromPixaNoFinish;
    pub const pixaAccumulateSamples = __root.pixaAccumulateSamples;
    pub const recogFilterPixaBySize = __root.recogFilterPixaBySize;
    pub const recogSortPixaByClass = __root.recogSortPixaByClass;
    pub const pixaRemoveOutliers1 = __root.pixaRemoveOutliers1;
    pub const pixaRemoveOutliers2 = __root.pixaRemoveOutliers2;
    pub const selaCreateFromColorPixa = __root.selaCreateFromColorPixa;
    pub const pixaFindStrokeWidth = __root.pixaFindStrokeWidth;
    pub const pixaModifyStrokeWidth = __root.pixaModifyStrokeWidth;
    pub const pixaSetStrokeWidth = __root.pixaSetStrokeWidth;
    pub const pixaAddTextNumber = __root.pixaAddTextNumber;
    pub const pixaAddTextlines = __root.pixaAddTextlines;
    pub const pixaAddPixWithText = __root.pixaAddPixWithText;
};
pub const struct_L_Bmf = extern struct {
    pixa: ?*struct_Pixa_35 = null,
    size: l_int32 = 0,
    directory: [*c]u8 = null,
    baseline1: l_int32 = 0,
    baseline2: l_int32 = 0,
    baseline3: l_int32 = 0,
    lineheight: l_int32 = 0,
    kernwidth: l_int32 = 0,
    spacewidth: l_int32 = 0,
    vertlinesep: l_int32 = 0,
    fonttab: [*c]l_int32 = null,
    baselinetab: [*c]l_int32 = null,
    pub const bmfGetPix = __root.bmfGetPix;
    pub const bmfGetWidth = __root.bmfGetWidth;
    pub const bmfGetBaseline = __root.bmfGetBaseline;
    pub const bmfGetLineStrings = __root.bmfGetLineStrings;
    pub const bmfGetWordWidths = __root.bmfGetWordWidths;
    pub const bmfGetStringWidth = __root.bmfGetStringWidth;
};
pub const L_BMF = struct_L_Bmf;
pub const struct_CCBord = opaque {
    pub const pixGetOuterBorder = __root.pixGetOuterBorder;
};
pub const CCBORD = struct_CCBord;
pub const struct_CCBorda = opaque {
    pub const ccbaGenerateGlobalLocs = __root.ccbaGenerateGlobalLocs;
    pub const ccbaGenerateStepChains = __root.ccbaGenerateStepChains;
    pub const ccbaStepChainsToPixCoords = __root.ccbaStepChainsToPixCoords;
    pub const ccbaGenerateSPGlobalLocs = __root.ccbaGenerateSPGlobalLocs;
    pub const ccbaGenerateSinglePath = __root.ccbaGenerateSinglePath;
    pub const ccbaDisplayBorder = __root.ccbaDisplayBorder;
    pub const ccbaDisplaySPBorder = __root.ccbaDisplaySPBorder;
    pub const ccbaDisplayImage1 = __root.ccbaDisplayImage1;
    pub const ccbaDisplayImage2 = __root.ccbaDisplayImage2;
    pub const ccbaWriteSVGString = __root.ccbaWriteSVGString;
};
pub const CCBORDA = struct_CCBorda;
pub const CCB_LOCAL_COORDS: c_int = 1;
pub const CCB_GLOBAL_COORDS: c_int = 2;
const enum_unnamed_36 = c_uint;
pub const CCB_SAVE_ALL_PTS: c_int = 1;
pub const CCB_SAVE_TURNING_PTS: c_int = 2;
const enum_unnamed_37 = c_uint;
pub const struct_Pix_38 = opaque {
    pub const pixCleanBackgroundToWhite = __root.pixCleanBackgroundToWhite;
    pub const pixBackgroundNormSimple = __root.pixBackgroundNormSimple;
    pub const pixBackgroundNorm = __root.pixBackgroundNorm;
    pub const pixBackgroundNormMorph = __root.pixBackgroundNormMorph;
    pub const pixBackgroundNormGrayArray = __root.pixBackgroundNormGrayArray;
    pub const pixBackgroundNormRGBArrays = __root.pixBackgroundNormRGBArrays;
    pub const pixBackgroundNormGrayArrayMorph = __root.pixBackgroundNormGrayArrayMorph;
    pub const pixBackgroundNormRGBArraysMorph = __root.pixBackgroundNormRGBArraysMorph;
    pub const pixGetBackgroundGrayMap = __root.pixGetBackgroundGrayMap;
    pub const pixGetBackgroundRGBMap = __root.pixGetBackgroundRGBMap;
    pub const pixGetBackgroundGrayMapMorph = __root.pixGetBackgroundGrayMapMorph;
    pub const pixGetBackgroundRGBMapMorph = __root.pixGetBackgroundRGBMapMorph;
    pub const pixFillMapHoles = __root.pixFillMapHoles;
    pub const pixExtendByReplication = __root.pixExtendByReplication;
    pub const pixSmoothConnectedRegions = __root.pixSmoothConnectedRegions;
    pub const pixGetInvBackgroundMap = __root.pixGetInvBackgroundMap;
    pub const pixApplyInvBackgroundGrayMap = __root.pixApplyInvBackgroundGrayMap;
    pub const pixApplyInvBackgroundRGBMap = __root.pixApplyInvBackgroundRGBMap;
    pub const pixApplyVariableGrayMap = __root.pixApplyVariableGrayMap;
    pub const pixGlobalNormRGB = __root.pixGlobalNormRGB;
    pub const pixGlobalNormNoSatRGB = __root.pixGlobalNormNoSatRGB;
    pub const pixThresholdSpreadNorm = __root.pixThresholdSpreadNorm;
    pub const pixBackgroundNormFlex = __root.pixBackgroundNormFlex;
    pub const pixContrastNorm = __root.pixContrastNorm;
    pub const pixBackgroundNormTo1MinMax = __root.pixBackgroundNormTo1MinMax;
    pub const pixConvertTo8MinMax = __root.pixConvertTo8MinMax;
    pub const pixAffineSampledPta = __root.pixAffineSampledPta;
    pub const pixAffineSampled = __root.pixAffineSampled;
    pub const pixAffinePta = __root.pixAffinePta;
    pub const pixAffine = __root.pixAffine;
    pub const pixAffinePtaColor = __root.pixAffinePtaColor;
    pub const pixAffineColor = __root.pixAffineColor;
    pub const pixAffinePtaGray = __root.pixAffinePtaGray;
    pub const pixAffineGray = __root.pixAffineGray;
    pub const pixAffinePtaWithAlpha = __root.pixAffinePtaWithAlpha;
    pub const pixAffineSequential = __root.pixAffineSequential;
    pub const pixFindBaselines = __root.pixFindBaselines;
    pub const pixFindBaselinesGen = __root.pixFindBaselinesGen;
    pub const pixDeskewLocal = __root.pixDeskewLocal;
    pub const pixGetLocalSkewTransform = __root.pixGetLocalSkewTransform;
    pub const pixGetLocalSkewAngles = __root.pixGetLocalSkewAngles;
    pub const pixBilateral = __root.pixBilateral;
    pub const pixBilateralGray = __root.pixBilateralGray;
    pub const pixBilateralExact = __root.pixBilateralExact;
    pub const pixBilateralGrayExact = __root.pixBilateralGrayExact;
    pub const pixBlockBilateralExact = __root.pixBlockBilateralExact;
    pub const pixBilinearSampledPta = __root.pixBilinearSampledPta;
    pub const pixBilinearSampled = __root.pixBilinearSampled;
    pub const pixBilinearPta = __root.pixBilinearPta;
    pub const pixBilinear = __root.pixBilinear;
    pub const pixBilinearPtaColor = __root.pixBilinearPtaColor;
    pub const pixBilinearColor = __root.pixBilinearColor;
    pub const pixBilinearPtaGray = __root.pixBilinearPtaGray;
    pub const pixBilinearGray = __root.pixBilinearGray;
    pub const pixBilinearPtaWithAlpha = __root.pixBilinearPtaWithAlpha;
    pub const pixOtsuAdaptiveThreshold = __root.pixOtsuAdaptiveThreshold;
    pub const pixOtsuThreshOnBackgroundNorm = __root.pixOtsuThreshOnBackgroundNorm;
    pub const pixMaskedThreshOnBackgroundNorm = __root.pixMaskedThreshOnBackgroundNorm;
    pub const pixSauvolaBinarizeTiled = __root.pixSauvolaBinarizeTiled;
    pub const pixSauvolaBinarize = __root.pixSauvolaBinarize;
    pub const pixSauvolaOnContrastNorm = __root.pixSauvolaOnContrastNorm;
    pub const pixThreshOnDoubleNorm = __root.pixThreshOnDoubleNorm;
    pub const pixThresholdByConnComp = __root.pixThresholdByConnComp;
    pub const pixThresholdByHisto = __root.pixThresholdByHisto;
    pub const pixExpandBinaryReplicate = __root.pixExpandBinaryReplicate;
    pub const pixExpandBinaryPower2 = __root.pixExpandBinaryPower2;
    pub const pixReduceBinary2 = __root.pixReduceBinary2;
    pub const pixReduceRankBinaryCascade = __root.pixReduceRankBinaryCascade;
    pub const pixReduceRankBinary2 = __root.pixReduceRankBinary2;
    pub const pixBlend = __root.pixBlend;
    pub const pixBlendMask = __root.pixBlendMask;
    pub const pixBlendGray = __root.pixBlendGray;
    pub const pixBlendGrayInverse = __root.pixBlendGrayInverse;
    pub const pixBlendColor = __root.pixBlendColor;
    pub const pixBlendColorByChannel = __root.pixBlendColorByChannel;
    pub const pixBlendGrayAdapt = __root.pixBlendGrayAdapt;
    pub const pixFadeWithGray = __root.pixFadeWithGray;
    pub const pixBlendHardLight = __root.pixBlendHardLight;
    pub const pixBlendCmap = __root.pixBlendCmap;
    pub const pixBlendWithGrayMask = __root.pixBlendWithGrayMask;
    pub const pixBlendBackgroundToColor = __root.pixBlendBackgroundToColor;
    pub const pixMultiplyByColor = __root.pixMultiplyByColor;
    pub const pixAlphaBlendUniform = __root.pixAlphaBlendUniform;
    pub const pixAddAlphaToBlend = __root.pixAddAlphaToBlend;
    pub const pixSetAlphaOverWhite = __root.pixSetAlphaOverWhite;
    pub const pixLinearEdgeFade = __root.pixLinearEdgeFade;
    pub const pixMaskConnComp = __root.pixMaskConnComp;
    pub const pixMaskBoxa = __root.pixMaskBoxa;
    pub const pixPaintBoxa = __root.pixPaintBoxa;
    pub const pixSetBlackOrWhiteBoxa = __root.pixSetBlackOrWhiteBoxa;
    pub const pixPaintBoxaRandom = __root.pixPaintBoxaRandom;
    pub const pixBlendBoxaRandom = __root.pixBlendBoxaRandom;
    pub const pixDrawBoxa = __root.pixDrawBoxa;
    pub const pixDrawBoxaRandom = __root.pixDrawBoxaRandom;
    pub const boxaaDisplay = __root.boxaaDisplay;
    pub const pixSplitIntoBoxa = __root.pixSplitIntoBoxa;
    pub const pixSplitComponentIntoBoxa = __root.pixSplitComponentIntoBoxa;
    pub const pixSelectLargeULComp = __root.pixSelectLargeULComp;
    pub const pixGetAllCCBorders = __root.pixGetAllCCBorders;
    pub const pixGetOuterBordersPtaa = __root.pixGetOuterBordersPtaa;
    pub const pixThinConnected = __root.pixThinConnected;
    pub const pixThinConnectedBySet = __root.pixThinConnectedBySet;
    pub const pixFindCheckerboardCorners = __root.pixFindCheckerboardCorners;
    pub const pixGetWordsInTextlines = __root.pixGetWordsInTextlines;
    pub const pixGetWordBoxesInTextlines = __root.pixGetWordBoxesInTextlines;
    pub const pixFindWordAndCharacterBoxes = __root.pixFindWordAndCharacterBoxes;
    pub const pixColorContent = __root.pixColorContent;
    pub const pixColorMagnitude = __root.pixColorMagnitude;
    pub const pixColorFraction = __root.pixColorFraction;
    pub const pixColorShiftWhitePoint = __root.pixColorShiftWhitePoint;
    pub const pixMaskOverColorPixels = __root.pixMaskOverColorPixels;
    pub const pixMaskOverGrayPixels = __root.pixMaskOverGrayPixels;
    pub const pixMaskOverColorRange = __root.pixMaskOverColorRange;
    pub const pixFindColorRegions = __root.pixFindColorRegions;
    pub const pixNumSignificantGrayColors = __root.pixNumSignificantGrayColors;
    pub const pixColorsForQuantization = __root.pixColorsForQuantization;
    pub const pixNumColors = __root.pixNumColors;
    pub const pixConvertRGBToCmapLossless = __root.pixConvertRGBToCmapLossless;
    pub const pixGetMostPopulatedColors = __root.pixGetMostPopulatedColors;
    pub const pixSimpleColorQuantize = __root.pixSimpleColorQuantize;
    pub const pixGetRGBHistogram = __root.pixGetRGBHistogram;
    pub const pixHasHighlightRed = __root.pixHasHighlightRed;
    pub const l_colorfillCreate = __root.l_colorfillCreate;
    pub const pixColorFill = __root.pixColorFill;
    pub const pixColorGrayRegions = __root.pixColorGrayRegions;
    pub const pixColorGray = __root.pixColorGray;
    pub const pixColorGrayMasked = __root.pixColorGrayMasked;
    pub const pixSnapColor = __root.pixSnapColor;
    pub const pixSnapColorCmap = __root.pixSnapColorCmap;
    pub const pixLinearMapToTargetColor = __root.pixLinearMapToTargetColor;
    pub const pixShiftByComponent = __root.pixShiftByComponent;
    pub const pixMapWithInvariantHue = __root.pixMapWithInvariantHue;
    pub const pixColorMorph = __root.pixColorMorph;
    pub const pixOctreeColorQuant = __root.pixOctreeColorQuant;
    pub const pixOctreeColorQuantGeneral = __root.pixOctreeColorQuantGeneral;
    pub const pixOctreeQuantByPopulation = __root.pixOctreeQuantByPopulation;
    pub const pixOctreeQuantNumColors = __root.pixOctreeQuantNumColors;
    pub const pixOctcubeQuantMixedWithGray = __root.pixOctcubeQuantMixedWithGray;
    pub const pixFixedOctcubeQuant256 = __root.pixFixedOctcubeQuant256;
    pub const pixFewColorsOctcubeQuant1 = __root.pixFewColorsOctcubeQuant1;
    pub const pixFewColorsOctcubeQuant2 = __root.pixFewColorsOctcubeQuant2;
    pub const pixFewColorsOctcubeQuantMixed = __root.pixFewColorsOctcubeQuantMixed;
    pub const pixFixedOctcubeQuantGenRGB = __root.pixFixedOctcubeQuantGenRGB;
    pub const pixQuantFromCmap = __root.pixQuantFromCmap;
    pub const pixOctcubeQuantFromCmap = __root.pixOctcubeQuantFromCmap;
    pub const pixOctcubeHistogram = __root.pixOctcubeHistogram;
    pub const pixRemoveUnusedColors = __root.pixRemoveUnusedColors;
    pub const pixNumberOccupiedOctcubes = __root.pixNumberOccupiedOctcubes;
    pub const pixMedianCutQuant = __root.pixMedianCutQuant;
    pub const pixMedianCutQuantGeneral = __root.pixMedianCutQuantGeneral;
    pub const pixMedianCutQuantMixed = __root.pixMedianCutQuantMixed;
    pub const pixFewColorsMedianCutQuantMixed = __root.pixFewColorsMedianCutQuantMixed;
    pub const pixMedianCutHisto = __root.pixMedianCutHisto;
    pub const pixColorSegment = __root.pixColorSegment;
    pub const pixColorSegmentCluster = __root.pixColorSegmentCluster;
    pub const pixAssignToNearestColor = __root.pixAssignToNearestColor;
    pub const pixColorSegmentClean = __root.pixColorSegmentClean;
    pub const pixColorSegmentRemoveColors = __root.pixColorSegmentRemoveColors;
    pub const pixConvertRGBToHSV = __root.pixConvertRGBToHSV;
    pub const pixConvertHSVToRGB = __root.pixConvertHSVToRGB;
    pub const pixConvertRGBToHue = __root.pixConvertRGBToHue;
    pub const pixConvertRGBToSaturation = __root.pixConvertRGBToSaturation;
    pub const pixConvertRGBToValue = __root.pixConvertRGBToValue;
    pub const pixMakeRangeMaskHS = __root.pixMakeRangeMaskHS;
    pub const pixMakeRangeMaskHV = __root.pixMakeRangeMaskHV;
    pub const pixMakeRangeMaskSV = __root.pixMakeRangeMaskSV;
    pub const pixMakeHistoHS = __root.pixMakeHistoHS;
    pub const pixMakeHistoHV = __root.pixMakeHistoHV;
    pub const pixMakeHistoSV = __root.pixMakeHistoSV;
    pub const pixFindHistoPeaksHSV = __root.pixFindHistoPeaksHSV;
    pub const pixConvertRGBToYUV = __root.pixConvertRGBToYUV;
    pub const pixConvertYUVToRGB = __root.pixConvertYUVToRGB;
    pub const pixConvertRGBToXYZ = __root.pixConvertRGBToXYZ;
    pub const pixConvertRGBToLAB = __root.pixConvertRGBToLAB;
    pub const pixEqual = __root.pixEqual;
    pub const pixEqualWithAlpha = __root.pixEqualWithAlpha;
    pub const pixEqualWithCmap = __root.pixEqualWithCmap;
    pub const pixUsesCmapColor = __root.pixUsesCmapColor;
    pub const pixCorrelationBinary = __root.pixCorrelationBinary;
    pub const pixDisplayDiff = __root.pixDisplayDiff;
    pub const pixDisplayDiffBinary = __root.pixDisplayDiffBinary;
    pub const pixCompareBinary = __root.pixCompareBinary;
    pub const pixCompareGrayOrRGB = __root.pixCompareGrayOrRGB;
    pub const pixCompareGray = __root.pixCompareGray;
    pub const pixCompareRGB = __root.pixCompareRGB;
    pub const pixCompareTiled = __root.pixCompareTiled;
    pub const pixCompareRankDifference = __root.pixCompareRankDifference;
    pub const pixTestForSimilarity = __root.pixTestForSimilarity;
    pub const pixGetDifferenceStats = __root.pixGetDifferenceStats;
    pub const pixGetDifferenceHistogram = __root.pixGetDifferenceHistogram;
    pub const pixGetPerceptualDiff = __root.pixGetPerceptualDiff;
    pub const pixGetPSNR = __root.pixGetPSNR;
    pub const pixComparePhotoRegionsByHisto = __root.pixComparePhotoRegionsByHisto;
    pub const pixGenPhotoHistos = __root.pixGenPhotoHistos;
    pub const pixPadToCenterCentroid = __root.pixPadToCenterCentroid;
    pub const pixCentroid8 = __root.pixCentroid8;
    pub const pixDecideIfPhotoImage = __root.pixDecideIfPhotoImage;
    pub const pixCompareGrayByHisto = __root.pixCompareGrayByHisto;
    pub const pixCropAlignedToCentroid = __root.pixCropAlignedToCentroid;
    pub const pixCompareWithTranslation = __root.pixCompareWithTranslation;
    pub const pixBestCorrelation = __root.pixBestCorrelation;
    pub const pixConnComp = __root.pixConnComp;
    pub const pixConnCompPixa = __root.pixConnCompPixa;
    pub const pixConnCompBB = __root.pixConnCompBB;
    pub const pixCountConnComp = __root.pixCountConnComp;
    pub const nextOnPixelInRaster = __root.nextOnPixelInRaster;
    pub const pixSeedfillBB = __root.pixSeedfillBB;
    pub const pixSeedfill4BB = __root.pixSeedfill4BB;
    pub const pixSeedfill8BB = __root.pixSeedfill8BB;
    pub const pixSeedfill = __root.pixSeedfill;
    pub const pixSeedfill4 = __root.pixSeedfill4;
    pub const pixSeedfill8 = __root.pixSeedfill8;
    pub const pixBlockconv = __root.pixBlockconv;
    pub const pixBlockconvGray = __root.pixBlockconvGray;
    pub const pixBlockconvAccum = __root.pixBlockconvAccum;
    pub const pixBlockconvGrayUnnormalized = __root.pixBlockconvGrayUnnormalized;
    pub const pixBlockconvTiled = __root.pixBlockconvTiled;
    pub const pixBlockconvGrayTile = __root.pixBlockconvGrayTile;
    pub const pixWindowedStats = __root.pixWindowedStats;
    pub const pixWindowedMean = __root.pixWindowedMean;
    pub const pixWindowedMeanSquare = __root.pixWindowedMeanSquare;
    pub const pixWindowedVariance = __root.pixWindowedVariance;
    pub const pixMeanSquareAccum = __root.pixMeanSquareAccum;
    pub const pixBlockrank = __root.pixBlockrank;
    pub const pixBlocksum = __root.pixBlocksum;
    pub const pixCensusTransform = __root.pixCensusTransform;
    pub const pixConvolve = __root.pixConvolve;
    pub const pixConvolveSep = __root.pixConvolveSep;
    pub const pixConvolveRGB = __root.pixConvolveRGB;
    pub const pixConvolveRGBSep = __root.pixConvolveRGBSep;
    pub const pixConvolveWithBias = __root.pixConvolveWithBias;
    pub const pixAddGaussianNoise = __root.pixAddGaussianNoise;
    pub const pixCorrelationScore = __root.pixCorrelationScore;
    pub const pixCorrelationScoreThresholded = __root.pixCorrelationScoreThresholded;
    pub const pixCorrelationScoreSimple = __root.pixCorrelationScoreSimple;
    pub const pixCorrelationScoreShifted = __root.pixCorrelationScoreShifted;
    pub const dewarpCreate = __root.dewarpCreate;
    pub const dewarpGetTextlineCenters = __root.dewarpGetTextlineCenters;
    pub const dewarpRemoveShortLines = __root.dewarpRemoveShortLines;
    pub const dewarpSinglePage = __root.dewarpSinglePage;
    pub const dewarpSinglePageInit = __root.dewarpSinglePageInit;
    pub const dewarpSinglePageRun = __root.dewarpSinglePageRun;
    pub const pixConvertDataToDna = __root.pixConvertDataToDna;
    pub const pixMorphDwa_2 = __root.pixMorphDwa_2;
    pub const pixFMorphopGen_2 = __root.pixFMorphopGen_2;
    pub const pixSobelEdgeFilter = __root.pixSobelEdgeFilter;
    pub const pixTwoSidedEdgeFilter = __root.pixTwoSidedEdgeFilter;
    pub const pixMeasureEdgeSmoothness = __root.pixMeasureEdgeSmoothness;
    pub const pixGetEdgeProfile = __root.pixGetEdgeProfile;
    pub const pixGetLastOffPixelInRun = __root.pixGetLastOffPixelInRun;
    pub const pixGetLastOnPixelInRun = __root.pixGetLastOnPixelInRun;
    pub const pixGammaTRC = __root.pixGammaTRC;
    pub const pixGammaTRCMasked = __root.pixGammaTRCMasked;
    pub const pixGammaTRCWithAlpha = __root.pixGammaTRCWithAlpha;
    pub const pixContrastTRC = __root.pixContrastTRC;
    pub const pixContrastTRCMasked = __root.pixContrastTRCMasked;
    pub const pixEqualizeTRC = __root.pixEqualizeTRC;
    pub const numaEqualizeTRC = __root.numaEqualizeTRC;
    pub const pixTRCMap = __root.pixTRCMap;
    pub const pixTRCMapGeneral = __root.pixTRCMapGeneral;
    pub const pixUnsharpMasking = __root.pixUnsharpMasking;
    pub const pixUnsharpMaskingGray = __root.pixUnsharpMaskingGray;
    pub const pixUnsharpMaskingFast = __root.pixUnsharpMaskingFast;
    pub const pixUnsharpMaskingGrayFast = __root.pixUnsharpMaskingGrayFast;
    pub const pixUnsharpMaskingGray1D = __root.pixUnsharpMaskingGray1D;
    pub const pixUnsharpMaskingGray2D = __root.pixUnsharpMaskingGray2D;
    pub const pixModifyHue = __root.pixModifyHue;
    pub const pixModifySaturation = __root.pixModifySaturation;
    pub const pixMeasureSaturation = __root.pixMeasureSaturation;
    pub const pixModifyBrightness = __root.pixModifyBrightness;
    pub const pixMosaicColorShiftRGB = __root.pixMosaicColorShiftRGB;
    pub const pixColorShiftRGB = __root.pixColorShiftRGB;
    pub const pixDarkenGray = __root.pixDarkenGray;
    pub const pixMultConstantColor = __root.pixMultConstantColor;
    pub const pixMultMatrixColor = __root.pixMultMatrixColor;
    pub const pixHalfEdgeByBandpass = __root.pixHalfEdgeByBandpass;
    pub const pixHMTDwa_1 = __root.pixHMTDwa_1;
    pub const pixFHMTGen_1 = __root.pixFHMTGen_1;
    pub const pixItalicWords = __root.pixItalicWords;
    pub const pixOrientCorrect = __root.pixOrientCorrect;
    pub const pixOrientDetect = __root.pixOrientDetect;
    pub const pixUpDownDetect = __root.pixUpDownDetect;
    pub const pixMirrorDetect = __root.pixMirrorDetect;
    pub const pixMorphDwa_1 = __root.pixMorphDwa_1;
    pub const pixFMorphopGen_1 = __root.pixFMorphopGen_1;
    pub const pixConvertToFPix = __root.pixConvertToFPix;
    pub const pixConvertToDPix = __root.pixConvertToDPix;
    pub const pixComponentFunction = __root.pixComponentFunction;
    pub const pixRenderPta = __root.pixRenderPta;
    pub const pixRenderPtaArb = __root.pixRenderPtaArb;
    pub const pixRenderPtaBlend = __root.pixRenderPtaBlend;
    pub const pixRenderLine = __root.pixRenderLine;
    pub const pixRenderLineArb = __root.pixRenderLineArb;
    pub const pixRenderLineBlend = __root.pixRenderLineBlend;
    pub const pixRenderBox = __root.pixRenderBox;
    pub const pixRenderBoxArb = __root.pixRenderBoxArb;
    pub const pixRenderBoxBlend = __root.pixRenderBoxBlend;
    pub const pixRenderBoxa = __root.pixRenderBoxa;
    pub const pixRenderBoxaArb = __root.pixRenderBoxaArb;
    pub const pixRenderBoxaBlend = __root.pixRenderBoxaBlend;
    pub const pixRenderHashBox = __root.pixRenderHashBox;
    pub const pixRenderHashBoxArb = __root.pixRenderHashBoxArb;
    pub const pixRenderHashBoxBlend = __root.pixRenderHashBoxBlend;
    pub const pixRenderHashMaskArb = __root.pixRenderHashMaskArb;
    pub const pixRenderHashBoxa = __root.pixRenderHashBoxa;
    pub const pixRenderHashBoxaArb = __root.pixRenderHashBoxaArb;
    pub const pixRenderHashBoxaBlend = __root.pixRenderHashBoxaBlend;
    pub const pixRenderPolyline = __root.pixRenderPolyline;
    pub const pixRenderPolylineArb = __root.pixRenderPolylineArb;
    pub const pixRenderPolylineBlend = __root.pixRenderPolylineBlend;
    pub const pixRenderGridArb = __root.pixRenderGridArb;
    pub const pixRenderRandomCmapPtaa = __root.pixRenderRandomCmapPtaa;
    pub const pixFillPolygon = __root.pixFillPolygon;
    pub const pixRenderContours = __root.pixRenderContours;
    pub const pixGeneratePtaBoundary = __root.pixGeneratePtaBoundary;
    pub const pixErodeGray = __root.pixErodeGray;
    pub const pixDilateGray = __root.pixDilateGray;
    pub const pixOpenGray = __root.pixOpenGray;
    pub const pixCloseGray = __root.pixCloseGray;
    pub const pixErodeGray3 = __root.pixErodeGray3;
    pub const pixDilateGray3 = __root.pixDilateGray3;
    pub const pixOpenGray3 = __root.pixOpenGray3;
    pub const pixCloseGray3 = __root.pixCloseGray3;
    pub const pixDitherToBinary = __root.pixDitherToBinary;
    pub const pixDitherToBinarySpec = __root.pixDitherToBinarySpec;
    pub const pixThresholdToBinary = __root.pixThresholdToBinary;
    pub const pixVarThresholdToBinary = __root.pixVarThresholdToBinary;
    pub const pixAdaptThresholdToBinary = __root.pixAdaptThresholdToBinary;
    pub const pixAdaptThresholdToBinaryGen = __root.pixAdaptThresholdToBinaryGen;
    pub const pixGenerateMaskByValue = __root.pixGenerateMaskByValue;
    pub const pixGenerateMaskByBand = __root.pixGenerateMaskByBand;
    pub const pixDitherTo2bpp = __root.pixDitherTo2bpp;
    pub const pixDitherTo2bppSpec = __root.pixDitherTo2bppSpec;
    pub const pixThresholdTo2bpp = __root.pixThresholdTo2bpp;
    pub const pixThresholdTo4bpp = __root.pixThresholdTo4bpp;
    pub const pixThresholdOn8bpp = __root.pixThresholdOn8bpp;
    pub const pixThresholdGrayArb = __root.pixThresholdGrayArb;
    pub const pixGenerateMaskByBand32 = __root.pixGenerateMaskByBand32;
    pub const pixGenerateMaskByDiscr32 = __root.pixGenerateMaskByDiscr32;
    pub const pixGrayQuantFromHisto = __root.pixGrayQuantFromHisto;
    pub const pixGrayQuantFromCmap = __root.pixGrayQuantFromCmap;
    pub const pixHaustest = __root.pixHaustest;
    pub const pixRankHaustest = __root.pixRankHaustest;
    pub const jbGetComponents = __root.jbGetComponents;
    pub const pixWordMaskByDilation = __root.pixWordMaskByDilation;
    pub const pixWordBoxesByDilation = __root.pixWordBoxesByDilation;
    pub const pixSetChromaSampling = __root.pixSetChromaSampling;
    pub const kernelCreateFromPix = __root.kernelCreateFromPix;
    pub const pixSearchBinaryMaze = __root.pixSearchBinaryMaze;
    pub const pixSearchGrayMaze = __root.pixSearchGrayMaze;
    pub const pixDilate = __root.pixDilate;
    pub const pixErode = __root.pixErode;
    pub const pixHMT = __root.pixHMT;
    pub const pixOpen = __root.pixOpen;
    pub const pixClose = __root.pixClose;
    pub const pixCloseSafe = __root.pixCloseSafe;
    pub const pixOpenGeneralized = __root.pixOpenGeneralized;
    pub const pixCloseGeneralized = __root.pixCloseGeneralized;
    pub const pixDilateBrick = __root.pixDilateBrick;
    pub const pixErodeBrick = __root.pixErodeBrick;
    pub const pixOpenBrick = __root.pixOpenBrick;
    pub const pixCloseBrick = __root.pixCloseBrick;
    pub const pixCloseSafeBrick = __root.pixCloseSafeBrick;
    pub const pixDilateCompBrick = __root.pixDilateCompBrick;
    pub const pixErodeCompBrick = __root.pixErodeCompBrick;
    pub const pixOpenCompBrick = __root.pixOpenCompBrick;
    pub const pixCloseCompBrick = __root.pixCloseCompBrick;
    pub const pixCloseSafeCompBrick = __root.pixCloseSafeCompBrick;
    pub const pixExtractBoundary = __root.pixExtractBoundary;
    pub const pixMorphSequenceMasked = __root.pixMorphSequenceMasked;
    pub const pixMorphSequenceByComponent = __root.pixMorphSequenceByComponent;
    pub const pixMorphSequenceByRegion = __root.pixMorphSequenceByRegion;
    pub const pixaMorphSequenceByRegion = __root.pixaMorphSequenceByRegion;
    pub const pixUnionOfMorphOps = __root.pixUnionOfMorphOps;
    pub const pixIntersectionOfMorphOps = __root.pixIntersectionOfMorphOps;
    pub const pixSelectiveConnCompFill = __root.pixSelectiveConnCompFill;
    pub const pixRemoveMatchedPattern = __root.pixRemoveMatchedPattern;
    pub const pixDisplayMatchedPattern = __root.pixDisplayMatchedPattern;
    pub const pixSeedfillMorph = __root.pixSeedfillMorph;
    pub const pixRunHistogramMorph = __root.pixRunHistogramMorph;
    pub const pixTophat = __root.pixTophat;
    pub const pixHDome = __root.pixHDome;
    pub const pixFastTophat = __root.pixFastTophat;
    pub const pixMorphGradient = __root.pixMorphGradient;
    pub const pixCentroid = __root.pixCentroid;
    pub const pixDilateBrickDwa = __root.pixDilateBrickDwa;
    pub const pixErodeBrickDwa = __root.pixErodeBrickDwa;
    pub const pixOpenBrickDwa = __root.pixOpenBrickDwa;
    pub const pixCloseBrickDwa = __root.pixCloseBrickDwa;
    pub const pixDilateCompBrickDwa = __root.pixDilateCompBrickDwa;
    pub const pixErodeCompBrickDwa = __root.pixErodeCompBrickDwa;
    pub const pixOpenCompBrickDwa = __root.pixOpenCompBrickDwa;
    pub const pixCloseCompBrickDwa = __root.pixCloseCompBrickDwa;
    pub const pixDilateCompBrickExtendDwa = __root.pixDilateCompBrickExtendDwa;
    pub const pixErodeCompBrickExtendDwa = __root.pixErodeCompBrickExtendDwa;
    pub const pixOpenCompBrickExtendDwa = __root.pixOpenCompBrickExtendDwa;
    pub const pixCloseCompBrickExtendDwa = __root.pixCloseCompBrickExtendDwa;
    pub const pixMorphSequence = __root.pixMorphSequence;
    pub const pixMorphCompSequence = __root.pixMorphCompSequence;
    pub const pixMorphSequenceDwa = __root.pixMorphSequenceDwa;
    pub const pixMorphCompSequenceDwa = __root.pixMorphCompSequenceDwa;
    pub const pixGrayMorphSequence = __root.pixGrayMorphSequence;
    pub const pixColorMorphSequence = __root.pixColorMorphSequence;
    pub const pixGetRegionsBinary = __root.pixGetRegionsBinary;
    pub const pixGenHalftoneMask = __root.pixGenHalftoneMask;
    pub const pixGenerateHalftoneMask = __root.pixGenerateHalftoneMask;
    pub const pixGenTextlineMask = __root.pixGenTextlineMask;
    pub const pixGenTextblockMask = __root.pixGenTextblockMask;
    pub const pixCropImage = __root.pixCropImage;
    pub const pixCleanImage = __root.pixCleanImage;
    pub const pixFindPageForeground = __root.pixFindPageForeground;
    pub const pixSplitIntoCharacters = __root.pixSplitIntoCharacters;
    pub const pixSplitComponentWithProfile = __root.pixSplitComponentWithProfile;
    pub const pixExtractTextlines = __root.pixExtractTextlines;
    pub const pixExtractRawTextlines = __root.pixExtractRawTextlines;
    pub const pixCountTextColumns = __root.pixCountTextColumns;
    pub const pixDecideIfText = __root.pixDecideIfText;
    pub const pixFindThreshFgExtent = __root.pixFindThreshFgExtent;
    pub const pixDecideIfTable = __root.pixDecideIfTable;
    pub const pixPrepare1bpp = __root.pixPrepare1bpp;
    pub const pixEstimateBackground = __root.pixEstimateBackground;
    pub const pixFindLargeRectangles = __root.pixFindLargeRectangles;
    pub const pixFindLargestRectangle = __root.pixFindLargestRectangle;
    pub const pixFindRectangleInCC = __root.pixFindRectangleInCC;
    pub const pixAutoPhotoinvert = __root.pixAutoPhotoinvert;
    pub const pixSetSelectCmap = __root.pixSetSelectCmap;
    pub const pixColorGrayRegionsCmap = __root.pixColorGrayRegionsCmap;
    pub const pixColorGrayCmap = __root.pixColorGrayCmap;
    pub const pixColorGrayMaskedCmap = __root.pixColorGrayMaskedCmap;
    pub const pixSetSelectMaskedCmap = __root.pixSetSelectMaskedCmap;
    pub const pixSetMaskedCmap = __root.pixSetMaskedCmap;
    pub const selectDefaultPdfEncoding = __root.selectDefaultPdfEncoding;
    pub const pixConvertToPdf = __root.pixConvertToPdf;
    pub const pixConvertToPdfSegmented = __root.pixConvertToPdfSegmented;
    pub const pixConvertToPdfDataSegmented = __root.pixConvertToPdfDataSegmented;
    pub const pixConvertToPdfData = __root.pixConvertToPdfData;
    pub const pixGenerateCIData = __root.pixGenerateCIData;
    pub const pixCreateTemplate = __root.pixCreateTemplate;
    pub const pixCreateTemplateNoInit = __root.pixCreateTemplateNoInit;
    pub const pixClone = __root.pixClone;
    pub const pixCopy = __root.pixCopy;
    pub const pixResizeImageData = __root.pixResizeImageData;
    pub const pixCopyColormap = __root.pixCopyColormap;
    pub const pixTransferAllData = __root.pixTransferAllData;
    pub const pixGetWidth = __root.pixGetWidth;
    pub const pixSetWidth = __root.pixSetWidth;
    pub const pixGetHeight = __root.pixGetHeight;
    pub const pixSetHeight = __root.pixSetHeight;
    pub const pixGetDepth = __root.pixGetDepth;
    pub const pixSetDepth = __root.pixSetDepth;
    pub const pixGetDimensions = __root.pixGetDimensions;
    pub const pixSetDimensions = __root.pixSetDimensions;
    pub const pixCopyDimensions = __root.pixCopyDimensions;
    pub const pixGetSpp = __root.pixGetSpp;
    pub const pixSetSpp = __root.pixSetSpp;
    pub const pixCopySpp = __root.pixCopySpp;
    pub const pixGetWpl = __root.pixGetWpl;
    pub const pixSetWpl = __root.pixSetWpl;
    pub const pixGetXRes = __root.pixGetXRes;
    pub const pixSetXRes = __root.pixSetXRes;
    pub const pixGetYRes = __root.pixGetYRes;
    pub const pixSetYRes = __root.pixSetYRes;
    pub const pixGetResolution = __root.pixGetResolution;
    pub const pixSetResolution = __root.pixSetResolution;
    pub const pixCopyResolution = __root.pixCopyResolution;
    pub const pixScaleResolution = __root.pixScaleResolution;
    pub const pixGetInputFormat = __root.pixGetInputFormat;
    pub const pixSetInputFormat = __root.pixSetInputFormat;
    pub const pixCopyInputFormat = __root.pixCopyInputFormat;
    pub const pixSetSpecial = __root.pixSetSpecial;
    pub const pixGetText = __root.pixGetText;
    pub const pixSetText = __root.pixSetText;
    pub const pixAddText = __root.pixAddText;
    pub const pixCopyText = __root.pixCopyText;
    pub const pixGetTextCompNew = __root.pixGetTextCompNew;
    pub const pixSetTextCompNew = __root.pixSetTextCompNew;
    pub const pixGetColormap = __root.pixGetColormap;
    pub const pixSetColormap = __root.pixSetColormap;
    pub const pixDestroyColormap = __root.pixDestroyColormap;
    pub const pixGetData = __root.pixGetData;
    pub const pixFreeAndSetData = __root.pixFreeAndSetData;
    pub const pixSetData = __root.pixSetData;
    pub const pixFreeData = __root.pixFreeData;
    pub const pixExtractData = __root.pixExtractData;
    pub const pixGetLinePtrs = __root.pixGetLinePtrs;
    pub const pixSizesEqual = __root.pixSizesEqual;
    pub const pixMaxAspectRatio = __root.pixMaxAspectRatio;
    pub const pixGetPixel = __root.pixGetPixel;
    pub const pixSetPixel = __root.pixSetPixel;
    pub const pixGetRGBPixel = __root.pixGetRGBPixel;
    pub const pixSetRGBPixel = __root.pixSetRGBPixel;
    pub const pixSetCmapPixel = __root.pixSetCmapPixel;
    pub const pixGetRandomPixel = __root.pixGetRandomPixel;
    pub const pixClearPixel = __root.pixClearPixel;
    pub const pixFlipPixel = __root.pixFlipPixel;
    pub const pixGetBlackOrWhiteVal = __root.pixGetBlackOrWhiteVal;
    pub const pixClearAll = __root.pixClearAll;
    pub const pixSetAll = __root.pixSetAll;
    pub const pixSetAllGray = __root.pixSetAllGray;
    pub const pixSetAllArbitrary = __root.pixSetAllArbitrary;
    pub const pixSetBlackOrWhite = __root.pixSetBlackOrWhite;
    pub const pixSetComponentArbitrary = __root.pixSetComponentArbitrary;
    pub const pixClearInRect = __root.pixClearInRect;
    pub const pixSetInRect = __root.pixSetInRect;
    pub const pixSetInRectArbitrary = __root.pixSetInRectArbitrary;
    pub const pixBlendInRect = __root.pixBlendInRect;
    pub const pixSetPadBits = __root.pixSetPadBits;
    pub const pixSetPadBitsBand = __root.pixSetPadBitsBand;
    pub const pixSetOrClearBorder = __root.pixSetOrClearBorder;
    pub const pixSetBorderVal = __root.pixSetBorderVal;
    pub const pixSetBorderRingVal = __root.pixSetBorderRingVal;
    pub const pixSetMirroredBorder = __root.pixSetMirroredBorder;
    pub const pixCopyBorder = __root.pixCopyBorder;
    pub const pixAddBorder = __root.pixAddBorder;
    pub const pixAddBlackOrWhiteBorder = __root.pixAddBlackOrWhiteBorder;
    pub const pixAddBorderGeneral = __root.pixAddBorderGeneral;
    pub const pixAddMultipleBlackWhiteBorders = __root.pixAddMultipleBlackWhiteBorders;
    pub const pixRemoveBorder = __root.pixRemoveBorder;
    pub const pixRemoveBorderGeneral = __root.pixRemoveBorderGeneral;
    pub const pixRemoveBorderToSize = __root.pixRemoveBorderToSize;
    pub const pixAddMirroredBorder = __root.pixAddMirroredBorder;
    pub const pixAddRepeatedBorder = __root.pixAddRepeatedBorder;
    pub const pixAddMixedBorder = __root.pixAddMixedBorder;
    pub const pixAddContinuedBorder = __root.pixAddContinuedBorder;
    pub const pixShiftAndTransferAlpha = __root.pixShiftAndTransferAlpha;
    pub const pixDisplayLayersRGBA = __root.pixDisplayLayersRGBA;
    pub const pixCreateRGBImage = __root.pixCreateRGBImage;
    pub const pixGetRGBComponent = __root.pixGetRGBComponent;
    pub const pixSetRGBComponent = __root.pixSetRGBComponent;
    pub const pixGetRGBComponentCmap = __root.pixGetRGBComponentCmap;
    pub const pixCopyRGBComponent = __root.pixCopyRGBComponent;
    pub const pixGetRGBLine = __root.pixGetRGBLine;
    pub const pixEndianByteSwapNew = __root.pixEndianByteSwapNew;
    pub const pixEndianByteSwap = __root.pixEndianByteSwap;
    pub const pixEndianTwoByteSwapNew = __root.pixEndianTwoByteSwapNew;
    pub const pixEndianTwoByteSwap = __root.pixEndianTwoByteSwap;
    pub const pixGetRasterData = __root.pixGetRasterData;
    pub const pixInferResolution = __root.pixInferResolution;
    pub const pixAlphaIsOpaque = __root.pixAlphaIsOpaque;
    pub const pixSetupByteProcessing = __root.pixSetupByteProcessing;
    pub const pixCleanupByteProcessing = __root.pixCleanupByteProcessing;
    pub const pixSetMasked = __root.pixSetMasked;
    pub const pixSetMaskedGeneral = __root.pixSetMaskedGeneral;
    pub const pixCombineMasked = __root.pixCombineMasked;
    pub const pixCombineMaskedGeneral = __root.pixCombineMaskedGeneral;
    pub const pixPaintThroughMask = __root.pixPaintThroughMask;
    pub const pixCopyWithBoxa = __root.pixCopyWithBoxa;
    pub const pixPaintSelfThroughMask = __root.pixPaintSelfThroughMask;
    pub const pixMakeMaskFromVal = __root.pixMakeMaskFromVal;
    pub const pixMakeMaskFromLUT = __root.pixMakeMaskFromLUT;
    pub const pixMakeArbMaskFromRGB = __root.pixMakeArbMaskFromRGB;
    pub const pixSetUnderTransparency = __root.pixSetUnderTransparency;
    pub const pixMakeAlphaFromMask = __root.pixMakeAlphaFromMask;
    pub const pixGetColorNearMaskBoundary = __root.pixGetColorNearMaskBoundary;
    pub const pixDisplaySelectedPixels = __root.pixDisplaySelectedPixels;
    pub const pixInvert = __root.pixInvert;
    pub const pixOr = __root.pixOr;
    pub const pixAnd = __root.pixAnd;
    pub const pixXor = __root.pixXor;
    pub const pixSubtract = __root.pixSubtract;
    pub const pixZero = __root.pixZero;
    pub const pixForegroundFraction = __root.pixForegroundFraction;
    pub const pixCountPixels = __root.pixCountPixels;
    pub const pixCountPixelsInRect = __root.pixCountPixelsInRect;
    pub const pixCountByRow = __root.pixCountByRow;
    pub const pixCountByColumn = __root.pixCountByColumn;
    pub const pixCountPixelsByRow = __root.pixCountPixelsByRow;
    pub const pixCountPixelsByColumn = __root.pixCountPixelsByColumn;
    pub const pixCountPixelsInRow = __root.pixCountPixelsInRow;
    pub const pixGetMomentByColumn = __root.pixGetMomentByColumn;
    pub const pixThresholdPixelSum = __root.pixThresholdPixelSum;
    pub const pixAverageByRow = __root.pixAverageByRow;
    pub const pixAverageByColumn = __root.pixAverageByColumn;
    pub const pixAverageInRect = __root.pixAverageInRect;
    pub const pixAverageInRectRGB = __root.pixAverageInRectRGB;
    pub const pixVarianceByRow = __root.pixVarianceByRow;
    pub const pixVarianceByColumn = __root.pixVarianceByColumn;
    pub const pixVarianceInRect = __root.pixVarianceInRect;
    pub const pixAbsDiffByRow = __root.pixAbsDiffByRow;
    pub const pixAbsDiffByColumn = __root.pixAbsDiffByColumn;
    pub const pixAbsDiffInRect = __root.pixAbsDiffInRect;
    pub const pixAbsDiffOnLine = __root.pixAbsDiffOnLine;
    pub const pixCountArbInRect = __root.pixCountArbInRect;
    pub const pixMirroredTiling = __root.pixMirroredTiling;
    pub const pixFindRepCloseTile = __root.pixFindRepCloseTile;
    pub const pixGetGrayHistogram = __root.pixGetGrayHistogram;
    pub const pixGetGrayHistogramMasked = __root.pixGetGrayHistogramMasked;
    pub const pixGetGrayHistogramInRect = __root.pixGetGrayHistogramInRect;
    pub const pixGetGrayHistogramTiled = __root.pixGetGrayHistogramTiled;
    pub const pixGetColorHistogram = __root.pixGetColorHistogram;
    pub const pixGetColorHistogramMasked = __root.pixGetColorHistogramMasked;
    pub const pixGetCmapHistogram = __root.pixGetCmapHistogram;
    pub const pixGetCmapHistogramMasked = __root.pixGetCmapHistogramMasked;
    pub const pixGetCmapHistogramInRect = __root.pixGetCmapHistogramInRect;
    pub const pixCountRGBColorsByHash = __root.pixCountRGBColorsByHash;
    pub const pixCountRGBColors = __root.pixCountRGBColors;
    pub const pixGetColorAmapHistogram = __root.pixGetColorAmapHistogram;
    pub const pixGetRankValue = __root.pixGetRankValue;
    pub const pixGetRankValueMaskedRGB = __root.pixGetRankValueMaskedRGB;
    pub const pixGetRankValueMasked = __root.pixGetRankValueMasked;
    pub const pixGetPixelAverage = __root.pixGetPixelAverage;
    pub const pixGetPixelStats = __root.pixGetPixelStats;
    pub const pixGetAverageMaskedRGB = __root.pixGetAverageMaskedRGB;
    pub const pixGetAverageMasked = __root.pixGetAverageMasked;
    pub const pixGetAverageTiledRGB = __root.pixGetAverageTiledRGB;
    pub const pixGetAverageTiled = __root.pixGetAverageTiled;
    pub const pixRowStats = __root.pixRowStats;
    pub const pixColumnStats = __root.pixColumnStats;
    pub const pixGetRangeValues = __root.pixGetRangeValues;
    pub const pixGetExtremeValue = __root.pixGetExtremeValue;
    pub const pixGetMaxValueInRect = __root.pixGetMaxValueInRect;
    pub const pixGetMaxColorIndex = __root.pixGetMaxColorIndex;
    pub const pixGetBinnedComponentRange = __root.pixGetBinnedComponentRange;
    pub const pixGetRankColorArray = __root.pixGetRankColorArray;
    pub const pixGetBinnedColor = __root.pixGetBinnedColor;
    pub const pixRankBinByStrip = __root.pixRankBinByStrip;
    pub const pixGetRowStats = __root.pixGetRowStats;
    pub const pixGetColumnStats = __root.pixGetColumnStats;
    pub const pixSetPixelColumn = __root.pixSetPixelColumn;
    pub const pixThresholdForFgBg = __root.pixThresholdForFgBg;
    pub const pixSplitDistributionFgBg = __root.pixSplitDistributionFgBg;
    pub const pixFindAreaPerimRatio = __root.pixFindAreaPerimRatio;
    pub const pixFindPerimToAreaRatio = __root.pixFindPerimToAreaRatio;
    pub const pixFindPerimSizeRatio = __root.pixFindPerimSizeRatio;
    pub const pixFindAreaFraction = __root.pixFindAreaFraction;
    pub const pixFindAreaFractionMasked = __root.pixFindAreaFractionMasked;
    pub const pixFindOverlapFraction = __root.pixFindOverlapFraction;
    pub const pixFindRectangleComps = __root.pixFindRectangleComps;
    pub const pixConformsToRectangle = __root.pixConformsToRectangle;
    pub const pixExtractRectangularRegions = __root.pixExtractRectangularRegions;
    pub const pixClipRectangles = __root.pixClipRectangles;
    pub const pixClipRectangle = __root.pixClipRectangle;
    pub const pixClipRectangleWithBorder = __root.pixClipRectangleWithBorder;
    pub const pixClipMasked = __root.pixClipMasked;
    pub const pixCropToMatch = __root.pixCropToMatch;
    pub const pixCropToSize = __root.pixCropToSize;
    pub const pixResizeToMatch = __root.pixResizeToMatch;
    pub const pixSelectComponentBySize = __root.pixSelectComponentBySize;
    pub const pixFilterComponentBySize = __root.pixFilterComponentBySize;
    pub const pixMakeCoveringOfRectangles = __root.pixMakeCoveringOfRectangles;
    pub const pixFractionFgInMask = __root.pixFractionFgInMask;
    pub const pixClipToForeground = __root.pixClipToForeground;
    pub const pixTestClipToForeground = __root.pixTestClipToForeground;
    pub const pixClipBoxToForeground = __root.pixClipBoxToForeground;
    pub const pixScanForForeground = __root.pixScanForForeground;
    pub const pixClipBoxToEdges = __root.pixClipBoxToEdges;
    pub const pixScanForEdge = __root.pixScanForEdge;
    pub const pixExtractOnLine = __root.pixExtractOnLine;
    pub const pixAverageOnLine = __root.pixAverageOnLine;
    pub const pixAverageIntensityProfile = __root.pixAverageIntensityProfile;
    pub const pixReversalProfile = __root.pixReversalProfile;
    pub const pixWindowedVarianceOnLine = __root.pixWindowedVarianceOnLine;
    pub const pixMinMaxNearLine = __root.pixMinMaxNearLine;
    pub const pixRankRowTransform = __root.pixRankRowTransform;
    pub const pixRankColumnTransform = __root.pixRankColumnTransform;
    pub const pixaCreateFromPix = __root.pixaCreateFromPix;
    pub const pixaCreateFromBoxa = __root.pixaCreateFromBoxa;
    pub const pixaSplitPix = __root.pixaSplitPix;
    pub const pixaccCreateFromPix = __root.pixaccCreateFromPix;
    pub const pixSelectBySize = __root.pixSelectBySize;
    pub const pixSelectByPerimToAreaRatio = __root.pixSelectByPerimToAreaRatio;
    pub const pixSelectByPerimSizeRatio = __root.pixSelectByPerimSizeRatio;
    pub const pixSelectByAreaFraction = __root.pixSelectByAreaFraction;
    pub const pixSelectByArea = __root.pixSelectByArea;
    pub const pixSelectByWidthHeightRatio = __root.pixSelectByWidthHeightRatio;
    pub const pixRemoveWithIndicator = __root.pixRemoveWithIndicator;
    pub const pixAddWithIndicator = __root.pixAddWithIndicator;
    pub const pixaRenderComponent = __root.pixaRenderComponent;
    pub const pixaMakeFromTiledPix = __root.pixaMakeFromTiledPix;
    pub const pixGetTileCount = __root.pixGetTileCount;
    pub const pixAddConstantGray = __root.pixAddConstantGray;
    pub const pixMultConstantGray = __root.pixMultConstantGray;
    pub const pixAddGray = __root.pixAddGray;
    pub const pixSubtractGray = __root.pixSubtractGray;
    pub const pixMultiplyGray = __root.pixMultiplyGray;
    pub const pixThresholdToValue = __root.pixThresholdToValue;
    pub const pixFinalAccumulate = __root.pixFinalAccumulate;
    pub const pixFinalAccumulateThreshold = __root.pixFinalAccumulateThreshold;
    pub const pixAccumulate = __root.pixAccumulate;
    pub const pixMultConstAccumulate = __root.pixMultConstAccumulate;
    pub const pixAbsDifference = __root.pixAbsDifference;
    pub const pixAddRGB = __root.pixAddRGB;
    pub const pixMinOrMax = __root.pixMinOrMax;
    pub const pixMaxDynamicRange = __root.pixMaxDynamicRange;
    pub const pixMaxDynamicRangeRGB = __root.pixMaxDynamicRangeRGB;
    pub const pixcompCreateFromPix = __root.pixcompCreateFromPix;
    pub const pixThreshold8 = __root.pixThreshold8;
    pub const pixRemoveColormapGeneral = __root.pixRemoveColormapGeneral;
    pub const pixRemoveColormap = __root.pixRemoveColormap;
    pub const pixAddGrayColormap8 = __root.pixAddGrayColormap8;
    pub const pixAddMinimalGrayColormap8 = __root.pixAddMinimalGrayColormap8;
    pub const pixConvertRGBToLuminance = __root.pixConvertRGBToLuminance;
    pub const pixConvertRGBToGrayGeneral = __root.pixConvertRGBToGrayGeneral;
    pub const pixConvertRGBToGray = __root.pixConvertRGBToGray;
    pub const pixConvertRGBToGrayFast = __root.pixConvertRGBToGrayFast;
    pub const pixConvertRGBToGrayMinMax = __root.pixConvertRGBToGrayMinMax;
    pub const pixConvertRGBToGraySatBoost = __root.pixConvertRGBToGraySatBoost;
    pub const pixConvertRGBToGrayArb = __root.pixConvertRGBToGrayArb;
    pub const pixConvertRGBToBinaryArb = __root.pixConvertRGBToBinaryArb;
    pub const pixConvertGrayToColormap = __root.pixConvertGrayToColormap;
    pub const pixConvertGrayToColormap8 = __root.pixConvertGrayToColormap8;
    pub const pixColorizeGray = __root.pixColorizeGray;
    pub const pixConvertRGBToColormap = __root.pixConvertRGBToColormap;
    pub const pixConvertCmapTo1 = __root.pixConvertCmapTo1;
    pub const pixQuantizeIfFewColors = __root.pixQuantizeIfFewColors;
    pub const pixConvert16To8 = __root.pixConvert16To8;
    pub const pixConvertGrayToFalseColor = __root.pixConvertGrayToFalseColor;
    pub const pixUnpackBinary = __root.pixUnpackBinary;
    pub const pixConvert1To16 = __root.pixConvert1To16;
    pub const pixConvert1To32 = __root.pixConvert1To32;
    pub const pixConvert1To2Cmap = __root.pixConvert1To2Cmap;
    pub const pixConvert1To2 = __root.pixConvert1To2;
    pub const pixConvert1To4Cmap = __root.pixConvert1To4Cmap;
    pub const pixConvert1To4 = __root.pixConvert1To4;
    pub const pixConvert1To8Cmap = __root.pixConvert1To8Cmap;
    pub const pixConvert1To8 = __root.pixConvert1To8;
    pub const pixConvert2To8 = __root.pixConvert2To8;
    pub const pixConvert4To8 = __root.pixConvert4To8;
    pub const pixConvert8To16 = __root.pixConvert8To16;
    pub const pixConvertTo2 = __root.pixConvertTo2;
    pub const pixConvert8To2 = __root.pixConvert8To2;
    pub const pixConvertTo4 = __root.pixConvertTo4;
    pub const pixConvert8To4 = __root.pixConvert8To4;
    pub const pixConvertTo1Adaptive = __root.pixConvertTo1Adaptive;
    pub const pixConvertTo1 = __root.pixConvertTo1;
    pub const pixConvertTo1BySampling = __root.pixConvertTo1BySampling;
    pub const pixConvertTo8 = __root.pixConvertTo8;
    pub const pixConvertTo8BySampling = __root.pixConvertTo8BySampling;
    pub const pixConvertTo8Colormap = __root.pixConvertTo8Colormap;
    pub const pixConvertTo16 = __root.pixConvertTo16;
    pub const pixConvertTo32 = __root.pixConvertTo32;
    pub const pixConvertTo32BySampling = __root.pixConvertTo32BySampling;
    pub const pixConvert8To32 = __root.pixConvert8To32;
    pub const pixConvertTo8Or32 = __root.pixConvertTo8Or32;
    pub const pixConvert24To32 = __root.pixConvert24To32;
    pub const pixConvert32To24 = __root.pixConvert32To24;
    pub const pixConvert32To16 = __root.pixConvert32To16;
    pub const pixConvert32To8 = __root.pixConvert32To8;
    pub const pixRemoveAlpha = __root.pixRemoveAlpha;
    pub const pixAddAlphaTo1bpp = __root.pixAddAlphaTo1bpp;
    pub const pixConvertLossless = __root.pixConvertLossless;
    pub const pixConvertForPSWrap = __root.pixConvertForPSWrap;
    pub const pixConvertToSubpixelRGB = __root.pixConvertToSubpixelRGB;
    pub const pixConvertGrayToSubpixelRGB = __root.pixConvertGrayToSubpixelRGB;
    pub const pixConvertColorToSubpixelRGB = __root.pixConvertColorToSubpixelRGB;
    pub const pixConnCompTransform = __root.pixConnCompTransform;
    pub const pixConnCompAreaTransform = __root.pixConnCompAreaTransform;
    pub const pixConnCompIncrInit = __root.pixConnCompIncrInit;
    pub const pixConnCompIncrAdd = __root.pixConnCompIncrAdd;
    pub const pixGetSortedNeighborValues = __root.pixGetSortedNeighborValues;
    pub const pixLocToColorTransform = __root.pixLocToColorTransform;
    pub const pixTilingCreate = __root.pixTilingCreate;
    pub const pixTilingPaintTile = __root.pixTilingPaintTile;
    pub const pixSetZlibCompression = __root.pixSetZlibCompression;
    pub const pixProjectiveSampledPta = __root.pixProjectiveSampledPta;
    pub const pixProjectiveSampled = __root.pixProjectiveSampled;
    pub const pixProjectivePta = __root.pixProjectivePta;
    pub const pixProjective = __root.pixProjective;
    pub const pixProjectivePtaColor = __root.pixProjectivePtaColor;
    pub const pixProjectiveColor = __root.pixProjectiveColor;
    pub const pixProjectivePtaGray = __root.pixProjectivePtaGray;
    pub const pixProjectiveGray = __root.pixProjectiveGray;
    pub const pixProjectivePtaWithAlpha = __root.pixProjectivePtaWithAlpha;
    pub const pixWriteSegmentedPageToPS = __root.pixWriteSegmentedPageToPS;
    pub const pixWriteMixedToPS = __root.pixWriteMixedToPS;
    pub const pixWriteCompressedToPS = __root.pixWriteCompressedToPS;
    pub const pixWriteStringPS = __root.pixWriteStringPS;
    pub const pixFindCornerPixels = __root.pixFindCornerPixels;
    pub const pixPlotAlongPta = __root.pixPlotAlongPta;
    pub const ptaGetPixelsFromPix = __root.ptaGetPixelsFromPix;
    pub const ptaGetBoundaryPixels = __root.ptaGetBoundaryPixels;
    pub const ptaaGetBoundaryPixels = __root.ptaaGetBoundaryPixels;
    pub const ptaaIndexLabeledPixels = __root.ptaaIndexLabeledPixels;
    pub const ptaGetNeighborPixLocs = __root.ptaGetNeighborPixLocs;
    pub const pixDisplayPta = __root.pixDisplayPta;
    pub const pixDisplayPtaaPattern = __root.pixDisplayPtaaPattern;
    pub const pixDisplayPtaPattern = __root.pixDisplayPtaPattern;
    pub const pixDisplayPtaa = __root.pixDisplayPtaa;
    pub const pixQuadtreeMean = __root.pixQuadtreeMean;
    pub const pixQuadtreeVariance = __root.pixQuadtreeVariance;
    pub const pixMeanInRectangle = __root.pixMeanInRectangle;
    pub const pixVarianceInRectangle = __root.pixVarianceInRectangle;
    pub const pixRankFilter = __root.pixRankFilter;
    pub const pixRankFilterRGB = __root.pixRankFilterRGB;
    pub const pixRankFilterGray = __root.pixRankFilterGray;
    pub const pixMedianFilter = __root.pixMedianFilter;
    pub const pixRankFilterWithScaling = __root.pixRankFilterWithScaling;
    pub const pixProcessBarcodes = __root.pixProcessBarcodes;
    pub const pixExtractBarcodes = __root.pixExtractBarcodes;
    pub const pixReadBarcodeWidths = __root.pixReadBarcodeWidths;
    pub const pixLocateBarcodes = __root.pixLocateBarcodes;
    pub const pixDeskewBarcode = __root.pixDeskewBarcode;
    pub const pixExtractBarcodeWidths1 = __root.pixExtractBarcodeWidths1;
    pub const pixExtractBarcodeWidths2 = __root.pixExtractBarcodeWidths2;
    pub const pixExtractBarcodeCrossings = __root.pixExtractBarcodeCrossings;
    pub const showExtractNumbers = __root.showExtractNumbers;
    pub const pixRasterop = __root.pixRasterop;
    pub const pixRasteropVip = __root.pixRasteropVip;
    pub const pixRasteropHip = __root.pixRasteropHip;
    pub const pixTranslate = __root.pixTranslate;
    pub const pixRasteropIP = __root.pixRasteropIP;
    pub const pixRasteropFullImage = __root.pixRasteropFullImage;
    pub const pixRotate = __root.pixRotate;
    pub const pixEmbedForRotation = __root.pixEmbedForRotation;
    pub const pixRotateBySampling = __root.pixRotateBySampling;
    pub const pixRotateBinaryNice = __root.pixRotateBinaryNice;
    pub const pixRotateWithAlpha = __root.pixRotateWithAlpha;
    pub const pixRotateAM = __root.pixRotateAM;
    pub const pixRotateAMColor = __root.pixRotateAMColor;
    pub const pixRotateAMGray = __root.pixRotateAMGray;
    pub const pixRotateAMCorner = __root.pixRotateAMCorner;
    pub const pixRotateAMColorCorner = __root.pixRotateAMColorCorner;
    pub const pixRotateAMGrayCorner = __root.pixRotateAMGrayCorner;
    pub const pixRotateAMColorFast = __root.pixRotateAMColorFast;
    pub const pixRotateOrth = __root.pixRotateOrth;
    pub const pixRotate180 = __root.pixRotate180;
    pub const pixRotate90 = __root.pixRotate90;
    pub const pixFlipLR = __root.pixFlipLR;
    pub const pixFlipTB = __root.pixFlipTB;
    pub const pixRotateShear = __root.pixRotateShear;
    pub const pixRotate2Shear = __root.pixRotate2Shear;
    pub const pixRotate3Shear = __root.pixRotate3Shear;
    pub const pixRotateShearIP = __root.pixRotateShearIP;
    pub const pixRotateShearCenter = __root.pixRotateShearCenter;
    pub const pixRotateShearCenterIP = __root.pixRotateShearCenterIP;
    pub const pixStrokeWidthTransform = __root.pixStrokeWidthTransform;
    pub const pixRunlengthTransform = __root.pixRunlengthTransform;
    pub const pixFindHorizontalRuns = __root.pixFindHorizontalRuns;
    pub const pixFindVerticalRuns = __root.pixFindVerticalRuns;
    pub const pixFindMaxRuns = __root.pixFindMaxRuns;
    pub const pixFindMaxHorizontalRunOnLine = __root.pixFindMaxHorizontalRunOnLine;
    pub const pixFindMaxVerticalRunOnLine = __root.pixFindMaxVerticalRunOnLine;
    pub const pixScale = __root.pixScale;
    pub const pixScaleToSizeRel = __root.pixScaleToSizeRel;
    pub const pixScaleToSize = __root.pixScaleToSize;
    pub const pixScaleToResolution = __root.pixScaleToResolution;
    pub const pixScaleGeneral = __root.pixScaleGeneral;
    pub const pixScaleLI = __root.pixScaleLI;
    pub const pixScaleColorLI = __root.pixScaleColorLI;
    pub const pixScaleColor2xLI = __root.pixScaleColor2xLI;
    pub const pixScaleColor4xLI = __root.pixScaleColor4xLI;
    pub const pixScaleGrayLI = __root.pixScaleGrayLI;
    pub const pixScaleGray2xLI = __root.pixScaleGray2xLI;
    pub const pixScaleGray4xLI = __root.pixScaleGray4xLI;
    pub const pixScaleGray2xLIThresh = __root.pixScaleGray2xLIThresh;
    pub const pixScaleGray2xLIDither = __root.pixScaleGray2xLIDither;
    pub const pixScaleGray4xLIThresh = __root.pixScaleGray4xLIThresh;
    pub const pixScaleGray4xLIDither = __root.pixScaleGray4xLIDither;
    pub const pixScaleBySampling = __root.pixScaleBySampling;
    pub const pixScaleBySamplingWithShift = __root.pixScaleBySamplingWithShift;
    pub const pixScaleBySamplingToSize = __root.pixScaleBySamplingToSize;
    pub const pixScaleByIntSampling = __root.pixScaleByIntSampling;
    pub const pixScaleRGBToGrayFast = __root.pixScaleRGBToGrayFast;
    pub const pixScaleRGBToBinaryFast = __root.pixScaleRGBToBinaryFast;
    pub const pixScaleGrayToBinaryFast = __root.pixScaleGrayToBinaryFast;
    pub const pixScaleSmooth = __root.pixScaleSmooth;
    pub const pixScaleSmoothToSize = __root.pixScaleSmoothToSize;
    pub const pixScaleRGBToGray2 = __root.pixScaleRGBToGray2;
    pub const pixScaleAreaMap = __root.pixScaleAreaMap;
    pub const pixScaleAreaMap2 = __root.pixScaleAreaMap2;
    pub const pixScaleAreaMapToSize = __root.pixScaleAreaMapToSize;
    pub const pixScaleBinary = __root.pixScaleBinary;
    pub const pixScaleBinaryWithShift = __root.pixScaleBinaryWithShift;
    pub const pixScaleToGray = __root.pixScaleToGray;
    pub const pixScaleToGrayFast = __root.pixScaleToGrayFast;
    pub const pixScaleToGray2 = __root.pixScaleToGray2;
    pub const pixScaleToGray3 = __root.pixScaleToGray3;
    pub const pixScaleToGray4 = __root.pixScaleToGray4;
    pub const pixScaleToGray6 = __root.pixScaleToGray6;
    pub const pixScaleToGray8 = __root.pixScaleToGray8;
    pub const pixScaleToGray16 = __root.pixScaleToGray16;
    pub const pixScaleToGrayMipmap = __root.pixScaleToGrayMipmap;
    pub const pixScaleMipmap = __root.pixScaleMipmap;
    pub const pixExpandReplicate = __root.pixExpandReplicate;
    pub const pixScaleGrayMinMax = __root.pixScaleGrayMinMax;
    pub const pixScaleGrayMinMax2 = __root.pixScaleGrayMinMax2;
    pub const pixScaleGrayRankCascade = __root.pixScaleGrayRankCascade;
    pub const pixScaleGrayRank2 = __root.pixScaleGrayRank2;
    pub const pixScaleAndTransferAlpha = __root.pixScaleAndTransferAlpha;
    pub const pixScaleWithAlpha = __root.pixScaleWithAlpha;
    pub const pixSeedfillBinary = __root.pixSeedfillBinary;
    pub const pixSeedfillBinaryRestricted = __root.pixSeedfillBinaryRestricted;
    pub const pixHolesByFilling = __root.pixHolesByFilling;
    pub const pixFillClosedBorders = __root.pixFillClosedBorders;
    pub const pixExtractBorderConnComps = __root.pixExtractBorderConnComps;
    pub const pixRemoveBorderConnComps = __root.pixRemoveBorderConnComps;
    pub const pixFillBgFromBorder = __root.pixFillBgFromBorder;
    pub const pixFillHolesToBoundingRect = __root.pixFillHolesToBoundingRect;
    pub const pixSeedfillGray = __root.pixSeedfillGray;
    pub const pixSeedfillGrayInv = __root.pixSeedfillGrayInv;
    pub const pixSeedfillGraySimple = __root.pixSeedfillGraySimple;
    pub const pixSeedfillGrayInvSimple = __root.pixSeedfillGrayInvSimple;
    pub const pixSeedfillGrayBasin = __root.pixSeedfillGrayBasin;
    pub const pixDistanceFunction = __root.pixDistanceFunction;
    pub const pixSeedspread = __root.pixSeedspread;
    pub const pixLocalExtrema = __root.pixLocalExtrema;
    pub const pixSelectedLocalExtrema = __root.pixSelectedLocalExtrema;
    pub const pixFindEqualValues = __root.pixFindEqualValues;
    pub const pixSelectMinInConnComp = __root.pixSelectMinInConnComp;
    pub const pixRemoveSeededComponents = __root.pixRemoveSeededComponents;
    pub const selCreateFromPix = __root.selCreateFromPix;
    pub const selCreateFromColorPix = __root.selCreateFromColorPix;
    pub const pixGenerateSelBoundary = __root.pixGenerateSelBoundary;
    pub const pixGenerateSelWithRuns = __root.pixGenerateSelWithRuns;
    pub const pixGenerateSelRandom = __root.pixGenerateSelRandom;
    pub const pixGetRunCentersOnLine = __root.pixGetRunCentersOnLine;
    pub const pixGetRunsOnLine = __root.pixGetRunsOnLine;
    pub const pixSubsampleBoundaryPixels = __root.pixSubsampleBoundaryPixels;
    pub const adjacentOnPixelInRaster = __root.adjacentOnPixelInRaster;
    pub const pixDisplayHitMissSel = __root.pixDisplayHitMissSel;
    pub const pixHShear = __root.pixHShear;
    pub const pixVShear = __root.pixVShear;
    pub const pixHShearCorner = __root.pixHShearCorner;
    pub const pixVShearCorner = __root.pixVShearCorner;
    pub const pixHShearCenter = __root.pixHShearCenter;
    pub const pixVShearCenter = __root.pixVShearCenter;
    pub const pixHShearIP = __root.pixHShearIP;
    pub const pixVShearIP = __root.pixVShearIP;
    pub const pixHShearLI = __root.pixHShearLI;
    pub const pixVShearLI = __root.pixVShearLI;
    pub const pixDeskewBoth = __root.pixDeskewBoth;
    pub const pixDeskew = __root.pixDeskew;
    pub const pixFindSkewAndDeskew = __root.pixFindSkewAndDeskew;
    pub const pixDeskewGeneral = __root.pixDeskewGeneral;
    pub const pixFindSkew = __root.pixFindSkew;
    pub const pixFindSkewSweep = __root.pixFindSkewSweep;
    pub const pixFindSkewSweepAndSearch = __root.pixFindSkewSweepAndSearch;
    pub const pixFindSkewSweepAndSearchScore = __root.pixFindSkewSweepAndSearchScore;
    pub const pixFindSkewSweepAndSearchScorePivot = __root.pixFindSkewSweepAndSearchScorePivot;
    pub const pixFindSkewOrthogonalRange = __root.pixFindSkewOrthogonalRange;
    pub const pixFindDifferentialSquareSum = __root.pixFindDifferentialSquareSum;
    pub const pixFindNormalizedSquareSum = __root.pixFindNormalizedSquareSum;
    pub const pixSerializeToMemory = __root.pixSerializeToMemory;
    pub const pixFindStrokeLength = __root.pixFindStrokeLength;
    pub const pixFindStrokeWidth = __root.pixFindStrokeWidth;
    pub const pixModifyStrokeWidth = __root.pixModifyStrokeWidth;
    pub const pixSetStrokeWidth = __root.pixSetStrokeWidth;
    pub const pixAddSingleTextblock = __root.pixAddSingleTextblock;
    pub const pixAddTextlines = __root.pixAddTextlines;
    pub const pixSetTextblock = __root.pixSetTextblock;
    pub const pixSetTextline = __root.pixSetTextline;
    pub const pixSimpleCaptcha = __root.pixSimpleCaptcha;
    pub const pixRandomHarmonicWarp = __root.pixRandomHarmonicWarp;
    pub const pixWarpStereoscopic = __root.pixWarpStereoscopic;
    pub const pixStretchHorizontal = __root.pixStretchHorizontal;
    pub const pixStretchHorizontalSampled = __root.pixStretchHorizontalSampled;
    pub const pixStretchHorizontalLI = __root.pixStretchHorizontalLI;
    pub const pixQuadraticVShear = __root.pixQuadraticVShear;
    pub const pixQuadraticVShearSampled = __root.pixQuadraticVShearSampled;
    pub const pixQuadraticVShearLI = __root.pixQuadraticVShearLI;
    pub const pixStereoFromPair = __root.pixStereoFromPair;
    pub const wshedCreate = __root.wshedCreate;
    pub const pixChooseOutputFormat = __root.pixChooseOutputFormat;
    pub const pixGetAutoFormat = __root.pixGetAutoFormat;
    pub const pixDisplay = __root.pixDisplay;
    pub const pixDisplayWithTitle = __root.pixDisplayWithTitle;
    pub const pixDisplayWrite = __root.pixDisplayWrite;
    pub const colorfillCreate = __root.l_colorfillCreate;
    pub const @"2" = __root.pixMorphDwa_2;
    pub const @"1" = __root.pixHMTDwa_1;
};
pub const struct_Boxa_39 = opaque {
    pub const boxaTranslate = __root.boxaTranslate;
    pub const boxaScale = __root.boxaScale;
    pub const boxaRotate = __root.boxaRotate;
    pub const boxaAffineTransform = __root.boxaAffineTransform;
    pub const boxaCopy = __root.boxaCopy;
    pub const boxaAddBox = __root.boxaAddBox;
    pub const boxaExtendArray = __root.boxaExtendArray;
    pub const boxaExtendArrayToSize = __root.boxaExtendArrayToSize;
    pub const boxaGetCount = __root.boxaGetCount;
    pub const boxaGetValidCount = __root.boxaGetValidCount;
    pub const boxaGetBox = __root.boxaGetBox;
    pub const boxaGetValidBox = __root.boxaGetValidBox;
    pub const boxaFindInvalidBoxes = __root.boxaFindInvalidBoxes;
    pub const boxaGetBoxGeometry = __root.boxaGetBoxGeometry;
    pub const boxaIsFull = __root.boxaIsFull;
    pub const boxaReplaceBox = __root.boxaReplaceBox;
    pub const boxaInsertBox = __root.boxaInsertBox;
    pub const boxaRemoveBox = __root.boxaRemoveBox;
    pub const boxaRemoveBoxAndSave = __root.boxaRemoveBoxAndSave;
    pub const boxaSaveValid = __root.boxaSaveValid;
    pub const boxaInitFull = __root.boxaInitFull;
    pub const boxaClear = __root.boxaClear;
    pub const boxaWriteStderr = __root.boxaWriteStderr;
    pub const boxaContainedInBox = __root.boxaContainedInBox;
    pub const boxaContainedInBoxCount = __root.boxaContainedInBoxCount;
    pub const boxaContainedInBoxa = __root.boxaContainedInBoxa;
    pub const boxaIntersectsBox = __root.boxaIntersectsBox;
    pub const boxaIntersectsBoxCount = __root.boxaIntersectsBoxCount;
    pub const boxaClipToBox = __root.boxaClipToBox;
    pub const boxaCombineOverlaps = __root.boxaCombineOverlaps;
    pub const boxaCombineOverlapsInPair = __root.boxaCombineOverlapsInPair;
    pub const boxaHandleOverlaps = __root.boxaHandleOverlaps;
    pub const boxaGetNearestToPt = __root.boxaGetNearestToPt;
    pub const boxaGetNearestToLine = __root.boxaGetNearestToLine;
    pub const boxaFindNearestBoxes = __root.boxaFindNearestBoxes;
    pub const boxaGetNearestByDirection = __root.boxaGetNearestByDirection;
    pub const boxaAdjustSides = __root.boxaAdjustSides;
    pub const boxaAdjustBoxSides = __root.boxaAdjustBoxSides;
    pub const boxaSetSide = __root.boxaSetSide;
    pub const boxaAdjustWidthToTarget = __root.boxaAdjustWidthToTarget;
    pub const boxaAdjustHeightToTarget = __root.boxaAdjustHeightToTarget;
    pub const boxaEqual = __root.boxaEqual;
    pub const boxaSimilar = __root.boxaSimilar;
    pub const boxaJoin = __root.boxaJoin;
    pub const boxaSplitEvenOdd = __root.boxaSplitEvenOdd;
    pub const boxaMergeEvenOdd = __root.boxaMergeEvenOdd;
    pub const boxaTransform = __root.boxaTransform;
    pub const boxaTransformOrdered = __root.boxaTransformOrdered;
    pub const boxaRotateOrth = __root.boxaRotateOrth;
    pub const boxaShiftWithPta = __root.boxaShiftWithPta;
    pub const boxaSort = __root.boxaSort;
    pub const boxaBinSort = __root.boxaBinSort;
    pub const boxaSortByIndex = __root.boxaSortByIndex;
    pub const boxaSort2d = __root.boxaSort2d;
    pub const boxaSort2dByIndex = __root.boxaSort2dByIndex;
    pub const boxaExtractAsNuma = __root.boxaExtractAsNuma;
    pub const boxaExtractAsPta = __root.boxaExtractAsPta;
    pub const boxaExtractCorners = __root.boxaExtractCorners;
    pub const boxaGetRankVals = __root.boxaGetRankVals;
    pub const boxaGetMedianVals = __root.boxaGetMedianVals;
    pub const boxaGetAverageSize = __root.boxaGetAverageSize;
    pub const boxaEncapsulateAligned = __root.boxaEncapsulateAligned;
    pub const boxaCompareRegions = __root.boxaCompareRegions;
    pub const boxaSelectLargeULBox = __root.boxaSelectLargeULBox;
    pub const boxaSelectRange = __root.boxaSelectRange;
    pub const boxaSelectBySize = __root.boxaSelectBySize;
    pub const boxaMakeSizeIndicator = __root.boxaMakeSizeIndicator;
    pub const boxaSelectByArea = __root.boxaSelectByArea;
    pub const boxaMakeAreaIndicator = __root.boxaMakeAreaIndicator;
    pub const boxaSelectByWHRatio = __root.boxaSelectByWHRatio;
    pub const boxaMakeWHRatioIndicator = __root.boxaMakeWHRatioIndicator;
    pub const boxaSelectWithIndicator = __root.boxaSelectWithIndicator;
    pub const boxaPermutePseudorandom = __root.boxaPermutePseudorandom;
    pub const boxaPermuteRandom = __root.boxaPermuteRandom;
    pub const boxaSwapBoxes = __root.boxaSwapBoxes;
    pub const boxaConvertToPta = __root.boxaConvertToPta;
    pub const boxaGetExtent = __root.boxaGetExtent;
    pub const boxaGetCoverage = __root.boxaGetCoverage;
    pub const boxaSizeRange = __root.boxaSizeRange;
    pub const boxaLocationRange = __root.boxaLocationRange;
    pub const boxaGetSizes = __root.boxaGetSizes;
    pub const boxaGetArea = __root.boxaGetArea;
    pub const boxaDisplayTiled = __root.boxaDisplayTiled;
    pub const boxaSmoothSequenceMedian = __root.boxaSmoothSequenceMedian;
    pub const boxaWindowedMedian = __root.boxaWindowedMedian;
    pub const boxaModifyWithBoxa = __root.boxaModifyWithBoxa;
    pub const boxaReconcilePairWidth = __root.boxaReconcilePairWidth;
    pub const boxaSizeConsistency = __root.boxaSizeConsistency;
    pub const boxaReconcileAllByMedian = __root.boxaReconcileAllByMedian;
    pub const boxaReconcileSidesByMedian = __root.boxaReconcileSidesByMedian;
    pub const boxaReconcileSizeByMedian = __root.boxaReconcileSizeByMedian;
    pub const boxaPlotSides = __root.boxaPlotSides;
    pub const boxaPlotSizes = __root.boxaPlotSizes;
    pub const boxaFillSequence = __root.boxaFillSequence;
    pub const boxaSizeVariation = __root.boxaSizeVariation;
    pub const boxaMedianDimensions = __root.boxaMedianDimensions;
    pub const boxaExtractSortedPattern = __root.boxaExtractSortedPattern;
    pub const generatePtaBoxa = __root.generatePtaBoxa;
    pub const generatePtaHashBoxa = __root.generatePtaHashBoxa;
    pub const generatePtaaBoxa = __root.generatePtaaBoxa;
    pub const generatePtaaHashBoxa = __root.generatePtaaHashBoxa;
    pub const boxaGetWhiteblocks = __root.boxaGetWhiteblocks;
    pub const boxaPruneSortedOnOverlap = __root.boxaPruneSortedOnOverlap;
};
pub const struct_L_Colorfill = extern struct {
    pixs: ?*struct_Pix_38 = null,
    pixst: ?*struct_Pix_38 = null,
    nx: l_int32 = 0,
    ny: l_int32 = 0,
    tw: l_int32 = 0,
    th: l_int32 = 0,
    minarea: l_int32 = 0,
    boxas: ?*struct_Boxa_39 = null,
    pixas: ?*struct_Pixa_35 = null,
    pixam: ?*struct_Pixa_35 = null,
    naa: ?*struct_Numaa = null,
    dnaa: ?*struct_L_Dnaa = null,
    pixadb: ?*struct_Pixa_35 = null,
    pub const pixColorContentByLocation = __root.pixColorContentByLocation;
};
pub const L_COLORFILL = struct_L_Colorfill;
pub const struct_FPix_40 = opaque {
    pub const fpixConvolve = __root.fpixConvolve;
    pub const fpixConvolveSep = __root.fpixConvolveSep;
    pub const fpixCreateTemplate = __root.fpixCreateTemplate;
    pub const fpixClone = __root.fpixClone;
    pub const fpixCopy = __root.fpixCopy;
    pub const fpixGetDimensions = __root.fpixGetDimensions;
    pub const fpixSetDimensions = __root.fpixSetDimensions;
    pub const fpixGetWpl = __root.fpixGetWpl;
    pub const fpixSetWpl = __root.fpixSetWpl;
    pub const fpixGetResolution = __root.fpixGetResolution;
    pub const fpixSetResolution = __root.fpixSetResolution;
    pub const fpixCopyResolution = __root.fpixCopyResolution;
    pub const fpixGetData = __root.fpixGetData;
    pub const fpixSetData = __root.fpixSetData;
    pub const fpixGetPixel = __root.fpixGetPixel;
    pub const fpixSetPixel = __root.fpixSetPixel;
    pub const fpixEndianByteSwap = __root.fpixEndianByteSwap;
    pub const fpixConvertToPix = __root.fpixConvertToPix;
    pub const fpixDisplayMaxDynamicRange = __root.fpixDisplayMaxDynamicRange;
    pub const fpixConvertToDPix = __root.fpixConvertToDPix;
    pub const fpixGetMin = __root.fpixGetMin;
    pub const fpixGetMax = __root.fpixGetMax;
    pub const fpixScaleByInteger = __root.fpixScaleByInteger;
    pub const fpixLinearCombination = __root.fpixLinearCombination;
    pub const fpixAddMultConstant = __root.fpixAddMultConstant;
    pub const fpixSetAllArbitrary = __root.fpixSetAllArbitrary;
    pub const fpixAddBorder = __root.fpixAddBorder;
    pub const fpixRemoveBorder = __root.fpixRemoveBorder;
    pub const fpixAddMirroredBorder = __root.fpixAddMirroredBorder;
    pub const fpixAddContinuedBorder = __root.fpixAddContinuedBorder;
    pub const fpixAddSlopeBorder = __root.fpixAddSlopeBorder;
    pub const fpixRasterop = __root.fpixRasterop;
    pub const fpixRotateOrth = __root.fpixRotateOrth;
    pub const fpixRotate180 = __root.fpixRotate180;
    pub const fpixRotate90 = __root.fpixRotate90;
    pub const fpixFlipLR = __root.fpixFlipLR;
    pub const fpixFlipTB = __root.fpixFlipTB;
    pub const fpixAffinePta = __root.fpixAffinePta;
    pub const fpixAffine = __root.fpixAffine;
    pub const fpixProjectivePta = __root.fpixProjectivePta;
    pub const fpixProjective = __root.fpixProjective;
    pub const fpixThresholdToPix = __root.fpixThresholdToPix;
    pub const fpixAutoRenderContours = __root.fpixAutoRenderContours;
    pub const fpixRenderContours = __root.fpixRenderContours;
};
pub const struct_L_Dewarp = extern struct {
    dewa: [*c]struct_L_Dewarpa = null,
    pixs: ?*struct_Pix_38 = null,
    sampvdispar: ?*struct_FPix_40 = null,
    samphdispar: ?*struct_FPix_40 = null,
    sampydispar: ?*struct_FPix_40 = null,
    fullvdispar: ?*struct_FPix_40 = null,
    fullhdispar: ?*struct_FPix_40 = null,
    fullydispar: ?*struct_FPix_40 = null,
    namidys: ?*struct_Numa = null,
    nacurves: ?*struct_Numa = null,
    w: l_int32 = 0,
    h: l_int32 = 0,
    pageno: l_int32 = 0,
    sampling: l_int32 = 0,
    redfactor: l_int32 = 0,
    minlines: l_int32 = 0,
    nlines: l_int32 = 0,
    mincurv: l_int32 = 0,
    maxcurv: l_int32 = 0,
    leftslope: l_int32 = 0,
    rightslope: l_int32 = 0,
    leftcurv: l_int32 = 0,
    rightcurv: l_int32 = 0,
    nx: l_int32 = 0,
    ny: l_int32 = 0,
    hasref: l_int32 = 0,
    refpage: l_int32 = 0,
    vsuccess: l_int32 = 0,
    hsuccess: l_int32 = 0,
    ysuccess: l_int32 = 0,
    vvalid: l_int32 = 0,
    hvalid: l_int32 = 0,
    skip_horiz: l_int32 = 0,
    debug: l_int32 = 0,
    pub const dewarpBuildPageModel = __root.dewarpBuildPageModel;
    pub const dewarpFindVertDisparity = __root.dewarpFindVertDisparity;
    pub const dewarpFindHorizDisparity = __root.dewarpFindHorizDisparity;
    pub const dewarpFindHorizSlopeDisparity = __root.dewarpFindHorizSlopeDisparity;
    pub const dewarpBuildLineModel = __root.dewarpBuildLineModel;
    pub const dewarpMinimize = __root.dewarpMinimize;
    pub const dewarpPopulateFullRes = __root.dewarpPopulateFullRes;
    pub const dewarpDebug = __root.dewarpDebug;
};
pub const struct_L_Dewarpa = extern struct {
    nalloc: l_int32 = 0,
    maxpage: l_int32 = 0,
    dewarp: [*c][*c]struct_L_Dewarp = null,
    dewarpcache: [*c][*c]struct_L_Dewarp = null,
    namodels: ?*struct_Numa = null,
    napages: ?*struct_Numa = null,
    redfactor: l_int32 = 0,
    sampling: l_int32 = 0,
    minlines: l_int32 = 0,
    maxdist: l_int32 = 0,
    max_linecurv: l_int32 = 0,
    min_diff_linecurv: l_int32 = 0,
    max_diff_linecurv: l_int32 = 0,
    max_edgeslope: l_int32 = 0,
    max_edgecurv: l_int32 = 0,
    max_diff_edgecurv: l_int32 = 0,
    useboth: l_int32 = 0,
    check_columns: l_int32 = 0,
    modelsready: l_int32 = 0,
    pub const dewarpaDestroyDewarp = __root.dewarpaDestroyDewarp;
    pub const dewarpaInsertDewarp = __root.dewarpaInsertDewarp;
    pub const dewarpaGetDewarp = __root.dewarpaGetDewarp;
    pub const dewarpaSetCurvatures = __root.dewarpaSetCurvatures;
    pub const dewarpaUseBothArrays = __root.dewarpaUseBothArrays;
    pub const dewarpaSetCheckColumns = __root.dewarpaSetCheckColumns;
    pub const dewarpaSetMaxDistance = __root.dewarpaSetMaxDistance;
    pub const dewarpaModelStatus = __root.dewarpaModelStatus;
    pub const dewarpaApplyDisparity = __root.dewarpaApplyDisparity;
    pub const dewarpaApplyDisparityBoxa = __root.dewarpaApplyDisparityBoxa;
    pub const dewarpaListPages = __root.dewarpaListPages;
    pub const dewarpaSetValidModels = __root.dewarpaSetValidModels;
    pub const dewarpaInsertRefModels = __root.dewarpaInsertRefModels;
    pub const dewarpaStripRefModels = __root.dewarpaStripRefModels;
    pub const dewarpaRestoreModels = __root.dewarpaRestoreModels;
    pub const dewarpaModelStats = __root.dewarpaModelStats;
    pub const dewarpaShowArrays = __root.dewarpaShowArrays;
    pub const dewarpShowResults = __root.dewarpShowResults;
};
pub const L_DEWARPA = struct_L_Dewarpa;
pub const L_DEWARP = struct_L_Dewarp;
pub const GPLOT_LINES: c_int = 0;
pub const GPLOT_POINTS: c_int = 1;
pub const GPLOT_IMPULSES: c_int = 2;
pub const GPLOT_LINESPOINTS: c_int = 3;
pub const GPLOT_DOTS: c_int = 4;
pub const enum_GPLOT_STYLE = c_uint;
pub const GPLOT_NONE: c_int = 0;
pub const GPLOT_PNG: c_int = 1;
pub const GPLOT_PS: c_int = 2;
pub const GPLOT_EPS: c_int = 3;
pub const GPLOT_LATEX: c_int = 4;
pub const GPLOT_PNM: c_int = 5;
pub const enum_GPLOT_OUTPUT = c_uint;
pub const GPLOT_LINEAR_SCALE: c_int = 0;
pub const GPLOT_LOG_SCALE_X: c_int = 1;
pub const GPLOT_LOG_SCALE_Y: c_int = 2;
pub const GPLOT_LOG_SCALE_X_Y: c_int = 3;
pub const enum_GPLOT_SCALING = c_uint;
pub const gplotstylenames: [*c][*c]const u8 = @extern([*c][*c]const u8, .{
    .name = "gplotstylenames",
});
pub const gplotfileoutputs: [*c][*c]const u8 = @extern([*c][*c]const u8, .{
    .name = "gplotfileoutputs",
});
pub const struct_GPlot = extern struct {
    rootname: [*c]u8 = null,
    cmdname: [*c]u8 = null,
    cmddata: ?*struct_Sarray = null,
    datanames: ?*struct_Sarray = null,
    plotdata: ?*struct_Sarray = null,
    plotlabels: ?*struct_Sarray = null,
    plotstyles: ?*struct_Numa = null,
    nplots: l_int32 = 0,
    outname: [*c]u8 = null,
    outformat: l_int32 = 0,
    scaling: l_int32 = 0,
    title: [*c]u8 = null,
    xlabel: [*c]u8 = null,
    ylabel: [*c]u8 = null,
    pub const gplotAddPlot = __root.gplotAddPlot;
    pub const gplotSetScaling = __root.gplotSetScaling;
    pub const gplotMakeOutputPix = __root.gplotMakeOutputPix;
    pub const gplotMakeOutput = __root.gplotMakeOutput;
    pub const gplotGenCommandFile = __root.gplotGenCommandFile;
    pub const gplotGenDataFiles = __root.gplotGenDataFiles;
};
pub const GPLOT = struct_GPlot;
pub const IFF_UNKNOWN: c_int = 0;
pub const IFF_BMP: c_int = 1;
pub const IFF_JFIF_JPEG: c_int = 2;
pub const IFF_PNG: c_int = 3;
pub const IFF_TIFF: c_int = 4;
pub const IFF_TIFF_PACKBITS: c_int = 5;
pub const IFF_TIFF_RLE: c_int = 6;
pub const IFF_TIFF_G3: c_int = 7;
pub const IFF_TIFF_G4: c_int = 8;
pub const IFF_TIFF_LZW: c_int = 9;
pub const IFF_TIFF_ZIP: c_int = 10;
pub const IFF_PNM: c_int = 11;
pub const IFF_PS: c_int = 12;
pub const IFF_GIF: c_int = 13;
pub const IFF_JP2: c_int = 14;
pub const IFF_WEBP: c_int = 15;
pub const IFF_LPDF: c_int = 16;
pub const IFF_TIFF_JPEG: c_int = 17;
pub const IFF_DEFAULT: c_int = 18;
pub const IFF_SPIX: c_int = 19;
const enum_unnamed_41 = c_uint;
pub const BMP_ID: c_int = 19778;
pub const TIFF_BIGEND_ID: c_int = 19789;
pub const TIFF_LITTLEEND_ID: c_int = 18761;
const enum_unnamed_42 = c_uint;
pub const L_JPEG_READ_LUMINANCE: c_int = 1;
pub const L_JPEG_CONTINUE_WITH_BAD_DATA: c_int = 2;
const enum_unnamed_43 = c_uint;
pub const L_J2K_CODEC: c_int = 1;
pub const L_JP2_CODEC: c_int = 2;
const enum_unnamed_44 = c_uint;
pub const L_DEFAULT_ENCODE: c_int = 0;
pub const L_JPEG_ENCODE: c_int = 1;
pub const L_G4_ENCODE: c_int = 2;
pub const L_FLATE_ENCODE: c_int = 3;
pub const L_JP2K_ENCODE: c_int = 4;
const enum_unnamed_45 = c_uint;
pub const struct_L_Compressed_Data = extern struct {
    type: l_int32 = 0,
    datacomp: [*c]l_uint8 = null,
    nbytescomp: usize = 0,
    data85: [*c]u8 = null,
    nbytes85: usize = 0,
    cmapdata85: [*c]u8 = null,
    cmapdatahex: [*c]u8 = null,
    ncolors: l_int32 = 0,
    w: l_int32 = 0,
    h: l_int32 = 0,
    bps: l_int32 = 0,
    spp: l_int32 = 0,
    minisblack: l_int32 = 0,
    predictor: l_int32 = 0,
    nbytes: usize = 0,
    res: l_int32 = 0,
    pub const cidConvertToPdfData = __root.cidConvertToPdfData;
};
pub const L_COMP_DATA = struct_L_Compressed_Data;
pub const L_FIRST_IMAGE: c_int = 1;
pub const L_NEXT_IMAGE: c_int = 2;
pub const L_LAST_IMAGE: c_int = 3;
const enum_unnamed_46 = c_uint;
pub const struct_Pta_47 = opaque {
    pub const getAffineXformCoeffs = __root.getAffineXformCoeffs;
    pub const ptaTranslate = __root.ptaTranslate;
    pub const ptaScale = __root.ptaScale;
    pub const ptaRotate = __root.ptaRotate;
    pub const ptaAffineTransform = __root.ptaAffineTransform;
    pub const getBilinearXformCoeffs = __root.getBilinearXformCoeffs;
    pub const ptaConvertToBoxa = __root.ptaConvertToBoxa;
    pub const ptaConvertToBox = __root.ptaConvertToBox;
    pub const generatePtaPolyline = __root.generatePtaPolyline;
    pub const convertPtaLineTo4cc = __root.convertPtaLineTo4cc;
    pub const pixRenderPolygon = __root.pixRenderPolygon;
    pub const getProjectiveXformCoeffs = __root.getProjectiveXformCoeffs;
    pub const ptaCopy = __root.ptaCopy;
    pub const ptaCopyRange = __root.ptaCopyRange;
    pub const ptaClone = __root.ptaClone;
    pub const ptaEmpty = __root.ptaEmpty;
    pub const ptaAddPt = __root.ptaAddPt;
    pub const ptaInsertPt = __root.ptaInsertPt;
    pub const ptaRemovePt = __root.ptaRemovePt;
    pub const ptaGetCount = __root.ptaGetCount;
    pub const ptaGetPt = __root.ptaGetPt;
    pub const ptaGetIPt = __root.ptaGetIPt;
    pub const ptaSetPt = __root.ptaSetPt;
    pub const ptaGetArrays = __root.ptaGetArrays;
    pub const ptaSubsample = __root.ptaSubsample;
    pub const ptaJoin = __root.ptaJoin;
    pub const ptaReverse = __root.ptaReverse;
    pub const ptaTranspose = __root.ptaTranspose;
    pub const ptaCyclicPerm = __root.ptaCyclicPerm;
    pub const ptaSelectRange = __root.ptaSelectRange;
    pub const ptaGetBoundingRegion = __root.ptaGetBoundingRegion;
    pub const ptaGetRange = __root.ptaGetRange;
    pub const ptaGetInsideBox = __root.ptaGetInsideBox;
    pub const ptaContainsPt = __root.ptaContainsPt;
    pub const ptaTestIntersection = __root.ptaTestIntersection;
    pub const ptaTransform = __root.ptaTransform;
    pub const ptaPtInsidePolygon = __root.ptaPtInsidePolygon;
    pub const ptaPolygonIsConvex = __root.ptaPolygonIsConvex;
    pub const ptaGetMinMax = __root.ptaGetMinMax;
    pub const ptaSelectByValue = __root.ptaSelectByValue;
    pub const ptaCropToMask = __root.ptaCropToMask;
    pub const ptaGetLinearLSF = __root.ptaGetLinearLSF;
    pub const ptaGetQuadraticLSF = __root.ptaGetQuadraticLSF;
    pub const ptaGetCubicLSF = __root.ptaGetCubicLSF;
    pub const ptaGetQuarticLSF = __root.ptaGetQuarticLSF;
    pub const ptaNoisyLinearLSF = __root.ptaNoisyLinearLSF;
    pub const ptaNoisyQuadraticLSF = __root.ptaNoisyQuadraticLSF;
    pub const pixGenerateFromPta = __root.pixGenerateFromPta;
    pub const ptaConvertToNuma = __root.ptaConvertToNuma;
    pub const ptaReplicatePattern = __root.ptaReplicatePattern;
    pub const ptaSort = __root.ptaSort;
    pub const ptaGetSortIndex = __root.ptaGetSortIndex;
    pub const ptaSortByIndex = __root.ptaSortByIndex;
    pub const ptaGetRankValue = __root.ptaGetRankValue;
    pub const ptaSort2d = __root.ptaSort2d;
    pub const ptaEqual = __root.ptaEqual;
    pub const l_asetCreateFromPta = __root.l_asetCreateFromPta;
    pub const ptaRemoveDupsByAset = __root.ptaRemoveDupsByAset;
    pub const ptaUnionByAset = __root.ptaUnionByAset;
    pub const ptaIntersectionByAset = __root.ptaIntersectionByAset;
    pub const l_hmapCreateFromPta = __root.l_hmapCreateFromPta;
    pub const ptaRemoveDupsByHmap = __root.ptaRemoveDupsByHmap;
    pub const ptaUnionByHmap = __root.ptaUnionByHmap;
    pub const ptaIntersectionByHmap = __root.ptaIntersectionByHmap;
    pub const selCreateFromPta = __root.selCreateFromPta;
    pub const asetCreateFromPta = __root.l_asetCreateFromPta;
    pub const hmapCreateFromPta = __root.l_hmapCreateFromPta;
};
pub const struct_Box_48 = opaque {
    pub const boxCopy = __root.boxCopy;
    pub const boxClone = __root.boxClone;
    pub const boxGetGeometry = __root.boxGetGeometry;
    pub const boxSetGeometry = __root.boxSetGeometry;
    pub const boxGetSideLocations = __root.boxGetSideLocations;
    pub const boxSetSideLocations = __root.boxSetSideLocations;
    pub const boxIsValid = __root.boxIsValid;
    pub const boxContains = __root.boxContains;
    pub const boxIntersects = __root.boxIntersects;
    pub const boxOverlapRegion = __root.boxOverlapRegion;
    pub const boxBoundingRegion = __root.boxBoundingRegion;
    pub const boxOverlapFraction = __root.boxOverlapFraction;
    pub const boxOverlapArea = __root.boxOverlapArea;
    pub const boxOverlapDistance = __root.boxOverlapDistance;
    pub const boxSeparationDistance = __root.boxSeparationDistance;
    pub const boxCompareSize = __root.boxCompareSize;
    pub const boxContainsPt = __root.boxContainsPt;
    pub const boxGetCenter = __root.boxGetCenter;
    pub const boxIntersectByLine = __root.boxIntersectByLine;
    pub const boxClipToRectangle = __root.boxClipToRectangle;
    pub const boxClipToRectangleParams = __root.boxClipToRectangleParams;
    pub const boxRelocateOneSide = __root.boxRelocateOneSide;
    pub const boxAdjustSides = __root.boxAdjustSides;
    pub const boxSetSide = __root.boxSetSide;
    pub const boxEqual = __root.boxEqual;
    pub const boxSimilar = __root.boxSimilar;
    pub const boxTransform = __root.boxTransform;
    pub const boxTransformOrdered = __root.boxTransformOrdered;
    pub const boxRotateOrth = __root.boxRotateOrth;
    pub const boxConvertToPta = __root.boxConvertToPta;
    pub const generatePtaBox = __root.generatePtaBox;
    pub const generatePtaHashBox = __root.generatePtaHashBox;
};
pub const struct_L_Pdf_Data = extern struct {
    title: [*c]u8 = null,
    n: l_int32 = 0,
    ncmap: l_int32 = 0,
    cida: [*c]struct_L_Ptra = null,
    id: [*c]u8 = null,
    obj1: [*c]u8 = null,
    obj2: [*c]u8 = null,
    obj3: [*c]u8 = null,
    obj4: [*c]u8 = null,
    obj5: [*c]u8 = null,
    poststream: [*c]u8 = null,
    trailer: [*c]u8 = null,
    xy: ?*struct_Pta_47 = null,
    wh: ?*struct_Pta_47 = null,
    mediabox: ?*struct_Box_48 = null,
    saprex: ?*struct_Sarray = null,
    sacmap: ?*struct_Sarray = null,
    objsize: ?*struct_L_Dna = null,
    objloc: ?*struct_L_Dna = null,
    xrefloc: l_int32 = 0,
};
pub const L_PDF_DATA = struct_L_Pdf_Data;
pub const struct_Pixaa_49 = opaque {
    pub const jbAccumulateComposites = __root.jbAccumulateComposites;
    pub const pixaaJoin = __root.pixaaJoin;
    pub const pixaaAddPixa = __root.pixaaAddPixa;
    pub const pixaaAddPix = __root.pixaaAddPix;
    pub const pixaaAddBox = __root.pixaaAddBox;
    pub const pixaaGetCount = __root.pixaaGetCount;
    pub const pixaaGetPixa = __root.pixaaGetPixa;
    pub const pixaaGetBoxa = __root.pixaaGetBoxa;
    pub const pixaaGetPix = __root.pixaaGetPix;
    pub const pixaaVerifyDepth = __root.pixaaVerifyDepth;
    pub const pixaaVerifyDimensions = __root.pixaaVerifyDimensions;
    pub const pixaaIsFull = __root.pixaaIsFull;
    pub const pixaaInitFull = __root.pixaaInitFull;
    pub const pixaaReplacePixa = __root.pixaaReplacePixa;
    pub const pixaaClear = __root.pixaaClear;
    pub const pixaaTruncate = __root.pixaaTruncate;
    pub const pixaaSelectRange = __root.pixaaSelectRange;
    pub const pixaaScaleToSize = __root.pixaaScaleToSize;
    pub const pixaaScaleToSizeVar = __root.pixaaScaleToSizeVar;
    pub const pixaaFlattenToPixa = __root.pixaaFlattenToPixa;
    pub const pixaaSizeRange = __root.pixaaSizeRange;
    pub const pixaaDisplay = __root.pixaaDisplay;
    pub const pixaaDisplayByPixa = __root.pixaaDisplayByPixa;
    pub const pixaaDisplayTiledAndScaled = __root.pixaaDisplayTiledAndScaled;
};
pub const struct_JbClasser = extern struct {
    safiles: ?*struct_Sarray = null,
    method: l_int32 = 0,
    components: l_int32 = 0,
    maxwidth: l_int32 = 0,
    maxheight: l_int32 = 0,
    npages: l_int32 = 0,
    baseindex: l_int32 = 0,
    nacomps: ?*struct_Numa = null,
    sizehaus: l_int32 = 0,
    rankhaus: l_float32 = 0,
    thresh: l_float32 = 0,
    weightfactor: l_float32 = 0,
    naarea: ?*struct_Numa = null,
    w: l_int32 = 0,
    h: l_int32 = 0,
    nclass: l_int32 = 0,
    keep_pixaa: l_int32 = 0,
    pixaa: ?*struct_Pixaa_49 = null,
    pixat: ?*struct_Pixa_35 = null,
    pixatd: ?*struct_Pixa_35 = null,
    dahash: ?*struct_L_DnaHash = null,
    nafgt: ?*struct_Numa = null,
    ptac: ?*struct_Pta_47 = null,
    ptact: ?*struct_Pta_47 = null,
    naclass: ?*struct_Numa = null,
    napage: ?*struct_Numa = null,
    ptaul: ?*struct_Pta_47 = null,
    ptall: ?*struct_Pta_47 = null,
    pub const jbAddPages = __root.jbAddPages;
    pub const jbAddPage = __root.jbAddPage;
    pub const jbAddPageComponents = __root.jbAddPageComponents;
    pub const jbClassifyRankHaus = __root.jbClassifyRankHaus;
    pub const jbClassifyCorrelation = __root.jbClassifyCorrelation;
    pub const jbDataSave = __root.jbDataSave;
    pub const jbGetULCorners = __root.jbGetULCorners;
    pub const jbGetLLCorners = __root.jbGetLLCorners;
};
pub const JBCLASSER = struct_JbClasser;
pub const struct_JbData = extern struct {
    pix: ?*struct_Pix_38 = null,
    npages: l_int32 = 0,
    w: l_int32 = 0,
    h: l_int32 = 0,
    nclass: l_int32 = 0,
    latticew: l_int32 = 0,
    latticeh: l_int32 = 0,
    naclass: ?*struct_Numa = null,
    napage: ?*struct_Numa = null,
    ptaul: ?*struct_Pta_47 = null,
    pub const jbDataRender = __root.jbDataRender;
};
pub const JBDATA = struct_JbData;
pub const JB_RANKHAUS: c_int = 0;
pub const JB_CORRELATION: c_int = 1;
const enum_unnamed_50 = c_uint;
pub const JB_CONN_COMPS: c_int = 0;
pub const JB_CHARACTERS: c_int = 1;
pub const JB_WORDS: c_int = 2;
const enum_unnamed_51 = c_uint;
pub const struct_Sel = extern struct {
    sy: l_int32 = 0,
    sx: l_int32 = 0,
    cy: l_int32 = 0,
    cx: l_int32 = 0,
    data: [*c][*c]l_int32 = null,
    name: [*c]u8 = null,
    pub const selCopy = __root.selCopy;
    pub const selGetName = __root.selGetName;
    pub const selSetName = __root.selSetName;
    pub const selGetElement = __root.selGetElement;
    pub const selSetElement = __root.selSetElement;
    pub const selGetParameters = __root.selGetParameters;
    pub const selSetOrigin = __root.selSetOrigin;
    pub const selGetTypeAtOrigin = __root.selGetTypeAtOrigin;
    pub const selFindMaxTranslations = __root.selFindMaxTranslations;
    pub const selRotateOrth = __root.selRotateOrth;
    pub const selPrintToString = __root.selPrintToString;
    pub const selDisplayInPix = __root.selDisplayInPix;
};
pub const SEL = struct_Sel;
pub const struct_Sela = extern struct {
    n: l_int32 = 0,
    nalloc: l_int32 = 0,
    sel: [*c][*c]struct_Sel = null,
    pub const fhmtautogen = __root.fhmtautogen;
    pub const fhmtautogen1 = __root.fhmtautogen1;
    pub const fhmtautogen2 = __root.fhmtautogen2;
    pub const fmorphautogen = __root.fmorphautogen;
    pub const fmorphautogen1 = __root.fmorphautogen1;
    pub const fmorphautogen2 = __root.fmorphautogen2;
    pub const selaAddSel = __root.selaAddSel;
    pub const selaGetCount = __root.selaGetCount;
    pub const selaGetSel = __root.selaGetSel;
    pub const selaFindSelByName = __root.selaFindSelByName;
    pub const selaGetBrickName = __root.selaGetBrickName;
    pub const selaGetCombName = __root.selaGetCombName;
    pub const selaGetSelnames = __root.selaGetSelnames;
    pub const selaDisplayInPix = __root.selaDisplayInPix;
    pub const selaAddBasic = __root.selaAddBasic;
    pub const selaAddHitMiss = __root.selaAddHitMiss;
    pub const selaAddDwaLinear = __root.selaAddDwaLinear;
    pub const selaAddDwaCombs = __root.selaAddDwaCombs;
    pub const selaAddCrossJunctions = __root.selaAddCrossJunctions;
    pub const selaAddTJunctions = __root.selaAddTJunctions;
    pub const sela4ccThin = __root.sela4ccThin;
    pub const sela8ccThin = __root.sela8ccThin;
    pub const sela4and8ccThin = __root.sela4and8ccThin;
};
pub const SELA = struct_Sela;
pub const struct_L_Kernel = extern struct {
    sy: l_int32 = 0,
    sx: l_int32 = 0,
    cy: l_int32 = 0,
    cx: l_int32 = 0,
    data: [*c][*c]l_float32 = null,
    pub const kernelCopy = __root.kernelCopy;
    pub const kernelGetElement = __root.kernelGetElement;
    pub const kernelSetElement = __root.kernelSetElement;
    pub const kernelGetParameters = __root.kernelGetParameters;
    pub const kernelSetOrigin = __root.kernelSetOrigin;
    pub const kernelGetSum = __root.kernelGetSum;
    pub const kernelGetMinMax = __root.kernelGetMinMax;
    pub const kernelNormalize = __root.kernelNormalize;
    pub const kernelInvert = __root.kernelInvert;
    pub const kernelDisplayInPix = __root.kernelDisplayInPix;
};
pub const L_KERNEL = struct_L_Kernel;
pub const SYMMETRIC_MORPH_BC: c_int = 0;
pub const ASYMMETRIC_MORPH_BC: c_int = 1;
const enum_unnamed_52 = c_uint;
pub const SEL_DONT_CARE: c_int = 0;
pub const SEL_HIT: c_int = 1;
pub const SEL_MISS: c_int = 2;
const enum_unnamed_53 = c_uint;
pub const L_RUN_OFF: c_int = 0;
pub const L_RUN_ON: c_int = 1;
const enum_unnamed_54 = c_uint;
pub const L_HORIZ: c_int = 1;
pub const L_VERT: c_int = 2;
pub const L_BOTH_DIRECTIONS: c_int = 3;
const enum_unnamed_55 = c_uint;
pub const L_MORPH_DILATE: c_int = 1;
pub const L_MORPH_ERODE: c_int = 2;
pub const L_MORPH_OPEN: c_int = 3;
pub const L_MORPH_CLOSE: c_int = 4;
pub const L_MORPH_HMT: c_int = 5;
const enum_unnamed_56 = c_uint;
pub const L_LINEAR_SCALE: c_int = 1;
pub const L_LOG_SCALE: c_int = 2;
const enum_unnamed_57 = c_uint;
pub const L_TOPHAT_WHITE: c_int = 0;
pub const L_TOPHAT_BLACK: c_int = 1;
const enum_unnamed_58 = c_uint;
pub const L_ARITH_ADD: c_int = 1;
pub const L_ARITH_SUBTRACT: c_int = 2;
pub const L_ARITH_MULTIPLY: c_int = 3;
pub const L_ARITH_DIVIDE: c_int = 4;
pub const L_UNION: c_int = 5;
pub const L_INTERSECTION: c_int = 6;
pub const L_SUBTRACTION: c_int = 7;
pub const L_EXCLUSIVE_OR: c_int = 8;
const enum_unnamed_59 = c_uint;
pub const L_CHOOSE_MIN: c_int = 1;
pub const L_CHOOSE_MAX: c_int = 2;
pub const L_CHOOSE_MAXDIFF: c_int = 3;
pub const L_CHOOSE_MIN_BOOST: c_int = 4;
pub const L_CHOOSE_MAX_BOOST: c_int = 5;
const enum_unnamed_60 = c_uint;
pub const L_BOUNDARY_BG: c_int = 1;
pub const L_BOUNDARY_FG: c_int = 2;
const enum_unnamed_61 = c_uint;
pub const L_COMPARE_XOR: c_int = 1;
pub const L_COMPARE_SUBTRACT: c_int = 2;
pub const L_COMPARE_ABS_DIFF: c_int = 3;
const enum_unnamed_62 = c_uint;
pub const ADDED_BORDER: l_int32 = 32;
pub const PIX = struct_Pix_38;
pub const struct_PixColormap = opaque {
    pub const pixcmapCopy = __root.pixcmapCopy;
    pub const pixcmapIsValid = __root.pixcmapIsValid;
    pub const pixcmapAddColor = __root.pixcmapAddColor;
    pub const pixcmapAddRGBA = __root.pixcmapAddRGBA;
    pub const pixcmapAddNewColor = __root.pixcmapAddNewColor;
    pub const pixcmapAddNearestColor = __root.pixcmapAddNearestColor;
    pub const pixcmapUsableColor = __root.pixcmapUsableColor;
    pub const pixcmapAddBlackOrWhite = __root.pixcmapAddBlackOrWhite;
    pub const pixcmapSetBlackAndWhite = __root.pixcmapSetBlackAndWhite;
    pub const pixcmapGetCount = __root.pixcmapGetCount;
    pub const pixcmapGetFreeCount = __root.pixcmapGetFreeCount;
    pub const pixcmapGetDepth = __root.pixcmapGetDepth;
    pub const pixcmapGetMinDepth = __root.pixcmapGetMinDepth;
    pub const pixcmapClear = __root.pixcmapClear;
    pub const pixcmapGetColor = __root.pixcmapGetColor;
    pub const pixcmapGetColor32 = __root.pixcmapGetColor32;
    pub const pixcmapGetRGBA = __root.pixcmapGetRGBA;
    pub const pixcmapGetRGBA32 = __root.pixcmapGetRGBA32;
    pub const pixcmapResetColor = __root.pixcmapResetColor;
    pub const pixcmapSetAlpha = __root.pixcmapSetAlpha;
    pub const pixcmapGetIndex = __root.pixcmapGetIndex;
    pub const pixcmapHasColor = __root.pixcmapHasColor;
    pub const pixcmapIsOpaque = __root.pixcmapIsOpaque;
    pub const pixcmapNonOpaqueColorsInfo = __root.pixcmapNonOpaqueColorsInfo;
    pub const pixcmapIsBlackAndWhite = __root.pixcmapIsBlackAndWhite;
    pub const pixcmapCountGrayColors = __root.pixcmapCountGrayColors;
    pub const pixcmapGetRankIntensity = __root.pixcmapGetRankIntensity;
    pub const pixcmapGetNearestIndex = __root.pixcmapGetNearestIndex;
    pub const pixcmapGetNearestGrayIndex = __root.pixcmapGetNearestGrayIndex;
    pub const pixcmapGetDistanceToColor = __root.pixcmapGetDistanceToColor;
    pub const pixcmapGetRangeValues = __root.pixcmapGetRangeValues;
    pub const pixcmapColorToGray = __root.pixcmapColorToGray;
    pub const pixcmapConvertTo4 = __root.pixcmapConvertTo4;
    pub const pixcmapConvertTo8 = __root.pixcmapConvertTo8;
    pub const pixcmapToArrays = __root.pixcmapToArrays;
    pub const pixcmapToRGBTable = __root.pixcmapToRGBTable;
    pub const pixcmapSerializeToMemory = __root.pixcmapSerializeToMemory;
    pub const pixcmapGammaTRC = __root.pixcmapGammaTRC;
    pub const pixcmapContrastTRC = __root.pixcmapContrastTRC;
    pub const pixcmapShiftIntensity = __root.pixcmapShiftIntensity;
    pub const pixcmapShiftByComponent = __root.pixcmapShiftByComponent;
    pub const pixcmapToOctcubeLUT = __root.pixcmapToOctcubeLUT;
    pub const pixcmapConvertRGBToHSV = __root.pixcmapConvertRGBToHSV;
    pub const pixcmapConvertHSVToRGB = __root.pixcmapConvertHSVToRGB;
    pub const pixcmapConvertRGBToYUV = __root.pixcmapConvertRGBToYUV;
    pub const pixcmapConvertYUVToRGB = __root.pixcmapConvertYUVToRGB;
    pub const cmapEqual = __root.cmapEqual;
    pub const addColorizedGrayToCmap = __root.addColorizedGrayToCmap;
};
pub const PIXCMAP = struct_PixColormap;
pub const struct_RGBA_Quad = opaque {};
pub const RGBA_QUAD = struct_RGBA_Quad;
pub const PIXA = struct_Pixa_35;
pub const PIXAA = struct_Pixaa_49;
pub const BOX = struct_Box_48;
pub const BOXA = struct_Boxa_39;
pub const struct_Boxaa = opaque {
    pub const boxaaCopy = __root.boxaaCopy;
    pub const boxaaAddBoxa = __root.boxaaAddBoxa;
    pub const boxaaExtendArray = __root.boxaaExtendArray;
    pub const boxaaExtendArrayToSize = __root.boxaaExtendArrayToSize;
    pub const boxaaGetCount = __root.boxaaGetCount;
    pub const boxaaGetBoxCount = __root.boxaaGetBoxCount;
    pub const boxaaGetBoxa = __root.boxaaGetBoxa;
    pub const boxaaGetBox = __root.boxaaGetBox;
    pub const boxaaInitFull = __root.boxaaInitFull;
    pub const boxaaExtendWithInit = __root.boxaaExtendWithInit;
    pub const boxaaReplaceBoxa = __root.boxaaReplaceBoxa;
    pub const boxaaInsertBoxa = __root.boxaaInsertBoxa;
    pub const boxaaRemoveBoxa = __root.boxaaRemoveBoxa;
    pub const boxaaAddBox = __root.boxaaAddBox;
    pub const boxaaJoin = __root.boxaaJoin;
    pub const boxaaGetExtent = __root.boxaaGetExtent;
    pub const boxaaFlattenToBoxa = __root.boxaaFlattenToBoxa;
    pub const boxaaFlattenAligned = __root.boxaaFlattenAligned;
    pub const boxaaTranspose = __root.boxaaTranspose;
    pub const boxaaAlignBox = __root.boxaaAlignBox;
    pub const boxaaSelectRange = __root.boxaaSelectRange;
    pub const boxaaSizeRange = __root.boxaaSizeRange;
};
pub const BOXAA = struct_Boxaa;
pub const PTA = struct_Pta_47;
pub const struct_Ptaa = opaque {
    pub const ptaaAddPta = __root.ptaaAddPta;
    pub const ptaaGetCount = __root.ptaaGetCount;
    pub const ptaaGetPta = __root.ptaaGetPta;
    pub const ptaaGetPt = __root.ptaaGetPt;
    pub const ptaaInitFull = __root.ptaaInitFull;
    pub const ptaaReplacePta = __root.ptaaReplacePta;
    pub const ptaaAddPt = __root.ptaaAddPt;
    pub const ptaaTruncate = __root.ptaaTruncate;
    pub const ptaaJoin = __root.ptaaJoin;
    pub const ptaaSortByIndex = __root.ptaaSortByIndex;
};
pub const PTAA = struct_Ptaa;
pub const struct_Pixacc = opaque {
    pub const pixaccFinal = __root.pixaccFinal;
    pub const pixaccGetPix = __root.pixaccGetPix;
    pub const pixaccGetOffset = __root.pixaccGetOffset;
    pub const pixaccAdd = __root.pixaccAdd;
    pub const pixaccSubtract = __root.pixaccSubtract;
    pub const pixaccMultConst = __root.pixaccMultConst;
    pub const pixaccMultConstAccumulate = __root.pixaccMultConstAccumulate;
};
pub const PIXACC = struct_Pixacc;
pub const struct_PixTiling = opaque {
    pub const pixTilingGetCount = __root.pixTilingGetCount;
    pub const pixTilingGetSize = __root.pixTilingGetSize;
    pub const pixTilingGetTile = __root.pixTilingGetTile;
    pub const pixTilingNoStripOnPaint = __root.pixTilingNoStripOnPaint;
};
pub const PIXTILING = struct_PixTiling;
pub const FPIX = struct_FPix_40;
pub const struct_FPixa = opaque {
    pub const fpixaConvertXYZToRGB = __root.fpixaConvertXYZToRGB;
    pub const fpixaConvertXYZToLAB = __root.fpixaConvertXYZToLAB;
    pub const fpixaConvertLABToXYZ = __root.fpixaConvertLABToXYZ;
    pub const fpixaConvertLABToRGB = __root.fpixaConvertLABToRGB;
    pub const fpixaCopy = __root.fpixaCopy;
    pub const fpixaAddFPix = __root.fpixaAddFPix;
    pub const fpixaGetCount = __root.fpixaGetCount;
    pub const fpixaGetFPix = __root.fpixaGetFPix;
    pub const fpixaGetFPixDimensions = __root.fpixaGetFPixDimensions;
    pub const fpixaGetData = __root.fpixaGetData;
    pub const fpixaGetPixel = __root.fpixaGetPixel;
    pub const fpixaSetPixel = __root.fpixaSetPixel;
    pub const quadtreeGetParent = __root.quadtreeGetParent;
    pub const quadtreeGetChildren = __root.quadtreeGetChildren;
    pub const fpixaDisplayQuadtree = __root.fpixaDisplayQuadtree;
};
pub const FPIXA = struct_FPixa;
pub const struct_DPix = opaque {
    pub const dpixCreateTemplate = __root.dpixCreateTemplate;
    pub const dpixClone = __root.dpixClone;
    pub const dpixCopy = __root.dpixCopy;
    pub const dpixGetDimensions = __root.dpixGetDimensions;
    pub const dpixSetDimensions = __root.dpixSetDimensions;
    pub const dpixGetWpl = __root.dpixGetWpl;
    pub const dpixSetWpl = __root.dpixSetWpl;
    pub const dpixGetResolution = __root.dpixGetResolution;
    pub const dpixSetResolution = __root.dpixSetResolution;
    pub const dpixCopyResolution = __root.dpixCopyResolution;
    pub const dpixGetData = __root.dpixGetData;
    pub const dpixSetData = __root.dpixSetData;
    pub const dpixGetPixel = __root.dpixGetPixel;
    pub const dpixSetPixel = __root.dpixSetPixel;
    pub const dpixEndianByteSwap = __root.dpixEndianByteSwap;
    pub const dpixConvertToPix = __root.dpixConvertToPix;
    pub const dpixConvertToFPix = __root.dpixConvertToFPix;
    pub const dpixGetMin = __root.dpixGetMin;
    pub const dpixGetMax = __root.dpixGetMax;
    pub const dpixScaleByInteger = __root.dpixScaleByInteger;
    pub const dpixLinearCombination = __root.dpixLinearCombination;
    pub const dpixAddMultConstant = __root.dpixAddMultConstant;
    pub const dpixSetAllArbitrary = __root.dpixSetAllArbitrary;
};
pub const DPIX = struct_DPix;
pub const struct_PixComp = opaque {
    pub const pixcompCopy = __root.pixcompCopy;
    pub const pixcompGetDimensions = __root.pixcompGetDimensions;
    pub const pixcompGetParameters = __root.pixcompGetParameters;
    pub const pixCreateFromPixcomp = __root.pixCreateFromPixcomp;
};
pub const PIXC = struct_PixComp;
pub const struct_PixaComp = opaque {
    pub const dewarpaCreateFromPixacomp = __root.dewarpaCreateFromPixacomp;
    pub const partifyPixac = __root.partifyPixac;
    pub const pixacompAddPix = __root.pixacompAddPix;
    pub const pixacompAddPixcomp = __root.pixacompAddPixcomp;
    pub const pixacompReplacePix = __root.pixacompReplacePix;
    pub const pixacompReplacePixcomp = __root.pixacompReplacePixcomp;
    pub const pixacompAddBox = __root.pixacompAddBox;
    pub const pixacompGetCount = __root.pixacompGetCount;
    pub const pixacompGetPixcomp = __root.pixacompGetPixcomp;
    pub const pixacompGetPix = __root.pixacompGetPix;
    pub const pixacompGetPixDimensions = __root.pixacompGetPixDimensions;
    pub const pixacompGetBoxa = __root.pixacompGetBoxa;
    pub const pixacompGetBoxaCount = __root.pixacompGetBoxaCount;
    pub const pixacompGetBox = __root.pixacompGetBox;
    pub const pixacompGetBoxGeometry = __root.pixacompGetBoxGeometry;
    pub const pixacompGetOffset = __root.pixacompGetOffset;
    pub const pixacompSetOffset = __root.pixacompSetOffset;
    pub const pixaCreateFromPixacomp = __root.pixaCreateFromPixacomp;
    pub const pixacompJoin = __root.pixacompJoin;
    pub const pixacompInterleave = __root.pixacompInterleave;
    pub const pixacompConvertToPdf = __root.pixacompConvertToPdf;
    pub const pixacompConvertToPdfData = __root.pixacompConvertToPdfData;
    pub const pixacompFastConvertToPdfData = __root.pixacompFastConvertToPdfData;
    pub const pixacompDisplayTiledAndScaled = __root.pixacompDisplayTiledAndScaled;
    pub const pixacompWriteFiles = __root.pixacompWriteFiles;
};
pub const PIXAC = struct_PixaComp;
pub const COLOR_RED: c_int = 0;
pub const COLOR_GREEN: c_int = 1;
pub const COLOR_BLUE: c_int = 2;
pub const L_ALPHA_CHANNEL: c_int = 3;
const enum_unnamed_63 = c_uint;
pub const L_RED_SHIFT: l_int32 = @bitCast(@as(c_uint, @truncate(@as(c_ulong, 8) *% ((@sizeOf(l_uint32) -% @as(c_ulong, 1)) -% @as(c_ulong, COLOR_RED)))));
pub const L_GREEN_SHIFT: l_int32 = @bitCast(@as(c_uint, @truncate(@as(c_ulong, 8) *% ((@sizeOf(l_uint32) -% @as(c_ulong, 1)) -% @as(c_ulong, COLOR_GREEN)))));
pub const L_BLUE_SHIFT: l_int32 = @bitCast(@as(c_uint, @truncate(@as(c_ulong, 8) *% ((@sizeOf(l_uint32) -% @as(c_ulong, 1)) -% @as(c_ulong, COLOR_BLUE)))));
pub const L_ALPHA_SHIFT: l_int32 = @bitCast(@as(c_uint, @truncate(@as(c_ulong, 8) *% ((@sizeOf(l_uint32) -% @as(c_ulong, 1)) -% @as(c_ulong, L_ALPHA_CHANNEL)))));
pub const L_DRAW_RED: c_int = 0;
pub const L_DRAW_GREEN: c_int = 1;
pub const L_DRAW_BLUE: c_int = 2;
pub const L_DRAW_SPECIFIED: c_int = 3;
pub const L_DRAW_RGB: c_int = 4;
pub const L_DRAW_RANDOM: c_int = 5;
const enum_unnamed_64 = c_uint;
pub const L_RED_WEIGHT: l_float32 = 0.3;
pub const L_GREEN_WEIGHT: l_float32 = 0.5;
pub const L_BLUE_WEIGHT: l_float32 = 0.2;
pub const REMOVE_CMAP_TO_BINARY: c_int = 0;
pub const REMOVE_CMAP_TO_GRAYSCALE: c_int = 1;
pub const REMOVE_CMAP_TO_FULL_COLOR: c_int = 2;
pub const REMOVE_CMAP_WITH_ALPHA: c_int = 3;
pub const REMOVE_CMAP_BASED_ON_SRC: c_int = 4;
const enum_unnamed_65 = c_uint;
pub const L_NOCOPY: c_int = 0;
pub const L_INSERT: c_int = 0;
pub const L_COPY: c_int = 1;
pub const L_CLONE: c_int = 2;
pub const L_COPY_CLONE: c_int = 3;
const enum_unnamed_66 = c_uint;
pub const L_SHELL_SORT: c_int = 1;
pub const L_BIN_SORT: c_int = 2;
const enum_unnamed_67 = c_uint;
pub const L_SORT_INCREASING: c_int = 1;
pub const L_SORT_DECREASING: c_int = 2;
const enum_unnamed_68 = c_uint;
pub const L_SORT_BY_X: c_int = 1;
pub const L_SORT_BY_Y: c_int = 2;
pub const L_SORT_BY_RIGHT: c_int = 3;
pub const L_SORT_BY_BOT: c_int = 4;
pub const L_SORT_BY_WIDTH: c_int = 5;
pub const L_SORT_BY_HEIGHT: c_int = 6;
pub const L_SORT_BY_MIN_DIMENSION: c_int = 7;
pub const L_SORT_BY_MAX_DIMENSION: c_int = 8;
pub const L_SORT_BY_PERIMETER: c_int = 9;
pub const L_SORT_BY_AREA: c_int = 10;
pub const L_SORT_BY_ASPECT_RATIO: c_int = 11;
const enum_unnamed_69 = c_uint;
pub const L_BLEND_WITH_INVERSE: c_int = 1;
pub const L_BLEND_TO_WHITE: c_int = 2;
pub const L_BLEND_TO_BLACK: c_int = 3;
pub const L_BLEND_GRAY: c_int = 4;
pub const L_BLEND_GRAY_WITH_INVERSE: c_int = 5;
const enum_unnamed_70 = c_uint;
pub const L_PAINT_LIGHT: c_int = 1;
pub const L_PAINT_DARK: c_int = 2;
const enum_unnamed_71 = c_uint;
pub const L_SET_PIXELS: c_int = 1;
pub const L_CLEAR_PIXELS: c_int = 2;
pub const L_FLIP_PIXELS: c_int = 3;
const enum_unnamed_72 = c_uint;
pub const L_SELECT_IF_LT: c_int = 1;
pub const L_SELECT_IF_GT: c_int = 2;
pub const L_SELECT_IF_LTE: c_int = 3;
pub const L_SELECT_IF_GTE: c_int = 4;
const enum_unnamed_73 = c_uint;
pub const L_SELECT_BY_WIDTH: c_int = 1;
pub const L_SELECT_BY_HEIGHT: c_int = 2;
pub const L_SELECT_BY_MAX_DIMENSION: c_int = 3;
pub const L_SELECT_BY_AREA: c_int = 4;
pub const L_SELECT_BY_PERIMETER: c_int = 5;
const enum_unnamed_74 = c_uint;
pub const L_SELECT_WIDTH: c_int = 1;
pub const L_SELECT_HEIGHT: c_int = 2;
pub const L_SELECT_XVAL: c_int = 3;
pub const L_SELECT_YVAL: c_int = 4;
pub const L_SELECT_IF_EITHER: c_int = 5;
pub const L_SELECT_IF_BOTH: c_int = 6;
const enum_unnamed_75 = c_uint;
pub const L_CHECK_WIDTH: c_int = 1;
pub const L_CHECK_HEIGHT: c_int = 2;
pub const L_CHECK_BOTH: c_int = 3;
const enum_unnamed_76 = c_uint;
pub const L_SELECT_RED: c_int = 1;
pub const L_SELECT_GREEN: c_int = 2;
pub const L_SELECT_BLUE: c_int = 3;
pub const L_SELECT_MIN: c_int = 4;
pub const L_SELECT_MAX: c_int = 5;
pub const L_SELECT_AVERAGE: c_int = 6;
pub const L_SELECT_HUE: c_int = 7;
pub const L_SELECT_SATURATION: c_int = 8;
pub const L_SELECT_WEIGHTED: c_int = 9;
const enum_unnamed_77 = c_uint;
pub const L_INTERMED_DIFF: c_int = 1;
pub const L_AVE_MAX_DIFF_2: c_int = 2;
pub const L_MAX_DIFF: c_int = 3;
const enum_unnamed_78 = c_uint;
pub const L_LS_BYTE: c_int = 1;
pub const L_MS_BYTE: c_int = 2;
pub const L_AUTO_BYTE: c_int = 3;
pub const L_CLIP_TO_FF: c_int = 4;
pub const L_LS_TWO_BYTES: c_int = 5;
pub const L_MS_TWO_BYTES: c_int = 6;
pub const L_CLIP_TO_FFFF: c_int = 7;
const enum_unnamed_79 = c_uint;
pub const L_ROTATE_AREA_MAP: c_int = 1;
pub const L_ROTATE_SHEAR: c_int = 2;
pub const L_ROTATE_SAMPLING: c_int = 3;
const enum_unnamed_80 = c_uint;
pub const L_BRING_IN_WHITE: c_int = 1;
pub const L_BRING_IN_BLACK: c_int = 2;
const enum_unnamed_81 = c_uint;
pub const L_SHEAR_ABOUT_CORNER: c_int = 1;
pub const L_SHEAR_ABOUT_CENTER: c_int = 2;
const enum_unnamed_82 = c_uint;
pub const L_TR_SC_RO: c_int = 1;
pub const L_SC_RO_TR: c_int = 2;
pub const L_RO_TR_SC: c_int = 3;
pub const L_TR_RO_SC: c_int = 4;
pub const L_RO_SC_TR: c_int = 5;
pub const L_SC_TR_RO: c_int = 6;
const enum_unnamed_83 = c_uint;
pub const L_FILL_WHITE: c_int = 1;
pub const L_FILL_BLACK: c_int = 2;
const enum_unnamed_84 = c_uint;
pub const L_SET_WHITE: c_int = 1;
pub const L_SET_BLACK: c_int = 2;
const enum_unnamed_85 = c_uint;
pub const L_GET_WHITE_VAL: c_int = 1;
pub const L_GET_BLACK_VAL: c_int = 2;
const enum_unnamed_86 = c_uint;
pub const L_WHITE_IS_MAX: c_int = 1;
pub const L_BLACK_IS_MAX: c_int = 2;
const enum_unnamed_87 = c_uint;
pub const DEFAULT_CLIP_LOWER_1: c_int = 10;
pub const DEFAULT_CLIP_UPPER_1: c_int = 10;
pub const DEFAULT_CLIP_LOWER_2: c_int = 5;
pub const DEFAULT_CLIP_UPPER_2: c_int = 5;
const enum_unnamed_88 = c_uint;
pub const L_MANHATTAN_DISTANCE: c_int = 1;
pub const L_EUCLIDEAN_DISTANCE: c_int = 2;
const enum_unnamed_89 = c_uint;
pub const L_NEGATIVE: c_int = 1;
pub const L_NON_NEGATIVE: c_int = 2;
pub const L_POSITIVE: c_int = 3;
pub const L_NON_POSITIVE: c_int = 4;
pub const L_ZERO: c_int = 5;
pub const L_ALL: c_int = 6;
const enum_unnamed_90 = c_uint;
pub const L_MEAN_ABSVAL: c_int = 1;
pub const L_MEDIAN_VAL: c_int = 2;
pub const L_MODE_VAL: c_int = 3;
pub const L_MODE_COUNT: c_int = 4;
pub const L_ROOT_MEAN_SQUARE: c_int = 5;
pub const L_STANDARD_DEVIATION: c_int = 6;
pub const L_VARIANCE: c_int = 7;
const enum_unnamed_91 = c_uint;
pub const L_CHOOSE_CONSECUTIVE: c_int = 1;
pub const L_CHOOSE_SKIP_BY: c_int = 2;
const enum_unnamed_92 = c_uint;
pub const L_TEXT_ORIENT_UNKNOWN: c_int = 0;
pub const L_TEXT_ORIENT_UP: c_int = 1;
pub const L_TEXT_ORIENT_LEFT: c_int = 2;
pub const L_TEXT_ORIENT_DOWN: c_int = 3;
pub const L_TEXT_ORIENT_RIGHT: c_int = 4;
const enum_unnamed_93 = c_uint;
pub const L_HORIZONTAL_EDGES: c_int = 0;
pub const L_VERTICAL_EDGES: c_int = 1;
pub const L_ALL_EDGES: c_int = 2;
const enum_unnamed_94 = c_uint;
pub const L_HORIZONTAL_LINE: c_int = 0;
pub const L_POS_SLOPE_LINE: c_int = 1;
pub const L_VERTICAL_LINE: c_int = 2;
pub const L_NEG_SLOPE_LINE: c_int = 3;
pub const L_OBLIQUE_LINE: c_int = 4;
const enum_unnamed_95 = c_uint;
pub const L_PORTRAIT_MODE: c_int = 0;
pub const L_LANDSCAPE_MODE: c_int = 1;
const enum_unnamed_96 = c_uint;
pub const L_FROM_LEFT: c_int = 0;
pub const L_FROM_RIGHT: c_int = 1;
pub const L_FROM_TOP: c_int = 2;
pub const L_FROM_BOT: c_int = 3;
pub const L_SCAN_NEGATIVE: c_int = 4;
pub const L_SCAN_POSITIVE: c_int = 5;
pub const L_SCAN_BOTH: c_int = 6;
pub const L_SCAN_HORIZONTAL: c_int = 7;
pub const L_SCAN_VERTICAL: c_int = 8;
const enum_unnamed_97 = c_uint;
pub const L_ADJUST_SKIP: c_int = 0;
pub const L_ADJUST_LEFT: c_int = 1;
pub const L_ADJUST_RIGHT: c_int = 2;
pub const L_ADJUST_LEFT_AND_RIGHT: c_int = 3;
pub const L_ADJUST_TOP: c_int = 4;
pub const L_ADJUST_BOT: c_int = 5;
pub const L_ADJUST_TOP_AND_BOT: c_int = 6;
pub const L_ADJUST_CHOOSE_MIN: c_int = 7;
pub const L_ADJUST_CHOOSE_MAX: c_int = 8;
pub const L_SET_LEFT: c_int = 9;
pub const L_SET_RIGHT: c_int = 10;
pub const L_SET_TOP: c_int = 11;
pub const L_SET_BOT: c_int = 12;
pub const L_GET_LEFT: c_int = 13;
pub const L_GET_RIGHT: c_int = 14;
pub const L_GET_TOP: c_int = 15;
pub const L_GET_BOT: c_int = 16;
const enum_unnamed_98 = c_uint;
pub const L_USE_MINSIZE: c_int = 1;
pub const L_USE_MAXSIZE: c_int = 2;
pub const L_SUB_ON_LOC_DIFF: c_int = 3;
pub const L_SUB_ON_SIZE_DIFF: c_int = 4;
pub const L_USE_CAPPED_MIN: c_int = 5;
pub const L_USE_CAPPED_MAX: c_int = 6;
const enum_unnamed_99 = c_uint;
pub const L_COMBINE: c_int = 1;
pub const L_REMOVE_SMALL: c_int = 2;
const enum_unnamed_100 = c_uint;
pub const L_GEOMETRIC_UNION: c_int = 1;
pub const L_GEOMETRIC_INTERSECTION: c_int = 2;
pub const L_LARGEST_AREA: c_int = 3;
pub const L_SMALLEST_AREA: c_int = 4;
const enum_unnamed_101 = c_uint;
pub const L_USE_ALL_BOXES: c_int = 1;
pub const L_USE_SAME_PARITY_BOXES: c_int = 2;
const enum_unnamed_102 = c_uint;
pub const L_UPPER_LEFT: c_int = 1;
pub const L_UPPER_RIGHT: c_int = 2;
pub const L_LOWER_LEFT: c_int = 3;
pub const L_LOWER_RIGHT: c_int = 4;
pub const L_BOX_CENTER: c_int = 5;
const enum_unnamed_103 = c_uint;
pub const L_WARP_TO_LEFT: c_int = 1;
pub const L_WARP_TO_RIGHT: c_int = 2;
const enum_unnamed_104 = c_uint;
pub const L_LINEAR_WARP: c_int = 1;
pub const L_QUADRATIC_WARP: c_int = 2;
const enum_unnamed_105 = c_uint;
pub const L_INTERPOLATED: c_int = 1;
pub const L_SAMPLED: c_int = 2;
const enum_unnamed_106 = c_uint;
pub const L_THIN_FG: c_int = 1;
pub const L_THIN_BG: c_int = 2;
const enum_unnamed_107 = c_uint;
pub const L_HORIZONTAL_RUNS: c_int = 0;
pub const L_VERTICAL_RUNS: c_int = 1;
const enum_unnamed_108 = c_uint;
pub const L_SOBEL_EDGE: c_int = 1;
pub const L_TWO_SIDED_EDGE: c_int = 2;
const enum_unnamed_109 = c_uint;
pub const L_SUBPIXEL_ORDER_RGB: c_int = 1;
pub const L_SUBPIXEL_ORDER_BGR: c_int = 2;
pub const L_SUBPIXEL_ORDER_VRGB: c_int = 3;
pub const L_SUBPIXEL_ORDER_VBGR: c_int = 4;
const enum_unnamed_110 = c_uint;
pub const L_HS_HISTO: c_int = 1;
pub const L_HV_HISTO: c_int = 2;
pub const L_SV_HISTO: c_int = 3;
const enum_unnamed_111 = c_uint;
pub const L_INCLUDE_REGION: c_int = 1;
pub const L_EXCLUDE_REGION: c_int = 2;
const enum_unnamed_112 = c_uint;
pub const L_ADD_ABOVE: c_int = 1;
pub const L_ADD_BELOW: c_int = 2;
pub const L_ADD_LEFT: c_int = 3;
pub const L_ADD_RIGHT: c_int = 4;
pub const L_ADD_AT_TOP: c_int = 5;
pub const L_ADD_AT_BOT: c_int = 6;
pub const L_ADD_AT_LEFT: c_int = 7;
pub const L_ADD_AT_RIGHT: c_int = 8;
const enum_unnamed_113 = c_uint;
pub const L_PLOT_AT_TOP: c_int = 1;
pub const L_PLOT_AT_MID_HORIZ: c_int = 2;
pub const L_PLOT_AT_BOT: c_int = 3;
pub const L_PLOT_AT_LEFT: c_int = 4;
pub const L_PLOT_AT_MID_VERT: c_int = 5;
pub const L_PLOT_AT_RIGHT: c_int = 6;
const enum_unnamed_114 = c_uint;
pub const L_USE_INNER: c_int = 1;
pub const L_USE_OUTER: c_int = 2;
const enum_unnamed_115 = c_uint;
pub const L_DISPLAY_WITH_NONE: c_int = 0;
pub const L_DISPLAY_WITH_XZGV: c_int = 1;
pub const L_DISPLAY_WITH_XLI: c_int = 2;
pub const L_DISPLAY_WITH_XV: c_int = 3;
pub const L_DISPLAY_WITH_IV: c_int = 4;
pub const L_DISPLAY_WITH_OPEN: c_int = 5;
const enum_unnamed_116 = c_uint;
pub const L_NO_CHROMA_SAMPLING_JPEG: c_int = 1;
const enum_unnamed_117 = c_uint;
pub const L_CLIP_TO_ZERO: c_int = 1;
pub const L_TAKE_ABSVAL: c_int = 2;
const enum_unnamed_118 = c_uint;
pub const L_LESS_THAN_ZERO: c_int = 1;
pub const L_EQUAL_TO_ZERO: c_int = 2;
pub const L_GREATER_THAN_ZERO: c_int = 3;
const enum_unnamed_119 = c_uint;
pub const L_ADD_TRAIL_SLASH: c_int = 1;
pub const L_REMOVE_TRAIL_SLASH: c_int = 2;
const enum_unnamed_120 = c_uint;
pub const alloc_fn = ?*const fn (usize) callconv(.c) ?*anyopaque;
pub const dealloc_fn = ?*const fn (?*anyopaque) callconv(.c) void;
pub const struct_L_Rdid = extern struct {
    pixs: ?*struct_Pix_38 = null,
    counta: [*c][*c]l_int32 = null,
    delya: [*c][*c]l_int32 = null,
    narray: l_int32 = 0,
    size: l_int32 = 0,
    setwidth: [*c]l_int32 = null,
    nasum: ?*struct_Numa = null,
    namoment: ?*struct_Numa = null,
    fullarrays: l_int32 = 0,
    beta: [*c]l_float32 = null,
    gamma: [*c]l_float32 = null,
    trellisscore: [*c]l_float32 = null,
    trellistempl: [*c]l_int32 = null,
    natempl: ?*struct_Numa = null,
    naxloc: ?*struct_Numa = null,
    nadely: ?*struct_Numa = null,
    nawidth: ?*struct_Numa = null,
    boxa: ?*struct_Boxa_39 = null,
    nascore: ?*struct_Numa = null,
    natempl_r: ?*struct_Numa = null,
    nasample_r: ?*struct_Numa = null,
    naxloc_r: ?*struct_Numa = null,
    nadely_r: ?*struct_Numa = null,
    nawidth_r: ?*struct_Numa = null,
    nascore_r: ?*struct_Numa = null,
};
pub const struct_L_Rch = extern struct {
    index: l_int32 = 0,
    score: l_float32 = 0,
    text: [*c]u8 = null,
    sample: l_int32 = 0,
    xloc: l_int32 = 0,
    yloc: l_int32 = 0,
    width: l_int32 = 0,
    pub const rchExtract = __root.rchExtract;
};
pub const struct_L_Rcha = extern struct {
    naindex: ?*struct_Numa = null,
    nascore: ?*struct_Numa = null,
    satext: ?*struct_Sarray = null,
    nasample: ?*struct_Numa = null,
    naxloc: ?*struct_Numa = null,
    nayloc: ?*struct_Numa = null,
    nawidth: ?*struct_Numa = null,
    pub const rchaExtract = __root.rchaExtract;
};
pub const struct_L_Recog = extern struct {
    scalew: l_int32 = 0,
    scaleh: l_int32 = 0,
    linew: l_int32 = 0,
    templ_use: l_int32 = 0,
    maxarraysize: l_int32 = 0,
    setsize: l_int32 = 0,
    threshold: l_int32 = 0,
    maxyshift: l_int32 = 0,
    charset_type: l_int32 = 0,
    charset_size: l_int32 = 0,
    min_nopad: l_int32 = 0,
    num_samples: l_int32 = 0,
    minwidth_u: l_int32 = 0,
    maxwidth_u: l_int32 = 0,
    minheight_u: l_int32 = 0,
    maxheight_u: l_int32 = 0,
    minwidth: l_int32 = 0,
    maxwidth: l_int32 = 0,
    ave_done: l_int32 = 0,
    train_done: l_int32 = 0,
    max_wh_ratio: l_float32 = 0,
    max_ht_ratio: l_float32 = 0,
    min_splitw: l_int32 = 0,
    max_splith: l_int32 = 0,
    sa_text: ?*struct_Sarray = null,
    dna_tochar: ?*struct_L_Dna = null,
    centtab: [*c]l_int32 = null,
    sumtab: [*c]l_int32 = null,
    pixaa_u: ?*struct_Pixaa_49 = null,
    ptaa_u: ?*struct_Ptaa = null,
    naasum_u: ?*struct_Numaa = null,
    pixaa: ?*struct_Pixaa_49 = null,
    ptaa: ?*struct_Ptaa = null,
    naasum: ?*struct_Numaa = null,
    pixa_u: ?*struct_Pixa_35 = null,
    pta_u: ?*struct_Pta_47 = null,
    nasum_u: ?*struct_Numa = null,
    pixa: ?*struct_Pixa_35 = null,
    pta: ?*struct_Pta_47 = null,
    nasum: ?*struct_Numa = null,
    pixa_tr: ?*struct_Pixa_35 = null,
    pixadb_ave: ?*struct_Pixa_35 = null,
    pixa_id: ?*struct_Pixa_35 = null,
    pixdb_ave: ?*struct_Pix_38 = null,
    pixdb_range: ?*struct_Pix_38 = null,
    pixadb_boot: ?*struct_Pixa_35 = null,
    pixadb_split: ?*struct_Pixa_35 = null,
    bmf: [*c]struct_L_Bmf = null,
    bmf_size: l_int32 = 0,
    did: [*c]struct_L_Rdid = null,
    rch: [*c]struct_L_Rch = null,
    rcha: [*c]struct_L_Rcha = null,
    pub const recogCreateFromRecog = __root.recogCreateFromRecog;
    pub const recogGetCount = __root.recogGetCount;
    pub const recogSetParams = __root.recogSetParams;
    pub const recogGetClassIndex = __root.recogGetClassIndex;
    pub const recogStringToIndex = __root.recogStringToIndex;
    pub const recogGetClassString = __root.recogGetClassString;
    pub const recogExtractPixa = __root.recogExtractPixa;
    pub const recogDecode = __root.recogDecode;
    pub const recogCreateDid = __root.recogCreateDid;
    pub const recogDestroyDid = __root.recogDestroyDid;
    pub const recogDidExists = __root.recogDidExists;
    pub const recogGetDid = __root.recogGetDid;
    pub const recogSetChannelParams = __root.recogSetChannelParams;
    pub const recogIdentifyMultiple = __root.recogIdentifyMultiple;
    pub const recogSplitIntoCharacters = __root.recogSplitIntoCharacters;
    pub const recogCorrelationBestRow = __root.recogCorrelationBestRow;
    pub const recogCorrelationBestChar = __root.recogCorrelationBestChar;
    pub const recogIdentifyPixa = __root.recogIdentifyPixa;
    pub const recogIdentifyPix = __root.recogIdentifyPix;
    pub const recogSkipIdentify = __root.recogSkipIdentify;
    pub const recogProcessToIdentify = __root.recogProcessToIdentify;
    pub const recogExtractNumbers = __root.recogExtractNumbers;
    pub const recogTrainLabeled = __root.recogTrainLabeled;
    pub const recogProcessLabeled = __root.recogProcessLabeled;
    pub const recogAddSample = __root.recogAddSample;
    pub const recogModifyTemplate = __root.recogModifyTemplate;
    pub const recogAverageSamples = __root.recogAverageSamples;
    pub const recogTrainFromBoot = __root.recogTrainFromBoot;
    pub const recogIsPaddingNeeded = __root.recogIsPaddingNeeded;
    pub const recogAddDigitPadTemplates = __root.recogAddDigitPadTemplates;
    pub const recogDebugAverages = __root.recogDebugAverages;
    pub const recogShowAverageTemplates = __root.recogShowAverageTemplates;
    pub const recogShowMatchesInRange = __root.recogShowMatchesInRange;
    pub const recogShowMatch = __root.recogShowMatch;
};
pub const L_RECOG = struct_L_Recog;
pub const L_RCH = struct_L_Rch;
pub const L_RCHA = struct_L_Rcha;
pub const L_RDID = struct_L_Rdid;
pub const L_UNKNOWN: c_int = 0;
pub const L_ARABIC_NUMERALS: c_int = 1;
pub const L_LC_ROMAN_NUMERALS: c_int = 2;
pub const L_UC_ROMAN_NUMERALS: c_int = 3;
pub const L_LC_ALPHA: c_int = 4;
pub const L_UC_ALPHA: c_int = 5;
const enum_unnamed_121 = c_uint;
pub const L_USE_ALL_TEMPLATES: c_int = 0;
pub const L_USE_AVERAGE_TEMPLATES: c_int = 1;
const enum_unnamed_122 = c_uint;
pub const struct_L_RegParams = extern struct {
    fp: ?*FILE = null,
    testname: [*c]u8 = null,
    tempfile: [*c]u8 = null,
    mode: l_int32 = 0,
    index: l_atomic = @import("std").mem.zeroes(l_atomic),
    success: l_int32 = 0,
    display: l_int32 = 0,
    tstart: L_TIMER = null,
    pub const regTestCleanup = __root.regTestCleanup;
    pub const regTestCompareValues = __root.regTestCompareValues;
    pub const regTestCompareStrings = __root.regTestCompareStrings;
    pub const regTestComparePix = __root.regTestComparePix;
    pub const regTestCompareSimilarPix = __root.regTestCompareSimilarPix;
    pub const regTestCheckFile = __root.regTestCheckFile;
    pub const regTestCompareFiles = __root.regTestCompareFiles;
    pub const regTestWritePixAndCheck = __root.regTestWritePixAndCheck;
    pub const regTestWriteDataAndCheck = __root.regTestWriteDataAndCheck;
    pub const regTestGenLocalFilename = __root.regTestGenLocalFilename;
};
pub const L_REGPARAMS = struct_L_RegParams;
pub const L_REG_GENERATE: c_int = 0;
pub const L_REG_COMPARE: c_int = 1;
pub const L_REG_DISPLAY: c_int = 2;
const enum_unnamed_123 = c_uint;
pub const struct_L_StrCode = extern struct {
    fileno: l_int32 = 0,
    ifunc: l_int32 = 0,
    function: ?*SARRAY = null,
    data: ?*SARRAY = null,
    descr: ?*SARRAY = null,
    n: l_int32 = 0,
    pub const strcodeGenerate = __root.strcodeGenerate;
};
pub const L_STRCODE = struct_L_StrCode;
pub const L_STR_TYPE: c_int = 0;
pub const L_STR_NAME: c_int = 1;
pub const L_STR_READER: c_int = 2;
pub const L_STR_MEMREADER: c_int = 3;
const enum_unnamed_124 = c_uint;
pub const struct_L_Sudoku = extern struct {
    num: l_int32 = 0,
    locs: [*c]l_int32 = null,
    current: l_int32 = 0,
    init: [*c]l_int32 = null,
    state: [*c]l_int32 = null,
    nguess: l_int32 = 0,
    finished: l_int32 = 0,
    failure: l_int32 = 0,
    pub const sudokuSolve = __root.sudokuSolve;
    pub const sudokuOutput = __root.sudokuOutput;
};
pub const L_SUDOKU = struct_L_Sudoku;
pub const L_SUDOKU_INIT: c_int = 0;
pub const L_SUDOKU_STATE: c_int = 1;
const enum_unnamed_125 = c_uint;
pub const struct_L_WShed = extern struct {
    pixs: ?*struct_Pix_38 = null,
    pixm: ?*struct_Pix_38 = null,
    mindepth: l_int32 = 0,
    pixlab: ?*struct_Pix_38 = null,
    pixt: ?*struct_Pix_38 = null,
    lines8: [*c]?*anyopaque = null,
    linem1: [*c]?*anyopaque = null,
    linelab32: [*c]?*anyopaque = null,
    linet1: [*c]?*anyopaque = null,
    pixad: ?*struct_Pixa_35 = null,
    ptas: ?*struct_Pta_47 = null,
    nasi: ?*struct_Numa = null,
    nash: ?*struct_Numa = null,
    namh: ?*struct_Numa = null,
    nalevels: ?*struct_Numa = null,
    nseeds: l_int32 = 0,
    nother: l_int32 = 0,
    lut: [*c]l_int32 = null,
    links: [*c]?*struct_Numa = null,
    arraysize: l_int32 = 0,
    debug: l_int32 = 0,
    pub const wshedApply = __root.wshedApply;
    pub const wshedBasins = __root.wshedBasins;
    pub const wshedRenderFill = __root.wshedRenderFill;
    pub const wshedRenderColors = __root.wshedRenderColors;
};
pub const L_WSHED = struct_L_WShed;
pub extern fn pixCleanBackgroundToWhite(pixs: ?*PIX, pixim: ?*PIX, pixg: ?*PIX, gamma: l_float32, blackval: l_int32, whiteval: l_int32) ?*PIX;
pub extern fn pixBackgroundNormSimple(pixs: ?*PIX, pixim: ?*PIX, pixg: ?*PIX) ?*PIX;
pub extern fn pixBackgroundNorm(pixs: ?*PIX, pixim: ?*PIX, pixg: ?*PIX, sx: l_int32, sy: l_int32, thresh: l_int32, mincount: l_int32, bgval: l_int32, smoothx: l_int32, smoothy: l_int32) ?*PIX;
pub extern fn pixBackgroundNormMorph(pixs: ?*PIX, pixim: ?*PIX, reduction: l_int32, size: l_int32, bgval: l_int32) ?*PIX;
pub extern fn pixBackgroundNormGrayArray(pixs: ?*PIX, pixim: ?*PIX, sx: l_int32, sy: l_int32, thresh: l_int32, mincount: l_int32, bgval: l_int32, smoothx: l_int32, smoothy: l_int32, ppixd: [*c]?*PIX) l_ok;
pub extern fn pixBackgroundNormRGBArrays(pixs: ?*PIX, pixim: ?*PIX, pixg: ?*PIX, sx: l_int32, sy: l_int32, thresh: l_int32, mincount: l_int32, bgval: l_int32, smoothx: l_int32, smoothy: l_int32, ppixr: [*c]?*PIX, ppixg: [*c]?*PIX, ppixb: [*c]?*PIX) l_ok;
pub extern fn pixBackgroundNormGrayArrayMorph(pixs: ?*PIX, pixim: ?*PIX, reduction: l_int32, size: l_int32, bgval: l_int32, ppixd: [*c]?*PIX) l_ok;
pub extern fn pixBackgroundNormRGBArraysMorph(pixs: ?*PIX, pixim: ?*PIX, reduction: l_int32, size: l_int32, bgval: l_int32, ppixr: [*c]?*PIX, ppixg: [*c]?*PIX, ppixb: [*c]?*PIX) l_ok;
pub extern fn pixGetBackgroundGrayMap(pixs: ?*PIX, pixim: ?*PIX, sx: l_int32, sy: l_int32, thresh: l_int32, mincount: l_int32, ppixd: [*c]?*PIX) l_ok;
pub extern fn pixGetBackgroundRGBMap(pixs: ?*PIX, pixim: ?*PIX, pixg: ?*PIX, sx: l_int32, sy: l_int32, thresh: l_int32, mincount: l_int32, ppixmr: [*c]?*PIX, ppixmg: [*c]?*PIX, ppixmb: [*c]?*PIX) l_ok;
pub extern fn pixGetBackgroundGrayMapMorph(pixs: ?*PIX, pixim: ?*PIX, reduction: l_int32, size: l_int32, ppixm: [*c]?*PIX) l_ok;
pub extern fn pixGetBackgroundRGBMapMorph(pixs: ?*PIX, pixim: ?*PIX, reduction: l_int32, size: l_int32, ppixmr: [*c]?*PIX, ppixmg: [*c]?*PIX, ppixmb: [*c]?*PIX) l_ok;
pub extern fn pixFillMapHoles(pix: ?*PIX, nx: l_int32, ny: l_int32, filltype: l_int32) l_ok;
pub extern fn pixExtendByReplication(pixs: ?*PIX, addw: l_int32, addh: l_int32) ?*PIX;
pub extern fn pixSmoothConnectedRegions(pixs: ?*PIX, pixm: ?*PIX, factor: l_int32) l_ok;
pub extern fn pixGetInvBackgroundMap(pixs: ?*PIX, bgval: l_int32, smoothx: l_int32, smoothy: l_int32) ?*PIX;
pub extern fn pixApplyInvBackgroundGrayMap(pixs: ?*PIX, pixm: ?*PIX, sx: l_int32, sy: l_int32) ?*PIX;
pub extern fn pixApplyInvBackgroundRGBMap(pixs: ?*PIX, pixmr: ?*PIX, pixmg: ?*PIX, pixmb: ?*PIX, sx: l_int32, sy: l_int32) ?*PIX;
pub extern fn pixApplyVariableGrayMap(pixs: ?*PIX, pixg: ?*PIX, target: l_int32) ?*PIX;
pub extern fn pixGlobalNormRGB(pixd: ?*PIX, pixs: ?*PIX, rval: l_int32, gval: l_int32, bval: l_int32, mapval: l_int32) ?*PIX;
pub extern fn pixGlobalNormNoSatRGB(pixd: ?*PIX, pixs: ?*PIX, rval: l_int32, gval: l_int32, bval: l_int32, factor: l_int32, rank: l_float32) ?*PIX;
pub extern fn pixThresholdSpreadNorm(pixs: ?*PIX, filtertype: l_int32, edgethresh: l_int32, smoothx: l_int32, smoothy: l_int32, gamma: l_float32, minval: l_int32, maxval: l_int32, targetthresh: l_int32, ppixth: [*c]?*PIX, ppixb: [*c]?*PIX, ppixd: [*c]?*PIX) l_ok;
pub extern fn pixBackgroundNormFlex(pixs: ?*PIX, sx: l_int32, sy: l_int32, smoothx: l_int32, smoothy: l_int32, delta: l_int32) ?*PIX;
pub extern fn pixContrastNorm(pixd: ?*PIX, pixs: ?*PIX, sx: l_int32, sy: l_int32, mindiff: l_int32, smoothx: l_int32, smoothy: l_int32) ?*PIX;
pub extern fn pixBackgroundNormTo1MinMax(pixs: ?*PIX, contrast: l_int32, scalefactor: l_int32) ?*PIX;
pub extern fn pixConvertTo8MinMax(pixs: ?*PIX) ?*PIX;
pub extern fn pixAffineSampledPta(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, incolor: l_int32) ?*PIX;
pub extern fn pixAffineSampled(pixs: ?*PIX, vc: [*c]l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixAffinePta(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, incolor: l_int32) ?*PIX;
pub extern fn pixAffine(pixs: ?*PIX, vc: [*c]l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixAffinePtaColor(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, colorval: l_uint32) ?*PIX;
pub extern fn pixAffineColor(pixs: ?*PIX, vc: [*c]l_float32, colorval: l_uint32) ?*PIX;
pub extern fn pixAffinePtaGray(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, grayval: l_uint8) ?*PIX;
pub extern fn pixAffineGray(pixs: ?*PIX, vc: [*c]l_float32, grayval: l_uint8) ?*PIX;
pub extern fn pixAffinePtaWithAlpha(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, pixg: ?*PIX, fract: l_float32, border: l_int32) ?*PIX;
pub extern fn getAffineXformCoeffs(ptas: ?*PTA, ptad: ?*PTA, pvc: [*c][*c]l_float32) l_ok;
pub extern fn affineInvertXform(vc: [*c]l_float32, pvci: [*c][*c]l_float32) l_ok;
pub extern fn affineXformSampledPt(vc: [*c]l_float32, x: l_int32, y: l_int32, pxp: [*c]l_int32, pyp: [*c]l_int32) l_ok;
pub extern fn affineXformPt(vc: [*c]l_float32, x: l_int32, y: l_int32, pxp: [*c]l_float32, pyp: [*c]l_float32) l_ok;
pub extern fn linearInterpolatePixelColor(datas: [*c]l_uint32, wpls: l_int32, w: l_int32, h: l_int32, x: l_float32, y: l_float32, colorval: l_uint32, pval: [*c]l_uint32) l_ok;
pub extern fn linearInterpolatePixelGray(datas: [*c]l_uint32, wpls: l_int32, w: l_int32, h: l_int32, x: l_float32, y: l_float32, grayval: l_int32, pval: [*c]l_int32) l_ok;
pub extern fn gaussjordan(a: [*c][*c]l_float32, b: [*c]l_float32, n: l_int32) l_int32;
pub extern fn pixAffineSequential(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, bw: l_int32, bh: l_int32) ?*PIX;
pub extern fn createMatrix2dTranslate(transx: l_float32, transy: l_float32) [*c]l_float32;
pub extern fn createMatrix2dScale(scalex: l_float32, scaley: l_float32) [*c]l_float32;
pub extern fn createMatrix2dRotate(xc: l_float32, yc: l_float32, angle: l_float32) [*c]l_float32;
pub extern fn ptaTranslate(ptas: ?*PTA, transx: l_float32, transy: l_float32) ?*PTA;
pub extern fn ptaScale(ptas: ?*PTA, scalex: l_float32, scaley: l_float32) ?*PTA;
pub extern fn ptaRotate(ptas: ?*PTA, xc: l_float32, yc: l_float32, angle: l_float32) ?*PTA;
pub extern fn boxaTranslate(boxas: ?*BOXA, transx: l_float32, transy: l_float32) ?*BOXA;
pub extern fn boxaScale(boxas: ?*BOXA, scalex: l_float32, scaley: l_float32) ?*BOXA;
pub extern fn boxaRotate(boxas: ?*BOXA, xc: l_float32, yc: l_float32, angle: l_float32) ?*BOXA;
pub extern fn ptaAffineTransform(ptas: ?*PTA, mat: [*c]l_float32) ?*PTA;
pub extern fn boxaAffineTransform(boxas: ?*BOXA, mat: [*c]l_float32) ?*BOXA;
pub extern fn l_productMatVec(mat: [*c]l_float32, vecs: [*c]l_float32, vecd: [*c]l_float32, size: l_int32) l_ok;
pub extern fn l_productMat2(mat1: [*c]l_float32, mat2: [*c]l_float32, matd: [*c]l_float32, size: l_int32) l_ok;
pub extern fn l_productMat3(mat1: [*c]l_float32, mat2: [*c]l_float32, mat3: [*c]l_float32, matd: [*c]l_float32, size: l_int32) l_ok;
pub extern fn l_productMat4(mat1: [*c]l_float32, mat2: [*c]l_float32, mat3: [*c]l_float32, mat4: [*c]l_float32, matd: [*c]l_float32, size: l_int32) l_ok;
pub extern fn l_getDataBit(line: ?*const anyopaque, n: l_int32) l_int32;
pub extern fn l_setDataBit(line: ?*anyopaque, n: l_int32) void;
pub extern fn l_clearDataBit(line: ?*anyopaque, n: l_int32) void;
pub extern fn l_setDataBitVal(line: ?*anyopaque, n: l_int32, val: l_int32) void;
pub extern fn l_getDataDibit(line: ?*const anyopaque, n: l_int32) l_int32;
pub extern fn l_setDataDibit(line: ?*anyopaque, n: l_int32, val: l_int32) void;
pub extern fn l_clearDataDibit(line: ?*anyopaque, n: l_int32) void;
pub extern fn l_getDataQbit(line: ?*const anyopaque, n: l_int32) l_int32;
pub extern fn l_setDataQbit(line: ?*anyopaque, n: l_int32, val: l_int32) void;
pub extern fn l_clearDataQbit(line: ?*anyopaque, n: l_int32) void;
pub extern fn l_getDataByte(line: ?*const anyopaque, n: l_int32) l_int32;
pub extern fn l_setDataByte(line: ?*anyopaque, n: l_int32, val: l_int32) void;
pub extern fn l_getDataTwoBytes(line: ?*const anyopaque, n: l_int32) l_int32;
pub extern fn l_setDataTwoBytes(line: ?*anyopaque, n: l_int32, val: l_int32) void;
pub extern fn l_getDataFourBytes(line: ?*const anyopaque, n: l_int32) l_int32;
pub extern fn l_setDataFourBytes(line: ?*anyopaque, n: l_int32, val: l_int32) void;
pub extern fn barcodeDispatchDecoder(barstr: [*c]u8, format: l_int32, debugflag: l_int32) [*c]u8;
pub extern fn barcodeFormatIsSupported(format: l_int32) l_int32;
pub extern fn pixFindBaselines(pixs: ?*PIX, ppta: [*c]?*PTA, pixadb: ?*PIXA) ?*NUMA;
pub extern fn pixFindBaselinesGen(pixs: ?*PIX, minw: l_int32, ppta: [*c]?*PTA, pixadb: ?*PIXA) ?*NUMA;
pub extern fn pixDeskewLocal(pixs: ?*PIX, nslices: l_int32, redsweep: l_int32, redsearch: l_int32, sweeprange: l_float32, sweepdelta: l_float32, minbsdelta: l_float32) ?*PIX;
pub extern fn pixGetLocalSkewTransform(pixs: ?*PIX, nslices: l_int32, redsweep: l_int32, redsearch: l_int32, sweeprange: l_float32, sweepdelta: l_float32, minbsdelta: l_float32, pptas: [*c]?*PTA, pptad: [*c]?*PTA) l_ok;
pub extern fn pixGetLocalSkewAngles(pixs: ?*PIX, nslices: l_int32, redsweep: l_int32, redsearch: l_int32, sweeprange: l_float32, sweepdelta: l_float32, minbsdelta: l_float32, pa: [*c]l_float32, pb: [*c]l_float32, debug: l_int32) ?*NUMA;
pub extern fn bbufferCreate(indata: [*c]const l_uint8, nalloc: l_int32) [*c]L_BBUFFER;
pub extern fn bbufferDestroy(pbb: [*c][*c]L_BBUFFER) void;
pub extern fn bbufferDestroyAndSaveData(pbb: [*c][*c]L_BBUFFER, pnbytes: [*c]usize) [*c]l_uint8;
pub extern fn bbufferRead(bb: [*c]L_BBUFFER, src: [*c]l_uint8, nbytes: l_int32) l_ok;
pub extern fn bbufferReadStream(bb: [*c]L_BBUFFER, fp: ?*FILE, nbytes: l_int32) l_ok;
pub extern fn bbufferExtendArray(bb: [*c]L_BBUFFER, nbytes: l_int32) l_ok;
pub extern fn bbufferWrite(bb: [*c]L_BBUFFER, dest: [*c]l_uint8, nbytes: usize, pnout: [*c]usize) l_ok;
pub extern fn bbufferWriteStream(bb: [*c]L_BBUFFER, fp: ?*FILE, nbytes: usize, pnout: [*c]usize) l_ok;
pub extern fn pixBilateral(pixs: ?*PIX, spatial_stdev: l_float32, range_stdev: l_float32, ncomps: l_int32, reduction: l_int32) ?*PIX;
pub extern fn pixBilateralGray(pixs: ?*PIX, spatial_stdev: l_float32, range_stdev: l_float32, ncomps: l_int32, reduction: l_int32) ?*PIX;
pub extern fn pixBilateralExact(pixs: ?*PIX, spatial_kel: [*c]L_KERNEL, range_kel: [*c]L_KERNEL) ?*PIX;
pub extern fn pixBilateralGrayExact(pixs: ?*PIX, spatial_kel: [*c]L_KERNEL, range_kel: [*c]L_KERNEL) ?*PIX;
pub extern fn pixBlockBilateralExact(pixs: ?*PIX, spatial_stdev: l_float32, range_stdev: l_float32) ?*PIX;
pub extern fn makeRangeKernel(range_stdev: l_float32) [*c]L_KERNEL;
pub extern fn pixBilinearSampledPta(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, incolor: l_int32) ?*PIX;
pub extern fn pixBilinearSampled(pixs: ?*PIX, vc: [*c]l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixBilinearPta(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, incolor: l_int32) ?*PIX;
pub extern fn pixBilinear(pixs: ?*PIX, vc: [*c]l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixBilinearPtaColor(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, colorval: l_uint32) ?*PIX;
pub extern fn pixBilinearColor(pixs: ?*PIX, vc: [*c]l_float32, colorval: l_uint32) ?*PIX;
pub extern fn pixBilinearPtaGray(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, grayval: l_uint8) ?*PIX;
pub extern fn pixBilinearGray(pixs: ?*PIX, vc: [*c]l_float32, grayval: l_uint8) ?*PIX;
pub extern fn pixBilinearPtaWithAlpha(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, pixg: ?*PIX, fract: l_float32, border: l_int32) ?*PIX;
pub extern fn getBilinearXformCoeffs(ptas: ?*PTA, ptad: ?*PTA, pvc: [*c][*c]l_float32) l_ok;
pub extern fn bilinearXformSampledPt(vc: [*c]l_float32, x: l_int32, y: l_int32, pxp: [*c]l_int32, pyp: [*c]l_int32) l_ok;
pub extern fn bilinearXformPt(vc: [*c]l_float32, x: l_int32, y: l_int32, pxp: [*c]l_float32, pyp: [*c]l_float32) l_ok;
pub extern fn pixOtsuAdaptiveThreshold(pixs: ?*PIX, sx: l_int32, sy: l_int32, smoothx: l_int32, smoothy: l_int32, scorefract: l_float32, ppixth: [*c]?*PIX, ppixd: [*c]?*PIX) l_ok;
pub extern fn pixOtsuThreshOnBackgroundNorm(pixs: ?*PIX, pixim: ?*PIX, sx: l_int32, sy: l_int32, thresh: l_int32, mincount: l_int32, bgval: l_int32, smoothx: l_int32, smoothy: l_int32, scorefract: l_float32, pthresh: [*c]l_int32) ?*PIX;
pub extern fn pixMaskedThreshOnBackgroundNorm(pixs: ?*PIX, pixim: ?*PIX, sx: l_int32, sy: l_int32, thresh: l_int32, mincount: l_int32, smoothx: l_int32, smoothy: l_int32, scorefract: l_float32, pthresh: [*c]l_int32) ?*PIX;
pub extern fn pixSauvolaBinarizeTiled(pixs: ?*PIX, whsize: l_int32, factor: l_float32, nx: l_int32, ny: l_int32, ppixth: [*c]?*PIX, ppixd: [*c]?*PIX) l_ok;
pub extern fn pixSauvolaBinarize(pixs: ?*PIX, whsize: l_int32, factor: l_float32, addborder: l_int32, ppixm: [*c]?*PIX, ppixsd: [*c]?*PIX, ppixth: [*c]?*PIX, ppixd: [*c]?*PIX) l_ok;
pub extern fn pixSauvolaOnContrastNorm(pixs: ?*PIX, mindiff: l_int32, ppixn: [*c]?*PIX, ppixth: [*c]?*PIX) ?*PIX;
pub extern fn pixThreshOnDoubleNorm(pixs: ?*PIX, mindiff: l_int32) ?*PIX;
pub extern fn pixThresholdByConnComp(pixs: ?*PIX, pixm: ?*PIX, start: l_int32, end: l_int32, incr: l_int32, thresh48: l_float32, threshdiff: l_float32, pglobthresh: [*c]l_int32, ppixd: [*c]?*PIX, debugflag: l_int32) l_ok;
pub extern fn pixThresholdByHisto(pixs: ?*PIX, factor: l_int32, halfw: l_int32, skip: l_int32, pthresh: [*c]l_int32, ppixd: [*c]?*PIX, pnahisto: [*c]?*NUMA, ppixhisto: [*c]?*PIX) l_ok;
pub extern fn pixExpandBinaryReplicate(pixs: ?*PIX, xfact: l_int32, yfact: l_int32) ?*PIX;
pub extern fn pixExpandBinaryPower2(pixs: ?*PIX, factor: l_int32) ?*PIX;
pub extern fn pixReduceBinary2(pixs: ?*PIX, intab: [*c]l_uint8) ?*PIX;
pub extern fn pixReduceRankBinaryCascade(pixs: ?*PIX, level1: l_int32, level2: l_int32, level3: l_int32, level4: l_int32) ?*PIX;
pub extern fn pixReduceRankBinary2(pixs: ?*PIX, level: l_int32, intab: [*c]l_uint8) ?*PIX;
pub extern fn makeSubsampleTab2x() [*c]l_uint8;
pub extern fn pixBlend(pixs1: ?*PIX, pixs2: ?*PIX, x: l_int32, y: l_int32, fract: l_float32) ?*PIX;
pub extern fn pixBlendMask(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX, x: l_int32, y: l_int32, fract: l_float32, @"type": l_int32) ?*PIX;
pub extern fn pixBlendGray(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX, x: l_int32, y: l_int32, fract: l_float32, @"type": l_int32, transparent: l_int32, transpix: l_uint32) ?*PIX;
pub extern fn pixBlendGrayInverse(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX, x: l_int32, y: l_int32, fract: l_float32) ?*PIX;
pub extern fn pixBlendColor(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX, x: l_int32, y: l_int32, fract: l_float32, transparent: l_int32, transpix: l_uint32) ?*PIX;
pub extern fn pixBlendColorByChannel(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX, x: l_int32, y: l_int32, rfract: l_float32, gfract: l_float32, bfract: l_float32, transparent: l_int32, transpix: l_uint32) ?*PIX;
pub extern fn pixBlendGrayAdapt(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX, x: l_int32, y: l_int32, fract: l_float32, shift: l_int32) ?*PIX;
pub extern fn pixFadeWithGray(pixs: ?*PIX, pixb: ?*PIX, factor: l_float32, @"type": l_int32) ?*PIX;
pub extern fn pixBlendHardLight(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX, x: l_int32, y: l_int32, fract: l_float32) ?*PIX;
pub extern fn pixBlendCmap(pixs: ?*PIX, pixb: ?*PIX, x: l_int32, y: l_int32, sindex: l_int32) l_ok;
pub extern fn pixBlendWithGrayMask(pixs1: ?*PIX, pixs2: ?*PIX, pixg: ?*PIX, x: l_int32, y: l_int32) ?*PIX;
pub extern fn pixBlendBackgroundToColor(pixd: ?*PIX, pixs: ?*PIX, box: ?*BOX, color: l_uint32, gamma: l_float32, minval: l_int32, maxval: l_int32) ?*PIX;
pub extern fn pixMultiplyByColor(pixd: ?*PIX, pixs: ?*PIX, box: ?*BOX, color: l_uint32) ?*PIX;
pub extern fn pixAlphaBlendUniform(pixs: ?*PIX, color: l_uint32) ?*PIX;
pub extern fn pixAddAlphaToBlend(pixs: ?*PIX, fract: l_float32, invert: l_int32) ?*PIX;
pub extern fn pixSetAlphaOverWhite(pixs: ?*PIX) ?*PIX;
pub extern fn pixLinearEdgeFade(pixs: ?*PIX, dir: l_int32, fadeto: l_int32, distfract: l_float32, maxfade: l_float32) l_ok;
pub extern fn bmfCreate(dir: [*c]const u8, fontsize: l_int32) [*c]L_BMF;
pub extern fn bmfDestroy(pbmf: [*c][*c]L_BMF) void;
pub extern fn bmfGetPix(bmf: [*c]L_BMF, chr: u8) ?*PIX;
pub extern fn bmfGetWidth(bmf: [*c]L_BMF, chr: u8, pw: [*c]l_int32) l_ok;
pub extern fn bmfGetBaseline(bmf: [*c]L_BMF, chr: u8, pbaseline: [*c]l_int32) l_ok;
pub extern fn pixaGetFont(dir: [*c]const u8, fontsize: l_int32, pbl0: [*c]l_int32, pbl1: [*c]l_int32, pbl2: [*c]l_int32) ?*PIXA;
pub extern fn pixaSaveFont(indir: [*c]const u8, outdir: [*c]const u8, fontsize: l_int32) l_ok;
pub extern fn pixReadStreamBmp(fp: ?*FILE) ?*PIX;
pub extern fn pixReadMemBmp(cdata: [*c]const l_uint8, size: usize) ?*PIX;
pub extern fn pixWriteStreamBmp(fp: ?*FILE, pix: ?*PIX) l_ok;
pub extern fn pixWriteMemBmp(pfdata: [*c][*c]l_uint8, pfsize: [*c]usize, pixs: ?*PIX) l_ok;
pub extern fn l_bootnum_gen1() ?*PIXA;
pub extern fn l_bootnum_gen2() ?*PIXA;
pub extern fn l_bootnum_gen3() ?*PIXA;
pub extern fn l_bootnum_gen4(nsamp: l_int32) ?*PIXA;
pub extern fn boxCreate(x: l_int32, y: l_int32, w: l_int32, h: l_int32) ?*BOX;
pub extern fn boxCreateValid(x: l_int32, y: l_int32, w: l_int32, h: l_int32) ?*BOX;
pub extern fn boxCopy(box: ?*BOX) ?*BOX;
pub extern fn boxClone(box: ?*BOX) ?*BOX;
pub extern fn boxDestroy(pbox: [*c]?*BOX) void;
pub extern fn boxGetGeometry(box: ?*const BOX, px: [*c]l_int32, py: [*c]l_int32, pw: [*c]l_int32, ph: [*c]l_int32) l_ok;
pub extern fn boxSetGeometry(box: ?*BOX, x: l_int32, y: l_int32, w: l_int32, h: l_int32) l_ok;
pub extern fn boxGetSideLocations(box: ?*const BOX, pl: [*c]l_int32, pr: [*c]l_int32, pt: [*c]l_int32, pb: [*c]l_int32) l_ok;
pub extern fn boxSetSideLocations(box: ?*BOX, l: l_int32, r: l_int32, t: l_int32, b: l_int32) l_ok;
pub extern fn boxIsValid(box: ?*BOX, pvalid: [*c]l_int32) l_ok;
pub extern fn boxaCreate(n: l_int32) ?*BOXA;
pub extern fn boxaCopy(boxa: ?*BOXA, copyflag: l_int32) ?*BOXA;
pub extern fn boxaDestroy(pboxa: [*c]?*BOXA) void;
pub extern fn boxaAddBox(boxa: ?*BOXA, box: ?*BOX, copyflag: l_int32) l_ok;
pub extern fn boxaExtendArray(boxa: ?*BOXA) l_ok;
pub extern fn boxaExtendArrayToSize(boxa: ?*BOXA, size: usize) l_ok;
pub extern fn boxaGetCount(boxa: ?*const BOXA) l_int32;
pub extern fn boxaGetValidCount(boxa: ?*BOXA) l_int32;
pub extern fn boxaGetBox(boxa: ?*BOXA, index: l_int32, accessflag: l_int32) ?*BOX;
pub extern fn boxaGetValidBox(boxa: ?*BOXA, index: l_int32, accessflag: l_int32) ?*BOX;
pub extern fn boxaFindInvalidBoxes(boxa: ?*BOXA) ?*NUMA;
pub extern fn boxaGetBoxGeometry(boxa: ?*BOXA, index: l_int32, px: [*c]l_int32, py: [*c]l_int32, pw: [*c]l_int32, ph: [*c]l_int32) l_ok;
pub extern fn boxaIsFull(boxa: ?*BOXA, pfull: [*c]l_int32) l_ok;
pub extern fn boxaReplaceBox(boxa: ?*BOXA, index: l_int32, box: ?*BOX) l_ok;
pub extern fn boxaInsertBox(boxa: ?*BOXA, index: l_int32, box: ?*BOX) l_ok;
pub extern fn boxaRemoveBox(boxa: ?*BOXA, index: l_int32) l_ok;
pub extern fn boxaRemoveBoxAndSave(boxa: ?*BOXA, index: l_int32, pbox: [*c]?*BOX) l_ok;
pub extern fn boxaSaveValid(boxas: ?*BOXA, copyflag: l_int32) ?*BOXA;
pub extern fn boxaInitFull(boxa: ?*BOXA, box: ?*BOX) l_ok;
pub extern fn boxaClear(boxa: ?*BOXA) l_ok;
pub extern fn boxaaCreate(n: l_int32) ?*BOXAA;
pub extern fn boxaaCopy(baas: ?*BOXAA, copyflag: l_int32) ?*BOXAA;
pub extern fn boxaaDestroy(pbaa: [*c]?*BOXAA) void;
pub extern fn boxaaAddBoxa(baa: ?*BOXAA, ba: ?*BOXA, copyflag: l_int32) l_ok;
pub extern fn boxaaExtendArray(baa: ?*BOXAA) l_ok;
pub extern fn boxaaExtendArrayToSize(baa: ?*BOXAA, size: l_int32) l_ok;
pub extern fn boxaaGetCount(baa: ?*BOXAA) l_int32;
pub extern fn boxaaGetBoxCount(baa: ?*BOXAA) l_int32;
pub extern fn boxaaGetBoxa(baa: ?*BOXAA, index: l_int32, accessflag: l_int32) ?*BOXA;
pub extern fn boxaaGetBox(baa: ?*BOXAA, iboxa: l_int32, ibox: l_int32, accessflag: l_int32) ?*BOX;
pub extern fn boxaaInitFull(baa: ?*BOXAA, boxa: ?*BOXA) l_ok;
pub extern fn boxaaExtendWithInit(baa: ?*BOXAA, maxindex: l_int32, boxa: ?*BOXA) l_ok;
pub extern fn boxaaReplaceBoxa(baa: ?*BOXAA, index: l_int32, boxa: ?*BOXA) l_ok;
pub extern fn boxaaInsertBoxa(baa: ?*BOXAA, index: l_int32, boxa: ?*BOXA) l_ok;
pub extern fn boxaaRemoveBoxa(baa: ?*BOXAA, index: l_int32) l_ok;
pub extern fn boxaaAddBox(baa: ?*BOXAA, index: l_int32, box: ?*BOX, accessflag: l_int32) l_ok;
pub extern fn boxaaReadFromFiles(dirname: [*c]const u8, substr: [*c]const u8, first: l_int32, nfiles: l_int32) ?*BOXAA;
pub extern fn boxaaRead(filename: [*c]const u8) ?*BOXAA;
pub extern fn boxaaReadStream(fp: ?*FILE) ?*BOXAA;
pub extern fn boxaaReadMem(data: [*c]const l_uint8, size: usize) ?*BOXAA;
pub extern fn boxaaWrite(filename: [*c]const u8, baa: ?*BOXAA) l_ok;
pub extern fn boxaaWriteStream(fp: ?*FILE, baa: ?*BOXAA) l_ok;
pub extern fn boxaaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, baa: ?*BOXAA) l_ok;
pub extern fn boxaRead(filename: [*c]const u8) ?*BOXA;
pub extern fn boxaReadStream(fp: ?*FILE) ?*BOXA;
pub extern fn boxaReadMem(data: [*c]const l_uint8, size: usize) ?*BOXA;
pub extern fn boxaWriteDebug(filename: [*c]const u8, boxa: ?*BOXA) l_ok;
pub extern fn boxaWrite(filename: [*c]const u8, boxa: ?*BOXA) l_ok;
pub extern fn boxaWriteStream(fp: ?*FILE, boxa: ?*BOXA) l_ok;
pub extern fn boxaWriteStderr(boxa: ?*BOXA) l_ok;
pub extern fn boxaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, boxa: ?*BOXA) l_ok;
pub extern fn boxPrintStreamInfo(fp: ?*FILE, box: ?*BOX) l_ok;
pub extern fn boxContains(box1: ?*BOX, box2: ?*BOX, presult: [*c]l_int32) l_ok;
pub extern fn boxIntersects(box1: ?*BOX, box2: ?*BOX, presult: [*c]l_int32) l_ok;
pub extern fn boxaContainedInBox(boxas: ?*BOXA, box: ?*BOX) ?*BOXA;
pub extern fn boxaContainedInBoxCount(boxa: ?*BOXA, box: ?*BOX, pcount: [*c]l_int32) l_ok;
pub extern fn boxaContainedInBoxa(boxa1: ?*BOXA, boxa2: ?*BOXA, pcontained: [*c]l_int32) l_ok;
pub extern fn boxaIntersectsBox(boxas: ?*BOXA, box: ?*BOX) ?*BOXA;
pub extern fn boxaIntersectsBoxCount(boxa: ?*BOXA, box: ?*BOX, pcount: [*c]l_int32) l_ok;
pub extern fn boxaClipToBox(boxas: ?*BOXA, box: ?*BOX) ?*BOXA;
pub extern fn boxaCombineOverlaps(boxas: ?*BOXA, pixadb: ?*PIXA) ?*BOXA;
pub extern fn boxaCombineOverlapsInPair(boxas1: ?*BOXA, boxas2: ?*BOXA, pboxad1: [*c]?*BOXA, pboxad2: [*c]?*BOXA, pixadb: ?*PIXA) l_ok;
pub extern fn boxOverlapRegion(box1: ?*BOX, box2: ?*BOX) ?*BOX;
pub extern fn boxBoundingRegion(box1: ?*BOX, box2: ?*BOX) ?*BOX;
pub extern fn boxOverlapFraction(box1: ?*BOX, box2: ?*BOX, pfract: [*c]l_float32) l_ok;
pub extern fn boxOverlapArea(box1: ?*BOX, box2: ?*BOX, parea: [*c]l_int32) l_ok;
pub extern fn boxaHandleOverlaps(boxas: ?*BOXA, op: l_int32, range: l_int32, min_overlap: l_float32, max_ratio: l_float32, pnamap: [*c]?*NUMA) ?*BOXA;
pub extern fn boxOverlapDistance(box1: ?*BOX, box2: ?*BOX, ph_ovl: [*c]l_int32, pv_ovl: [*c]l_int32) l_ok;
pub extern fn boxSeparationDistance(box1: ?*BOX, box2: ?*BOX, ph_sep: [*c]l_int32, pv_sep: [*c]l_int32) l_ok;
pub extern fn boxCompareSize(box1: ?*BOX, box2: ?*BOX, @"type": l_int32, prel: [*c]l_int32) l_ok;
pub extern fn boxContainsPt(box: ?*BOX, x: l_float32, y: l_float32, pcontains: [*c]l_int32) l_ok;
pub extern fn boxaGetNearestToPt(boxa: ?*BOXA, x: l_int32, y: l_int32) ?*BOX;
pub extern fn boxaGetNearestToLine(boxa: ?*BOXA, x: l_int32, y: l_int32) ?*BOX;
pub extern fn boxaFindNearestBoxes(boxa: ?*BOXA, dist_select: l_int32, range: l_int32, pnaaindex: [*c]?*NUMAA, pnaadist: [*c]?*NUMAA) l_ok;
pub extern fn boxaGetNearestByDirection(boxa: ?*BOXA, i: l_int32, dir: l_int32, dist_select: l_int32, range: l_int32, pindex: [*c]l_int32, pdist: [*c]l_int32) l_ok;
pub extern fn boxGetCenter(box: ?*const BOX, pcx: [*c]l_float32, pcy: [*c]l_float32) l_ok;
pub extern fn boxIntersectByLine(box: ?*const BOX, x: l_int32, y: l_int32, slope: l_float32, px1: [*c]l_int32, py1: [*c]l_int32, px2: [*c]l_int32, py2: [*c]l_int32, pn: [*c]l_int32) l_ok;
pub extern fn boxClipToRectangle(box: ?*BOX, wi: l_int32, hi: l_int32) ?*BOX;
pub extern fn boxClipToRectangleParams(box: ?*BOX, w: l_int32, h: l_int32, pxstart: [*c]l_int32, pystart: [*c]l_int32, pxend: [*c]l_int32, pyend: [*c]l_int32, pbw: [*c]l_int32, pbh: [*c]l_int32) l_ok;
pub extern fn boxRelocateOneSide(boxd: ?*BOX, boxs: ?*BOX, loc: l_int32, sideflag: l_int32) ?*BOX;
pub extern fn boxaAdjustSides(boxas: ?*BOXA, delleft: l_int32, delright: l_int32, deltop: l_int32, delbot: l_int32) ?*BOXA;
pub extern fn boxaAdjustBoxSides(boxa: ?*BOXA, index: l_int32, delleft: l_int32, delright: l_int32, deltop: l_int32, delbot: l_int32) l_ok;
pub extern fn boxAdjustSides(boxd: ?*BOX, boxs: ?*BOX, delleft: l_int32, delright: l_int32, deltop: l_int32, delbot: l_int32) ?*BOX;
pub extern fn boxaSetSide(boxad: ?*BOXA, boxas: ?*BOXA, side: l_int32, val: l_int32, thresh: l_int32) ?*BOXA;
pub extern fn boxSetSide(boxs: ?*BOX, side: l_int32, val: l_int32, thresh: l_int32) l_ok;
pub extern fn boxaAdjustWidthToTarget(boxad: ?*BOXA, boxas: ?*BOXA, sides: l_int32, target: l_int32, thresh: l_int32) ?*BOXA;
pub extern fn boxaAdjustHeightToTarget(boxad: ?*BOXA, boxas: ?*BOXA, sides: l_int32, target: l_int32, thresh: l_int32) ?*BOXA;
pub extern fn boxEqual(box1: ?*BOX, box2: ?*BOX, psame: [*c]l_int32) l_ok;
pub extern fn boxaEqual(boxa1: ?*BOXA, boxa2: ?*BOXA, maxdist: l_int32, pnaindex: [*c]?*NUMA, psame: [*c]l_int32) l_ok;
pub extern fn boxSimilar(box1: ?*BOX, box2: ?*BOX, leftdiff: l_int32, rightdiff: l_int32, topdiff: l_int32, botdiff: l_int32, psimilar: [*c]l_int32) l_ok;
pub extern fn boxaSimilar(boxa1: ?*BOXA, boxa2: ?*BOXA, leftdiff: l_int32, rightdiff: l_int32, topdiff: l_int32, botdiff: l_int32, debug: l_int32, psimilar: [*c]l_int32, pnasim: [*c]?*NUMA) l_ok;
pub extern fn boxaJoin(boxad: ?*BOXA, boxas: ?*BOXA, istart: l_int32, iend: l_int32) l_ok;
pub extern fn boxaaJoin(baad: ?*BOXAA, baas: ?*BOXAA, istart: l_int32, iend: l_int32) l_ok;
pub extern fn boxaSplitEvenOdd(boxa: ?*BOXA, fillflag: l_int32, pboxae: [*c]?*BOXA, pboxao: [*c]?*BOXA) l_ok;
pub extern fn boxaMergeEvenOdd(boxae: ?*BOXA, boxao: ?*BOXA, fillflag: l_int32) ?*BOXA;
pub extern fn boxaTransform(boxas: ?*BOXA, shiftx: l_int32, shifty: l_int32, scalex: l_float32, scaley: l_float32) ?*BOXA;
pub extern fn boxTransform(box: ?*BOX, shiftx: l_int32, shifty: l_int32, scalex: l_float32, scaley: l_float32) ?*BOX;
pub extern fn boxaTransformOrdered(boxas: ?*BOXA, shiftx: l_int32, shifty: l_int32, scalex: l_float32, scaley: l_float32, xcen: l_int32, ycen: l_int32, angle: l_float32, order: l_int32) ?*BOXA;
pub extern fn boxTransformOrdered(boxs: ?*BOX, shiftx: l_int32, shifty: l_int32, scalex: l_float32, scaley: l_float32, xcen: l_int32, ycen: l_int32, angle: l_float32, order: l_int32) ?*BOX;
pub extern fn boxaRotateOrth(boxas: ?*BOXA, w: l_int32, h: l_int32, rotation: l_int32) ?*BOXA;
pub extern fn boxRotateOrth(box: ?*BOX, w: l_int32, h: l_int32, rotation: l_int32) ?*BOX;
pub extern fn boxaShiftWithPta(boxas: ?*BOXA, pta: ?*PTA, dir: l_int32) ?*BOXA;
pub extern fn boxaSort(boxas: ?*BOXA, sorttype: l_int32, sortorder: l_int32, pnaindex: [*c]?*NUMA) ?*BOXA;
pub extern fn boxaBinSort(boxas: ?*BOXA, sorttype: l_int32, sortorder: l_int32, pnaindex: [*c]?*NUMA) ?*BOXA;
pub extern fn boxaSortByIndex(boxas: ?*BOXA, naindex: ?*NUMA) ?*BOXA;
pub extern fn boxaSort2d(boxas: ?*BOXA, pnaad: [*c]?*NUMAA, delta1: l_int32, delta2: l_int32, minh1: l_int32) ?*BOXAA;
pub extern fn boxaSort2dByIndex(boxas: ?*BOXA, naa: ?*NUMAA) ?*BOXAA;
pub extern fn boxaExtractAsNuma(boxa: ?*BOXA, pnal: [*c]?*NUMA, pnat: [*c]?*NUMA, pnar: [*c]?*NUMA, pnab: [*c]?*NUMA, pnaw: [*c]?*NUMA, pnah: [*c]?*NUMA, keepinvalid: l_int32) l_ok;
pub extern fn boxaExtractAsPta(boxa: ?*BOXA, pptal: [*c]?*PTA, pptat: [*c]?*PTA, pptar: [*c]?*PTA, pptab: [*c]?*PTA, pptaw: [*c]?*PTA, pptah: [*c]?*PTA, keepinvalid: l_int32) l_ok;
pub extern fn boxaExtractCorners(boxa: ?*BOXA, loc: l_int32) ?*PTA;
pub extern fn boxaGetRankVals(boxa: ?*BOXA, fract: l_float32, px: [*c]l_int32, py: [*c]l_int32, pr: [*c]l_int32, pb: [*c]l_int32, pw: [*c]l_int32, ph: [*c]l_int32) l_ok;
pub extern fn boxaGetMedianVals(boxa: ?*BOXA, px: [*c]l_int32, py: [*c]l_int32, pr: [*c]l_int32, pb: [*c]l_int32, pw: [*c]l_int32, ph: [*c]l_int32) l_ok;
pub extern fn boxaGetAverageSize(boxa: ?*BOXA, pw: [*c]l_float32, ph: [*c]l_float32) l_ok;
pub extern fn boxaaGetExtent(baa: ?*BOXAA, pw: [*c]l_int32, ph: [*c]l_int32, pbox: [*c]?*BOX, pboxa: [*c]?*BOXA) l_ok;
pub extern fn boxaaFlattenToBoxa(baa: ?*BOXAA, pnaindex: [*c]?*NUMA, copyflag: l_int32) ?*BOXA;
pub extern fn boxaaFlattenAligned(baa: ?*BOXAA, num: l_int32, fillerbox: ?*BOX, copyflag: l_int32) ?*BOXA;
pub extern fn boxaEncapsulateAligned(boxa: ?*BOXA, num: l_int32, copyflag: l_int32) ?*BOXAA;
pub extern fn boxaaTranspose(baas: ?*BOXAA) ?*BOXAA;
pub extern fn boxaaAlignBox(baa: ?*BOXAA, box: ?*BOX, delta: l_int32, pindex: [*c]l_int32) l_ok;
pub extern fn pixMaskConnComp(pixs: ?*PIX, connectivity: l_int32, pboxa: [*c]?*BOXA) ?*PIX;
pub extern fn pixMaskBoxa(pixd: ?*PIX, pixs: ?*PIX, boxa: ?*BOXA, op: l_int32) ?*PIX;
pub extern fn pixPaintBoxa(pixs: ?*PIX, boxa: ?*BOXA, val: l_uint32) ?*PIX;
pub extern fn pixSetBlackOrWhiteBoxa(pixs: ?*PIX, boxa: ?*BOXA, op: l_int32) ?*PIX;
pub extern fn pixPaintBoxaRandom(pixs: ?*PIX, boxa: ?*BOXA) ?*PIX;
pub extern fn pixBlendBoxaRandom(pixs: ?*PIX, boxa: ?*BOXA, fract: l_float32) ?*PIX;
pub extern fn pixDrawBoxa(pixs: ?*PIX, boxa: ?*BOXA, width: l_int32, val: l_uint32) ?*PIX;
pub extern fn pixDrawBoxaRandom(pixs: ?*PIX, boxa: ?*BOXA, width: l_int32) ?*PIX;
pub extern fn boxaaDisplay(pixs: ?*PIX, baa: ?*BOXAA, linewba: l_int32, linewb: l_int32, colorba: l_uint32, colorb: l_uint32, w: l_int32, h: l_int32) ?*PIX;
pub extern fn pixaDisplayBoxaa(pixas: ?*PIXA, baa: ?*BOXAA, colorflag: l_int32, width: l_int32) ?*PIXA;
pub extern fn pixSplitIntoBoxa(pixs: ?*PIX, minsum: l_int32, skipdist: l_int32, delta: l_int32, maxbg: l_int32, maxcomps: l_int32, remainder: l_int32) ?*BOXA;
pub extern fn pixSplitComponentIntoBoxa(pix: ?*PIX, box: ?*BOX, minsum: l_int32, skipdist: l_int32, delta: l_int32, maxbg: l_int32, maxcomps: l_int32, remainder: l_int32) ?*BOXA;
pub extern fn makeMosaicStrips(w: l_int32, h: l_int32, direction: l_int32, size: l_int32) ?*BOXA;
pub extern fn boxaCompareRegions(boxa1: ?*BOXA, boxa2: ?*BOXA, areathresh: l_int32, pnsame: [*c]l_int32, pdiffarea: [*c]l_float32, pdiffxor: [*c]l_float32, ppixdb: [*c]?*PIX) l_ok;
pub extern fn pixSelectLargeULComp(pixs: ?*PIX, areaslop: l_float32, yslop: l_int32, connectivity: l_int32) ?*BOX;
pub extern fn boxaSelectLargeULBox(boxas: ?*BOXA, areaslop: l_float32, yslop: l_int32) ?*BOX;
pub extern fn boxaSelectRange(boxas: ?*BOXA, first: l_int32, last: l_int32, copyflag: l_int32) ?*BOXA;
pub extern fn boxaaSelectRange(baas: ?*BOXAA, first: l_int32, last: l_int32, copyflag: l_int32) ?*BOXAA;
pub extern fn boxaSelectBySize(boxas: ?*BOXA, width: l_int32, height: l_int32, @"type": l_int32, relation: l_int32, pchanged: [*c]l_int32) ?*BOXA;
pub extern fn boxaMakeSizeIndicator(boxa: ?*BOXA, width: l_int32, height: l_int32, @"type": l_int32, relation: l_int32) ?*NUMA;
pub extern fn boxaSelectByArea(boxas: ?*BOXA, area: l_int32, relation: l_int32, pchanged: [*c]l_int32) ?*BOXA;
pub extern fn boxaMakeAreaIndicator(boxa: ?*BOXA, area: l_int32, relation: l_int32) ?*NUMA;
pub extern fn boxaSelectByWHRatio(boxas: ?*BOXA, ratio: l_float32, relation: l_int32, pchanged: [*c]l_int32) ?*BOXA;
pub extern fn boxaMakeWHRatioIndicator(boxa: ?*BOXA, ratio: l_float32, relation: l_int32) ?*NUMA;
pub extern fn boxaSelectWithIndicator(boxas: ?*BOXA, na: ?*NUMA, pchanged: [*c]l_int32) ?*BOXA;
pub extern fn boxaPermutePseudorandom(boxas: ?*BOXA) ?*BOXA;
pub extern fn boxaPermuteRandom(boxad: ?*BOXA, boxas: ?*BOXA) ?*BOXA;
pub extern fn boxaSwapBoxes(boxa: ?*BOXA, i: l_int32, j: l_int32) l_ok;
pub extern fn boxaConvertToPta(boxa: ?*BOXA, ncorners: l_int32) ?*PTA;
pub extern fn ptaConvertToBoxa(pta: ?*PTA, ncorners: l_int32) ?*BOXA;
pub extern fn boxConvertToPta(box: ?*BOX, ncorners: l_int32) ?*PTA;
pub extern fn ptaConvertToBox(pta: ?*PTA) ?*BOX;
pub extern fn boxaGetExtent(boxa: ?*BOXA, pw: [*c]l_int32, ph: [*c]l_int32, pbox: [*c]?*BOX) l_ok;
pub extern fn boxaGetCoverage(boxa: ?*BOXA, wc: l_int32, hc: l_int32, exactflag: l_int32, pfract: [*c]l_float32) l_ok;
pub extern fn boxaaSizeRange(baa: ?*BOXAA, pminw: [*c]l_int32, pminh: [*c]l_int32, pmaxw: [*c]l_int32, pmaxh: [*c]l_int32) l_ok;
pub extern fn boxaSizeRange(boxa: ?*BOXA, pminw: [*c]l_int32, pminh: [*c]l_int32, pmaxw: [*c]l_int32, pmaxh: [*c]l_int32) l_ok;
pub extern fn boxaLocationRange(boxa: ?*BOXA, pminx: [*c]l_int32, pminy: [*c]l_int32, pmaxx: [*c]l_int32, pmaxy: [*c]l_int32) l_ok;
pub extern fn boxaGetSizes(boxa: ?*BOXA, pnaw: [*c]?*NUMA, pnah: [*c]?*NUMA) l_ok;
pub extern fn boxaGetArea(boxa: ?*BOXA, parea: [*c]l_int32) l_ok;
pub extern fn boxaDisplayTiled(boxas: ?*BOXA, pixa: ?*PIXA, first: l_int32, last: l_int32, maxwidth: l_int32, linewidth: l_int32, scalefactor: l_float32, background: l_int32, spacing: l_int32, border: l_int32) ?*PIX;
pub extern fn boxaSmoothSequenceMedian(boxas: ?*BOXA, halfwin: l_int32, subflag: l_int32, maxdiff: l_int32, extrapixels: l_int32, debug: l_int32) ?*BOXA;
pub extern fn boxaWindowedMedian(boxas: ?*BOXA, halfwin: l_int32, debug: l_int32) ?*BOXA;
pub extern fn boxaModifyWithBoxa(boxas: ?*BOXA, boxam: ?*BOXA, subflag: l_int32, maxdiff: l_int32, extrapixels: l_int32) ?*BOXA;
pub extern fn boxaReconcilePairWidth(boxas: ?*BOXA, delw: l_int32, op: l_int32, factor: l_float32, na: ?*NUMA) ?*BOXA;
pub extern fn boxaSizeConsistency(boxas: ?*BOXA, @"type": l_int32, threshp: l_float32, threshm: l_float32, pfvarp: [*c]l_float32, pfvarm: [*c]l_float32, psame: [*c]l_int32) l_ok;
pub extern fn boxaReconcileAllByMedian(boxas: ?*BOXA, select1: l_int32, select2: l_int32, thresh: l_int32, extra: l_int32, pixadb: ?*PIXA) ?*BOXA;
pub extern fn boxaReconcileSidesByMedian(boxas: ?*BOXA, select: l_int32, thresh: l_int32, extra: l_int32, pixadb: ?*PIXA) ?*BOXA;
pub extern fn boxaReconcileSizeByMedian(boxas: ?*BOXA, @"type": l_int32, dfract: l_float32, sfract: l_float32, factor: l_float32, pnadelw: [*c]?*NUMA, pnadelh: [*c]?*NUMA, pratiowh: [*c]l_float32) ?*BOXA;
pub extern fn boxaPlotSides(boxa: ?*BOXA, plotname: [*c]const u8, pnal: [*c]?*NUMA, pnat: [*c]?*NUMA, pnar: [*c]?*NUMA, pnab: [*c]?*NUMA, ppixd: [*c]?*PIX) l_ok;
pub extern fn boxaPlotSizes(boxa: ?*BOXA, plotname: [*c]const u8, pnaw: [*c]?*NUMA, pnah: [*c]?*NUMA, ppixd: [*c]?*PIX) l_ok;
pub extern fn boxaFillSequence(boxas: ?*BOXA, useflag: l_int32, debug: l_int32) ?*BOXA;
pub extern fn boxaSizeVariation(boxa: ?*BOXA, @"type": l_int32, pdel_evenodd: [*c]l_float32, prms_even: [*c]l_float32, prms_odd: [*c]l_float32, prms_all: [*c]l_float32) l_ok;
pub extern fn boxaMedianDimensions(boxas: ?*BOXA, pmedw: [*c]l_int32, pmedh: [*c]l_int32, pmedwe: [*c]l_int32, pmedwo: [*c]l_int32, pmedhe: [*c]l_int32, pmedho: [*c]l_int32, pnadelw: [*c]?*NUMA, pnadelh: [*c]?*NUMA) l_ok;
pub extern fn l_byteaCreate(nbytes: usize) ?*L_BYTEA;
pub extern fn l_byteaInitFromMem(data: [*c]const l_uint8, size: usize) ?*L_BYTEA;
pub extern fn l_byteaInitFromFile(fname: [*c]const u8) ?*L_BYTEA;
pub extern fn l_byteaInitFromStream(fp: ?*FILE) ?*L_BYTEA;
pub extern fn l_byteaCopy(bas: ?*L_BYTEA, copyflag: l_int32) ?*L_BYTEA;
pub extern fn l_byteaDestroy(pba: [*c]?*L_BYTEA) void;
pub extern fn l_byteaGetSize(ba: ?*L_BYTEA) usize;
pub extern fn l_byteaGetData(ba: ?*L_BYTEA, psize: [*c]usize) [*c]l_uint8;
pub extern fn l_byteaCopyData(ba: ?*L_BYTEA, psize: [*c]usize) [*c]l_uint8;
pub extern fn l_byteaAppendData(ba: ?*L_BYTEA, newdata: [*c]const l_uint8, newbytes: usize) l_ok;
pub extern fn l_byteaAppendString(ba: ?*L_BYTEA, str: [*c]const u8) l_ok;
pub extern fn l_byteaJoin(ba1: ?*L_BYTEA, pba2: [*c]?*L_BYTEA) l_ok;
pub extern fn l_byteaSplit(ba1: ?*L_BYTEA, splitloc: usize, pba2: [*c]?*L_BYTEA) l_ok;
pub extern fn l_byteaFindEachSequence(ba: ?*L_BYTEA, sequence: [*c]const l_uint8, seqlen: usize, pda: [*c]?*L_DNA) l_ok;
pub extern fn l_byteaWrite(fname: [*c]const u8, ba: ?*L_BYTEA, startloc: usize, nbytes: usize) l_ok;
pub extern fn l_byteaWriteStream(fp: ?*FILE, ba: ?*L_BYTEA, startloc: usize, nbytes: usize) l_ok;
pub extern fn ccbaDestroy(pccba: [*c]?*CCBORDA) void;
pub extern fn pixGetAllCCBorders(pixs: ?*PIX) ?*CCBORDA;
pub extern fn pixGetOuterBordersPtaa(pixs: ?*PIX) ?*PTAA;
pub extern fn pixGetOuterBorder(ccb: ?*CCBORD, pixs: ?*PIX, box: ?*BOX) l_ok;
pub extern fn ccbaGenerateGlobalLocs(ccba: ?*CCBORDA) l_ok;
pub extern fn ccbaGenerateStepChains(ccba: ?*CCBORDA) l_ok;
pub extern fn ccbaStepChainsToPixCoords(ccba: ?*CCBORDA, coordtype: l_int32) l_ok;
pub extern fn ccbaGenerateSPGlobalLocs(ccba: ?*CCBORDA, ptsflag: l_int32) l_ok;
pub extern fn ccbaGenerateSinglePath(ccba: ?*CCBORDA) l_ok;
pub extern fn ccbaDisplayBorder(ccba: ?*CCBORDA) ?*PIX;
pub extern fn ccbaDisplaySPBorder(ccba: ?*CCBORDA) ?*PIX;
pub extern fn ccbaDisplayImage1(ccba: ?*CCBORDA) ?*PIX;
pub extern fn ccbaDisplayImage2(ccba: ?*CCBORDA) ?*PIX;
pub extern fn ccbaWrite(filename: [*c]const u8, ccba: ?*CCBORDA) l_ok;
pub extern fn ccbaWriteStream(fp: ?*FILE, ccba: ?*CCBORDA) l_ok;
pub extern fn ccbaRead(filename: [*c]const u8) ?*CCBORDA;
pub extern fn ccbaReadStream(fp: ?*FILE) ?*CCBORDA;
pub extern fn ccbaWriteSVG(filename: [*c]const u8, ccba: ?*CCBORDA) l_ok;
pub extern fn ccbaWriteSVGString(ccba: ?*CCBORDA) [*c]u8;
pub extern fn pixaThinConnected(pixas: ?*PIXA, @"type": l_int32, connectivity: l_int32, maxiters: l_int32) ?*PIXA;
pub extern fn pixThinConnected(pixs: ?*PIX, @"type": l_int32, connectivity: l_int32, maxiters: l_int32) ?*PIX;
pub extern fn pixThinConnectedBySet(pixs: ?*PIX, @"type": l_int32, sela: [*c]SELA, maxiters: l_int32) ?*PIX;
pub extern fn selaMakeThinSets(index: l_int32, debug: l_int32) [*c]SELA;
pub extern fn pixFindCheckerboardCorners(pixs: ?*PIX, size: l_int32, dilation: l_int32, nsels: l_int32, ppix_corners: [*c]?*PIX, ppta_corners: [*c]?*PTA, pixadb: ?*PIXA) l_ok;
pub extern fn jbCorrelation(dirin: [*c]const u8, thresh: l_float32, weight: l_float32, components: l_int32, rootname: [*c]const u8, firstpage: l_int32, npages: l_int32, renderflag: l_int32) l_ok;
pub extern fn jbRankHaus(dirin: [*c]const u8, size: l_int32, rank: l_float32, components: l_int32, rootname: [*c]const u8, firstpage: l_int32, npages: l_int32, renderflag: l_int32) l_ok;
pub extern fn jbWordsInTextlines(dirin: [*c]const u8, reduction: l_int32, maxwidth: l_int32, maxheight: l_int32, thresh: l_float32, weight: l_float32, pnatl: [*c]?*NUMA, firstpage: l_int32, npages: l_int32) [*c]JBCLASSER;
pub extern fn pixGetWordsInTextlines(pixs: ?*PIX, minwidth: l_int32, minheight: l_int32, maxwidth: l_int32, maxheight: l_int32, pboxad: [*c]?*BOXA, ppixad: [*c]?*PIXA, pnai: [*c]?*NUMA) l_ok;
pub extern fn pixGetWordBoxesInTextlines(pixs: ?*PIX, minwidth: l_int32, minheight: l_int32, maxwidth: l_int32, maxheight: l_int32, pboxad: [*c]?*BOXA, pnai: [*c]?*NUMA) l_ok;
pub extern fn pixFindWordAndCharacterBoxes(pixs: ?*PIX, boxs: ?*BOX, thresh: l_int32, pboxaw: [*c]?*BOXA, pboxaac: [*c]?*BOXAA, debugdir: [*c]const u8) l_ok;
pub extern fn boxaExtractSortedPattern(boxa: ?*BOXA, na: ?*NUMA) ?*NUMAA;
pub extern fn numaaCompareImagesByBoxes(naa1: ?*NUMAA, naa2: ?*NUMAA, nperline: l_int32, nreq: l_int32, maxshiftx: l_int32, maxshifty: l_int32, delx: l_int32, dely: l_int32, psame: [*c]l_int32, debugflag: l_int32) l_ok;
pub extern fn pixColorContent(pixs: ?*PIX, rref: l_int32, gref: l_int32, bref: l_int32, mingray: l_int32, ppixr: [*c]?*PIX, ppixg: [*c]?*PIX, ppixb: [*c]?*PIX) l_ok;
pub extern fn pixColorMagnitude(pixs: ?*PIX, rref: l_int32, gref: l_int32, bref: l_int32, @"type": l_int32) ?*PIX;
pub extern fn pixColorFraction(pixs: ?*PIX, darkthresh: l_int32, lightthresh: l_int32, diffthresh: l_int32, factor: l_int32, ppixfract: [*c]l_float32, pcolorfract: [*c]l_float32) l_ok;
pub extern fn pixColorShiftWhitePoint(pixs: ?*PIX, rref: l_int32, gref: l_int32, bref: l_int32) ?*PIX;
pub extern fn pixMaskOverColorPixels(pixs: ?*PIX, threshdiff: l_int32, mindist: l_int32) ?*PIX;
pub extern fn pixMaskOverGrayPixels(pixs: ?*PIX, maxlimit: l_int32, satlimit: l_int32) ?*PIX;
pub extern fn pixMaskOverColorRange(pixs: ?*PIX, rmin: l_int32, rmax: l_int32, gmin: l_int32, gmax: l_int32, bmin: l_int32, bmax: l_int32) ?*PIX;
pub extern fn pixFindColorRegions(pixs: ?*PIX, pixm: ?*PIX, factor: l_int32, lightthresh: l_int32, darkthresh: l_int32, mindiff: l_int32, colordiff: l_int32, edgefract: l_float32, pcolorfract: [*c]l_float32, pcolormask1: [*c]?*PIX, pcolormask2: [*c]?*PIX, pixadb: ?*PIXA) l_ok;
pub extern fn pixNumSignificantGrayColors(pixs: ?*PIX, darkthresh: l_int32, lightthresh: l_int32, minfract: l_float32, factor: l_int32, pncolors: [*c]l_int32) l_ok;
pub extern fn pixColorsForQuantization(pixs: ?*PIX, thresh: l_int32, pncolors: [*c]l_int32, piscolor: [*c]l_int32, debug: l_int32) l_ok;
pub extern fn pixNumColors(pixs: ?*PIX, factor: l_int32, pncolors: [*c]l_int32) l_ok;
pub extern fn pixConvertRGBToCmapLossless(pixs: ?*PIX) ?*PIX;
pub extern fn pixGetMostPopulatedColors(pixs: ?*PIX, sigbits: l_int32, factor: l_int32, ncolors: l_int32, parray: [*c][*c]l_uint32, pcmap: [*c]?*PIXCMAP) l_ok;
pub extern fn pixSimpleColorQuantize(pixs: ?*PIX, sigbits: l_int32, factor: l_int32, ncolors: l_int32) ?*PIX;
pub extern fn pixGetRGBHistogram(pixs: ?*PIX, sigbits: l_int32, factor: l_int32) ?*NUMA;
pub extern fn makeRGBIndexTables(prtab: [*c][*c]l_uint32, pgtab: [*c][*c]l_uint32, pbtab: [*c][*c]l_uint32, sigbits: l_int32) l_ok;
pub extern fn getRGBFromIndex(index: l_uint32, sigbits: l_int32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32) l_ok;
pub extern fn pixHasHighlightRed(pixs: ?*PIX, factor: l_int32, minfract: l_float32, fthresh: l_float32, phasred: [*c]l_int32, pratio: [*c]l_float32, ppixdb: [*c]?*PIX) l_ok;
pub extern fn l_colorfillCreate(pixs: ?*PIX, nx: l_int32, ny: l_int32) [*c]L_COLORFILL;
pub extern fn l_colorfillDestroy(pcf: [*c][*c]L_COLORFILL) void;
pub extern fn pixColorContentByLocation(cf: [*c]L_COLORFILL, rref: l_int32, gref: l_int32, bref: l_int32, minmax: l_int32, maxdiff: l_int32, minarea: l_int32, smooth: l_int32, debug: l_int32) l_ok;
pub extern fn pixColorFill(pixs: ?*PIX, minmax: l_int32, maxdiff: l_int32, smooth: l_int32, minarea: l_int32, debug: l_int32) ?*PIX;
pub extern fn makeColorfillTestData(w: l_int32, h: l_int32, nseeds: l_int32, range: l_int32) ?*PIXA;
pub extern fn pixColorGrayRegions(pixs: ?*PIX, boxa: ?*BOXA, @"type": l_int32, thresh: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) ?*PIX;
pub extern fn pixColorGray(pixs: ?*PIX, box: ?*BOX, @"type": l_int32, thresh: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixColorGrayMasked(pixs: ?*PIX, pixm: ?*PIX, @"type": l_int32, thresh: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) ?*PIX;
pub extern fn pixSnapColor(pixd: ?*PIX, pixs: ?*PIX, srcval: l_uint32, dstval: l_uint32, diff: l_int32) ?*PIX;
pub extern fn pixSnapColorCmap(pixd: ?*PIX, pixs: ?*PIX, srcval: l_uint32, dstval: l_uint32, diff: l_int32) ?*PIX;
pub extern fn pixLinearMapToTargetColor(pixd: ?*PIX, pixs: ?*PIX, srcval: l_uint32, dstval: l_uint32) ?*PIX;
pub extern fn pixelLinearMapToTargetColor(scolor: l_uint32, srcmap: l_uint32, dstmap: l_uint32, pdcolor: [*c]l_uint32) l_ok;
pub extern fn pixShiftByComponent(pixd: ?*PIX, pixs: ?*PIX, srcval: l_uint32, dstval: l_uint32) ?*PIX;
pub extern fn pixelShiftByComponent(rval: l_int32, gval: l_int32, bval: l_int32, srcval: l_uint32, dstval: l_uint32, ppixel: [*c]l_uint32) l_ok;
pub extern fn pixelFractionalShift(rval: l_int32, gval: l_int32, bval: l_int32, fract: l_float32, ppixel: [*c]l_uint32) l_ok;
pub extern fn pixMapWithInvariantHue(pixd: ?*PIX, pixs: ?*PIX, srcval: l_uint32, fract: l_float32) ?*PIX;
pub extern fn pixcmapCreate(depth: l_int32) ?*PIXCMAP;
pub extern fn pixcmapCreateRandom(depth: l_int32, hasblack: l_int32, haswhite: l_int32) ?*PIXCMAP;
pub extern fn pixcmapCreateLinear(d: l_int32, nlevels: l_int32) ?*PIXCMAP;
pub extern fn pixcmapCopy(cmaps: ?*const PIXCMAP) ?*PIXCMAP;
pub extern fn pixcmapDestroy(pcmap: [*c]?*PIXCMAP) void;
pub extern fn pixcmapIsValid(cmap: ?*const PIXCMAP, pix: ?*PIX, pvalid: [*c]l_int32) l_ok;
pub extern fn pixcmapAddColor(cmap: ?*PIXCMAP, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixcmapAddRGBA(cmap: ?*PIXCMAP, rval: l_int32, gval: l_int32, bval: l_int32, aval: l_int32) l_ok;
pub extern fn pixcmapAddNewColor(cmap: ?*PIXCMAP, rval: l_int32, gval: l_int32, bval: l_int32, pindex: [*c]l_int32) l_ok;
pub extern fn pixcmapAddNearestColor(cmap: ?*PIXCMAP, rval: l_int32, gval: l_int32, bval: l_int32, pindex: [*c]l_int32) l_ok;
pub extern fn pixcmapUsableColor(cmap: ?*PIXCMAP, rval: l_int32, gval: l_int32, bval: l_int32, pusable: [*c]l_int32) l_ok;
pub extern fn pixcmapAddBlackOrWhite(cmap: ?*PIXCMAP, color: l_int32, pindex: [*c]l_int32) l_ok;
pub extern fn pixcmapSetBlackAndWhite(cmap: ?*PIXCMAP, setblack: l_int32, setwhite: l_int32) l_ok;
pub extern fn pixcmapGetCount(cmap: ?*const PIXCMAP) l_int32;
pub extern fn pixcmapGetFreeCount(cmap: ?*PIXCMAP) l_int32;
pub extern fn pixcmapGetDepth(cmap: ?*PIXCMAP) l_int32;
pub extern fn pixcmapGetMinDepth(cmap: ?*PIXCMAP, pmindepth: [*c]l_int32) l_ok;
pub extern fn pixcmapClear(cmap: ?*PIXCMAP) l_ok;
pub extern fn pixcmapGetColor(cmap: ?*PIXCMAP, index: l_int32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32) l_ok;
pub extern fn pixcmapGetColor32(cmap: ?*PIXCMAP, index: l_int32, pval32: [*c]l_uint32) l_ok;
pub extern fn pixcmapGetRGBA(cmap: ?*PIXCMAP, index: l_int32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32, paval: [*c]l_int32) l_ok;
pub extern fn pixcmapGetRGBA32(cmap: ?*PIXCMAP, index: l_int32, pval32: [*c]l_uint32) l_ok;
pub extern fn pixcmapResetColor(cmap: ?*PIXCMAP, index: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixcmapSetAlpha(cmap: ?*PIXCMAP, index: l_int32, aval: l_int32) l_ok;
pub extern fn pixcmapGetIndex(cmap: ?*PIXCMAP, rval: l_int32, gval: l_int32, bval: l_int32, pindex: [*c]l_int32) l_int32;
pub extern fn pixcmapHasColor(cmap: ?*PIXCMAP, pcolor: [*c]l_int32) l_ok;
pub extern fn pixcmapIsOpaque(cmap: ?*PIXCMAP, popaque: [*c]l_int32) l_ok;
pub extern fn pixcmapNonOpaqueColorsInfo(cmap: ?*PIXCMAP, pntrans: [*c]l_int32, pmax_trans: [*c]l_int32, pmin_opaque: [*c]l_int32) l_ok;
pub extern fn pixcmapIsBlackAndWhite(cmap: ?*PIXCMAP, pblackwhite: [*c]l_int32) l_ok;
pub extern fn pixcmapCountGrayColors(cmap: ?*PIXCMAP, pngray: [*c]l_int32) l_ok;
pub extern fn pixcmapGetRankIntensity(cmap: ?*PIXCMAP, rankval: l_float32, pindex: [*c]l_int32) l_ok;
pub extern fn pixcmapGetNearestIndex(cmap: ?*PIXCMAP, rval: l_int32, gval: l_int32, bval: l_int32, pindex: [*c]l_int32) l_ok;
pub extern fn pixcmapGetNearestGrayIndex(cmap: ?*PIXCMAP, val: l_int32, pindex: [*c]l_int32) l_ok;
pub extern fn pixcmapGetDistanceToColor(cmap: ?*PIXCMAP, index: l_int32, rval: l_int32, gval: l_int32, bval: l_int32, pdist: [*c]l_int32) l_ok;
pub extern fn pixcmapGetRangeValues(cmap: ?*PIXCMAP, select: l_int32, pminval: [*c]l_int32, pmaxval: [*c]l_int32, pminindex: [*c]l_int32, pmaxindex: [*c]l_int32) l_ok;
pub extern fn pixcmapGrayToFalseColor(gamma: l_float32) ?*PIXCMAP;
pub extern fn pixcmapGrayToColor(color: l_uint32) ?*PIXCMAP;
pub extern fn pixcmapColorToGray(cmaps: ?*PIXCMAP, rwt: l_float32, gwt: l_float32, bwt: l_float32) ?*PIXCMAP;
pub extern fn pixcmapConvertTo4(cmaps: ?*PIXCMAP) ?*PIXCMAP;
pub extern fn pixcmapConvertTo8(cmaps: ?*PIXCMAP) ?*PIXCMAP;
pub extern fn pixcmapRead(filename: [*c]const u8) ?*PIXCMAP;
pub extern fn pixcmapReadStream(fp: ?*FILE) ?*PIXCMAP;
pub extern fn pixcmapReadMem(data: [*c]const l_uint8, size: usize) ?*PIXCMAP;
pub extern fn pixcmapWrite(filename: [*c]const u8, cmap: ?*const PIXCMAP) l_ok;
pub extern fn pixcmapWriteStream(fp: ?*FILE, cmap: ?*const PIXCMAP) l_ok;
pub extern fn pixcmapWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, cmap: ?*const PIXCMAP) l_ok;
pub extern fn pixcmapToArrays(cmap: ?*const PIXCMAP, prmap: [*c][*c]l_int32, pgmap: [*c][*c]l_int32, pbmap: [*c][*c]l_int32, pamap: [*c][*c]l_int32) l_ok;
pub extern fn pixcmapToRGBTable(cmap: ?*PIXCMAP, ptab: [*c][*c]l_uint32, pncolors: [*c]l_int32) l_ok;
pub extern fn pixcmapSerializeToMemory(cmap: ?*PIXCMAP, cpc: l_int32, pncolors: [*c]l_int32, pdata: [*c][*c]l_uint8) l_ok;
pub extern fn pixcmapDeserializeFromMemory(data: [*c]l_uint8, cpc: l_int32, ncolors: l_int32) ?*PIXCMAP;
pub extern fn pixcmapConvertToHex(data: [*c]l_uint8, ncolors: l_int32) [*c]u8;
pub extern fn pixcmapGammaTRC(cmap: ?*PIXCMAP, gamma: l_float32, minval: l_int32, maxval: l_int32) l_ok;
pub extern fn pixcmapContrastTRC(cmap: ?*PIXCMAP, factor: l_float32) l_ok;
pub extern fn pixcmapShiftIntensity(cmap: ?*PIXCMAP, fraction: l_float32) l_ok;
pub extern fn pixcmapShiftByComponent(cmap: ?*PIXCMAP, srcval: l_uint32, dstval: l_uint32) l_ok;
pub extern fn pixColorMorph(pixs: ?*PIX, @"type": l_int32, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixOctreeColorQuant(pixs: ?*PIX, colors: l_int32, ditherflag: l_int32) ?*PIX;
pub extern fn pixOctreeColorQuantGeneral(pixs: ?*PIX, colors: l_int32, ditherflag: l_int32, validthresh: l_float32, colorthresh: l_float32) ?*PIX;
pub extern fn makeRGBToIndexTables(cqlevels: l_int32, prtab: [*c][*c]l_uint32, pgtab: [*c][*c]l_uint32, pbtab: [*c][*c]l_uint32) l_ok;
pub extern fn getOctcubeIndexFromRGB(rval: l_int32, gval: l_int32, bval: l_int32, rtab: [*c]l_uint32, gtab: [*c]l_uint32, btab: [*c]l_uint32, pindex: [*c]l_uint32) void;
pub extern fn pixOctreeQuantByPopulation(pixs: ?*PIX, level: l_int32, ditherflag: l_int32) ?*PIX;
pub extern fn pixOctreeQuantNumColors(pixs: ?*PIX, maxcolors: l_int32, subsample: l_int32) ?*PIX;
pub extern fn pixOctcubeQuantMixedWithGray(pixs: ?*PIX, depth: l_int32, graylevels: l_int32, delta: l_int32) ?*PIX;
pub extern fn pixFixedOctcubeQuant256(pixs: ?*PIX, ditherflag: l_int32) ?*PIX;
pub extern fn pixFewColorsOctcubeQuant1(pixs: ?*PIX, level: l_int32) ?*PIX;
pub extern fn pixFewColorsOctcubeQuant2(pixs: ?*PIX, level: l_int32, na: ?*NUMA, ncolors: l_int32, pnerrors: [*c]l_int32) ?*PIX;
pub extern fn pixFewColorsOctcubeQuantMixed(pixs: ?*PIX, level: l_int32, darkthresh: l_int32, lightthresh: l_int32, diffthresh: l_int32, minfract: l_float32, maxspan: l_int32) ?*PIX;
pub extern fn pixFixedOctcubeQuantGenRGB(pixs: ?*PIX, level: l_int32) ?*PIX;
pub extern fn pixQuantFromCmap(pixs: ?*PIX, cmap: ?*PIXCMAP, mindepth: l_int32, level: l_int32, metric: l_int32) ?*PIX;
pub extern fn pixOctcubeQuantFromCmap(pixs: ?*PIX, cmap: ?*PIXCMAP, mindepth: l_int32, level: l_int32, metric: l_int32) ?*PIX;
pub extern fn pixOctcubeHistogram(pixs: ?*PIX, level: l_int32, pncolors: [*c]l_int32) ?*NUMA;
pub extern fn pixcmapToOctcubeLUT(cmap: ?*PIXCMAP, level: l_int32, metric: l_int32) [*c]l_int32;
pub extern fn pixRemoveUnusedColors(pixs: ?*PIX) l_ok;
pub extern fn pixNumberOccupiedOctcubes(pix: ?*PIX, level: l_int32, mincount: l_int32, minfract: l_float32, pncolors: [*c]l_int32) l_ok;
pub extern fn pixMedianCutQuant(pixs: ?*PIX, ditherflag: l_int32) ?*PIX;
pub extern fn pixMedianCutQuantGeneral(pixs: ?*PIX, ditherflag: l_int32, outdepth: l_int32, maxcolors: l_int32, sigbits: l_int32, maxsub: l_int32, checkbw: l_int32) ?*PIX;
pub extern fn pixMedianCutQuantMixed(pixs: ?*PIX, ncolor: l_int32, ngray: l_int32, darkthresh: l_int32, lightthresh: l_int32, diffthresh: l_int32) ?*PIX;
pub extern fn pixFewColorsMedianCutQuantMixed(pixs: ?*PIX, ncolor: l_int32, ngray: l_int32, maxncolors: l_int32, darkthresh: l_int32, lightthresh: l_int32, diffthresh: l_int32) ?*PIX;
pub extern fn pixMedianCutHisto(pixs: ?*PIX, sigbits: l_int32, subsample: l_int32) [*c]l_int32;
pub extern fn pixColorSegment(pixs: ?*PIX, maxdist: l_int32, maxcolors: l_int32, selsize: l_int32, finalcolors: l_int32, debugflag: l_int32) ?*PIX;
pub extern fn pixColorSegmentCluster(pixs: ?*PIX, maxdist: l_int32, maxcolors: l_int32, debugflag: l_int32) ?*PIX;
pub extern fn pixAssignToNearestColor(pixd: ?*PIX, pixs: ?*PIX, pixm: ?*PIX, level: l_int32, countarray: [*c]l_int32) l_ok;
pub extern fn pixColorSegmentClean(pixs: ?*PIX, selsize: l_int32, countarray: [*c]l_int32) l_ok;
pub extern fn pixColorSegmentRemoveColors(pixd: ?*PIX, pixs: ?*PIX, finalcolors: l_int32) l_ok;
pub extern fn pixConvertRGBToHSV(pixd: ?*PIX, pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertHSVToRGB(pixd: ?*PIX, pixs: ?*PIX) ?*PIX;
pub extern fn convertRGBToHSV(rval: l_int32, gval: l_int32, bval: l_int32, phval: [*c]l_int32, psval: [*c]l_int32, pvval: [*c]l_int32) l_ok;
pub extern fn convertHSVToRGB(hval: l_int32, sval: l_int32, vval: l_int32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32) l_ok;
pub extern fn pixcmapConvertRGBToHSV(cmap: ?*PIXCMAP) l_ok;
pub extern fn pixcmapConvertHSVToRGB(cmap: ?*PIXCMAP) l_ok;
pub extern fn pixConvertRGBToHue(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertRGBToSaturation(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertRGBToValue(pixs: ?*PIX) ?*PIX;
pub extern fn pixMakeRangeMaskHS(pixs: ?*PIX, huecenter: l_int32, huehw: l_int32, satcenter: l_int32, sathw: l_int32, regionflag: l_int32) ?*PIX;
pub extern fn pixMakeRangeMaskHV(pixs: ?*PIX, huecenter: l_int32, huehw: l_int32, valcenter: l_int32, valhw: l_int32, regionflag: l_int32) ?*PIX;
pub extern fn pixMakeRangeMaskSV(pixs: ?*PIX, satcenter: l_int32, sathw: l_int32, valcenter: l_int32, valhw: l_int32, regionflag: l_int32) ?*PIX;
pub extern fn pixMakeHistoHS(pixs: ?*PIX, factor: l_int32, pnahue: [*c]?*NUMA, pnasat: [*c]?*NUMA) ?*PIX;
pub extern fn pixMakeHistoHV(pixs: ?*PIX, factor: l_int32, pnahue: [*c]?*NUMA, pnaval: [*c]?*NUMA) ?*PIX;
pub extern fn pixMakeHistoSV(pixs: ?*PIX, factor: l_int32, pnasat: [*c]?*NUMA, pnaval: [*c]?*NUMA) ?*PIX;
pub extern fn pixFindHistoPeaksHSV(pixs: ?*PIX, @"type": l_int32, width: l_int32, height: l_int32, npeaks: l_int32, erasefactor: l_float32, ppta: [*c]?*PTA, pnatot: [*c]?*NUMA, ppixa: [*c]?*PIXA) l_ok;
pub extern fn displayHSVColorRange(hval: l_int32, sval: l_int32, vval: l_int32, huehw: l_int32, sathw: l_int32, nsamp: l_int32, factor: l_int32) ?*PIX;
pub extern fn pixConvertRGBToYUV(pixd: ?*PIX, pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertYUVToRGB(pixd: ?*PIX, pixs: ?*PIX) ?*PIX;
pub extern fn convertRGBToYUV(rval: l_int32, gval: l_int32, bval: l_int32, pyval: [*c]l_int32, puval: [*c]l_int32, pvval: [*c]l_int32) l_ok;
pub extern fn convertYUVToRGB(yval: l_int32, uval: l_int32, vval: l_int32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32) l_ok;
pub extern fn pixcmapConvertRGBToYUV(cmap: ?*PIXCMAP) l_ok;
pub extern fn pixcmapConvertYUVToRGB(cmap: ?*PIXCMAP) l_ok;
pub extern fn pixConvertRGBToXYZ(pixs: ?*PIX) ?*FPIXA;
pub extern fn fpixaConvertXYZToRGB(fpixa: ?*FPIXA) ?*PIX;
pub extern fn convertRGBToXYZ(rval: l_int32, gval: l_int32, bval: l_int32, pfxval: [*c]l_float32, pfyval: [*c]l_float32, pfzval: [*c]l_float32) l_ok;
pub extern fn convertXYZToRGB(fxval: l_float32, fyval: l_float32, fzval: l_float32, blackout: l_int32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32) l_ok;
pub extern fn fpixaConvertXYZToLAB(fpixas: ?*FPIXA) ?*FPIXA;
pub extern fn fpixaConvertLABToXYZ(fpixas: ?*FPIXA) ?*FPIXA;
pub extern fn convertXYZToLAB(xval: l_float32, yval: l_float32, zval: l_float32, plval: [*c]l_float32, paval: [*c]l_float32, pbval: [*c]l_float32) l_ok;
pub extern fn convertLABToXYZ(lval: l_float32, aval: l_float32, bval: l_float32, pxval: [*c]l_float32, pyval: [*c]l_float32, pzval: [*c]l_float32) l_ok;
pub extern fn pixConvertRGBToLAB(pixs: ?*PIX) ?*FPIXA;
pub extern fn fpixaConvertLABToRGB(fpixa: ?*FPIXA) ?*PIX;
pub extern fn convertRGBToLAB(rval: l_int32, gval: l_int32, bval: l_int32, pflval: [*c]l_float32, pfaval: [*c]l_float32, pfbval: [*c]l_float32) l_ok;
pub extern fn convertLABToRGB(flval: l_float32, faval: l_float32, fbval: l_float32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32) l_ok;
pub extern fn pixMakeGamutRGB(scale: l_int32) ?*PIX;
pub extern fn pixEqual(pix1: ?*PIX, pix2: ?*PIX, psame: [*c]l_int32) l_ok;
pub extern fn pixEqualWithAlpha(pix1: ?*PIX, pix2: ?*PIX, use_alpha: l_int32, psame: [*c]l_int32) l_ok;
pub extern fn pixEqualWithCmap(pix1: ?*PIX, pix2: ?*PIX, psame: [*c]l_int32) l_ok;
pub extern fn cmapEqual(cmap1: ?*PIXCMAP, cmap2: ?*PIXCMAP, ncomps: l_int32, psame: [*c]l_int32) l_ok;
pub extern fn pixUsesCmapColor(pixs: ?*PIX, pcolor: [*c]l_int32) l_ok;
pub extern fn pixCorrelationBinary(pix1: ?*PIX, pix2: ?*PIX, pval: [*c]l_float32) l_ok;
pub extern fn pixDisplayDiff(pix1: ?*PIX, pix2: ?*PIX, showall: l_int32, mindiff: l_int32, diffcolor: l_uint32) ?*PIX;
pub extern fn pixDisplayDiffBinary(pix1: ?*PIX, pix2: ?*PIX) ?*PIX;
pub extern fn pixCompareBinary(pix1: ?*PIX, pix2: ?*PIX, comptype: l_int32, pfract: [*c]l_float32, ppixdiff: [*c]?*PIX) l_ok;
pub extern fn pixCompareGrayOrRGB(pix1: ?*PIX, pix2: ?*PIX, comptype: l_int32, plottype: l_int32, psame: [*c]l_int32, pdiff: [*c]l_float32, prmsdiff: [*c]l_float32, ppixdiff: [*c]?*PIX) l_ok;
pub extern fn pixCompareGray(pix1: ?*PIX, pix2: ?*PIX, comptype: l_int32, plottype: l_int32, psame: [*c]l_int32, pdiff: [*c]l_float32, prmsdiff: [*c]l_float32, ppixdiff: [*c]?*PIX) l_ok;
pub extern fn pixCompareRGB(pix1: ?*PIX, pix2: ?*PIX, comptype: l_int32, plottype: l_int32, psame: [*c]l_int32, pdiff: [*c]l_float32, prmsdiff: [*c]l_float32, ppixdiff: [*c]?*PIX) l_ok;
pub extern fn pixCompareTiled(pix1: ?*PIX, pix2: ?*PIX, sx: l_int32, sy: l_int32, @"type": l_int32, ppixdiff: [*c]?*PIX) l_ok;
pub extern fn pixCompareRankDifference(pix1: ?*PIX, pix2: ?*PIX, factor: l_int32) ?*NUMA;
pub extern fn pixTestForSimilarity(pix1: ?*PIX, pix2: ?*PIX, factor: l_int32, mindiff: l_int32, maxfract: l_float32, maxave: l_float32, psimilar: [*c]l_int32, details: l_int32) l_ok;
pub extern fn pixGetDifferenceStats(pix1: ?*PIX, pix2: ?*PIX, factor: l_int32, mindiff: l_int32, pfractdiff: [*c]l_float32, pavediff: [*c]l_float32, details: l_int32) l_ok;
pub extern fn pixGetDifferenceHistogram(pix1: ?*PIX, pix2: ?*PIX, factor: l_int32) ?*NUMA;
pub extern fn pixGetPerceptualDiff(pixs1: ?*PIX, pixs2: ?*PIX, sampling: l_int32, dilation: l_int32, mindiff: l_int32, pfract: [*c]l_float32, ppixdiff1: [*c]?*PIX, ppixdiff2: [*c]?*PIX) l_ok;
pub extern fn pixGetPSNR(pix1: ?*PIX, pix2: ?*PIX, factor: l_int32, ppsnr: [*c]l_float32) l_ok;
pub extern fn pixaComparePhotoRegionsByHisto(pixa: ?*PIXA, minratio: l_float32, textthresh: l_float32, factor: l_int32, n: l_int32, simthresh: l_float32, pnai: [*c]?*NUMA, pscores: [*c][*c]l_float32, ppixd: [*c]?*PIX, debug: l_int32) l_ok;
pub extern fn pixComparePhotoRegionsByHisto(pix1: ?*PIX, pix2: ?*PIX, box1: ?*BOX, box2: ?*BOX, minratio: l_float32, factor: l_int32, n: l_int32, pscore: [*c]l_float32, debugflag: l_int32) l_ok;
pub extern fn pixGenPhotoHistos(pixs: ?*PIX, box: ?*BOX, factor: l_int32, thresh: l_float32, n: l_int32, pnaa: [*c]?*NUMAA, pw: [*c]l_int32, ph: [*c]l_int32, debugindex: l_int32) l_ok;
pub extern fn pixPadToCenterCentroid(pixs: ?*PIX, factor: l_int32) ?*PIX;
pub extern fn pixCentroid8(pixs: ?*PIX, factor: l_int32, pcx: [*c]l_float32, pcy: [*c]l_float32) l_ok;
pub extern fn pixDecideIfPhotoImage(pix: ?*PIX, factor: l_int32, thresh: l_float32, n: l_int32, pnaa: [*c]?*NUMAA, pixadebug: ?*PIXA) l_ok;
pub extern fn compareTilesByHisto(naa1: ?*NUMAA, naa2: ?*NUMAA, minratio: l_float32, w1: l_int32, h1: l_int32, w2: l_int32, h2: l_int32, pscore: [*c]l_float32, pixadebug: ?*PIXA) l_ok;
pub extern fn pixCompareGrayByHisto(pix1: ?*PIX, pix2: ?*PIX, box1: ?*BOX, box2: ?*BOX, minratio: l_float32, maxgray: l_int32, factor: l_int32, n: l_int32, pscore: [*c]l_float32, debugflag: l_int32) l_ok;
pub extern fn pixCropAlignedToCentroid(pix1: ?*PIX, pix2: ?*PIX, factor: l_int32, pbox1: [*c]?*BOX, pbox2: [*c]?*BOX) l_ok;
pub extern fn l_compressGrayHistograms(naa: ?*NUMAA, w: l_int32, h: l_int32, psize: [*c]usize) [*c]l_uint8;
pub extern fn l_uncompressGrayHistograms(bytea: [*c]l_uint8, size: usize, pw: [*c]l_int32, ph: [*c]l_int32) ?*NUMAA;
pub extern fn pixCompareWithTranslation(pix1: ?*PIX, pix2: ?*PIX, thresh: l_int32, pdelx: [*c]l_int32, pdely: [*c]l_int32, pscore: [*c]l_float32, debugflag: l_int32) l_ok;
pub extern fn pixBestCorrelation(pix1: ?*PIX, pix2: ?*PIX, area1: l_int32, area2: l_int32, etransx: l_int32, etransy: l_int32, maxshift: l_int32, tab8: [*c]l_int32, pdelx: [*c]l_int32, pdely: [*c]l_int32, pscore: [*c]l_float32, debugflag: l_int32) l_ok;
pub extern fn pixConnComp(pixs: ?*PIX, ppixa: [*c]?*PIXA, connectivity: l_int32) ?*BOXA;
pub extern fn pixConnCompPixa(pixs: ?*PIX, ppixa: [*c]?*PIXA, connectivity: l_int32) ?*BOXA;
pub extern fn pixConnCompBB(pixs: ?*PIX, connectivity: l_int32) ?*BOXA;
pub extern fn pixCountConnComp(pixs: ?*PIX, connectivity: l_int32, pcount: [*c]l_int32) l_ok;
pub extern fn nextOnPixelInRaster(pixs: ?*PIX, xstart: l_int32, ystart: l_int32, px: [*c]l_int32, py: [*c]l_int32) l_int32;
pub extern fn pixSeedfillBB(pixs: ?*PIX, stack: [*c]L_STACK, x: l_int32, y: l_int32, connectivity: l_int32) ?*BOX;
pub extern fn pixSeedfill4BB(pixs: ?*PIX, stack: [*c]L_STACK, x: l_int32, y: l_int32) ?*BOX;
pub extern fn pixSeedfill8BB(pixs: ?*PIX, stack: [*c]L_STACK, x: l_int32, y: l_int32) ?*BOX;
pub extern fn pixSeedfill(pixs: ?*PIX, stack: [*c]L_STACK, x: l_int32, y: l_int32, connectivity: l_int32) l_ok;
pub extern fn pixSeedfill4(pixs: ?*PIX, stack: [*c]L_STACK, x: l_int32, y: l_int32) l_ok;
pub extern fn pixSeedfill8(pixs: ?*PIX, stack: [*c]L_STACK, x: l_int32, y: l_int32) l_ok;
pub extern fn convertFilesTo1bpp(dirin: [*c]const u8, substr: [*c]const u8, upscaling: l_int32, thresh: l_int32, firstpage: l_int32, npages: l_int32, dirout: [*c]const u8, outformat: l_int32) l_ok;
pub extern fn pixBlockconv(pix: ?*PIX, wc: l_int32, hc: l_int32) ?*PIX;
pub extern fn pixBlockconvGray(pixs: ?*PIX, pixacc: ?*PIX, wc: l_int32, hc: l_int32) ?*PIX;
pub extern fn pixBlockconvAccum(pixs: ?*PIX) ?*PIX;
pub extern fn pixBlockconvGrayUnnormalized(pixs: ?*PIX, wc: l_int32, hc: l_int32) ?*PIX;
pub extern fn pixBlockconvTiled(pix: ?*PIX, wc: l_int32, hc: l_int32, nx: l_int32, ny: l_int32) ?*PIX;
pub extern fn pixBlockconvGrayTile(pixs: ?*PIX, pixacc: ?*PIX, wc: l_int32, hc: l_int32) ?*PIX;
pub extern fn pixWindowedStats(pixs: ?*PIX, wc: l_int32, hc: l_int32, hasborder: l_int32, ppixm: [*c]?*PIX, ppixms: [*c]?*PIX, pfpixv: [*c]?*FPIX, pfpixrv: [*c]?*FPIX) l_ok;
pub extern fn pixWindowedMean(pixs: ?*PIX, wc: l_int32, hc: l_int32, hasborder: l_int32, normflag: l_int32) ?*PIX;
pub extern fn pixWindowedMeanSquare(pixs: ?*PIX, wc: l_int32, hc: l_int32, hasborder: l_int32) ?*PIX;
pub extern fn pixWindowedVariance(pixm: ?*PIX, pixms: ?*PIX, pfpixv: [*c]?*FPIX, pfpixrv: [*c]?*FPIX) l_ok;
pub extern fn pixMeanSquareAccum(pixs: ?*PIX) ?*DPIX;
pub extern fn pixBlockrank(pixs: ?*PIX, pixacc: ?*PIX, wc: l_int32, hc: l_int32, rank: l_float32) ?*PIX;
pub extern fn pixBlocksum(pixs: ?*PIX, pixacc: ?*PIX, wc: l_int32, hc: l_int32) ?*PIX;
pub extern fn pixCensusTransform(pixs: ?*PIX, halfsize: l_int32, pixacc: ?*PIX) ?*PIX;
pub extern fn pixConvolve(pixs: ?*PIX, kel: [*c]L_KERNEL, outdepth: l_int32, normflag: l_int32) ?*PIX;
pub extern fn pixConvolveSep(pixs: ?*PIX, kelx: [*c]L_KERNEL, kely: [*c]L_KERNEL, outdepth: l_int32, normflag: l_int32) ?*PIX;
pub extern fn pixConvolveRGB(pixs: ?*PIX, kel: [*c]L_KERNEL) ?*PIX;
pub extern fn pixConvolveRGBSep(pixs: ?*PIX, kelx: [*c]L_KERNEL, kely: [*c]L_KERNEL) ?*PIX;
pub extern fn fpixConvolve(fpixs: ?*FPIX, kel: [*c]L_KERNEL, normflag: l_int32) ?*FPIX;
pub extern fn fpixConvolveSep(fpixs: ?*FPIX, kelx: [*c]L_KERNEL, kely: [*c]L_KERNEL, normflag: l_int32) ?*FPIX;
pub extern fn pixConvolveWithBias(pixs: ?*PIX, kel1: [*c]L_KERNEL, kel2: [*c]L_KERNEL, force8: l_int32, pbias: [*c]l_int32) ?*PIX;
pub extern fn l_setConvolveSampling(xfact: l_int32, yfact: l_int32) void;
pub extern fn pixAddGaussianNoise(pixs: ?*PIX, stdev: l_float32) ?*PIX;
pub extern fn gaussDistribSampling() l_float32;
pub extern fn pixCorrelationScore(pix1: ?*PIX, pix2: ?*PIX, area1: l_int32, area2: l_int32, delx: l_float32, dely: l_float32, maxdiffw: l_int32, maxdiffh: l_int32, tab: [*c]l_int32, pscore: [*c]l_float32) l_ok;
pub extern fn pixCorrelationScoreThresholded(pix1: ?*PIX, pix2: ?*PIX, area1: l_int32, area2: l_int32, delx: l_float32, dely: l_float32, maxdiffw: l_int32, maxdiffh: l_int32, tab: [*c]l_int32, downcount: [*c]l_int32, score_threshold: l_float32) l_int32;
pub extern fn pixCorrelationScoreSimple(pix1: ?*PIX, pix2: ?*PIX, area1: l_int32, area2: l_int32, delx: l_float32, dely: l_float32, maxdiffw: l_int32, maxdiffh: l_int32, tab: [*c]l_int32, pscore: [*c]l_float32) l_ok;
pub extern fn pixCorrelationScoreShifted(pix1: ?*PIX, pix2: ?*PIX, area1: l_int32, area2: l_int32, delx: l_int32, dely: l_int32, tab: [*c]l_int32, pscore: [*c]l_float32) l_ok;
pub extern fn dewarpCreate(pixs: ?*PIX, pageno: l_int32) [*c]L_DEWARP;
pub extern fn dewarpCreateRef(pageno: l_int32, refpage: l_int32) [*c]L_DEWARP;
pub extern fn dewarpDestroy(pdew: [*c][*c]L_DEWARP) void;
pub extern fn dewarpaCreate(nptrs: l_int32, sampling: l_int32, redfactor: l_int32, minlines: l_int32, maxdist: l_int32) [*c]L_DEWARPA;
pub extern fn dewarpaCreateFromPixacomp(pixac: ?*PIXAC, useboth: l_int32, sampling: l_int32, minlines: l_int32, maxdist: l_int32) [*c]L_DEWARPA;
pub extern fn dewarpaDestroy(pdewa: [*c][*c]L_DEWARPA) void;
pub extern fn dewarpaDestroyDewarp(dewa: [*c]L_DEWARPA, pageno: l_int32) l_ok;
pub extern fn dewarpaInsertDewarp(dewa: [*c]L_DEWARPA, dew: [*c]L_DEWARP) l_ok;
pub extern fn dewarpaGetDewarp(dewa: [*c]L_DEWARPA, index: l_int32) [*c]L_DEWARP;
pub extern fn dewarpaSetCurvatures(dewa: [*c]L_DEWARPA, max_linecurv: l_int32, min_diff_linecurv: l_int32, max_diff_linecurv: l_int32, max_edgecurv: l_int32, max_diff_edgecurv: l_int32, max_edgeslope: l_int32) l_ok;
pub extern fn dewarpaUseBothArrays(dewa: [*c]L_DEWARPA, useboth: l_int32) l_ok;
pub extern fn dewarpaSetCheckColumns(dewa: [*c]L_DEWARPA, check_columns: l_int32) l_ok;
pub extern fn dewarpaSetMaxDistance(dewa: [*c]L_DEWARPA, maxdist: l_int32) l_ok;
pub extern fn dewarpRead(filename: [*c]const u8) [*c]L_DEWARP;
pub extern fn dewarpReadStream(fp: ?*FILE) [*c]L_DEWARP;
pub extern fn dewarpReadMem(data: [*c]const l_uint8, size: usize) [*c]L_DEWARP;
pub extern fn dewarpWrite(filename: [*c]const u8, dew: [*c]L_DEWARP) l_ok;
pub extern fn dewarpWriteStream(fp: ?*FILE, dew: [*c]L_DEWARP) l_ok;
pub extern fn dewarpWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, dew: [*c]L_DEWARP) l_ok;
pub extern fn dewarpaRead(filename: [*c]const u8) [*c]L_DEWARPA;
pub extern fn dewarpaReadStream(fp: ?*FILE) [*c]L_DEWARPA;
pub extern fn dewarpaReadMem(data: [*c]const l_uint8, size: usize) [*c]L_DEWARPA;
pub extern fn dewarpaWrite(filename: [*c]const u8, dewa: [*c]L_DEWARPA) l_ok;
pub extern fn dewarpaWriteStream(fp: ?*FILE, dewa: [*c]L_DEWARPA) l_ok;
pub extern fn dewarpaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, dewa: [*c]L_DEWARPA) l_ok;
pub extern fn dewarpBuildPageModel(dew: [*c]L_DEWARP, debugfile: [*c]const u8) l_ok;
pub extern fn dewarpFindVertDisparity(dew: [*c]L_DEWARP, ptaa: ?*PTAA, rotflag: l_int32) l_ok;
pub extern fn dewarpFindHorizDisparity(dew: [*c]L_DEWARP, ptaa: ?*PTAA) l_ok;
pub extern fn dewarpGetTextlineCenters(pixs: ?*PIX, debugflag: l_int32) ?*PTAA;
pub extern fn dewarpRemoveShortLines(pixs: ?*PIX, ptaas: ?*PTAA, fract: l_float32, debugflag: l_int32) ?*PTAA;
pub extern fn dewarpFindHorizSlopeDisparity(dew: [*c]L_DEWARP, pixb: ?*PIX, fractthresh: l_float32, parity: l_int32) l_ok;
pub extern fn dewarpBuildLineModel(dew: [*c]L_DEWARP, opensize: l_int32, debugfile: [*c]const u8) l_ok;
pub extern fn dewarpaModelStatus(dewa: [*c]L_DEWARPA, pageno: l_int32, pvsuccess: [*c]l_int32, phsuccess: [*c]l_int32) l_ok;
pub extern fn dewarpaApplyDisparity(dewa: [*c]L_DEWARPA, pageno: l_int32, pixs: ?*PIX, grayin: l_int32, x: l_int32, y: l_int32, ppixd: [*c]?*PIX, debugfile: [*c]const u8) l_ok;
pub extern fn dewarpaApplyDisparityBoxa(dewa: [*c]L_DEWARPA, pageno: l_int32, pixs: ?*PIX, boxas: ?*BOXA, mapdir: l_int32, x: l_int32, y: l_int32, pboxad: [*c]?*BOXA, debugfile: [*c]const u8) l_ok;
pub extern fn dewarpMinimize(dew: [*c]L_DEWARP) l_ok;
pub extern fn dewarpPopulateFullRes(dew: [*c]L_DEWARP, pix: ?*PIX, x: l_int32, y: l_int32) l_ok;
pub extern fn dewarpSinglePage(pixs: ?*PIX, thresh: l_int32, adaptive: l_int32, useboth: l_int32, check_columns: l_int32, ppixd: [*c]?*PIX, pdewa: [*c][*c]L_DEWARPA, debug: l_int32) l_ok;
pub extern fn dewarpSinglePageInit(pixs: ?*PIX, thresh: l_int32, adaptive: l_int32, useboth: l_int32, check_columns: l_int32, ppixb: [*c]?*PIX, pdewa: [*c][*c]L_DEWARPA) l_ok;
pub extern fn dewarpSinglePageRun(pixs: ?*PIX, pixb: ?*PIX, dewa: [*c]L_DEWARPA, ppixd: [*c]?*PIX, debug: l_int32) l_ok;
pub extern fn dewarpaListPages(dewa: [*c]L_DEWARPA) l_ok;
pub extern fn dewarpaSetValidModels(dewa: [*c]L_DEWARPA, notests: l_int32, debug: l_int32) l_ok;
pub extern fn dewarpaInsertRefModels(dewa: [*c]L_DEWARPA, notests: l_int32, debug: l_int32) l_ok;
pub extern fn dewarpaStripRefModels(dewa: [*c]L_DEWARPA) l_ok;
pub extern fn dewarpaRestoreModels(dewa: [*c]L_DEWARPA) l_ok;
pub extern fn dewarpaInfo(fp: ?*FILE, dewa: [*c]L_DEWARPA) l_ok;
pub extern fn dewarpaModelStats(dewa: [*c]L_DEWARPA, pnnone: [*c]l_int32, pnvsuccess: [*c]l_int32, pnvvalid: [*c]l_int32, pnhsuccess: [*c]l_int32, pnhvalid: [*c]l_int32, pnref: [*c]l_int32) l_ok;
pub extern fn dewarpaShowArrays(dewa: [*c]L_DEWARPA, scalefact: l_float32, first: l_int32, last: l_int32) l_ok;
pub extern fn dewarpDebug(dew: [*c]L_DEWARP, subdirs: [*c]const u8, index: l_int32) l_ok;
pub extern fn dewarpShowResults(dewa: [*c]L_DEWARPA, sa: ?*SARRAY, boxa: ?*BOXA, firstpage: l_int32, lastpage: l_int32, pdfout: [*c]const u8) l_ok;
pub extern fn l_dnaCreate(n: l_int32) ?*L_DNA;
pub extern fn l_dnaCreateFromIArray(iarray: [*c]l_int32, size: l_int32) ?*L_DNA;
pub extern fn l_dnaCreateFromDArray(darray: [*c]l_float64, size: l_int32, copyflag: l_int32) ?*L_DNA;
pub extern fn l_dnaMakeSequence(startval: l_float64, increment: l_float64, size: l_int32) ?*L_DNA;
pub extern fn l_dnaDestroy(pda: [*c]?*L_DNA) void;
pub extern fn l_dnaCopy(da: ?*L_DNA) ?*L_DNA;
pub extern fn l_dnaClone(da: ?*L_DNA) ?*L_DNA;
pub extern fn l_dnaEmpty(da: ?*L_DNA) l_ok;
pub extern fn l_dnaAddNumber(da: ?*L_DNA, val: l_float64) l_ok;
pub extern fn l_dnaInsertNumber(da: ?*L_DNA, index: l_int32, val: l_float64) l_ok;
pub extern fn l_dnaRemoveNumber(da: ?*L_DNA, index: l_int32) l_ok;
pub extern fn l_dnaReplaceNumber(da: ?*L_DNA, index: l_int32, val: l_float64) l_ok;
pub extern fn l_dnaGetCount(da: ?*L_DNA) l_int32;
pub extern fn l_dnaSetCount(da: ?*L_DNA, newcount: l_int32) l_ok;
pub extern fn l_dnaGetDValue(da: ?*L_DNA, index: l_int32, pval: [*c]l_float64) l_ok;
pub extern fn l_dnaGetIValue(da: ?*L_DNA, index: l_int32, pival: [*c]l_int32) l_ok;
pub extern fn l_dnaSetValue(da: ?*L_DNA, index: l_int32, val: l_float64) l_ok;
pub extern fn l_dnaShiftValue(da: ?*L_DNA, index: l_int32, diff: l_float64) l_ok;
pub extern fn l_dnaGetIArray(da: ?*L_DNA) [*c]l_int32;
pub extern fn l_dnaGetDArray(da: ?*L_DNA, copyflag: l_int32) [*c]l_float64;
pub extern fn l_dnaGetParameters(da: ?*L_DNA, pstartx: [*c]l_float64, pdelx: [*c]l_float64) l_ok;
pub extern fn l_dnaSetParameters(da: ?*L_DNA, startx: l_float64, delx: l_float64) l_ok;
pub extern fn l_dnaCopyParameters(dad: ?*L_DNA, das: ?*L_DNA) l_ok;
pub extern fn l_dnaRead(filename: [*c]const u8) ?*L_DNA;
pub extern fn l_dnaReadStream(fp: ?*FILE) ?*L_DNA;
pub extern fn l_dnaReadMem(data: [*c]const l_uint8, size: usize) ?*L_DNA;
pub extern fn l_dnaWrite(filename: [*c]const u8, da: ?*L_DNA) l_ok;
pub extern fn l_dnaWriteStream(fp: ?*FILE, da: ?*L_DNA) l_ok;
pub extern fn l_dnaWriteStderr(da: ?*L_DNA) l_ok;
pub extern fn l_dnaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, da: ?*L_DNA) l_ok;
pub extern fn l_dnaaCreate(n: l_int32) ?*L_DNAA;
pub extern fn l_dnaaCreateFull(nptr: l_int32, n: l_int32) ?*L_DNAA;
pub extern fn l_dnaaTruncate(daa: ?*L_DNAA) l_ok;
pub extern fn l_dnaaDestroy(pdaa: [*c]?*L_DNAA) void;
pub extern fn l_dnaaAddDna(daa: ?*L_DNAA, da: ?*L_DNA, copyflag: l_int32) l_ok;
pub extern fn l_dnaaGetCount(daa: ?*L_DNAA) l_int32;
pub extern fn l_dnaaGetDnaCount(daa: ?*L_DNAA, index: l_int32) l_int32;
pub extern fn l_dnaaGetNumberCount(daa: ?*L_DNAA) l_int32;
pub extern fn l_dnaaGetDna(daa: ?*L_DNAA, index: l_int32, accessflag: l_int32) ?*L_DNA;
pub extern fn l_dnaaReplaceDna(daa: ?*L_DNAA, index: l_int32, da: ?*L_DNA) l_ok;
pub extern fn l_dnaaGetValue(daa: ?*L_DNAA, i: l_int32, j: l_int32, pval: [*c]l_float64) l_ok;
pub extern fn l_dnaaAddNumber(daa: ?*L_DNAA, index: l_int32, val: l_float64) l_ok;
pub extern fn l_dnaaRead(filename: [*c]const u8) ?*L_DNAA;
pub extern fn l_dnaaReadStream(fp: ?*FILE) ?*L_DNAA;
pub extern fn l_dnaaReadMem(data: [*c]const l_uint8, size: usize) ?*L_DNAA;
pub extern fn l_dnaaWrite(filename: [*c]const u8, daa: ?*L_DNAA) l_ok;
pub extern fn l_dnaaWriteStream(fp: ?*FILE, daa: ?*L_DNAA) l_ok;
pub extern fn l_dnaaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, daa: ?*L_DNAA) l_ok;
pub extern fn l_dnaJoin(dad: ?*L_DNA, das: ?*L_DNA, istart: l_int32, iend: l_int32) l_ok;
pub extern fn l_dnaaFlattenToDna(daa: ?*L_DNAA) ?*L_DNA;
pub extern fn l_dnaSelectRange(das: ?*L_DNA, first: l_int32, last: l_int32) ?*L_DNA;
pub extern fn l_dnaConvertToNuma(da: ?*L_DNA) ?*NUMA;
pub extern fn numaConvertToDna(na: ?*NUMA) ?*L_DNA;
pub extern fn pixConvertDataToDna(pix: ?*PIX) ?*L_DNA;
pub extern fn l_asetCreateFromDna(da: ?*L_DNA) [*c]L_ASET;
pub extern fn l_dnaRemoveDupsByAset(das: ?*L_DNA, pdad: [*c]?*L_DNA) l_ok;
pub extern fn l_dnaUnionByAset(da1: ?*L_DNA, da2: ?*L_DNA, pdad: [*c]?*L_DNA) l_ok;
pub extern fn l_dnaIntersectionByAset(da1: ?*L_DNA, da2: ?*L_DNA, pdad: [*c]?*L_DNA) l_ok;
pub extern fn l_hmapCreateFromDna(da: ?*L_DNA) [*c]L_HASHMAP;
pub extern fn l_dnaRemoveDupsByHmap(das: ?*L_DNA, pdad: [*c]?*L_DNA, phmap: [*c][*c]L_HASHMAP) l_ok;
pub extern fn l_dnaUnionByHmap(da1: ?*L_DNA, da2: ?*L_DNA, pdad: [*c]?*L_DNA) l_ok;
pub extern fn l_dnaIntersectionByHmap(da1: ?*L_DNA, da2: ?*L_DNA, pdad: [*c]?*L_DNA) l_ok;
pub extern fn l_dnaMakeHistoByHmap(das: ?*L_DNA, pdav: [*c]?*L_DNA, pdac: [*c]?*L_DNA) l_ok;
pub extern fn l_dnaDiffAdjValues(das: ?*L_DNA) ?*L_DNA;
pub extern fn l_dnaHashCreate(nbuckets: l_int32, initsize: l_int32) ?*L_DNAHASH;
pub extern fn l_dnaHashDestroy(pdahash: [*c]?*L_DNAHASH) void;
pub extern fn l_dnaHashGetDna(dahash: ?*L_DNAHASH, key: l_uint64, copyflag: l_int32) ?*L_DNA;
pub extern fn l_dnaHashAdd(dahash: ?*L_DNAHASH, key: l_uint64, value: l_float64) l_ok;
pub extern fn pixMorphDwa_2(pixd: ?*PIX, pixs: ?*PIX, operation: l_int32, selname: [*c]u8) ?*PIX;
pub extern fn pixFMorphopGen_2(pixd: ?*PIX, pixs: ?*PIX, operation: l_int32, selname: [*c]u8) ?*PIX;
pub extern fn fmorphopgen_low_2(datad: [*c]l_uint32, w: l_int32, h: l_int32, wpld: l_int32, datas: [*c]l_uint32, wpls: l_int32, index: l_int32) l_int32;
pub extern fn pixSobelEdgeFilter(pixs: ?*PIX, orientflag: l_int32) ?*PIX;
pub extern fn pixTwoSidedEdgeFilter(pixs: ?*PIX, orientflag: l_int32) ?*PIX;
pub extern fn pixMeasureEdgeSmoothness(pixs: ?*PIX, side: l_int32, minjump: l_int32, minreversal: l_int32, pjpl: [*c]l_float32, pjspl: [*c]l_float32, prpl: [*c]l_float32, debugfile: [*c]const u8) l_ok;
pub extern fn pixGetEdgeProfile(pixs: ?*PIX, side: l_int32, debugfile: [*c]const u8) ?*NUMA;
pub extern fn pixGetLastOffPixelInRun(pixs: ?*PIX, x: l_int32, y: l_int32, direction: l_int32, ploc: [*c]l_int32) l_ok;
pub extern fn pixGetLastOnPixelInRun(pixs: ?*PIX, x: l_int32, y: l_int32, direction: l_int32, ploc: [*c]l_int32) l_int32;
pub extern fn encodeBase64(inarray: [*c]const l_uint8, insize: l_int32, poutsize: [*c]l_int32) [*c]u8;
pub extern fn decodeBase64(inarray: [*c]const u8, insize: l_int32, poutsize: [*c]l_int32) [*c]l_uint8;
pub extern fn encodeAscii85(inarray: [*c]const l_uint8, insize: usize, poutsize: [*c]usize) [*c]u8;
pub extern fn decodeAscii85(inarray: [*c]const u8, insize: usize, poutsize: [*c]usize) [*c]l_uint8;
pub extern fn encodeAscii85WithComp(indata: [*c]const l_uint8, insize: usize, poutsize: [*c]usize) [*c]u8;
pub extern fn decodeAscii85WithComp(instr: [*c]const u8, insize: usize, poutsize: [*c]usize) [*c]l_uint8;
pub extern fn reformatPacked64(inarray: [*c]const u8, insize: l_int32, leadspace: l_int32, linechars: l_int32, addquotes: l_int32, poutsize: [*c]l_int32) [*c]u8;
pub extern fn pixGammaTRC(pixd: ?*PIX, pixs: ?*PIX, gamma: l_float32, minval: l_int32, maxval: l_int32) ?*PIX;
pub extern fn pixGammaTRCMasked(pixd: ?*PIX, pixs: ?*PIX, pixm: ?*PIX, gamma: l_float32, minval: l_int32, maxval: l_int32) ?*PIX;
pub extern fn pixGammaTRCWithAlpha(pixd: ?*PIX, pixs: ?*PIX, gamma: l_float32, minval: l_int32, maxval: l_int32) ?*PIX;
pub extern fn numaGammaTRC(gamma: l_float32, minval: l_int32, maxval: l_int32) ?*NUMA;
pub extern fn pixContrastTRC(pixd: ?*PIX, pixs: ?*PIX, factor: l_float32) ?*PIX;
pub extern fn pixContrastTRCMasked(pixd: ?*PIX, pixs: ?*PIX, pixm: ?*PIX, factor: l_float32) ?*PIX;
pub extern fn numaContrastTRC(factor: l_float32) ?*NUMA;
pub extern fn pixEqualizeTRC(pixd: ?*PIX, pixs: ?*PIX, fract: l_float32, factor: l_int32) ?*PIX;
pub extern fn numaEqualizeTRC(pix: ?*PIX, fract: l_float32, factor: l_int32) ?*NUMA;
pub extern fn pixTRCMap(pixs: ?*PIX, pixm: ?*PIX, na: ?*NUMA) l_int32;
pub extern fn pixTRCMapGeneral(pixs: ?*PIX, pixm: ?*PIX, nar: ?*NUMA, nag: ?*NUMA, nab: ?*NUMA) l_int32;
pub extern fn pixUnsharpMasking(pixs: ?*PIX, halfwidth: l_int32, fract: l_float32) ?*PIX;
pub extern fn pixUnsharpMaskingGray(pixs: ?*PIX, halfwidth: l_int32, fract: l_float32) ?*PIX;
pub extern fn pixUnsharpMaskingFast(pixs: ?*PIX, halfwidth: l_int32, fract: l_float32, direction: l_int32) ?*PIX;
pub extern fn pixUnsharpMaskingGrayFast(pixs: ?*PIX, halfwidth: l_int32, fract: l_float32, direction: l_int32) ?*PIX;
pub extern fn pixUnsharpMaskingGray1D(pixs: ?*PIX, halfwidth: l_int32, fract: l_float32, direction: l_int32) ?*PIX;
pub extern fn pixUnsharpMaskingGray2D(pixs: ?*PIX, halfwidth: l_int32, fract: l_float32) ?*PIX;
pub extern fn pixModifyHue(pixd: ?*PIX, pixs: ?*PIX, fract: l_float32) ?*PIX;
pub extern fn pixModifySaturation(pixd: ?*PIX, pixs: ?*PIX, fract: l_float32) ?*PIX;
pub extern fn pixMeasureSaturation(pixs: ?*PIX, factor: l_int32, psat: [*c]l_float32) l_int32;
pub extern fn pixModifyBrightness(pixd: ?*PIX, pixs: ?*PIX, fract: l_float32) ?*PIX;
pub extern fn pixMosaicColorShiftRGB(pixs: ?*PIX, roff: l_float32, goff: l_float32, boff: l_float32, delta: l_float32, nincr: l_int32) ?*PIX;
pub extern fn pixColorShiftRGB(pixs: ?*PIX, rfract: l_float32, gfract: l_float32, bfract: l_float32) ?*PIX;
pub extern fn pixDarkenGray(pixd: ?*PIX, pixs: ?*PIX, thresh: l_int32, satlimit: l_int32) ?*PIX;
pub extern fn pixMultConstantColor(pixs: ?*PIX, rfact: l_float32, gfact: l_float32, bfact: l_float32) ?*PIX;
pub extern fn pixMultMatrixColor(pixs: ?*PIX, kel: [*c]L_KERNEL) ?*PIX;
pub extern fn pixHalfEdgeByBandpass(pixs: ?*PIX, sm1h: l_int32, sm1v: l_int32, sm2h: l_int32, sm2v: l_int32) ?*PIX;
pub extern fn fhmtautogen(sela: [*c]SELA, fileindex: l_int32, filename: [*c]const u8) l_ok;
pub extern fn fhmtautogen1(sela: [*c]SELA, fileindex: l_int32, filename: [*c]const u8) l_ok;
pub extern fn fhmtautogen2(sela: [*c]SELA, fileindex: l_int32, filename: [*c]const u8) l_ok;
pub extern fn pixHMTDwa_1(pixd: ?*PIX, pixs: ?*PIX, selname: [*c]const u8) ?*PIX;
pub extern fn pixFHMTGen_1(pixd: ?*PIX, pixs: ?*PIX, selname: [*c]const u8) ?*PIX;
pub extern fn fhmtgen_low_1(datad: [*c]l_uint32, w: l_int32, h: l_int32, wpld: l_int32, datas: [*c]l_uint32, wpls: l_int32, index: l_int32) l_int32;
pub extern fn pixItalicWords(pixs: ?*PIX, boxaw: ?*BOXA, pixw: ?*PIX, pboxa: [*c]?*BOXA, debugflag: l_int32) l_ok;
pub extern fn pixOrientCorrect(pixs: ?*PIX, minupconf: l_float32, minratio: l_float32, pupconf: [*c]l_float32, pleftconf: [*c]l_float32, protation: [*c]l_int32, debug: l_int32) ?*PIX;
pub extern fn pixOrientDetect(pixs: ?*PIX, pupconf: [*c]l_float32, pleftconf: [*c]l_float32, mincount: l_int32, debug: l_int32) l_ok;
pub extern fn makeOrientDecision(upconf: l_float32, leftconf: l_float32, minupconf: l_float32, minratio: l_float32, porient: [*c]l_int32, debug: l_int32) l_ok;
pub extern fn pixUpDownDetect(pixs: ?*PIX, pconf: [*c]l_float32, mincount: l_int32, npixels: l_int32, debug: l_int32) l_ok;
pub extern fn pixMirrorDetect(pixs: ?*PIX, pconf: [*c]l_float32, mincount: l_int32, debug: l_int32) l_ok;
pub extern fn fmorphautogen(sela: [*c]SELA, fileindex: l_int32, filename: [*c]const u8) l_ok;
pub extern fn fmorphautogen1(sela: [*c]SELA, fileindex: l_int32, filename: [*c]const u8) l_ok;
pub extern fn fmorphautogen2(sela: [*c]SELA, fileindex: l_int32, filename: [*c]const u8) l_int32;
pub extern fn pixMorphDwa_1(pixd: ?*PIX, pixs: ?*PIX, operation: l_int32, selname: [*c]u8) ?*PIX;
pub extern fn pixFMorphopGen_1(pixd: ?*PIX, pixs: ?*PIX, operation: l_int32, selname: [*c]u8) ?*PIX;
pub extern fn fmorphopgen_low_1(datad: [*c]l_uint32, w: l_int32, h: l_int32, wpld: l_int32, datas: [*c]l_uint32, wpls: l_int32, index: l_int32) l_int32;
pub extern fn fpixCreate(width: l_int32, height: l_int32) ?*FPIX;
pub extern fn fpixCreateTemplate(fpixs: ?*FPIX) ?*FPIX;
pub extern fn fpixClone(fpix: ?*FPIX) ?*FPIX;
pub extern fn fpixCopy(fpixs: ?*FPIX) ?*FPIX;
pub extern fn fpixDestroy(pfpix: [*c]?*FPIX) void;
pub extern fn fpixGetDimensions(fpix: ?*FPIX, pw: [*c]l_int32, ph: [*c]l_int32) l_ok;
pub extern fn fpixSetDimensions(fpix: ?*FPIX, w: l_int32, h: l_int32) l_ok;
pub extern fn fpixGetWpl(fpix: ?*FPIX) l_int32;
pub extern fn fpixSetWpl(fpix: ?*FPIX, wpl: l_int32) l_ok;
pub extern fn fpixGetResolution(fpix: ?*FPIX, pxres: [*c]l_int32, pyres: [*c]l_int32) l_ok;
pub extern fn fpixSetResolution(fpix: ?*FPIX, xres: l_int32, yres: l_int32) l_ok;
pub extern fn fpixCopyResolution(fpixd: ?*FPIX, fpixs: ?*FPIX) l_ok;
pub extern fn fpixGetData(fpix: ?*FPIX) [*c]l_float32;
pub extern fn fpixSetData(fpix: ?*FPIX, data: [*c]l_float32) l_ok;
pub extern fn fpixGetPixel(fpix: ?*FPIX, x: l_int32, y: l_int32, pval: [*c]l_float32) l_ok;
pub extern fn fpixSetPixel(fpix: ?*FPIX, x: l_int32, y: l_int32, val: l_float32) l_ok;
pub extern fn fpixaCreate(n: l_int32) ?*FPIXA;
pub extern fn fpixaCopy(fpixa: ?*FPIXA, copyflag: l_int32) ?*FPIXA;
pub extern fn fpixaDestroy(pfpixa: [*c]?*FPIXA) void;
pub extern fn fpixaAddFPix(fpixa: ?*FPIXA, fpix: ?*FPIX, copyflag: l_int32) l_ok;
pub extern fn fpixaGetCount(fpixa: ?*FPIXA) l_int32;
pub extern fn fpixaGetFPix(fpixa: ?*FPIXA, index: l_int32, accesstype: l_int32) ?*FPIX;
pub extern fn fpixaGetFPixDimensions(fpixa: ?*FPIXA, index: l_int32, pw: [*c]l_int32, ph: [*c]l_int32) l_ok;
pub extern fn fpixaGetData(fpixa: ?*FPIXA, index: l_int32) [*c]l_float32;
pub extern fn fpixaGetPixel(fpixa: ?*FPIXA, index: l_int32, x: l_int32, y: l_int32, pval: [*c]l_float32) l_ok;
pub extern fn fpixaSetPixel(fpixa: ?*FPIXA, index: l_int32, x: l_int32, y: l_int32, val: l_float32) l_ok;
pub extern fn dpixCreate(width: l_int32, height: l_int32) ?*DPIX;
pub extern fn dpixCreateTemplate(dpixs: ?*DPIX) ?*DPIX;
pub extern fn dpixClone(dpix: ?*DPIX) ?*DPIX;
pub extern fn dpixCopy(dpixs: ?*DPIX) ?*DPIX;
pub extern fn dpixDestroy(pdpix: [*c]?*DPIX) void;
pub extern fn dpixGetDimensions(dpix: ?*DPIX, pw: [*c]l_int32, ph: [*c]l_int32) l_ok;
pub extern fn dpixSetDimensions(dpix: ?*DPIX, w: l_int32, h: l_int32) l_ok;
pub extern fn dpixGetWpl(dpix: ?*DPIX) l_int32;
pub extern fn dpixSetWpl(dpix: ?*DPIX, wpl: l_int32) l_ok;
pub extern fn dpixGetResolution(dpix: ?*DPIX, pxres: [*c]l_int32, pyres: [*c]l_int32) l_ok;
pub extern fn dpixSetResolution(dpix: ?*DPIX, xres: l_int32, yres: l_int32) l_ok;
pub extern fn dpixCopyResolution(dpixd: ?*DPIX, dpixs: ?*DPIX) l_ok;
pub extern fn dpixGetData(dpix: ?*DPIX) [*c]l_float64;
pub extern fn dpixSetData(dpix: ?*DPIX, data: [*c]l_float64) l_ok;
pub extern fn dpixGetPixel(dpix: ?*DPIX, x: l_int32, y: l_int32, pval: [*c]l_float64) l_ok;
pub extern fn dpixSetPixel(dpix: ?*DPIX, x: l_int32, y: l_int32, val: l_float64) l_ok;
pub extern fn fpixRead(filename: [*c]const u8) ?*FPIX;
pub extern fn fpixReadStream(fp: ?*FILE) ?*FPIX;
pub extern fn fpixReadMem(data: [*c]const l_uint8, size: usize) ?*FPIX;
pub extern fn fpixWrite(filename: [*c]const u8, fpix: ?*FPIX) l_ok;
pub extern fn fpixWriteStream(fp: ?*FILE, fpix: ?*FPIX) l_ok;
pub extern fn fpixWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, fpix: ?*FPIX) l_ok;
pub extern fn fpixEndianByteSwap(fpixd: ?*FPIX, fpixs: ?*FPIX) ?*FPIX;
pub extern fn dpixRead(filename: [*c]const u8) ?*DPIX;
pub extern fn dpixReadStream(fp: ?*FILE) ?*DPIX;
pub extern fn dpixReadMem(data: [*c]const l_uint8, size: usize) ?*DPIX;
pub extern fn dpixWrite(filename: [*c]const u8, dpix: ?*DPIX) l_ok;
pub extern fn dpixWriteStream(fp: ?*FILE, dpix: ?*DPIX) l_ok;
pub extern fn dpixWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, dpix: ?*DPIX) l_ok;
pub extern fn dpixEndianByteSwap(dpixd: ?*DPIX, dpixs: ?*DPIX) ?*DPIX;
pub extern fn fpixPrintStream(fp: ?*FILE, fpix: ?*FPIX, factor: l_int32) l_ok;
pub extern fn pixConvertToFPix(pixs: ?*PIX, ncomps: l_int32) ?*FPIX;
pub extern fn pixConvertToDPix(pixs: ?*PIX, ncomps: l_int32) ?*DPIX;
pub extern fn fpixConvertToPix(fpixs: ?*FPIX, outdepth: l_int32, negvals: l_int32, errorflag: l_int32) ?*PIX;
pub extern fn fpixDisplayMaxDynamicRange(fpixs: ?*FPIX) ?*PIX;
pub extern fn fpixConvertToDPix(fpix: ?*FPIX) ?*DPIX;
pub extern fn dpixConvertToPix(dpixs: ?*DPIX, outdepth: l_int32, negvals: l_int32, errorflag: l_int32) ?*PIX;
pub extern fn dpixConvertToFPix(dpix: ?*DPIX) ?*FPIX;
pub extern fn fpixGetMin(fpix: ?*FPIX, pminval: [*c]l_float32, pxminloc: [*c]l_int32, pyminloc: [*c]l_int32) l_ok;
pub extern fn fpixGetMax(fpix: ?*FPIX, pmaxval: [*c]l_float32, pxmaxloc: [*c]l_int32, pymaxloc: [*c]l_int32) l_ok;
pub extern fn dpixGetMin(dpix: ?*DPIX, pminval: [*c]l_float64, pxminloc: [*c]l_int32, pyminloc: [*c]l_int32) l_ok;
pub extern fn dpixGetMax(dpix: ?*DPIX, pmaxval: [*c]l_float64, pxmaxloc: [*c]l_int32, pymaxloc: [*c]l_int32) l_ok;
pub extern fn fpixScaleByInteger(fpixs: ?*FPIX, factor: l_int32) ?*FPIX;
pub extern fn dpixScaleByInteger(dpixs: ?*DPIX, factor: l_int32) ?*DPIX;
pub extern fn fpixLinearCombination(fpixd: ?*FPIX, fpixs1: ?*FPIX, fpixs2: ?*FPIX, a: l_float32, b: l_float32) ?*FPIX;
pub extern fn fpixAddMultConstant(fpix: ?*FPIX, addc: l_float32, multc: l_float32) l_ok;
pub extern fn dpixLinearCombination(dpixd: ?*DPIX, dpixs1: ?*DPIX, dpixs2: ?*DPIX, a: l_float32, b: l_float32) ?*DPIX;
pub extern fn dpixAddMultConstant(dpix: ?*DPIX, addc: l_float64, multc: l_float64) l_ok;
pub extern fn fpixSetAllArbitrary(fpix: ?*FPIX, inval: l_float32) l_ok;
pub extern fn dpixSetAllArbitrary(dpix: ?*DPIX, inval: l_float64) l_ok;
pub extern fn fpixAddBorder(fpixs: ?*FPIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*FPIX;
pub extern fn fpixRemoveBorder(fpixs: ?*FPIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*FPIX;
pub extern fn fpixAddMirroredBorder(fpixs: ?*FPIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*FPIX;
pub extern fn fpixAddContinuedBorder(fpixs: ?*FPIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*FPIX;
pub extern fn fpixAddSlopeBorder(fpixs: ?*FPIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*FPIX;
pub extern fn fpixRasterop(fpixd: ?*FPIX, dx: l_int32, dy: l_int32, dw: l_int32, dh: l_int32, fpixs: ?*FPIX, sx: l_int32, sy: l_int32) l_ok;
pub extern fn fpixRotateOrth(fpixs: ?*FPIX, quads: l_int32) ?*FPIX;
pub extern fn fpixRotate180(fpixd: ?*FPIX, fpixs: ?*FPIX) ?*FPIX;
pub extern fn fpixRotate90(fpixs: ?*FPIX, direction: l_int32) ?*FPIX;
pub extern fn fpixFlipLR(fpixd: ?*FPIX, fpixs: ?*FPIX) ?*FPIX;
pub extern fn fpixFlipTB(fpixd: ?*FPIX, fpixs: ?*FPIX) ?*FPIX;
pub extern fn fpixAffinePta(fpixs: ?*FPIX, ptad: ?*PTA, ptas: ?*PTA, border: l_int32, inval: l_float32) ?*FPIX;
pub extern fn fpixAffine(fpixs: ?*FPIX, vc: [*c]l_float32, inval: l_float32) ?*FPIX;
pub extern fn fpixProjectivePta(fpixs: ?*FPIX, ptad: ?*PTA, ptas: ?*PTA, border: l_int32, inval: l_float32) ?*FPIX;
pub extern fn fpixProjective(fpixs: ?*FPIX, vc: [*c]l_float32, inval: l_float32) ?*FPIX;
pub extern fn linearInterpolatePixelFloat(datas: [*c]l_float32, w: l_int32, h: l_int32, x: l_float32, y: l_float32, inval: l_float32, pval: [*c]l_float32) l_ok;
pub extern fn fpixThresholdToPix(fpix: ?*FPIX, thresh: l_float32) ?*PIX;
pub extern fn pixComponentFunction(pix: ?*PIX, rnum: l_float32, gnum: l_float32, bnum: l_float32, rdenom: l_float32, gdenom: l_float32, bdenom: l_float32) ?*FPIX;
pub extern fn pixReadStreamGif(fp: ?*FILE) ?*PIX;
pub extern fn pixReadMemGif(cdata: [*c]const l_uint8, size: usize) ?*PIX;
pub extern fn pixWriteStreamGif(fp: ?*FILE, pix: ?*PIX) l_ok;
pub extern fn pixWriteMemGif(pdata: [*c][*c]l_uint8, psize: [*c]usize, pix: ?*PIX) l_ok;
pub extern fn gplotCreate(rootname: [*c]const u8, outformat: l_int32, title: [*c]const u8, xlabel: [*c]const u8, ylabel: [*c]const u8) [*c]GPLOT;
pub extern fn gplotDestroy(pgplot: [*c][*c]GPLOT) void;
pub extern fn gplotAddPlot(gplot: [*c]GPLOT, nax: ?*NUMA, nay: ?*NUMA, plotstyle: l_int32, plotlabel: [*c]const u8) l_ok;
pub extern fn gplotSetScaling(gplot: [*c]GPLOT, scaling: l_int32) l_ok;
pub extern fn gplotMakeOutputPix(gplot: [*c]GPLOT) ?*PIX;
pub extern fn gplotMakeOutput(gplot: [*c]GPLOT) l_ok;
pub extern fn gplotGenCommandFile(gplot: [*c]GPLOT) l_ok;
pub extern fn gplotGenDataFiles(gplot: [*c]GPLOT) l_ok;
pub extern fn gplotSimple1(na: ?*NUMA, outformat: l_int32, outroot: [*c]const u8, title: [*c]const u8) l_ok;
pub extern fn gplotSimple2(na1: ?*NUMA, na2: ?*NUMA, outformat: l_int32, outroot: [*c]const u8, title: [*c]const u8) l_ok;
pub extern fn gplotSimpleN(naa: ?*NUMAA, outformat: l_int32, outroot: [*c]const u8, title: [*c]const u8) l_ok;
pub extern fn gplotSimplePix1(na: ?*NUMA, title: [*c]const u8) ?*PIX;
pub extern fn gplotSimplePix2(na1: ?*NUMA, na2: ?*NUMA, title: [*c]const u8) ?*PIX;
pub extern fn gplotSimplePixN(naa: ?*NUMAA, title: [*c]const u8) ?*PIX;
pub extern fn gplotSimpleXY1(nax: ?*NUMA, nay: ?*NUMA, plotstyle: l_int32, outformat: l_int32, outroot: [*c]const u8, title: [*c]const u8) [*c]GPLOT;
pub extern fn gplotSimpleXY2(nax: ?*NUMA, nay1: ?*NUMA, nay2: ?*NUMA, plotstyle: l_int32, outformat: l_int32, outroot: [*c]const u8, title: [*c]const u8) [*c]GPLOT;
pub extern fn gplotSimpleXYN(nax: ?*NUMA, naay: ?*NUMAA, plotstyle: l_int32, outformat: l_int32, outroot: [*c]const u8, title: [*c]const u8) [*c]GPLOT;
pub extern fn gplotGeneralPix1(na: ?*NUMA, plotstyle: l_int32, rootname: [*c]const u8, title: [*c]const u8, xlabel: [*c]const u8, ylabel: [*c]const u8) ?*PIX;
pub extern fn gplotGeneralPix2(na1: ?*NUMA, na2: ?*NUMA, plotstyle: l_int32, rootname: [*c]const u8, title: [*c]const u8, xlabel: [*c]const u8, ylabel: [*c]const u8) ?*PIX;
pub extern fn gplotGeneralPixN(nax: ?*NUMA, naay: ?*NUMAA, plotstyle: l_int32, rootname: [*c]const u8, title: [*c]const u8, xlabel: [*c]const u8, ylabel: [*c]const u8) ?*PIX;
pub extern fn gplotRead(filename: [*c]const u8) [*c]GPLOT;
pub extern fn gplotWrite(filename: [*c]const u8, gplot: [*c]GPLOT) l_ok;
pub extern fn generatePtaLine(x1: l_int32, y1: l_int32, x2: l_int32, y2: l_int32) ?*PTA;
pub extern fn generatePtaWideLine(x1: l_int32, y1: l_int32, x2: l_int32, y2: l_int32, width: l_int32) ?*PTA;
pub extern fn generatePtaBox(box: ?*BOX, width: l_int32) ?*PTA;
pub extern fn generatePtaBoxa(boxa: ?*BOXA, width: l_int32, removedups: l_int32) ?*PTA;
pub extern fn generatePtaHashBox(box: ?*BOX, spacing: l_int32, width: l_int32, orient: l_int32, outline: l_int32) ?*PTA;
pub extern fn generatePtaHashBoxa(boxa: ?*BOXA, spacing: l_int32, width: l_int32, orient: l_int32, outline: l_int32, removedups: l_int32) ?*PTA;
pub extern fn generatePtaaBoxa(boxa: ?*BOXA) ?*PTAA;
pub extern fn generatePtaaHashBoxa(boxa: ?*BOXA, spacing: l_int32, width: l_int32, orient: l_int32, outline: l_int32) ?*PTAA;
pub extern fn generatePtaPolyline(ptas: ?*PTA, width: l_int32, closeflag: l_int32, removedups: l_int32) ?*PTA;
pub extern fn generatePtaGrid(w: l_int32, h: l_int32, nx: l_int32, ny: l_int32, width: l_int32) ?*PTA;
pub extern fn convertPtaLineTo4cc(ptas: ?*PTA) ?*PTA;
pub extern fn generatePtaFilledCircle(radius: l_int32) ?*PTA;
pub extern fn generatePtaFilledSquare(side: l_int32) ?*PTA;
pub extern fn generatePtaLineFromPt(x: l_int32, y: l_int32, length: l_float64, radang: l_float64) ?*PTA;
pub extern fn locatePtRadially(xr: l_int32, yr: l_int32, dist: l_float64, radang: l_float64, px: [*c]l_float64, py: [*c]l_float64) l_ok;
pub extern fn pixRenderPlotFromNuma(ppix: [*c]?*PIX, na: ?*NUMA, plotloc: l_int32, linewidth: l_int32, max: l_int32, color: l_uint32) l_ok;
pub extern fn makePlotPtaFromNuma(na: ?*NUMA, size: l_int32, plotloc: l_int32, linewidth: l_int32, max: l_int32) ?*PTA;
pub extern fn pixRenderPlotFromNumaGen(ppix: [*c]?*PIX, na: ?*NUMA, orient: l_int32, linewidth: l_int32, refpos: l_int32, max: l_int32, drawref: l_int32, color: l_uint32) l_ok;
pub extern fn makePlotPtaFromNumaGen(na: ?*NUMA, orient: l_int32, linewidth: l_int32, refpos: l_int32, max: l_int32, drawref: l_int32) ?*PTA;
pub extern fn pixRenderPta(pix: ?*PIX, pta: ?*PTA, op: l_int32) l_ok;
pub extern fn pixRenderPtaArb(pix: ?*PIX, pta: ?*PTA, rval: l_uint8, gval: l_uint8, bval: l_uint8) l_ok;
pub extern fn pixRenderPtaBlend(pix: ?*PIX, pta: ?*PTA, rval: l_uint8, gval: l_uint8, bval: l_uint8, fract: l_float32) l_ok;
pub extern fn pixRenderLine(pix: ?*PIX, x1: l_int32, y1: l_int32, x2: l_int32, y2: l_int32, width: l_int32, op: l_int32) l_ok;
pub extern fn pixRenderLineArb(pix: ?*PIX, x1: l_int32, y1: l_int32, x2: l_int32, y2: l_int32, width: l_int32, rval: l_uint8, gval: l_uint8, bval: l_uint8) l_ok;
pub extern fn pixRenderLineBlend(pix: ?*PIX, x1: l_int32, y1: l_int32, x2: l_int32, y2: l_int32, width: l_int32, rval: l_uint8, gval: l_uint8, bval: l_uint8, fract: l_float32) l_ok;
pub extern fn pixRenderBox(pix: ?*PIX, box: ?*BOX, width: l_int32, op: l_int32) l_ok;
pub extern fn pixRenderBoxArb(pix: ?*PIX, box: ?*BOX, width: l_int32, rval: l_uint8, gval: l_uint8, bval: l_uint8) l_ok;
pub extern fn pixRenderBoxBlend(pix: ?*PIX, box: ?*BOX, width: l_int32, rval: l_uint8, gval: l_uint8, bval: l_uint8, fract: l_float32) l_ok;
pub extern fn pixRenderBoxa(pix: ?*PIX, boxa: ?*BOXA, width: l_int32, op: l_int32) l_ok;
pub extern fn pixRenderBoxaArb(pix: ?*PIX, boxa: ?*BOXA, width: l_int32, rval: l_uint8, gval: l_uint8, bval: l_uint8) l_ok;
pub extern fn pixRenderBoxaBlend(pix: ?*PIX, boxa: ?*BOXA, width: l_int32, rval: l_uint8, gval: l_uint8, bval: l_uint8, fract: l_float32, removedups: l_int32) l_ok;
pub extern fn pixRenderHashBox(pix: ?*PIX, box: ?*BOX, spacing: l_int32, width: l_int32, orient: l_int32, outline: l_int32, op: l_int32) l_ok;
pub extern fn pixRenderHashBoxArb(pix: ?*PIX, box: ?*BOX, spacing: l_int32, width: l_int32, orient: l_int32, outline: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixRenderHashBoxBlend(pix: ?*PIX, box: ?*BOX, spacing: l_int32, width: l_int32, orient: l_int32, outline: l_int32, rval: l_int32, gval: l_int32, bval: l_int32, fract: l_float32) l_ok;
pub extern fn pixRenderHashMaskArb(pix: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, spacing: l_int32, width: l_int32, orient: l_int32, outline: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixRenderHashBoxa(pix: ?*PIX, boxa: ?*BOXA, spacing: l_int32, width: l_int32, orient: l_int32, outline: l_int32, op: l_int32) l_ok;
pub extern fn pixRenderHashBoxaArb(pix: ?*PIX, boxa: ?*BOXA, spacing: l_int32, width: l_int32, orient: l_int32, outline: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixRenderHashBoxaBlend(pix: ?*PIX, boxa: ?*BOXA, spacing: l_int32, width: l_int32, orient: l_int32, outline: l_int32, rval: l_int32, gval: l_int32, bval: l_int32, fract: l_float32) l_ok;
pub extern fn pixRenderPolyline(pix: ?*PIX, ptas: ?*PTA, width: l_int32, op: l_int32, closeflag: l_int32) l_ok;
pub extern fn pixRenderPolylineArb(pix: ?*PIX, ptas: ?*PTA, width: l_int32, rval: l_uint8, gval: l_uint8, bval: l_uint8, closeflag: l_int32) l_ok;
pub extern fn pixRenderPolylineBlend(pix: ?*PIX, ptas: ?*PTA, width: l_int32, rval: l_uint8, gval: l_uint8, bval: l_uint8, fract: l_float32, closeflag: l_int32, removedups: l_int32) l_ok;
pub extern fn pixRenderGridArb(pix: ?*PIX, nx: l_int32, ny: l_int32, width: l_int32, rval: l_uint8, gval: l_uint8, bval: l_uint8) l_ok;
pub extern fn pixRenderRandomCmapPtaa(pix: ?*PIX, ptaa: ?*PTAA, polyflag: l_int32, width: l_int32, closeflag: l_int32) ?*PIX;
pub extern fn pixRenderPolygon(ptas: ?*PTA, width: l_int32, pxmin: [*c]l_int32, pymin: [*c]l_int32) ?*PIX;
pub extern fn pixFillPolygon(pixs: ?*PIX, pta: ?*PTA, xmin: l_int32, ymin: l_int32) ?*PIX;
pub extern fn pixRenderContours(pixs: ?*PIX, startval: l_int32, incr: l_int32, outdepth: l_int32) ?*PIX;
pub extern fn fpixAutoRenderContours(fpix: ?*FPIX, ncontours: l_int32) ?*PIX;
pub extern fn fpixRenderContours(fpixs: ?*FPIX, incr: l_float32, proxim: l_float32) ?*PIX;
pub extern fn pixGeneratePtaBoundary(pixs: ?*PIX, width: l_int32) ?*PTA;
pub extern fn pixErodeGray(pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixDilateGray(pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixOpenGray(pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixCloseGray(pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixErodeGray3(pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixDilateGray3(pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixOpenGray3(pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixCloseGray3(pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixDitherToBinary(pixs: ?*PIX) ?*PIX;
pub extern fn pixDitherToBinarySpec(pixs: ?*PIX, lowerclip: l_int32, upperclip: l_int32) ?*PIX;
pub extern fn ditherToBinaryLineLow(lined: [*c]l_uint32, w: l_int32, bufs1: [*c]l_uint32, bufs2: [*c]l_uint32, lowerclip: l_int32, upperclip: l_int32, lastlineflag: l_int32) void;
pub extern fn pixThresholdToBinary(pixs: ?*PIX, thresh: l_int32) ?*PIX;
pub extern fn thresholdToBinaryLineLow(lined: [*c]l_uint32, w: l_int32, lines: [*c]l_uint32, d: l_int32, thresh: l_int32) void;
pub extern fn pixVarThresholdToBinary(pixs: ?*PIX, pixg: ?*PIX) ?*PIX;
pub extern fn pixAdaptThresholdToBinary(pixs: ?*PIX, pixm: ?*PIX, gamma: l_float32) ?*PIX;
pub extern fn pixAdaptThresholdToBinaryGen(pixs: ?*PIX, pixm: ?*PIX, gamma: l_float32, blackval: l_int32, whiteval: l_int32, thresh: l_int32) ?*PIX;
pub extern fn pixGenerateMaskByValue(pixs: ?*PIX, val: l_int32, usecmap: l_int32) ?*PIX;
pub extern fn pixGenerateMaskByBand(pixs: ?*PIX, lower: l_int32, upper: l_int32, inband: l_int32, usecmap: l_int32) ?*PIX;
pub extern fn pixDitherTo2bpp(pixs: ?*PIX, cmapflag: l_int32) ?*PIX;
pub extern fn pixDitherTo2bppSpec(pixs: ?*PIX, lowerclip: l_int32, upperclip: l_int32, cmapflag: l_int32) ?*PIX;
pub extern fn pixThresholdTo2bpp(pixs: ?*PIX, nlevels: l_int32, cmapflag: l_int32) ?*PIX;
pub extern fn pixThresholdTo4bpp(pixs: ?*PIX, nlevels: l_int32, cmapflag: l_int32) ?*PIX;
pub extern fn pixThresholdOn8bpp(pixs: ?*PIX, nlevels: l_int32, cmapflag: l_int32) ?*PIX;
pub extern fn pixThresholdGrayArb(pixs: ?*PIX, edgevals: [*c]const u8, outdepth: l_int32, use_average: l_int32, setblack: l_int32, setwhite: l_int32) ?*PIX;
pub extern fn makeGrayQuantIndexTable(nlevels: l_int32) [*c]l_int32;
pub extern fn makeGrayQuantTableArb(na: ?*NUMA, outdepth: l_int32, ptab: [*c][*c]l_int32, pcmap: [*c]?*PIXCMAP) l_ok;
pub extern fn pixGenerateMaskByBand32(pixs: ?*PIX, refval: l_uint32, delm: l_int32, delp: l_int32, fractm: l_float32, fractp: l_float32) ?*PIX;
pub extern fn pixGenerateMaskByDiscr32(pixs: ?*PIX, refval1: l_uint32, refval2: l_uint32, distflag: l_int32) ?*PIX;
pub extern fn pixGrayQuantFromHisto(pixd: ?*PIX, pixs: ?*PIX, pixm: ?*PIX, minfract: l_float32, maxsize: l_int32) ?*PIX;
pub extern fn pixGrayQuantFromCmap(pixs: ?*PIX, cmap: ?*PIXCMAP, mindepth: l_int32) ?*PIX;
pub extern fn l_hmapCreate(ninit: l_int32, maxocc: l_int32) [*c]L_HASHMAP;
pub extern fn l_hmapDestroy(phmap: [*c][*c]L_HASHMAP) void;
pub extern fn l_hmapLookup(hmap: [*c]L_HASHMAP, key: l_uint64, val: l_uint64, op: l_int32) [*c]L_HASHITEM;
pub extern fn l_hmapRehash(hmap: [*c]L_HASHMAP) l_ok;
pub extern fn lheapCreate(n: l_int32, direction: l_int32) [*c]L_HEAP;
pub extern fn lheapDestroy(plh: [*c][*c]L_HEAP, freeflag: l_int32) void;
pub extern fn lheapAdd(lh: [*c]L_HEAP, item: ?*anyopaque) l_ok;
pub extern fn lheapRemove(lh: [*c]L_HEAP) ?*anyopaque;
pub extern fn lheapGetCount(lh: [*c]L_HEAP) l_int32;
pub extern fn lheapGetElement(lh: [*c]L_HEAP, index: l_int32) ?*anyopaque;
pub extern fn lheapSort(lh: [*c]L_HEAP) l_ok;
pub extern fn lheapSortStrictOrder(lh: [*c]L_HEAP) l_ok;
pub extern fn lheapPrint(fp: ?*FILE, lh: [*c]L_HEAP) l_ok;
pub extern fn jbRankHausInit(components: l_int32, maxwidth: l_int32, maxheight: l_int32, size: l_int32, rank: l_float32) [*c]JBCLASSER;
pub extern fn jbCorrelationInit(components: l_int32, maxwidth: l_int32, maxheight: l_int32, thresh: l_float32, weightfactor: l_float32) [*c]JBCLASSER;
pub extern fn jbCorrelationInitWithoutComponents(components: l_int32, maxwidth: l_int32, maxheight: l_int32, thresh: l_float32, weightfactor: l_float32) [*c]JBCLASSER;
pub extern fn jbAddPages(classer: [*c]JBCLASSER, safiles: ?*SARRAY) l_ok;
pub extern fn jbAddPage(classer: [*c]JBCLASSER, pixs: ?*PIX) l_ok;
pub extern fn jbAddPageComponents(classer: [*c]JBCLASSER, pixs: ?*PIX, boxas: ?*BOXA, pixas: ?*PIXA) l_ok;
pub extern fn jbClassifyRankHaus(classer: [*c]JBCLASSER, boxa: ?*BOXA, pixas: ?*PIXA) l_ok;
pub extern fn pixHaustest(pix1: ?*PIX, pix2: ?*PIX, pix3: ?*PIX, pix4: ?*PIX, delx: l_float32, dely: l_float32, maxdiffw: l_int32, maxdiffh: l_int32) l_int32;
pub extern fn pixRankHaustest(pix1: ?*PIX, pix2: ?*PIX, pix3: ?*PIX, pix4: ?*PIX, delx: l_float32, dely: l_float32, maxdiffw: l_int32, maxdiffh: l_int32, area1: l_int32, area3: l_int32, rank: l_float32, tab8: [*c]l_int32) l_int32;
pub extern fn jbClassifyCorrelation(classer: [*c]JBCLASSER, boxa: ?*BOXA, pixas: ?*PIXA) l_ok;
pub extern fn jbGetComponents(pixs: ?*PIX, components: l_int32, maxwidth: l_int32, maxheight: l_int32, pboxad: [*c]?*BOXA, ppixad: [*c]?*PIXA) l_ok;
pub extern fn pixWordMaskByDilation(pixs: ?*PIX, ppixm: [*c]?*PIX, psize: [*c]l_int32, pixadb: ?*PIXA) l_ok;
pub extern fn pixWordBoxesByDilation(pixs: ?*PIX, minwidth: l_int32, minheight: l_int32, maxwidth: l_int32, maxheight: l_int32, pboxa: [*c]?*BOXA, psize: [*c]l_int32, pixadb: ?*PIXA) l_ok;
pub extern fn jbAccumulateComposites(pixaa: ?*PIXAA, pna: [*c]?*NUMA, pptat: [*c]?*PTA) ?*PIXA;
pub extern fn jbTemplatesFromComposites(pixac: ?*PIXA, na: ?*NUMA) ?*PIXA;
pub extern fn jbClasserCreate(method: l_int32, components: l_int32) [*c]JBCLASSER;
pub extern fn jbClasserDestroy(pclasser: [*c][*c]JBCLASSER) void;
pub extern fn jbDataSave(classer: [*c]JBCLASSER) [*c]JBDATA;
pub extern fn jbDataDestroy(pdata: [*c][*c]JBDATA) void;
pub extern fn jbDataWrite(rootout: [*c]const u8, jbdata: [*c]JBDATA) l_ok;
pub extern fn jbDataRead(rootname: [*c]const u8) [*c]JBDATA;
pub extern fn jbDataRender(data: [*c]JBDATA, debugflag: l_int32) ?*PIXA;
pub extern fn jbGetULCorners(classer: [*c]JBCLASSER, pixs: ?*PIX, boxa: ?*BOXA) l_ok;
pub extern fn jbGetLLCorners(classer: [*c]JBCLASSER) l_ok;
pub extern fn readHeaderJp2k(filename: [*c]const u8, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, pcodec: [*c]l_int32) l_ok;
pub extern fn freadHeaderJp2k(fp: ?*FILE, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, pcodec: [*c]l_int32) l_ok;
pub extern fn readHeaderMemJp2k(data: [*c]const l_uint8, size: usize, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, pcodec: [*c]l_int32) l_ok;
pub extern fn fgetJp2kResolution(fp: ?*FILE, pxres: [*c]l_int32, pyres: [*c]l_int32) l_int32;
pub extern fn readResolutionMemJp2k(data: [*c]const l_uint8, nbytes: usize, pxres: [*c]l_int32, pyres: [*c]l_int32) l_ok;
pub extern fn pixReadJp2k(filename: [*c]const u8, reduction: l_uint32, box: ?*BOX, hint: l_int32, debug: l_int32) ?*PIX;
pub extern fn pixReadStreamJp2k(fp: ?*FILE, reduction: l_uint32, box: ?*BOX, hint: l_int32, debug: l_int32) ?*PIX;
pub extern fn pixWriteJp2k(filename: [*c]const u8, pix: ?*PIX, quality: l_int32, nlevels: l_int32, hint: l_int32, debug: l_int32) l_ok;
pub extern fn pixWriteStreamJp2k(fp: ?*FILE, pix: ?*PIX, quality: l_int32, nlevels: l_int32, codec: l_int32, hint: l_int32, debug: l_int32) l_ok;
pub extern fn pixReadMemJp2k(data: [*c]const l_uint8, size: usize, reduction: l_uint32, box: ?*BOX, hint: l_int32, debug: l_int32) ?*PIX;
pub extern fn pixWriteMemJp2k(pdata: [*c][*c]l_uint8, psize: [*c]usize, pix: ?*PIX, quality: l_int32, nlevels: l_int32, hint: l_int32, debug: l_int32) l_ok;
pub extern fn pixReadJpeg(filename: [*c]const u8, cmapflag: l_int32, reduction: l_int32, pnwarn: [*c]l_int32, hint: l_int32) ?*PIX;
pub extern fn pixReadStreamJpeg(fp: ?*FILE, cmapflag: l_int32, reduction: l_int32, pnwarn: [*c]l_int32, hint: l_int32) ?*PIX;
pub extern fn readHeaderJpeg(filename: [*c]const u8, pw: [*c]l_int32, ph: [*c]l_int32, pspp: [*c]l_int32, pycck: [*c]l_int32, pcmyk: [*c]l_int32) l_ok;
pub extern fn freadHeaderJpeg(fp: ?*FILE, pw: [*c]l_int32, ph: [*c]l_int32, pspp: [*c]l_int32, pycck: [*c]l_int32, pcmyk: [*c]l_int32) l_ok;
pub extern fn fgetJpegResolution(fp: ?*FILE, pxres: [*c]l_int32, pyres: [*c]l_int32) l_int32;
pub extern fn fgetJpegComment(fp: ?*FILE, pcomment: [*c][*c]l_uint8) l_int32;
pub extern fn pixWriteJpeg(filename: [*c]const u8, pix: ?*PIX, quality: l_int32, progressive: l_int32) l_ok;
pub extern fn pixWriteStreamJpeg(fp: ?*FILE, pixs: ?*PIX, quality: l_int32, progressive: l_int32) l_ok;
pub extern fn pixReadMemJpeg(data: [*c]const l_uint8, size: usize, cmflag: l_int32, reduction: l_int32, pnwarn: [*c]l_int32, hint: l_int32) ?*PIX;
pub extern fn readHeaderMemJpeg(data: [*c]const l_uint8, size: usize, pw: [*c]l_int32, ph: [*c]l_int32, pspp: [*c]l_int32, pycck: [*c]l_int32, pcmyk: [*c]l_int32) l_ok;
pub extern fn readResolutionMemJpeg(data: [*c]const l_uint8, size: usize, pxres: [*c]l_int32, pyres: [*c]l_int32) l_ok;
pub extern fn pixWriteMemJpeg(pdata: [*c][*c]l_uint8, psize: [*c]usize, pix: ?*PIX, quality: l_int32, progressive: l_int32) l_ok;
pub extern fn pixSetChromaSampling(pix: ?*PIX, sampling: l_int32) l_ok;
pub extern fn kernelCreate(height: l_int32, width: l_int32) [*c]L_KERNEL;
pub extern fn kernelDestroy(pkel: [*c][*c]L_KERNEL) void;
pub extern fn kernelCopy(kels: [*c]L_KERNEL) [*c]L_KERNEL;
pub extern fn kernelGetElement(kel: [*c]L_KERNEL, row: l_int32, col: l_int32, pval: [*c]l_float32) l_ok;
pub extern fn kernelSetElement(kel: [*c]L_KERNEL, row: l_int32, col: l_int32, val: l_float32) l_ok;
pub extern fn kernelGetParameters(kel: [*c]L_KERNEL, psy: [*c]l_int32, psx: [*c]l_int32, pcy: [*c]l_int32, pcx: [*c]l_int32) l_ok;
pub extern fn kernelSetOrigin(kel: [*c]L_KERNEL, cy: l_int32, cx: l_int32) l_ok;
pub extern fn kernelGetSum(kel: [*c]L_KERNEL, psum: [*c]l_float32) l_ok;
pub extern fn kernelGetMinMax(kel: [*c]L_KERNEL, pmin: [*c]l_float32, pmax: [*c]l_float32) l_ok;
pub extern fn kernelNormalize(kels: [*c]L_KERNEL, normsum: l_float32) [*c]L_KERNEL;
pub extern fn kernelInvert(kels: [*c]L_KERNEL) [*c]L_KERNEL;
pub extern fn create2dFloatArray(sy: l_int32, sx: l_int32) [*c][*c]l_float32;
pub extern fn kernelRead(fname: [*c]const u8) [*c]L_KERNEL;
pub extern fn kernelReadStream(fp: ?*FILE) [*c]L_KERNEL;
pub extern fn kernelWrite(fname: [*c]const u8, kel: [*c]L_KERNEL) l_ok;
pub extern fn kernelWriteStream(fp: ?*FILE, kel: [*c]L_KERNEL) l_ok;
pub extern fn kernelCreateFromString(h: l_int32, w: l_int32, cy: l_int32, cx: l_int32, kdata: [*c]const u8) [*c]L_KERNEL;
pub extern fn kernelCreateFromFile(filename: [*c]const u8) [*c]L_KERNEL;
pub extern fn kernelCreateFromPix(pix: ?*PIX, cy: l_int32, cx: l_int32) [*c]L_KERNEL;
pub extern fn kernelDisplayInPix(kel: [*c]L_KERNEL, size: l_int32, gthick: l_int32) ?*PIX;
pub extern fn parseStringForNumbers(str: [*c]const u8, seps: [*c]const u8) ?*NUMA;
pub extern fn makeFlatKernel(height: l_int32, width: l_int32, cy: l_int32, cx: l_int32) [*c]L_KERNEL;
pub extern fn makeGaussianKernel(halfh: l_int32, halfw: l_int32, stdev: l_float32, max: l_float32) [*c]L_KERNEL;
pub extern fn makeGaussianKernelSep(halfh: l_int32, halfw: l_int32, stdev: l_float32, max: l_float32, pkelx: [*c][*c]L_KERNEL, pkely: [*c][*c]L_KERNEL) l_ok;
pub extern fn makeDoGKernel(halfh: l_int32, halfw: l_int32, stdev: l_float32, ratio: l_float32) [*c]L_KERNEL;
pub extern fn getImagelibVersions() [*c]u8;
pub extern fn listDestroy(phead: [*c][*c]DLLIST) void;
pub extern fn listAddToHead(phead: [*c][*c]DLLIST, data: ?*anyopaque) l_ok;
pub extern fn listAddToTail(phead: [*c][*c]DLLIST, ptail: [*c][*c]DLLIST, data: ?*anyopaque) l_ok;
pub extern fn listInsertBefore(phead: [*c][*c]DLLIST, elem: [*c]DLLIST, data: ?*anyopaque) l_ok;
pub extern fn listInsertAfter(phead: [*c][*c]DLLIST, elem: [*c]DLLIST, data: ?*anyopaque) l_ok;
pub extern fn listRemoveElement(phead: [*c][*c]DLLIST, elem: [*c]DLLIST) ?*anyopaque;
pub extern fn listRemoveFromHead(phead: [*c][*c]DLLIST) ?*anyopaque;
pub extern fn listRemoveFromTail(phead: [*c][*c]DLLIST, ptail: [*c][*c]DLLIST) ?*anyopaque;
pub extern fn listFindElement(head: [*c]DLLIST, data: ?*anyopaque) [*c]DLLIST;
pub extern fn listFindTail(head: [*c]DLLIST) [*c]DLLIST;
pub extern fn listGetCount(head: [*c]DLLIST) l_int32;
pub extern fn listReverse(phead: [*c][*c]DLLIST) l_ok;
pub extern fn listJoin(phead1: [*c][*c]DLLIST, phead2: [*c][*c]DLLIST) l_ok;
pub extern fn l_amapCreate(keytype: l_int32) [*c]L_AMAP;
pub extern fn l_amapFind(m: [*c]L_AMAP, key: RB_TYPE) [*c]RB_TYPE;
pub extern fn l_amapInsert(m: [*c]L_AMAP, key: RB_TYPE, value: RB_TYPE) void;
pub extern fn l_amapDelete(m: [*c]L_AMAP, key: RB_TYPE) void;
pub extern fn l_amapDestroy(pm: [*c][*c]L_AMAP) void;
pub extern fn l_amapGetFirst(m: [*c]L_AMAP) [*c]L_AMAP_NODE;
pub extern fn l_amapGetNext(n: [*c]L_AMAP_NODE) [*c]L_AMAP_NODE;
pub extern fn l_amapGetLast(m: [*c]L_AMAP) [*c]L_AMAP_NODE;
pub extern fn l_amapGetPrev(n: [*c]L_AMAP_NODE) [*c]L_AMAP_NODE;
pub extern fn l_amapSize(m: [*c]L_AMAP) l_int32;
pub extern fn l_asetCreate(keytype: l_int32) [*c]L_ASET;
pub extern fn l_asetFind(s: [*c]L_ASET, key: RB_TYPE) [*c]RB_TYPE;
pub extern fn l_asetInsert(s: [*c]L_ASET, key: RB_TYPE) void;
pub extern fn l_asetDelete(s: [*c]L_ASET, key: RB_TYPE) void;
pub extern fn l_asetDestroy(ps: [*c][*c]L_ASET) void;
pub extern fn l_asetGetFirst(s: [*c]L_ASET) [*c]L_ASET_NODE;
pub extern fn l_asetGetNext(n: [*c]L_ASET_NODE) [*c]L_ASET_NODE;
pub extern fn l_asetGetLast(s: [*c]L_ASET) [*c]L_ASET_NODE;
pub extern fn l_asetGetPrev(n: [*c]L_ASET_NODE) [*c]L_ASET_NODE;
pub extern fn l_asetSize(s: [*c]L_ASET) l_int32;
pub extern fn generateBinaryMaze(w: l_int32, h: l_int32, xi: l_int32, yi: l_int32, wallps: l_float32, ranis: l_float32) ?*PIX;
pub extern fn pixSearchBinaryMaze(pixs: ?*PIX, xi: l_int32, yi: l_int32, xf: l_int32, yf: l_int32, ppixd: [*c]?*PIX) ?*PTA;
pub extern fn pixSearchGrayMaze(pixs: ?*PIX, xi: l_int32, yi: l_int32, xf: l_int32, yf: l_int32, ppixd: [*c]?*PIX) ?*PTA;
pub extern fn pixDilate(pixd: ?*PIX, pixs: ?*PIX, sel: [*c]SEL) ?*PIX;
pub extern fn pixErode(pixd: ?*PIX, pixs: ?*PIX, sel: [*c]SEL) ?*PIX;
pub extern fn pixHMT(pixd: ?*PIX, pixs: ?*PIX, sel: [*c]SEL) ?*PIX;
pub extern fn pixOpen(pixd: ?*PIX, pixs: ?*PIX, sel: [*c]SEL) ?*PIX;
pub extern fn pixClose(pixd: ?*PIX, pixs: ?*PIX, sel: [*c]SEL) ?*PIX;
pub extern fn pixCloseSafe(pixd: ?*PIX, pixs: ?*PIX, sel: [*c]SEL) ?*PIX;
pub extern fn pixOpenGeneralized(pixd: ?*PIX, pixs: ?*PIX, sel: [*c]SEL) ?*PIX;
pub extern fn pixCloseGeneralized(pixd: ?*PIX, pixs: ?*PIX, sel: [*c]SEL) ?*PIX;
pub extern fn pixDilateBrick(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixErodeBrick(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixOpenBrick(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixCloseBrick(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixCloseSafeBrick(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn selectComposableSels(size: l_int32, direction: l_int32, psel1: [*c][*c]SEL, psel2: [*c][*c]SEL) l_int32;
pub extern fn selectComposableSizes(size: l_int32, pfactor1: [*c]l_int32, pfactor2: [*c]l_int32) l_ok;
pub extern fn pixDilateCompBrick(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixErodeCompBrick(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixOpenCompBrick(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixCloseCompBrick(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixCloseSafeCompBrick(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn resetMorphBoundaryCondition(bc: l_int32) void;
pub extern fn getMorphBorderPixelColor(@"type": l_int32, depth: l_int32) l_uint32;
pub extern fn pixExtractBoundary(pixs: ?*PIX, @"type": l_int32) ?*PIX;
pub extern fn pixMorphSequenceMasked(pixs: ?*PIX, pixm: ?*PIX, sequence: [*c]const u8, dispsep: l_int32) ?*PIX;
pub extern fn pixMorphSequenceByComponent(pixs: ?*PIX, sequence: [*c]const u8, connectivity: l_int32, minw: l_int32, minh: l_int32, pboxa: [*c]?*BOXA) ?*PIX;
pub extern fn pixaMorphSequenceByComponent(pixas: ?*PIXA, sequence: [*c]const u8, minw: l_int32, minh: l_int32) ?*PIXA;
pub extern fn pixMorphSequenceByRegion(pixs: ?*PIX, pixm: ?*PIX, sequence: [*c]const u8, connectivity: l_int32, minw: l_int32, minh: l_int32, pboxa: [*c]?*BOXA) ?*PIX;
pub extern fn pixaMorphSequenceByRegion(pixs: ?*PIX, pixam: ?*PIXA, sequence: [*c]const u8, minw: l_int32, minh: l_int32) ?*PIXA;
pub extern fn pixUnionOfMorphOps(pixs: ?*PIX, sela: [*c]SELA, @"type": l_int32) ?*PIX;
pub extern fn pixIntersectionOfMorphOps(pixs: ?*PIX, sela: [*c]SELA, @"type": l_int32) ?*PIX;
pub extern fn pixSelectiveConnCompFill(pixs: ?*PIX, connectivity: l_int32, minw: l_int32, minh: l_int32) ?*PIX;
pub extern fn pixRemoveMatchedPattern(pixs: ?*PIX, pixp: ?*PIX, pixe: ?*PIX, x0: l_int32, y0: l_int32, dsize: l_int32) l_ok;
pub extern fn pixDisplayMatchedPattern(pixs: ?*PIX, pixp: ?*PIX, pixe: ?*PIX, x0: l_int32, y0: l_int32, color: l_uint32, scale: l_float32, nlevels: l_int32) ?*PIX;
pub extern fn pixaExtendByMorph(pixas: ?*PIXA, @"type": l_int32, niters: l_int32, sel: [*c]SEL, include: l_int32) ?*PIXA;
pub extern fn pixaExtendByScaling(pixas: ?*PIXA, nasc: ?*NUMA, @"type": l_int32, include: l_int32) ?*PIXA;
pub extern fn pixSeedfillMorph(pixs: ?*PIX, pixm: ?*PIX, maxiters: l_int32, connectivity: l_int32) ?*PIX;
pub extern fn pixRunHistogramMorph(pixs: ?*PIX, runtype: l_int32, direction: l_int32, maxsize: l_int32) ?*NUMA;
pub extern fn pixTophat(pixs: ?*PIX, hsize: l_int32, vsize: l_int32, @"type": l_int32) ?*PIX;
pub extern fn pixHDome(pixs: ?*PIX, height: l_int32, connectivity: l_int32) ?*PIX;
pub extern fn pixFastTophat(pixs: ?*PIX, xsize: l_int32, ysize: l_int32, @"type": l_int32) ?*PIX;
pub extern fn pixMorphGradient(pixs: ?*PIX, hsize: l_int32, vsize: l_int32, smoothing: l_int32) ?*PIX;
pub extern fn pixaCentroids(pixa: ?*PIXA) ?*PTA;
pub extern fn pixCentroid(pix: ?*PIX, centtab: [*c]l_int32, sumtab: [*c]l_int32, pxave: [*c]l_float32, pyave: [*c]l_float32) l_ok;
pub extern fn pixDilateBrickDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixErodeBrickDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixOpenBrickDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixCloseBrickDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixDilateCompBrickDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixErodeCompBrickDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixOpenCompBrickDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixCloseCompBrickDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixDilateCompBrickExtendDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixErodeCompBrickExtendDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixOpenCompBrickExtendDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn pixCloseCompBrickExtendDwa(pixd: ?*PIX, pixs: ?*PIX, hsize: l_int32, vsize: l_int32) ?*PIX;
pub extern fn getExtendedCompositeParameters(size: l_int32, pn: [*c]l_int32, pextra: [*c]l_int32, pactualsize: [*c]l_int32) l_ok;
pub extern fn pixMorphSequence(pixs: ?*PIX, sequence: [*c]const u8, dispsep: l_int32) ?*PIX;
pub extern fn pixMorphCompSequence(pixs: ?*PIX, sequence: [*c]const u8, dispsep: l_int32) ?*PIX;
pub extern fn pixMorphSequenceDwa(pixs: ?*PIX, sequence: [*c]const u8, dispsep: l_int32) ?*PIX;
pub extern fn pixMorphCompSequenceDwa(pixs: ?*PIX, sequence: [*c]const u8, dispsep: l_int32) ?*PIX;
pub extern fn morphSequenceVerify(sa: ?*SARRAY) l_int32;
pub extern fn pixGrayMorphSequence(pixs: ?*PIX, sequence: [*c]const u8, dispsep: l_int32, dispy: l_int32) ?*PIX;
pub extern fn pixColorMorphSequence(pixs: ?*PIX, sequence: [*c]const u8, dispsep: l_int32, dispy: l_int32) ?*PIX;
pub extern fn numaCreate(n: l_int32) ?*NUMA;
pub extern fn numaCreateFromIArray(iarray: [*c]l_int32, size: l_int32) ?*NUMA;
pub extern fn numaCreateFromFArray(farray: [*c]l_float32, size: l_int32, copyflag: l_int32) ?*NUMA;
pub extern fn numaCreateFromString(str: [*c]const u8) ?*NUMA;
pub extern fn numaDestroy(pna: [*c]?*NUMA) void;
pub extern fn numaCopy(na: ?*NUMA) ?*NUMA;
pub extern fn numaClone(na: ?*NUMA) ?*NUMA;
pub extern fn numaEmpty(na: ?*NUMA) l_ok;
pub extern fn numaAddNumber(na: ?*NUMA, val: l_float32) l_ok;
pub extern fn numaInsertNumber(na: ?*NUMA, index: l_int32, val: l_float32) l_ok;
pub extern fn numaRemoveNumber(na: ?*NUMA, index: l_int32) l_ok;
pub extern fn numaReplaceNumber(na: ?*NUMA, index: l_int32, val: l_float32) l_ok;
pub extern fn numaGetCount(na: ?*NUMA) l_int32;
pub extern fn numaSetCount(na: ?*NUMA, newcount: l_int32) l_ok;
pub extern fn numaGetFValue(na: ?*NUMA, index: l_int32, pval: [*c]l_float32) l_ok;
pub extern fn numaGetIValue(na: ?*NUMA, index: l_int32, pival: [*c]l_int32) l_ok;
pub extern fn numaSetValue(na: ?*NUMA, index: l_int32, val: l_float32) l_ok;
pub extern fn numaShiftValue(na: ?*NUMA, index: l_int32, diff: l_float32) l_ok;
pub extern fn numaGetIArray(na: ?*NUMA) [*c]l_int32;
pub extern fn numaGetFArray(na: ?*NUMA, copyflag: l_int32) [*c]l_float32;
pub extern fn numaGetParameters(na: ?*NUMA, pstartx: [*c]l_float32, pdelx: [*c]l_float32) l_ok;
pub extern fn numaSetParameters(na: ?*NUMA, startx: l_float32, delx: l_float32) l_ok;
pub extern fn numaCopyParameters(nad: ?*NUMA, nas: ?*NUMA) l_ok;
pub extern fn numaConvertToSarray(na: ?*NUMA, size1: l_int32, size2: l_int32, addzeros: l_int32, @"type": l_int32) ?*SARRAY;
pub extern fn numaRead(filename: [*c]const u8) ?*NUMA;
pub extern fn numaReadStream(fp: ?*FILE) ?*NUMA;
pub extern fn numaReadMem(data: [*c]const l_uint8, size: usize) ?*NUMA;
pub extern fn numaWriteDebug(filename: [*c]const u8, na: ?*NUMA) l_ok;
pub extern fn numaWrite(filename: [*c]const u8, na: ?*NUMA) l_ok;
pub extern fn numaWriteStream(fp: ?*FILE, na: ?*NUMA) l_ok;
pub extern fn numaWriteStderr(na: ?*NUMA) l_ok;
pub extern fn numaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, na: ?*NUMA) l_ok;
pub extern fn numaaCreate(n: l_int32) ?*NUMAA;
pub extern fn numaaCreateFull(nptr: l_int32, n: l_int32) ?*NUMAA;
pub extern fn numaaTruncate(naa: ?*NUMAA) l_ok;
pub extern fn numaaDestroy(pnaa: [*c]?*NUMAA) void;
pub extern fn numaaAddNuma(naa: ?*NUMAA, na: ?*NUMA, copyflag: l_int32) l_ok;
pub extern fn numaaGetCount(naa: ?*NUMAA) l_int32;
pub extern fn numaaGetNumaCount(naa: ?*NUMAA, index: l_int32) l_int32;
pub extern fn numaaGetNumberCount(naa: ?*NUMAA) l_int32;
pub extern fn numaaGetPtrArray(naa: ?*NUMAA) [*c]?*NUMA;
pub extern fn numaaGetNuma(naa: ?*NUMAA, index: l_int32, accessflag: l_int32) ?*NUMA;
pub extern fn numaaReplaceNuma(naa: ?*NUMAA, index: l_int32, na: ?*NUMA) l_ok;
pub extern fn numaaGetValue(naa: ?*NUMAA, i: l_int32, j: l_int32, pfval: [*c]l_float32, pival: [*c]l_int32) l_ok;
pub extern fn numaaAddNumber(naa: ?*NUMAA, index: l_int32, val: l_float32) l_ok;
pub extern fn numaaRead(filename: [*c]const u8) ?*NUMAA;
pub extern fn numaaReadStream(fp: ?*FILE) ?*NUMAA;
pub extern fn numaaReadMem(data: [*c]const l_uint8, size: usize) ?*NUMAA;
pub extern fn numaaWrite(filename: [*c]const u8, naa: ?*NUMAA) l_ok;
pub extern fn numaaWriteStream(fp: ?*FILE, naa: ?*NUMAA) l_ok;
pub extern fn numaaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, naa: ?*NUMAA) l_ok;
pub extern fn numaArithOp(nad: ?*NUMA, na1: ?*NUMA, na2: ?*NUMA, op: l_int32) ?*NUMA;
pub extern fn numaLogicalOp(nad: ?*NUMA, na1: ?*NUMA, na2: ?*NUMA, op: l_int32) ?*NUMA;
pub extern fn numaInvert(nad: ?*NUMA, nas: ?*NUMA) ?*NUMA;
pub extern fn numaSimilar(na1: ?*NUMA, na2: ?*NUMA, maxdiff: l_float32, psimilar: [*c]l_int32) l_int32;
pub extern fn numaAddToNumber(na: ?*NUMA, index: l_int32, val: l_float32) l_ok;
pub extern fn numaGetMin(na: ?*NUMA, pminval: [*c]l_float32, piminloc: [*c]l_int32) l_ok;
pub extern fn numaGetMax(na: ?*NUMA, pmaxval: [*c]l_float32, pimaxloc: [*c]l_int32) l_ok;
pub extern fn numaGetSum(na: ?*NUMA, psum: [*c]l_float32) l_ok;
pub extern fn numaGetPartialSums(na: ?*NUMA) ?*NUMA;
pub extern fn numaGetSumOnInterval(na: ?*NUMA, first: l_int32, last: l_int32, psum: [*c]l_float32) l_ok;
pub extern fn numaHasOnlyIntegers(na: ?*NUMA, pallints: [*c]l_int32) l_ok;
pub extern fn numaGetMean(na: ?*NUMA, pave: [*c]l_float32) l_ok;
pub extern fn numaGetMeanAbsval(na: ?*NUMA, paveabs: [*c]l_float32) l_ok;
pub extern fn numaSubsample(nas: ?*NUMA, subfactor: l_int32) ?*NUMA;
pub extern fn numaMakeDelta(nas: ?*NUMA) ?*NUMA;
pub extern fn numaMakeSequence(startval: l_float32, increment: l_float32, size: l_int32) ?*NUMA;
pub extern fn numaMakeConstant(val: l_float32, size: l_int32) ?*NUMA;
pub extern fn numaMakeAbsval(nad: ?*NUMA, nas: ?*NUMA) ?*NUMA;
pub extern fn numaAddBorder(nas: ?*NUMA, left: l_int32, right: l_int32, val: l_float32) ?*NUMA;
pub extern fn numaAddSpecifiedBorder(nas: ?*NUMA, left: l_int32, right: l_int32, @"type": l_int32) ?*NUMA;
pub extern fn numaRemoveBorder(nas: ?*NUMA, left: l_int32, right: l_int32) ?*NUMA;
pub extern fn numaCountNonzeroRuns(na: ?*NUMA, pcount: [*c]l_int32) l_ok;
pub extern fn numaGetNonzeroRange(na: ?*NUMA, eps: l_float32, pfirst: [*c]l_int32, plast: [*c]l_int32) l_ok;
pub extern fn numaGetCountRelativeToZero(na: ?*NUMA, @"type": l_int32, pcount: [*c]l_int32) l_ok;
pub extern fn numaClipToInterval(nas: ?*NUMA, first: l_int32, last: l_int32) ?*NUMA;
pub extern fn numaMakeThresholdIndicator(nas: ?*NUMA, thresh: l_float32, @"type": l_int32) ?*NUMA;
pub extern fn numaUniformSampling(nas: ?*NUMA, nsamp: l_int32) ?*NUMA;
pub extern fn numaReverse(nad: ?*NUMA, nas: ?*NUMA) ?*NUMA;
pub extern fn numaLowPassIntervals(nas: ?*NUMA, thresh: l_float32, maxn: l_float32) ?*NUMA;
pub extern fn numaThresholdEdges(nas: ?*NUMA, thresh1: l_float32, thresh2: l_float32, maxn: l_float32) ?*NUMA;
pub extern fn numaGetSpanValues(na: ?*NUMA, span: l_int32, pstart: [*c]l_int32, pend: [*c]l_int32) l_int32;
pub extern fn numaGetEdgeValues(na: ?*NUMA, edge: l_int32, pstart: [*c]l_int32, pend: [*c]l_int32, psign: [*c]l_int32) l_int32;
pub extern fn numaInterpolateEqxVal(startx: l_float32, deltax: l_float32, nay: ?*NUMA, @"type": l_int32, xval: l_float32, pyval: [*c]l_float32) l_ok;
pub extern fn numaInterpolateArbxVal(nax: ?*NUMA, nay: ?*NUMA, @"type": l_int32, xval: l_float32, pyval: [*c]l_float32) l_ok;
pub extern fn numaInterpolateEqxInterval(startx: l_float32, deltax: l_float32, nasy: ?*NUMA, @"type": l_int32, x0: l_float32, x1: l_float32, npts: l_int32, pnax: [*c]?*NUMA, pnay: [*c]?*NUMA) l_ok;
pub extern fn numaInterpolateArbxInterval(nax: ?*NUMA, nay: ?*NUMA, @"type": l_int32, x0: l_float32, x1: l_float32, npts: l_int32, pnadx: [*c]?*NUMA, pnady: [*c]?*NUMA) l_ok;
pub extern fn numaFitMax(na: ?*NUMA, pmaxval: [*c]l_float32, naloc: ?*NUMA, pmaxloc: [*c]l_float32) l_ok;
pub extern fn numaDifferentiateInterval(nax: ?*NUMA, nay: ?*NUMA, x0: l_float32, x1: l_float32, npts: l_int32, pnadx: [*c]?*NUMA, pnady: [*c]?*NUMA) l_ok;
pub extern fn numaIntegrateInterval(nax: ?*NUMA, nay: ?*NUMA, x0: l_float32, x1: l_float32, npts: l_int32, psum: [*c]l_float32) l_ok;
pub extern fn numaSortGeneral(na: ?*NUMA, pnasort: [*c]?*NUMA, pnaindex: [*c]?*NUMA, pnainvert: [*c]?*NUMA, sortorder: l_int32, sorttype: l_int32) l_ok;
pub extern fn numaSortAutoSelect(nas: ?*NUMA, sortorder: l_int32) ?*NUMA;
pub extern fn numaSortIndexAutoSelect(nas: ?*NUMA, sortorder: l_int32) ?*NUMA;
pub extern fn numaChooseSortType(nas: ?*NUMA) l_int32;
pub extern fn numaSort(naout: ?*NUMA, nain: ?*NUMA, sortorder: l_int32) ?*NUMA;
pub extern fn numaBinSort(nas: ?*NUMA, sortorder: l_int32) ?*NUMA;
pub extern fn numaGetSortIndex(na: ?*NUMA, sortorder: l_int32) ?*NUMA;
pub extern fn numaGetBinSortIndex(nas: ?*NUMA, sortorder: l_int32) ?*NUMA;
pub extern fn numaSortByIndex(nas: ?*NUMA, naindex: ?*NUMA) ?*NUMA;
pub extern fn numaIsSorted(nas: ?*NUMA, sortorder: l_int32, psorted: [*c]l_int32) l_int32;
pub extern fn numaSortPair(nax: ?*NUMA, nay: ?*NUMA, sortorder: l_int32, pnasx: [*c]?*NUMA, pnasy: [*c]?*NUMA) l_ok;
pub extern fn numaInvertMap(nas: ?*NUMA) ?*NUMA;
pub extern fn numaAddSorted(na: ?*NUMA, val: l_float32) l_ok;
pub extern fn numaFindSortedLoc(na: ?*NUMA, val: l_float32, pindex: [*c]l_int32) l_ok;
pub extern fn numaPseudorandomSequence(size: l_int32, seed: l_int32) ?*NUMA;
pub extern fn numaRandomPermutation(nas: ?*NUMA, seed: l_int32) ?*NUMA;
pub extern fn numaGetRankValue(na: ?*NUMA, fract: l_float32, nasort: ?*NUMA, usebins: l_int32, pval: [*c]l_float32) l_ok;
pub extern fn numaGetMedian(na: ?*NUMA, pval: [*c]l_float32) l_ok;
pub extern fn numaGetBinnedMedian(na: ?*NUMA, pval: [*c]l_int32) l_ok;
pub extern fn numaGetMeanDevFromMedian(na: ?*NUMA, med: l_float32, pdev: [*c]l_float32) l_ok;
pub extern fn numaGetMedianDevFromMedian(na: ?*NUMA, pmed: [*c]l_float32, pdev: [*c]l_float32) l_ok;
pub extern fn numaGetMode(na: ?*NUMA, pval: [*c]l_float32, pcount: [*c]l_int32) l_ok;
pub extern fn numaJoin(nad: ?*NUMA, nas: ?*NUMA, istart: l_int32, iend: l_int32) l_ok;
pub extern fn numaaJoin(naad: ?*NUMAA, naas: ?*NUMAA, istart: l_int32, iend: l_int32) l_ok;
pub extern fn numaaFlattenToNuma(naa: ?*NUMAA) ?*NUMA;
pub extern fn numaErode(nas: ?*NUMA, size: l_int32) ?*NUMA;
pub extern fn numaDilate(nas: ?*NUMA, size: l_int32) ?*NUMA;
pub extern fn numaOpen(nas: ?*NUMA, size: l_int32) ?*NUMA;
pub extern fn numaClose(nas: ?*NUMA, size: l_int32) ?*NUMA;
pub extern fn numaTransform(nas: ?*NUMA, shift: l_float32, scale: l_float32) ?*NUMA;
pub extern fn numaSimpleStats(na: ?*NUMA, first: l_int32, last: l_int32, pmean: [*c]l_float32, pvar: [*c]l_float32, prvar: [*c]l_float32) l_ok;
pub extern fn numaWindowedStats(nas: ?*NUMA, wc: l_int32, pnam: [*c]?*NUMA, pnams: [*c]?*NUMA, pnav: [*c]?*NUMA, pnarv: [*c]?*NUMA) l_ok;
pub extern fn numaWindowedMean(nas: ?*NUMA, wc: l_int32) ?*NUMA;
pub extern fn numaWindowedMeanSquare(nas: ?*NUMA, wc: l_int32) ?*NUMA;
pub extern fn numaWindowedVariance(nam: ?*NUMA, nams: ?*NUMA, pnav: [*c]?*NUMA, pnarv: [*c]?*NUMA) l_ok;
pub extern fn numaWindowedMedian(nas: ?*NUMA, halfwin: l_int32) ?*NUMA;
pub extern fn numaConvertToInt(nas: ?*NUMA) ?*NUMA;
pub extern fn numaMakeHistogram(na: ?*NUMA, maxbins: l_int32, pbinsize: [*c]l_int32, pbinstart: [*c]l_int32) ?*NUMA;
pub extern fn numaMakeHistogramAuto(na: ?*NUMA, maxbins: l_int32) ?*NUMA;
pub extern fn numaMakeHistogramClipped(na: ?*NUMA, binsize: l_float32, maxsize: l_float32) ?*NUMA;
pub extern fn numaRebinHistogram(nas: ?*NUMA, newsize: l_int32) ?*NUMA;
pub extern fn numaNormalizeHistogram(nas: ?*NUMA, tsum: l_float32) ?*NUMA;
pub extern fn numaGetStatsUsingHistogram(na: ?*NUMA, maxbins: l_int32, pmin: [*c]l_float32, pmax: [*c]l_float32, pmean: [*c]l_float32, pvariance: [*c]l_float32, pmedian: [*c]l_float32, rank: l_float32, prval: [*c]l_float32, phisto: [*c]?*NUMA) l_ok;
pub extern fn numaGetHistogramStats(nahisto: ?*NUMA, startx: l_float32, deltax: l_float32, pxmean: [*c]l_float32, pxmedian: [*c]l_float32, pxmode: [*c]l_float32, pxvariance: [*c]l_float32) l_ok;
pub extern fn numaGetHistogramStatsOnInterval(nahisto: ?*NUMA, startx: l_float32, deltax: l_float32, ifirst: l_int32, ilast: l_int32, pxmean: [*c]l_float32, pxmedian: [*c]l_float32, pxmode: [*c]l_float32, pxvariance: [*c]l_float32) l_ok;
pub extern fn numaMakeRankFromHistogram(startx: l_float32, deltax: l_float32, nasy: ?*NUMA, npts: l_int32, pnax: [*c]?*NUMA, pnay: [*c]?*NUMA) l_ok;
pub extern fn numaHistogramGetRankFromVal(na: ?*NUMA, rval: l_float32, prank: [*c]l_float32) l_ok;
pub extern fn numaHistogramGetValFromRank(na: ?*NUMA, rank: l_float32, prval: [*c]l_float32) l_ok;
pub extern fn numaDiscretizeSortedInBins(na: ?*NUMA, nbins: l_int32, pnabinval: [*c]?*NUMA) l_ok;
pub extern fn numaDiscretizeHistoInBins(na: ?*NUMA, nbins: l_int32, pnabinval: [*c]?*NUMA, pnarank: [*c]?*NUMA) l_ok;
pub extern fn numaGetRankBinValues(na: ?*NUMA, nbins: l_int32, pnam: [*c]?*NUMA) l_ok;
pub extern fn numaGetUniformBinSizes(ntotal: l_int32, nbins: l_int32) ?*NUMA;
pub extern fn numaSplitDistribution(na: ?*NUMA, scorefract: l_float32, psplitindex: [*c]l_int32, pave1: [*c]l_float32, pave2: [*c]l_float32, pnum1: [*c]l_float32, pnum2: [*c]l_float32, pnascore: [*c]?*NUMA) l_ok;
pub extern fn grayHistogramsToEMD(naa1: ?*NUMAA, naa2: ?*NUMAA, pnad: [*c]?*NUMA) l_ok;
pub extern fn numaEarthMoverDistance(na1: ?*NUMA, na2: ?*NUMA, pdist: [*c]l_float32) l_ok;
pub extern fn grayInterHistogramStats(naa: ?*NUMAA, wc: l_int32, pnam: [*c]?*NUMA, pnams: [*c]?*NUMA, pnav: [*c]?*NUMA, pnarv: [*c]?*NUMA) l_ok;
pub extern fn numaFindPeaks(nas: ?*NUMA, nmax: l_int32, fract1: l_float32, fract2: l_float32) ?*NUMA;
pub extern fn numaFindExtrema(nas: ?*NUMA, delta: l_float32, pnav: [*c]?*NUMA) ?*NUMA;
pub extern fn numaFindLocForThreshold(na: ?*NUMA, skip: l_int32, pthresh: [*c]l_int32, pfract: [*c]l_float32) l_ok;
pub extern fn numaCountReversals(nas: ?*NUMA, minreversal: l_float32, pnr: [*c]l_int32, prd: [*c]l_float32) l_ok;
pub extern fn numaSelectCrossingThreshold(nax: ?*NUMA, nay: ?*NUMA, estthresh: l_float32, pbestthresh: [*c]l_float32) l_ok;
pub extern fn numaCrossingsByThreshold(nax: ?*NUMA, nay: ?*NUMA, thresh: l_float32) ?*NUMA;
pub extern fn numaCrossingsByPeaks(nax: ?*NUMA, nay: ?*NUMA, delta: l_float32) ?*NUMA;
pub extern fn numaEvalBestHaarParameters(nas: ?*NUMA, relweight: l_float32, nwidth: l_int32, nshift: l_int32, minwidth: l_float32, maxwidth: l_float32, pbestwidth: [*c]l_float32, pbestshift: [*c]l_float32, pbestscore: [*c]l_float32) l_ok;
pub extern fn numaEvalHaarSum(nas: ?*NUMA, width: l_float32, shift: l_float32, relweight: l_float32, pscore: [*c]l_float32) l_ok;
pub extern fn genConstrainedNumaInRange(first: l_int32, last: l_int32, nmax: l_int32, use_pairs: l_int32) ?*NUMA;
pub extern fn pixGetRegionsBinary(pixs: ?*PIX, ppixhm: [*c]?*PIX, ppixtm: [*c]?*PIX, ppixtb: [*c]?*PIX, pixadb: ?*PIXA) l_ok;
pub extern fn pixGenHalftoneMask(pixs: ?*PIX, ppixtext: [*c]?*PIX, phtfound: [*c]l_int32, debug: l_int32) ?*PIX;
pub extern fn pixGenerateHalftoneMask(pixs: ?*PIX, ppixtext: [*c]?*PIX, phtfound: [*c]l_int32, pixadb: ?*PIXA) ?*PIX;
pub extern fn pixGenTextlineMask(pixs: ?*PIX, ppixvws: [*c]?*PIX, ptlfound: [*c]l_int32, pixadb: ?*PIXA) ?*PIX;
pub extern fn pixGenTextblockMask(pixs: ?*PIX, pixvws: ?*PIX, pixadb: ?*PIXA) ?*PIX;
pub extern fn pixCropImage(pixs: ?*PIX, lr_clear: l_int32, tb_clear: l_int32, edgeclean: l_int32, lr_border: l_int32, tb_border: l_int32, maxwiden: l_float32, printwiden: l_int32, debugfile: [*c]const u8, pcropbox: [*c]?*BOX) ?*PIX;
pub extern fn pixCleanImage(pixs: ?*PIX, contrast: l_int32, rotation: l_int32, scale: l_int32, opensize: l_int32) ?*PIX;
pub extern fn pixFindPageForeground(pixs: ?*PIX, threshold: l_int32, mindist: l_int32, erasedist: l_int32, showmorph: l_int32, pixac: ?*PIXAC) ?*BOX;
pub extern fn pixSplitIntoCharacters(pixs: ?*PIX, minw: l_int32, minh: l_int32, pboxa: [*c]?*BOXA, ppixa: [*c]?*PIXA, ppixdebug: [*c]?*PIX) l_ok;
pub extern fn pixSplitComponentWithProfile(pixs: ?*PIX, delta: l_int32, mindel: l_int32, ppixdebug: [*c]?*PIX) ?*BOXA;
pub extern fn pixExtractTextlines(pixs: ?*PIX, maxw: l_int32, maxh: l_int32, minw: l_int32, minh: l_int32, adjw: l_int32, adjh: l_int32, pixadb: ?*PIXA) ?*PIXA;
pub extern fn pixExtractRawTextlines(pixs: ?*PIX, maxw: l_int32, maxh: l_int32, adjw: l_int32, adjh: l_int32, pixadb: ?*PIXA) ?*PIXA;
pub extern fn pixCountTextColumns(pixs: ?*PIX, deltafract: l_float32, peakfract: l_float32, clipfract: l_float32, pncols: [*c]l_int32, pixadb: ?*PIXA) l_ok;
pub extern fn pixDecideIfText(pixs: ?*PIX, box: ?*BOX, pistext: [*c]l_int32, pixadb: ?*PIXA) l_ok;
pub extern fn pixFindThreshFgExtent(pixs: ?*PIX, thresh: l_int32, ptop: [*c]l_int32, pbot: [*c]l_int32) l_ok;
pub extern fn pixDecideIfTable(pixs: ?*PIX, box: ?*BOX, orient: l_int32, pscore: [*c]l_int32, pixadb: ?*PIXA) l_ok;
pub extern fn pixPrepare1bpp(pixs: ?*PIX, box: ?*BOX, cropfract: l_float32, outres: l_int32) ?*PIX;
pub extern fn pixEstimateBackground(pixs: ?*PIX, darkthresh: l_int32, edgecrop: l_float32, pbg: [*c]l_int32) l_ok;
pub extern fn pixFindLargeRectangles(pixs: ?*PIX, polarity: l_int32, nrect: l_int32, pboxa: [*c]?*BOXA, ppixdb: [*c]?*PIX) l_ok;
pub extern fn pixFindLargestRectangle(pixs: ?*PIX, polarity: l_int32, pbox: [*c]?*BOX, ppixdb: [*c]?*PIX) l_ok;
pub extern fn pixFindRectangleInCC(pixs: ?*PIX, boxs: ?*BOX, fract: l_float32, dir: l_int32, select: l_int32, debug: l_int32) ?*BOX;
pub extern fn pixAutoPhotoinvert(pixs: ?*PIX, thresh: l_int32, ppixm: [*c]?*PIX, pixadb: ?*PIXA) ?*PIX;
pub extern fn pixSetSelectCmap(pixs: ?*PIX, box: ?*BOX, sindex: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixColorGrayRegionsCmap(pixs: ?*PIX, boxa: ?*BOXA, @"type": l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixColorGrayCmap(pixs: ?*PIX, box: ?*BOX, @"type": l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixColorGrayMaskedCmap(pixs: ?*PIX, pixm: ?*PIX, @"type": l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn addColorizedGrayToCmap(cmap: ?*PIXCMAP, @"type": l_int32, rval: l_int32, gval: l_int32, bval: l_int32, pna: [*c]?*NUMA) l_ok;
pub extern fn pixSetSelectMaskedCmap(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, sindex: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixSetMaskedCmap(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn parseForProtos(filein: [*c]const u8, prestring: [*c]const u8) [*c]u8;
pub extern fn partifyFiles(dirname: [*c]const u8, substr: [*c]const u8, nparts: l_int32, outroot: [*c]const u8, debugfile: [*c]const u8) l_ok;
pub extern fn partifyPixac(pixac: ?*PIXAC, nparts: l_int32, outroot: [*c]const u8, pixadb: ?*PIXA) l_ok;
pub extern fn boxaGetWhiteblocks(boxas: ?*BOXA, box: ?*BOX, sortflag: l_int32, maxboxes: l_int32, maxoverlap: l_float32, maxperim: l_int32, fract: l_float32, maxpops: l_int32) ?*BOXA;
pub extern fn boxaPruneSortedOnOverlap(boxas: ?*BOXA, maxoverlap: l_float32) ?*BOXA;
pub extern fn compressFilesToPdf(sa: ?*SARRAY, onebit: l_int32, savecolor: l_int32, scalefactor: l_float32, quality: l_int32, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn cropFilesToPdf(sa: ?*SARRAY, lr_clear: l_int32, tb_clear: l_int32, edgeclean: l_int32, lr_border: l_int32, tb_border: l_int32, maxwiden: l_float32, printwiden: l_int32, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn cleanTo1bppFilesToPdf(sa: ?*SARRAY, res: l_int32, contrast: l_int32, rotation: l_int32, opensize: l_int32, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn convertFilesToPdf(dirname: [*c]const u8, substr: [*c]const u8, res: l_int32, scalefactor: l_float32, @"type": l_int32, quality: l_int32, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn saConvertFilesToPdf(sa: ?*SARRAY, res: l_int32, scalefactor: l_float32, @"type": l_int32, quality: l_int32, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn saConvertFilesToPdfData(sa: ?*SARRAY, res: l_int32, scalefactor: l_float32, @"type": l_int32, quality: l_int32, title: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn selectDefaultPdfEncoding(pix: ?*PIX, ptype: [*c]l_int32) l_ok;
pub extern fn convertUnscaledFilesToPdf(dirname: [*c]const u8, substr: [*c]const u8, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn saConvertUnscaledFilesToPdf(sa: ?*SARRAY, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn saConvertUnscaledFilesToPdfData(sa: ?*SARRAY, title: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn convertUnscaledToPdfData(fname: [*c]const u8, title: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn pixaConvertToPdf(pixa: ?*PIXA, res: l_int32, scalefactor: l_float32, @"type": l_int32, quality: l_int32, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn pixaConvertToPdfData(pixa: ?*PIXA, res: l_int32, scalefactor: l_float32, @"type": l_int32, quality: l_int32, title: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn convertToPdf(filein: [*c]const u8, @"type": l_int32, quality: l_int32, fileout: [*c]const u8, x: l_int32, y: l_int32, res: l_int32, title: [*c]const u8, plpd: [*c][*c]L_PDF_DATA, position: l_int32) l_ok;
pub extern fn convertImageDataToPdf(imdata: [*c]l_uint8, size: usize, @"type": l_int32, quality: l_int32, fileout: [*c]const u8, x: l_int32, y: l_int32, res: l_int32, title: [*c]const u8, plpd: [*c][*c]L_PDF_DATA, position: l_int32) l_ok;
pub extern fn convertToPdfData(filein: [*c]const u8, @"type": l_int32, quality: l_int32, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize, x: l_int32, y: l_int32, res: l_int32, title: [*c]const u8, plpd: [*c][*c]L_PDF_DATA, position: l_int32) l_ok;
pub extern fn convertImageDataToPdfData(imdata: [*c]l_uint8, size: usize, @"type": l_int32, quality: l_int32, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize, x: l_int32, y: l_int32, res: l_int32, title: [*c]const u8, plpd: [*c][*c]L_PDF_DATA, position: l_int32) l_ok;
pub extern fn pixConvertToPdf(pix: ?*PIX, @"type": l_int32, quality: l_int32, fileout: [*c]const u8, x: l_int32, y: l_int32, res: l_int32, title: [*c]const u8, plpd: [*c][*c]L_PDF_DATA, position: l_int32) l_ok;
pub extern fn pixWriteStreamPdf(fp: ?*FILE, pix: ?*PIX, res: l_int32, title: [*c]const u8) l_ok;
pub extern fn pixWriteMemPdf(pdata: [*c][*c]l_uint8, pnbytes: [*c]usize, pix: ?*PIX, res: l_int32, title: [*c]const u8) l_ok;
pub extern fn convertSegmentedFilesToPdf(dirname: [*c]const u8, substr: [*c]const u8, res: l_int32, @"type": l_int32, thresh: l_int32, baa: ?*BOXAA, quality: l_int32, scalefactor: l_float32, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn convertNumberedMasksToBoxaa(dirname: [*c]const u8, substr: [*c]const u8, numpre: l_int32, numpost: l_int32) ?*BOXAA;
pub extern fn convertToPdfSegmented(filein: [*c]const u8, res: l_int32, @"type": l_int32, thresh: l_int32, boxa: ?*BOXA, quality: l_int32, scalefactor: l_float32, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn pixConvertToPdfSegmented(pixs: ?*PIX, res: l_int32, @"type": l_int32, thresh: l_int32, boxa: ?*BOXA, quality: l_int32, scalefactor: l_float32, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn convertToPdfDataSegmented(filein: [*c]const u8, res: l_int32, @"type": l_int32, thresh: l_int32, boxa: ?*BOXA, quality: l_int32, scalefactor: l_float32, title: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn pixConvertToPdfDataSegmented(pixs: ?*PIX, res: l_int32, @"type": l_int32, thresh: l_int32, boxa: ?*BOXA, quality: l_int32, scalefactor: l_float32, title: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn concatenatePdf(dirname: [*c]const u8, substr: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn saConcatenatePdf(sa: ?*SARRAY, fileout: [*c]const u8) l_ok;
pub extern fn ptraConcatenatePdf(pa: [*c]L_PTRA, fileout: [*c]const u8) l_ok;
pub extern fn concatenatePdfToData(dirname: [*c]const u8, substr: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn saConcatenatePdfToData(sa: ?*SARRAY, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn pixConvertToPdfData(pix: ?*PIX, @"type": l_int32, quality: l_int32, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize, x: l_int32, y: l_int32, res: l_int32, title: [*c]const u8, plpd: [*c][*c]L_PDF_DATA, position: l_int32) l_ok;
pub extern fn ptraConcatenatePdfToData(pa_data: [*c]L_PTRA, sa: ?*SARRAY, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn convertTiffMultipageToPdf(filein: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn l_generateCIDataForPdf(fname: [*c]const u8, pix: ?*PIX, quality: l_int32, pcid: [*c][*c]L_COMP_DATA) l_ok;
pub extern fn l_generateCIData(fname: [*c]const u8, @"type": l_int32, quality: l_int32, ascii85: l_int32, pcid: [*c][*c]L_COMP_DATA) l_ok;
pub extern fn l_generateFlateDataPdf(fname: [*c]const u8, pixs: ?*PIX) [*c]L_COMP_DATA;
pub extern fn l_generateJpegData(fname: [*c]const u8, ascii85flag: l_int32) [*c]L_COMP_DATA;
pub extern fn l_generateJpegDataMem(data: [*c]l_uint8, nbytes: usize, ascii85flag: l_int32) [*c]L_COMP_DATA;
pub extern fn l_generateG4Data(fname: [*c]const u8, ascii85flag: l_int32) [*c]L_COMP_DATA;
pub extern fn pixGenerateCIData(pixs: ?*PIX, @"type": l_int32, quality: l_int32, ascii85: l_int32, pcid: [*c][*c]L_COMP_DATA) l_ok;
pub extern fn l_generateFlateData(fname: [*c]const u8, ascii85flag: l_int32) [*c]L_COMP_DATA;
pub extern fn cidConvertToPdfData(cid: [*c]L_COMP_DATA, title: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn l_CIDataDestroy(pcid: [*c][*c]L_COMP_DATA) void;
pub extern fn getPdfPageCount(fname: [*c]const u8, pnpages: [*c]l_int32) l_ok;
pub extern fn getPdfPageSizes(fname: [*c]const u8, pnaw: [*c]?*NUMA, pnah: [*c]?*NUMA, pmedw: [*c]l_int32, pmedh: [*c]l_int32) l_ok;
pub extern fn getPdfMediaBoxSizes(fname: [*c]const u8, pnaw: [*c]?*NUMA, pnah: [*c]?*NUMA, pmedw: [*c]l_int32, pmedh: [*c]l_int32) l_ok;
pub extern fn getPdfRendererResolution(infile: [*c]const u8, outdir: [*c]const u8, pres: [*c]l_int32) l_ok;
pub extern fn l_pdfSetG4ImageMask(flag: l_int32) void;
pub extern fn l_pdfSetDateAndVersion(flag: l_int32) void;
pub extern fn setPixMemoryManager(allocator: alloc_fn, deallocator: dealloc_fn) void;
pub extern fn pixCreate(width: l_int32, height: l_int32, depth: l_int32) ?*PIX;
pub extern fn pixCreateNoInit(width: l_int32, height: l_int32, depth: l_int32) ?*PIX;
pub extern fn pixCreateTemplate(pixs: ?*const PIX) ?*PIX;
pub extern fn pixCreateTemplateNoInit(pixs: ?*const PIX) ?*PIX;
pub extern fn pixCreateWithCmap(width: l_int32, height: l_int32, depth: l_int32, initcolor: l_int32) ?*PIX;
pub extern fn pixCreateHeader(width: l_int32, height: l_int32, depth: l_int32) ?*PIX;
pub extern fn pixClone(pixs: ?*PIX) ?*PIX;
pub extern fn pixDestroy(ppix: [*c]?*PIX) void;
pub extern fn pixCopy(pixd: ?*PIX, pixs: ?*const PIX) ?*PIX;
pub extern fn pixResizeImageData(pixd: ?*PIX, pixs: ?*const PIX) l_ok;
pub extern fn pixCopyColormap(pixd: ?*PIX, pixs: ?*const PIX) l_ok;
pub extern fn pixTransferAllData(pixd: ?*PIX, ppixs: [*c]?*PIX, copytext: l_int32, copyformat: l_int32) l_ok;
pub extern fn pixSwapAndDestroy(ppixd: [*c]?*PIX, ppixs: [*c]?*PIX) l_ok;
pub extern fn pixGetWidth(pix: ?*const PIX) l_int32;
pub extern fn pixSetWidth(pix: ?*PIX, width: l_int32) l_int32;
pub extern fn pixGetHeight(pix: ?*const PIX) l_int32;
pub extern fn pixSetHeight(pix: ?*PIX, height: l_int32) l_int32;
pub extern fn pixGetDepth(pix: ?*const PIX) l_int32;
pub extern fn pixSetDepth(pix: ?*PIX, depth: l_int32) l_int32;
pub extern fn pixGetDimensions(pix: ?*const PIX, pw: [*c]l_int32, ph: [*c]l_int32, pd: [*c]l_int32) l_ok;
pub extern fn pixSetDimensions(pix: ?*PIX, w: l_int32, h: l_int32, d: l_int32) l_ok;
pub extern fn pixCopyDimensions(pixd: ?*PIX, pixs: ?*const PIX) l_ok;
pub extern fn pixGetSpp(pix: ?*const PIX) l_int32;
pub extern fn pixSetSpp(pix: ?*PIX, spp: l_int32) l_int32;
pub extern fn pixCopySpp(pixd: ?*PIX, pixs: ?*const PIX) l_ok;
pub extern fn pixGetWpl(pix: ?*const PIX) l_int32;
pub extern fn pixSetWpl(pix: ?*PIX, wpl: l_int32) l_int32;
pub extern fn pixGetXRes(pix: ?*const PIX) l_int32;
pub extern fn pixSetXRes(pix: ?*PIX, res: l_int32) l_int32;
pub extern fn pixGetYRes(pix: ?*const PIX) l_int32;
pub extern fn pixSetYRes(pix: ?*PIX, res: l_int32) l_int32;
pub extern fn pixGetResolution(pix: ?*const PIX, pxres: [*c]l_int32, pyres: [*c]l_int32) l_ok;
pub extern fn pixSetResolution(pix: ?*PIX, xres: l_int32, yres: l_int32) l_ok;
pub extern fn pixCopyResolution(pixd: ?*PIX, pixs: ?*const PIX) l_int32;
pub extern fn pixScaleResolution(pix: ?*PIX, xscale: l_float32, yscale: l_float32) l_int32;
pub extern fn pixGetInputFormat(pix: ?*const PIX) l_int32;
pub extern fn pixSetInputFormat(pix: ?*PIX, informat: l_int32) l_int32;
pub extern fn pixCopyInputFormat(pixd: ?*PIX, pixs: ?*const PIX) l_int32;
pub extern fn pixSetSpecial(pix: ?*PIX, special: l_int32) l_int32;
pub extern fn pixGetText(pix: ?*PIX) [*c]u8;
pub extern fn pixSetText(pix: ?*PIX, textstring: [*c]const u8) l_ok;
pub extern fn pixAddText(pix: ?*PIX, textstring: [*c]const u8) l_ok;
pub extern fn pixCopyText(pixd: ?*PIX, pixs: ?*const PIX) l_int32;
pub extern fn pixGetTextCompNew(pix: ?*PIX, psize: [*c]usize) [*c]l_uint8;
pub extern fn pixSetTextCompNew(pix: ?*PIX, data: [*c]const l_uint8, size: usize) l_ok;
pub extern fn pixGetColormap(pix: ?*PIX) ?*PIXCMAP;
pub extern fn pixSetColormap(pix: ?*PIX, colormap: ?*PIXCMAP) l_ok;
pub extern fn pixDestroyColormap(pix: ?*PIX) l_ok;
pub extern fn pixGetData(pix: ?*PIX) [*c]l_uint32;
pub extern fn pixFreeAndSetData(pix: ?*PIX, data: [*c]l_uint32) l_int32;
pub extern fn pixSetData(pix: ?*PIX, data: [*c]l_uint32) l_int32;
pub extern fn pixFreeData(pix: ?*PIX) l_int32;
pub extern fn pixExtractData(pixs: ?*PIX) [*c]l_uint32;
pub extern fn pixGetLinePtrs(pix: ?*PIX, psize: [*c]l_int32) [*c]?*anyopaque;
pub extern fn pixSizesEqual(pix1: ?*const PIX, pix2: ?*const PIX) l_int32;
pub extern fn pixMaxAspectRatio(pixs: ?*PIX, pratio: [*c]l_float32) l_ok;
pub extern fn pixPrintStreamInfo(fp: ?*FILE, pix: ?*const PIX, text: [*c]const u8) l_ok;
pub extern fn pixGetPixel(pix: ?*PIX, x: l_int32, y: l_int32, pval: [*c]l_uint32) l_ok;
pub extern fn pixSetPixel(pix: ?*PIX, x: l_int32, y: l_int32, val: l_uint32) l_ok;
pub extern fn pixGetRGBPixel(pix: ?*PIX, x: l_int32, y: l_int32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32) l_ok;
pub extern fn pixSetRGBPixel(pix: ?*PIX, x: l_int32, y: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixSetCmapPixel(pix: ?*PIX, x: l_int32, y: l_int32, rval: l_int32, gval: l_int32, bval: l_int32) l_ok;
pub extern fn pixGetRandomPixel(pix: ?*PIX, pval: [*c]l_uint32, px: [*c]l_int32, py: [*c]l_int32) l_ok;
pub extern fn pixClearPixel(pix: ?*PIX, x: l_int32, y: l_int32) l_ok;
pub extern fn pixFlipPixel(pix: ?*PIX, x: l_int32, y: l_int32) l_ok;
pub extern fn setPixelLow(line: [*c]l_uint32, x: l_int32, depth: l_int32, val: l_uint32) void;
pub extern fn pixGetBlackOrWhiteVal(pixs: ?*PIX, op: l_int32, pval: [*c]l_uint32) l_ok;
pub extern fn pixClearAll(pix: ?*PIX) l_ok;
pub extern fn pixSetAll(pix: ?*PIX) l_ok;
pub extern fn pixSetAllGray(pix: ?*PIX, grayval: l_int32) l_ok;
pub extern fn pixSetAllArbitrary(pix: ?*PIX, val: l_uint32) l_ok;
pub extern fn pixSetBlackOrWhite(pixs: ?*PIX, op: l_int32) l_ok;
pub extern fn pixSetComponentArbitrary(pix: ?*PIX, comp: l_int32, val: l_int32) l_ok;
pub extern fn pixClearInRect(pix: ?*PIX, box: ?*BOX) l_ok;
pub extern fn pixSetInRect(pix: ?*PIX, box: ?*BOX) l_ok;
pub extern fn pixSetInRectArbitrary(pix: ?*PIX, box: ?*BOX, val: l_uint32) l_ok;
pub extern fn pixBlendInRect(pixs: ?*PIX, box: ?*BOX, val: l_uint32, fract: l_float32) l_ok;
pub extern fn pixSetPadBits(pix: ?*PIX, val: l_int32) l_ok;
pub extern fn pixSetPadBitsBand(pix: ?*PIX, by: l_int32, bh: l_int32, val: l_int32) l_ok;
pub extern fn pixSetOrClearBorder(pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32, op: l_int32) l_ok;
pub extern fn pixSetBorderVal(pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32, val: l_uint32) l_ok;
pub extern fn pixSetBorderRingVal(pixs: ?*PIX, dist: l_int32, val: l_uint32) l_ok;
pub extern fn pixSetMirroredBorder(pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) l_ok;
pub extern fn pixCopyBorder(pixd: ?*PIX, pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*PIX;
pub extern fn pixAddBorder(pixs: ?*PIX, npix: l_int32, val: l_uint32) ?*PIX;
pub extern fn pixAddBlackOrWhiteBorder(pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32, op: l_int32) ?*PIX;
pub extern fn pixAddBorderGeneral(pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32, val: l_uint32) ?*PIX;
pub extern fn pixAddMultipleBlackWhiteBorders(pixs: ?*PIX, nblack1: l_int32, nwhite1: l_int32, nblack2: l_int32, nwhite2: l_int32, nblack3: l_int32, nwhite3: l_int32) ?*PIX;
pub extern fn pixRemoveBorder(pixs: ?*PIX, npix: l_int32) ?*PIX;
pub extern fn pixRemoveBorderGeneral(pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*PIX;
pub extern fn pixRemoveBorderToSize(pixs: ?*PIX, wd: l_int32, hd: l_int32) ?*PIX;
pub extern fn pixAddMirroredBorder(pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*PIX;
pub extern fn pixAddRepeatedBorder(pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*PIX;
pub extern fn pixAddMixedBorder(pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*PIX;
pub extern fn pixAddContinuedBorder(pixs: ?*PIX, left: l_int32, right: l_int32, top: l_int32, bot: l_int32) ?*PIX;
pub extern fn pixShiftAndTransferAlpha(pixd: ?*PIX, pixs: ?*PIX, shiftx: l_float32, shifty: l_float32) l_ok;
pub extern fn pixDisplayLayersRGBA(pixs: ?*PIX, val: l_uint32, maxw: l_int32) ?*PIX;
pub extern fn pixCreateRGBImage(pixr: ?*PIX, pixg: ?*PIX, pixb: ?*PIX) ?*PIX;
pub extern fn pixGetRGBComponent(pixs: ?*PIX, comp: l_int32) ?*PIX;
pub extern fn pixSetRGBComponent(pixd: ?*PIX, pixs: ?*PIX, comp: l_int32) l_ok;
pub extern fn pixGetRGBComponentCmap(pixs: ?*PIX, comp: l_int32) ?*PIX;
pub extern fn pixCopyRGBComponent(pixd: ?*PIX, pixs: ?*PIX, comp: l_int32) l_ok;
pub extern fn composeRGBPixel(rval: l_int32, gval: l_int32, bval: l_int32, ppixel: [*c]l_uint32) l_ok;
pub extern fn composeRGBAPixel(rval: l_int32, gval: l_int32, bval: l_int32, aval: l_int32, ppixel: [*c]l_uint32) l_ok;
pub extern fn extractRGBValues(pixel: l_uint32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32) void;
pub extern fn extractRGBAValues(pixel: l_uint32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32, paval: [*c]l_int32) void;
pub extern fn extractMinMaxComponent(pixel: l_uint32, @"type": l_int32) l_int32;
pub extern fn pixGetRGBLine(pixs: ?*PIX, row: l_int32, bufr: [*c]l_uint8, bufg: [*c]l_uint8, bufb: [*c]l_uint8) l_ok;
pub extern fn setLineDataVal(line: [*c]l_uint32, j: l_int32, d: l_int32, val: l_uint32) l_ok;
pub extern fn pixEndianByteSwapNew(pixs: ?*PIX) ?*PIX;
pub extern fn pixEndianByteSwap(pixs: ?*PIX) l_ok;
pub extern fn lineEndianByteSwap(datad: [*c]l_uint32, datas: [*c]l_uint32, wpl: l_int32) l_int32;
pub extern fn pixEndianTwoByteSwapNew(pixs: ?*PIX) ?*PIX;
pub extern fn pixEndianTwoByteSwap(pixs: ?*PIX) l_ok;
pub extern fn pixGetRasterData(pixs: ?*PIX, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn pixInferResolution(pix: ?*PIX, longside: l_float32, pres: [*c]l_int32) l_ok;
pub extern fn pixAlphaIsOpaque(pix: ?*PIX, popaque: [*c]l_int32) l_ok;
pub extern fn pixSetupByteProcessing(pix: ?*PIX, pw: [*c]l_int32, ph: [*c]l_int32) [*c][*c]l_uint8;
pub extern fn pixCleanupByteProcessing(pix: ?*PIX, lineptrs: [*c][*c]l_uint8) l_ok;
pub extern fn l_setAlphaMaskBorder(val1: l_float32, val2: l_float32) void;
pub extern fn pixSetMasked(pixd: ?*PIX, pixm: ?*PIX, val: l_uint32) l_ok;
pub extern fn pixSetMaskedGeneral(pixd: ?*PIX, pixm: ?*PIX, val: l_uint32, x: l_int32, y: l_int32) l_ok;
pub extern fn pixCombineMasked(pixd: ?*PIX, pixs: ?*PIX, pixm: ?*PIX) l_ok;
pub extern fn pixCombineMaskedGeneral(pixd: ?*PIX, pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32) l_ok;
pub extern fn pixPaintThroughMask(pixd: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, val: l_uint32) l_ok;
pub extern fn pixCopyWithBoxa(pixs: ?*PIX, boxa: ?*BOXA, background: l_int32) ?*PIX;
pub extern fn pixPaintSelfThroughMask(pixd: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, searchdir: l_int32, mindist: l_int32, tilesize: l_int32, ntiles: l_int32, distblend: l_int32) l_ok;
pub extern fn pixMakeMaskFromVal(pixs: ?*PIX, val: l_int32) ?*PIX;
pub extern fn pixMakeMaskFromLUT(pixs: ?*PIX, tab: [*c]l_int32) ?*PIX;
pub extern fn pixMakeArbMaskFromRGB(pixs: ?*PIX, rc: l_float32, gc: l_float32, bc: l_float32, thresh: l_float32) ?*PIX;
pub extern fn pixSetUnderTransparency(pixs: ?*PIX, val: l_uint32, debug: l_int32) ?*PIX;
pub extern fn pixMakeAlphaFromMask(pixs: ?*PIX, dist: l_int32, pbox: [*c]?*BOX) ?*PIX;
pub extern fn pixGetColorNearMaskBoundary(pixs: ?*PIX, pixm: ?*PIX, box: ?*BOX, dist: l_int32, pval: [*c]l_uint32, debug: l_int32) l_ok;
pub extern fn pixDisplaySelectedPixels(pixs: ?*PIX, pixm: ?*PIX, sel: [*c]SEL, val: l_uint32) ?*PIX;
pub extern fn pixInvert(pixd: ?*PIX, pixs: ?*PIX) ?*PIX;
pub extern fn pixOr(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX) ?*PIX;
pub extern fn pixAnd(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX) ?*PIX;
pub extern fn pixXor(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX) ?*PIX;
pub extern fn pixSubtract(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX) ?*PIX;
pub extern fn pixZero(pix: ?*PIX, pempty: [*c]l_int32) l_ok;
pub extern fn pixForegroundFraction(pix: ?*PIX, pfract: [*c]l_float32) l_ok;
pub extern fn pixaCountPixels(pixa: ?*PIXA) ?*NUMA;
pub extern fn pixCountPixels(pixs: ?*PIX, pcount: [*c]l_int32, tab8: [*c]l_int32) l_ok;
pub extern fn pixCountPixelsInRect(pixs: ?*PIX, box: ?*BOX, pcount: [*c]l_int32, tab8: [*c]l_int32) l_ok;
pub extern fn pixCountByRow(pix: ?*PIX, box: ?*BOX) ?*NUMA;
pub extern fn pixCountByColumn(pix: ?*PIX, box: ?*BOX) ?*NUMA;
pub extern fn pixCountPixelsByRow(pix: ?*PIX, tab8: [*c]l_int32) ?*NUMA;
pub extern fn pixCountPixelsByColumn(pix: ?*PIX) ?*NUMA;
pub extern fn pixCountPixelsInRow(pix: ?*PIX, row: l_int32, pcount: [*c]l_int32, tab8: [*c]l_int32) l_ok;
pub extern fn pixGetMomentByColumn(pix: ?*PIX, order: l_int32) ?*NUMA;
pub extern fn pixThresholdPixelSum(pix: ?*PIX, thresh: l_int32, pabove: [*c]l_int32, tab8: [*c]l_int32) l_ok;
pub extern fn makePixelSumTab8() [*c]l_int32;
pub extern fn makePixelCentroidTab8() [*c]l_int32;
pub extern fn pixAverageByRow(pix: ?*PIX, box: ?*BOX, @"type": l_int32) ?*NUMA;
pub extern fn pixAverageByColumn(pix: ?*PIX, box: ?*BOX, @"type": l_int32) ?*NUMA;
pub extern fn pixAverageInRect(pixs: ?*PIX, pixm: ?*PIX, box: ?*BOX, minval: l_int32, maxval: l_int32, subsamp: l_int32, pave: [*c]l_float32) l_ok;
pub extern fn pixAverageInRectRGB(pixs: ?*PIX, pixm: ?*PIX, box: ?*BOX, subsamp: l_int32, pave: [*c]l_uint32) l_ok;
pub extern fn pixVarianceByRow(pix: ?*PIX, box: ?*BOX) ?*NUMA;
pub extern fn pixVarianceByColumn(pix: ?*PIX, box: ?*BOX) ?*NUMA;
pub extern fn pixVarianceInRect(pix: ?*PIX, box: ?*BOX, prootvar: [*c]l_float32) l_ok;
pub extern fn pixAbsDiffByRow(pix: ?*PIX, box: ?*BOX) ?*NUMA;
pub extern fn pixAbsDiffByColumn(pix: ?*PIX, box: ?*BOX) ?*NUMA;
pub extern fn pixAbsDiffInRect(pix: ?*PIX, box: ?*BOX, dir: l_int32, pabsdiff: [*c]l_float32) l_ok;
pub extern fn pixAbsDiffOnLine(pix: ?*PIX, x1: l_int32, y1: l_int32, x2: l_int32, y2: l_int32, pabsdiff: [*c]l_float32) l_ok;
pub extern fn pixCountArbInRect(pixs: ?*PIX, box: ?*BOX, val: l_int32, factor: l_int32, pcount: [*c]l_int32) l_int32;
pub extern fn pixMirroredTiling(pixs: ?*PIX, w: l_int32, h: l_int32) ?*PIX;
pub extern fn pixFindRepCloseTile(pixs: ?*PIX, box: ?*BOX, searchdir: l_int32, mindist: l_int32, tsize: l_int32, ntiles: l_int32, pboxtile: [*c]?*BOX, debug: l_int32) l_ok;
pub extern fn pixGetGrayHistogram(pixs: ?*PIX, factor: l_int32) ?*NUMA;
pub extern fn pixGetGrayHistogramMasked(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, factor: l_int32) ?*NUMA;
pub extern fn pixGetGrayHistogramInRect(pixs: ?*PIX, box: ?*BOX, factor: l_int32) ?*NUMA;
pub extern fn pixGetGrayHistogramTiled(pixs: ?*PIX, factor: l_int32, nx: l_int32, ny: l_int32) ?*NUMAA;
pub extern fn pixGetColorHistogram(pixs: ?*PIX, factor: l_int32, pnar: [*c]?*NUMA, pnag: [*c]?*NUMA, pnab: [*c]?*NUMA) l_ok;
pub extern fn pixGetColorHistogramMasked(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, factor: l_int32, pnar: [*c]?*NUMA, pnag: [*c]?*NUMA, pnab: [*c]?*NUMA) l_ok;
pub extern fn pixGetCmapHistogram(pixs: ?*PIX, factor: l_int32) ?*NUMA;
pub extern fn pixGetCmapHistogramMasked(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, factor: l_int32) ?*NUMA;
pub extern fn pixGetCmapHistogramInRect(pixs: ?*PIX, box: ?*BOX, factor: l_int32) ?*NUMA;
pub extern fn pixCountRGBColorsByHash(pixs: ?*PIX, pncolors: [*c]l_int32) l_ok;
pub extern fn pixCountRGBColors(pixs: ?*PIX, factor: l_int32, pncolors: [*c]l_int32) l_ok;
pub extern fn pixGetColorAmapHistogram(pixs: ?*PIX, factor: l_int32) [*c]L_AMAP;
pub extern fn amapGetCountForColor(amap: [*c]L_AMAP, val: l_uint32) l_int32;
pub extern fn pixGetRankValue(pixs: ?*PIX, factor: l_int32, rank: l_float32, pvalue: [*c]l_uint32) l_ok;
pub extern fn pixGetRankValueMaskedRGB(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, factor: l_int32, rank: l_float32, prval: [*c]l_float32, pgval: [*c]l_float32, pbval: [*c]l_float32) l_ok;
pub extern fn pixGetRankValueMasked(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, factor: l_int32, rank: l_float32, pval: [*c]l_float32, pna: [*c]?*NUMA) l_ok;
pub extern fn pixGetPixelAverage(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, factor: l_int32, pval: [*c]l_uint32) l_ok;
pub extern fn pixGetPixelStats(pixs: ?*PIX, factor: l_int32, @"type": l_int32, pvalue: [*c]l_uint32) l_ok;
pub extern fn pixGetAverageMaskedRGB(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, factor: l_int32, @"type": l_int32, prval: [*c]l_float32, pgval: [*c]l_float32, pbval: [*c]l_float32) l_ok;
pub extern fn pixGetAverageMasked(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, factor: l_int32, @"type": l_int32, pval: [*c]l_float32) l_ok;
pub extern fn pixGetAverageTiledRGB(pixs: ?*PIX, sx: l_int32, sy: l_int32, @"type": l_int32, ppixr: [*c]?*PIX, ppixg: [*c]?*PIX, ppixb: [*c]?*PIX) l_ok;
pub extern fn pixGetAverageTiled(pixs: ?*PIX, sx: l_int32, sy: l_int32, @"type": l_int32) ?*PIX;
pub extern fn pixRowStats(pixs: ?*PIX, box: ?*BOX, pnamean: [*c]?*NUMA, pnamedian: [*c]?*NUMA, pnamode: [*c]?*NUMA, pnamodecount: [*c]?*NUMA, pnavar: [*c]?*NUMA, pnarootvar: [*c]?*NUMA) l_int32;
pub extern fn pixColumnStats(pixs: ?*PIX, box: ?*BOX, pnamean: [*c]?*NUMA, pnamedian: [*c]?*NUMA, pnamode: [*c]?*NUMA, pnamodecount: [*c]?*NUMA, pnavar: [*c]?*NUMA, pnarootvar: [*c]?*NUMA) l_int32;
pub extern fn pixGetRangeValues(pixs: ?*PIX, factor: l_int32, color: l_int32, pminval: [*c]l_int32, pmaxval: [*c]l_int32) l_ok;
pub extern fn pixGetExtremeValue(pixs: ?*PIX, factor: l_int32, @"type": l_int32, prval: [*c]l_int32, pgval: [*c]l_int32, pbval: [*c]l_int32, pgrayval: [*c]l_int32) l_ok;
pub extern fn pixGetMaxValueInRect(pixs: ?*PIX, box: ?*BOX, pmaxval: [*c]l_uint32, pxmax: [*c]l_int32, pymax: [*c]l_int32) l_ok;
pub extern fn pixGetMaxColorIndex(pixs: ?*PIX, pmaxindex: [*c]l_int32) l_ok;
pub extern fn pixGetBinnedComponentRange(pixs: ?*PIX, nbins: l_int32, factor: l_int32, color: l_int32, pminval: [*c]l_int32, pmaxval: [*c]l_int32, pcarray: [*c][*c]l_uint32, fontsize: l_int32) l_ok;
pub extern fn pixGetRankColorArray(pixs: ?*PIX, nbins: l_int32, @"type": l_int32, factor: l_int32, pcarray: [*c][*c]l_uint32, pixadb: ?*PIXA, fontsize: l_int32) l_ok;
pub extern fn pixGetBinnedColor(pixs: ?*PIX, pixg: ?*PIX, factor: l_int32, nbins: l_int32, pcarray: [*c][*c]l_uint32, pixadb: ?*PIXA) l_ok;
pub extern fn pixDisplayColorArray(carray: [*c]l_uint32, ncolors: l_int32, side: l_int32, ncols: l_int32, fontsize: l_int32) ?*PIX;
pub extern fn pixRankBinByStrip(pixs: ?*PIX, direction: l_int32, size: l_int32, nbins: l_int32, @"type": l_int32) ?*PIX;
pub extern fn pixaGetAlignedStats(pixa: ?*PIXA, @"type": l_int32, nbins: l_int32, thresh: l_int32) ?*PIX;
pub extern fn pixaExtractColumnFromEachPix(pixa: ?*PIXA, col: l_int32, pixd: ?*PIX) l_ok;
pub extern fn pixGetRowStats(pixs: ?*PIX, @"type": l_int32, nbins: l_int32, thresh: l_int32, colvect: [*c]l_float32) l_ok;
pub extern fn pixGetColumnStats(pixs: ?*PIX, @"type": l_int32, nbins: l_int32, thresh: l_int32, rowvect: [*c]l_float32) l_ok;
pub extern fn pixSetPixelColumn(pix: ?*PIX, col: l_int32, colvect: [*c]l_float32) l_ok;
pub extern fn pixThresholdForFgBg(pixs: ?*PIX, factor: l_int32, thresh: l_int32, pfgval: [*c]l_int32, pbgval: [*c]l_int32) l_ok;
pub extern fn pixSplitDistributionFgBg(pixs: ?*PIX, scorefract: l_float32, factor: l_int32, pthresh: [*c]l_int32, pfgval: [*c]l_int32, pbgval: [*c]l_int32, ppixdb: [*c]?*PIX) l_ok;
pub extern fn pixaFindDimensions(pixa: ?*PIXA, pnaw: [*c]?*NUMA, pnah: [*c]?*NUMA) l_ok;
pub extern fn pixFindAreaPerimRatio(pixs: ?*PIX, tab: [*c]l_int32, pfract: [*c]l_float32) l_ok;
pub extern fn pixaFindPerimToAreaRatio(pixa: ?*PIXA) ?*NUMA;
pub extern fn pixFindPerimToAreaRatio(pixs: ?*PIX, tab: [*c]l_int32, pfract: [*c]l_float32) l_ok;
pub extern fn pixaFindPerimSizeRatio(pixa: ?*PIXA) ?*NUMA;
pub extern fn pixFindPerimSizeRatio(pixs: ?*PIX, tab: [*c]l_int32, pratio: [*c]l_float32) l_ok;
pub extern fn pixaFindAreaFraction(pixa: ?*PIXA) ?*NUMA;
pub extern fn pixFindAreaFraction(pixs: ?*PIX, tab: [*c]l_int32, pfract: [*c]l_float32) l_ok;
pub extern fn pixaFindAreaFractionMasked(pixa: ?*PIXA, pixm: ?*PIX, debug: l_int32) ?*NUMA;
pub extern fn pixFindAreaFractionMasked(pixs: ?*PIX, box: ?*BOX, pixm: ?*PIX, tab: [*c]l_int32, pfract: [*c]l_float32) l_ok;
pub extern fn pixaFindWidthHeightRatio(pixa: ?*PIXA) ?*NUMA;
pub extern fn pixaFindWidthHeightProduct(pixa: ?*PIXA) ?*NUMA;
pub extern fn pixFindOverlapFraction(pixs1: ?*PIX, pixs2: ?*PIX, x2: l_int32, y2: l_int32, tab: [*c]l_int32, pratio: [*c]l_float32, pnoverlap: [*c]l_int32) l_ok;
pub extern fn pixFindRectangleComps(pixs: ?*PIX, dist: l_int32, minw: l_int32, minh: l_int32) ?*BOXA;
pub extern fn pixConformsToRectangle(pixs: ?*PIX, box: ?*BOX, dist: l_int32, pconforms: [*c]l_int32) l_ok;
pub extern fn pixExtractRectangularRegions(pixs: ?*PIX, boxa: ?*BOXA) ?*PIX;
pub extern fn pixClipRectangles(pixs: ?*PIX, boxa: ?*BOXA) ?*PIXA;
pub extern fn pixClipRectangle(pixs: ?*PIX, box: ?*BOX, pboxc: [*c]?*BOX) ?*PIX;
pub extern fn pixClipRectangleWithBorder(pixs: ?*PIX, box: ?*BOX, maxbord: l_int32, pboxn: [*c]?*BOX) ?*PIX;
pub extern fn pixClipMasked(pixs: ?*PIX, pixm: ?*PIX, x: l_int32, y: l_int32, outval: l_uint32) ?*PIX;
pub extern fn pixCropToMatch(pixs1: ?*PIX, pixs2: ?*PIX, ppixd1: [*c]?*PIX, ppixd2: [*c]?*PIX) l_ok;
pub extern fn pixCropToSize(pixs: ?*PIX, w: l_int32, h: l_int32) ?*PIX;
pub extern fn pixResizeToMatch(pixs: ?*PIX, pixt: ?*PIX, w: l_int32, h: l_int32) ?*PIX;
pub extern fn pixSelectComponentBySize(pixs: ?*PIX, rankorder: l_int32, @"type": l_int32, connectivity: l_int32, pbox: [*c]?*BOX) ?*PIX;
pub extern fn pixFilterComponentBySize(pixs: ?*PIX, rankorder: l_int32, @"type": l_int32, connectivity: l_int32, pbox: [*c]?*BOX) ?*PIX;
pub extern fn pixMakeSymmetricMask(w: l_int32, h: l_int32, hf: l_float32, vf: l_float32, @"type": l_int32) ?*PIX;
pub extern fn pixMakeFrameMask(w: l_int32, h: l_int32, hf1: l_float32, hf2: l_float32, vf1: l_float32, vf2: l_float32) ?*PIX;
pub extern fn pixMakeCoveringOfRectangles(pixs: ?*PIX, maxiters: l_int32) ?*PIX;
pub extern fn pixFractionFgInMask(pix1: ?*PIX, pix2: ?*PIX, pfract: [*c]l_float32) l_ok;
pub extern fn pixClipToForeground(pixs: ?*PIX, ppixd: [*c]?*PIX, pbox: [*c]?*BOX) l_ok;
pub extern fn pixTestClipToForeground(pixs: ?*PIX, pcanclip: [*c]l_int32) l_ok;
pub extern fn pixClipBoxToForeground(pixs: ?*PIX, boxs: ?*BOX, ppixd: [*c]?*PIX, pboxd: [*c]?*BOX) l_ok;
pub extern fn pixScanForForeground(pixs: ?*PIX, box: ?*BOX, scanflag: l_int32, ploc: [*c]l_int32) l_ok;
pub extern fn pixClipBoxToEdges(pixs: ?*PIX, boxs: ?*BOX, lowthresh: l_int32, highthresh: l_int32, maxwidth: l_int32, factor: l_int32, ppixd: [*c]?*PIX, pboxd: [*c]?*BOX) l_ok;
pub extern fn pixScanForEdge(pixs: ?*PIX, box: ?*BOX, lowthresh: l_int32, highthresh: l_int32, maxwidth: l_int32, factor: l_int32, scanflag: l_int32, ploc: [*c]l_int32) l_ok;
pub extern fn pixExtractOnLine(pixs: ?*PIX, x1: l_int32, y1: l_int32, x2: l_int32, y2: l_int32, factor: l_int32) ?*NUMA;
pub extern fn pixAverageOnLine(pixs: ?*PIX, x1: l_int32, y1: l_int32, x2: l_int32, y2: l_int32, factor: l_int32) l_float32;
pub extern fn pixAverageIntensityProfile(pixs: ?*PIX, fract: l_float32, dir: l_int32, first: l_int32, last: l_int32, factor1: l_int32, factor2: l_int32) ?*NUMA;
pub extern fn pixReversalProfile(pixs: ?*PIX, fract: l_float32, dir: l_int32, first: l_int32, last: l_int32, minreversal: l_int32, factor1: l_int32, factor2: l_int32) ?*NUMA;
pub extern fn pixWindowedVarianceOnLine(pixs: ?*PIX, dir: l_int32, loc: l_int32, c1: l_int32, c2: l_int32, size: l_int32, pnad: [*c]?*NUMA) l_ok;
pub extern fn pixMinMaxNearLine(pixs: ?*PIX, x1: l_int32, y1: l_int32, x2: l_int32, y2: l_int32, dist: l_int32, direction: l_int32, pnamin: [*c]?*NUMA, pnamax: [*c]?*NUMA, pminave: [*c]l_float32, pmaxave: [*c]l_float32) l_ok;
pub extern fn pixRankRowTransform(pixs: ?*PIX) ?*PIX;
pub extern fn pixRankColumnTransform(pixs: ?*PIX) ?*PIX;
pub extern fn pixaCreate(n: l_int32) ?*PIXA;
pub extern fn pixaCreateFromPix(pixs: ?*PIX, n: l_int32, cellw: l_int32, cellh: l_int32) ?*PIXA;
pub extern fn pixaCreateFromBoxa(pixs: ?*PIX, boxa: ?*BOXA, start: l_int32, num: l_int32, pcropwarn: [*c]l_int32) ?*PIXA;
pub extern fn pixaSplitPix(pixs: ?*PIX, nx: l_int32, ny: l_int32, borderwidth: l_int32, bordercolor: l_uint32) ?*PIXA;
pub extern fn pixaDestroy(ppixa: [*c]?*PIXA) void;
pub extern fn pixaCopy(pixa: ?*PIXA, copyflag: l_int32) ?*PIXA;
pub extern fn pixaAddPix(pixa: ?*PIXA, pix: ?*PIX, copyflag: l_int32) l_ok;
pub extern fn pixaAddBox(pixa: ?*PIXA, box: ?*BOX, copyflag: l_int32) l_ok;
pub extern fn pixaExtendArrayToSize(pixa: ?*PIXA, size: usize) l_ok;
pub extern fn pixaGetCount(pixa: ?*PIXA) l_int32;
pub extern fn pixaGetPix(pixa: ?*PIXA, index: l_int32, accesstype: l_int32) ?*PIX;
pub extern fn pixaGetPixDimensions(pixa: ?*PIXA, index: l_int32, pw: [*c]l_int32, ph: [*c]l_int32, pd: [*c]l_int32) l_ok;
pub extern fn pixaGetBoxa(pixa: ?*PIXA, accesstype: l_int32) ?*BOXA;
pub extern fn pixaGetBoxaCount(pixa: ?*PIXA) l_int32;
pub extern fn pixaGetBox(pixa: ?*PIXA, index: l_int32, accesstype: l_int32) ?*BOX;
pub extern fn pixaGetBoxGeometry(pixa: ?*PIXA, index: l_int32, px: [*c]l_int32, py: [*c]l_int32, pw: [*c]l_int32, ph: [*c]l_int32) l_ok;
pub extern fn pixaSetBoxa(pixa: ?*PIXA, boxa: ?*BOXA, accesstype: l_int32) l_ok;
pub extern fn pixaGetPixArray(pixa: ?*PIXA) [*c]?*PIX;
pub extern fn pixaVerifyDepth(pixa: ?*PIXA, psame: [*c]l_int32, pmaxd: [*c]l_int32) l_ok;
pub extern fn pixaVerifyDimensions(pixa: ?*PIXA, psame: [*c]l_int32, pmaxw: [*c]l_int32, pmaxh: [*c]l_int32) l_ok;
pub extern fn pixaIsFull(pixa: ?*PIXA, pfullpa: [*c]l_int32, pfullba: [*c]l_int32) l_ok;
pub extern fn pixaCountText(pixa: ?*PIXA, pntext: [*c]l_int32) l_ok;
pub extern fn pixaSetText(pixa: ?*PIXA, text: [*c]const u8, sa: ?*SARRAY) l_ok;
pub extern fn pixaGetLinePtrs(pixa: ?*PIXA, psize: [*c]l_int32) [*c][*c]?*anyopaque;
pub extern fn pixaWriteStreamInfo(fp: ?*FILE, pixa: ?*PIXA) l_ok;
pub extern fn pixaReplacePix(pixa: ?*PIXA, index: l_int32, pix: ?*PIX, box: ?*BOX) l_ok;
pub extern fn pixaInsertPix(pixa: ?*PIXA, index: l_int32, pixs: ?*PIX, box: ?*BOX) l_ok;
pub extern fn pixaRemovePix(pixa: ?*PIXA, index: l_int32) l_ok;
pub extern fn pixaRemovePixAndSave(pixa: ?*PIXA, index: l_int32, ppix: [*c]?*PIX, pbox: [*c]?*BOX) l_ok;
pub extern fn pixaRemoveSelected(pixa: ?*PIXA, naindex: ?*NUMA) l_ok;
pub extern fn pixaInitFull(pixa: ?*PIXA, pix: ?*PIX, box: ?*BOX) l_ok;
pub extern fn pixaClear(pixa: ?*PIXA) l_ok;
pub extern fn pixaJoin(pixad: ?*PIXA, pixas: ?*PIXA, istart: l_int32, iend: l_int32) l_ok;
pub extern fn pixaInterleave(pixa1: ?*PIXA, pixa2: ?*PIXA, copyflag: l_int32) ?*PIXA;
pub extern fn pixaaJoin(paad: ?*PIXAA, paas: ?*PIXAA, istart: l_int32, iend: l_int32) l_ok;
pub extern fn pixaaCreate(n: l_int32) ?*PIXAA;
pub extern fn pixaaCreateFromPixa(pixa: ?*PIXA, n: l_int32, @"type": l_int32, copyflag: l_int32) ?*PIXAA;
pub extern fn pixaaDestroy(ppaa: [*c]?*PIXAA) void;
pub extern fn pixaaAddPixa(paa: ?*PIXAA, pixa: ?*PIXA, copyflag: l_int32) l_ok;
pub extern fn pixaaAddPix(paa: ?*PIXAA, index: l_int32, pix: ?*PIX, box: ?*BOX, copyflag: l_int32) l_ok;
pub extern fn pixaaAddBox(paa: ?*PIXAA, box: ?*BOX, copyflag: l_int32) l_ok;
pub extern fn pixaaGetCount(paa: ?*PIXAA, pna: [*c]?*NUMA) l_int32;
pub extern fn pixaaGetPixa(paa: ?*PIXAA, index: l_int32, accesstype: l_int32) ?*PIXA;
pub extern fn pixaaGetBoxa(paa: ?*PIXAA, accesstype: l_int32) ?*BOXA;
pub extern fn pixaaGetPix(paa: ?*PIXAA, index: l_int32, ipix: l_int32, accessflag: l_int32) ?*PIX;
pub extern fn pixaaVerifyDepth(paa: ?*PIXAA, psame: [*c]l_int32, pmaxd: [*c]l_int32) l_ok;
pub extern fn pixaaVerifyDimensions(paa: ?*PIXAA, psame: [*c]l_int32, pmaxw: [*c]l_int32, pmaxh: [*c]l_int32) l_ok;
pub extern fn pixaaIsFull(paa: ?*PIXAA, pfull: [*c]l_int32) l_int32;
pub extern fn pixaaInitFull(paa: ?*PIXAA, pixa: ?*PIXA) l_ok;
pub extern fn pixaaReplacePixa(paa: ?*PIXAA, index: l_int32, pixa: ?*PIXA) l_ok;
pub extern fn pixaaClear(paa: ?*PIXAA) l_ok;
pub extern fn pixaaTruncate(paa: ?*PIXAA) l_ok;
pub extern fn pixaRead(filename: [*c]const u8) ?*PIXA;
pub extern fn pixaReadStream(fp: ?*FILE) ?*PIXA;
pub extern fn pixaReadMem(data: [*c]const l_uint8, size: usize) ?*PIXA;
pub extern fn pixaWriteDebug(fname: [*c]const u8, pixa: ?*PIXA) l_ok;
pub extern fn pixaWrite(filename: [*c]const u8, pixa: ?*PIXA) l_ok;
pub extern fn pixaWriteStream(fp: ?*FILE, pixa: ?*PIXA) l_ok;
pub extern fn pixaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, pixa: ?*PIXA) l_ok;
pub extern fn pixaReadBoth(filename: [*c]const u8) ?*PIXA;
pub extern fn pixaaReadFromFiles(dirname: [*c]const u8, substr: [*c]const u8, first: l_int32, nfiles: l_int32) ?*PIXAA;
pub extern fn pixaaRead(filename: [*c]const u8) ?*PIXAA;
pub extern fn pixaaReadStream(fp: ?*FILE) ?*PIXAA;
pub extern fn pixaaReadMem(data: [*c]const l_uint8, size: usize) ?*PIXAA;
pub extern fn pixaaWrite(filename: [*c]const u8, paa: ?*PIXAA) l_ok;
pub extern fn pixaaWriteStream(fp: ?*FILE, paa: ?*PIXAA) l_ok;
pub extern fn pixaaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, paa: ?*PIXAA) l_ok;
pub extern fn pixaccCreate(w: l_int32, h: l_int32, negflag: l_int32) ?*PIXACC;
pub extern fn pixaccCreateFromPix(pix: ?*PIX, negflag: l_int32) ?*PIXACC;
pub extern fn pixaccDestroy(ppixacc: [*c]?*PIXACC) void;
pub extern fn pixaccFinal(pixacc: ?*PIXACC, outdepth: l_int32) ?*PIX;
pub extern fn pixaccGetPix(pixacc: ?*PIXACC) ?*PIX;
pub extern fn pixaccGetOffset(pixacc: ?*PIXACC) l_int32;
pub extern fn pixaccAdd(pixacc: ?*PIXACC, pix: ?*PIX) l_ok;
pub extern fn pixaccSubtract(pixacc: ?*PIXACC, pix: ?*PIX) l_ok;
pub extern fn pixaccMultConst(pixacc: ?*PIXACC, factor: l_float32) l_ok;
pub extern fn pixaccMultConstAccumulate(pixacc: ?*PIXACC, pix: ?*PIX, factor: l_float32) l_ok;
pub extern fn pixSelectBySize(pixs: ?*PIX, width: l_int32, height: l_int32, connectivity: l_int32, @"type": l_int32, relation: l_int32, pchanged: [*c]l_int32) ?*PIX;
pub extern fn pixaSelectBySize(pixas: ?*PIXA, width: l_int32, height: l_int32, @"type": l_int32, relation: l_int32, pchanged: [*c]l_int32) ?*PIXA;
pub extern fn pixaMakeSizeIndicator(pixa: ?*PIXA, width: l_int32, height: l_int32, @"type": l_int32, relation: l_int32) ?*NUMA;
pub extern fn pixSelectByPerimToAreaRatio(pixs: ?*PIX, thresh: l_float32, connectivity: l_int32, @"type": l_int32, pchanged: [*c]l_int32) ?*PIX;
pub extern fn pixaSelectByPerimToAreaRatio(pixas: ?*PIXA, thresh: l_float32, @"type": l_int32, pchanged: [*c]l_int32) ?*PIXA;
pub extern fn pixSelectByPerimSizeRatio(pixs: ?*PIX, thresh: l_float32, connectivity: l_int32, @"type": l_int32, pchanged: [*c]l_int32) ?*PIX;
pub extern fn pixaSelectByPerimSizeRatio(pixas: ?*PIXA, thresh: l_float32, @"type": l_int32, pchanged: [*c]l_int32) ?*PIXA;
pub extern fn pixSelectByAreaFraction(pixs: ?*PIX, thresh: l_float32, connectivity: l_int32, @"type": l_int32, pchanged: [*c]l_int32) ?*PIX;
pub extern fn pixaSelectByAreaFraction(pixas: ?*PIXA, thresh: l_float32, @"type": l_int32, pchanged: [*c]l_int32) ?*PIXA;
pub extern fn pixSelectByArea(pixs: ?*PIX, thresh: l_float32, connectivity: l_int32, @"type": l_int32, pchanged: [*c]l_int32) ?*PIX;
pub extern fn pixaSelectByArea(pixas: ?*PIXA, thresh: l_float32, @"type": l_int32, pchanged: [*c]l_int32) ?*PIXA;
pub extern fn pixSelectByWidthHeightRatio(pixs: ?*PIX, thresh: l_float32, connectivity: l_int32, @"type": l_int32, pchanged: [*c]l_int32) ?*PIX;
pub extern fn pixaSelectByWidthHeightRatio(pixas: ?*PIXA, thresh: l_float32, @"type": l_int32, pchanged: [*c]l_int32) ?*PIXA;
pub extern fn pixaSelectByNumConnComp(pixas: ?*PIXA, nmin: l_int32, nmax: l_int32, connectivity: l_int32, pchanged: [*c]l_int32) ?*PIXA;
pub extern fn pixaSelectWithIndicator(pixas: ?*PIXA, na: ?*NUMA, pchanged: [*c]l_int32) ?*PIXA;
pub extern fn pixRemoveWithIndicator(pixs: ?*PIX, pixa: ?*PIXA, na: ?*NUMA) l_ok;
pub extern fn pixAddWithIndicator(pixs: ?*PIX, pixa: ?*PIXA, na: ?*NUMA) l_ok;
pub extern fn pixaSelectWithString(pixas: ?*PIXA, str: [*c]const u8, perror: [*c]l_int32) ?*PIXA;
pub extern fn pixaRenderComponent(pixs: ?*PIX, pixa: ?*PIXA, index: l_int32) ?*PIX;
pub extern fn pixaSort(pixas: ?*PIXA, sorttype: l_int32, sortorder: l_int32, pnaindex: [*c]?*NUMA, copyflag: l_int32) ?*PIXA;
pub extern fn pixaBinSort(pixas: ?*PIXA, sorttype: l_int32, sortorder: l_int32, pnaindex: [*c]?*NUMA, copyflag: l_int32) ?*PIXA;
pub extern fn pixaSortByIndex(pixas: ?*PIXA, naindex: ?*NUMA, copyflag: l_int32) ?*PIXA;
pub extern fn pixaSort2dByIndex(pixas: ?*PIXA, naa: ?*NUMAA, copyflag: l_int32) ?*PIXAA;
pub extern fn pixaSelectRange(pixas: ?*PIXA, first: l_int32, last: l_int32, copyflag: l_int32) ?*PIXA;
pub extern fn pixaaSelectRange(paas: ?*PIXAA, first: l_int32, last: l_int32, copyflag: l_int32) ?*PIXAA;
pub extern fn pixaaScaleToSize(paas: ?*PIXAA, wd: l_int32, hd: l_int32) ?*PIXAA;
pub extern fn pixaaScaleToSizeVar(paas: ?*PIXAA, nawd: ?*NUMA, nahd: ?*NUMA) ?*PIXAA;
pub extern fn pixaScaleToSize(pixas: ?*PIXA, wd: l_int32, hd: l_int32) ?*PIXA;
pub extern fn pixaScaleToSizeRel(pixas: ?*PIXA, delw: l_int32, delh: l_int32) ?*PIXA;
pub extern fn pixaScale(pixas: ?*PIXA, scalex: l_float32, scaley: l_float32) ?*PIXA;
pub extern fn pixaScaleBySampling(pixas: ?*PIXA, scalex: l_float32, scaley: l_float32) ?*PIXA;
pub extern fn pixaRotate(pixas: ?*PIXA, angle: l_float32, @"type": l_int32, incolor: l_int32, width: l_int32, height: l_int32) ?*PIXA;
pub extern fn pixaRotateOrth(pixas: ?*PIXA, rotation: l_int32) ?*PIXA;
pub extern fn pixaTranslate(pixas: ?*PIXA, hshift: l_int32, vshift: l_int32, incolor: l_int32) ?*PIXA;
pub extern fn pixaAddBorderGeneral(pixad: ?*PIXA, pixas: ?*PIXA, left: l_int32, right: l_int32, top: l_int32, bot: l_int32, val: l_uint32) ?*PIXA;
pub extern fn pixaaFlattenToPixa(paa: ?*PIXAA, pnaindex: [*c]?*NUMA, copyflag: l_int32) ?*PIXA;
pub extern fn pixaaSizeRange(paa: ?*PIXAA, pminw: [*c]l_int32, pminh: [*c]l_int32, pmaxw: [*c]l_int32, pmaxh: [*c]l_int32) l_ok;
pub extern fn pixaSizeRange(pixa: ?*PIXA, pminw: [*c]l_int32, pminh: [*c]l_int32, pmaxw: [*c]l_int32, pmaxh: [*c]l_int32) l_ok;
pub extern fn pixaClipToPix(pixas: ?*PIXA, pixs: ?*PIX) ?*PIXA;
pub extern fn pixaClipToForeground(pixas: ?*PIXA, ppixad: [*c]?*PIXA, pboxa: [*c]?*BOXA) l_ok;
pub extern fn pixaGetRenderingDepth(pixa: ?*PIXA, pdepth: [*c]l_int32) l_ok;
pub extern fn pixaHasColor(pixa: ?*PIXA, phascolor: [*c]l_int32) l_ok;
pub extern fn pixaAnyColormaps(pixa: ?*PIXA, phascmap: [*c]l_int32) l_ok;
pub extern fn pixaGetDepthInfo(pixa: ?*PIXA, pmaxdepth: [*c]l_int32, psame: [*c]l_int32) l_ok;
pub extern fn pixaConvertToSameDepth(pixas: ?*PIXA) ?*PIXA;
pub extern fn pixaConvertToGivenDepth(pixas: ?*PIXA, depth: l_int32) ?*PIXA;
pub extern fn pixaEqual(pixa1: ?*PIXA, pixa2: ?*PIXA, maxdist: l_int32, pnaindex: [*c]?*NUMA, psame: [*c]l_int32) l_ok;
pub extern fn pixaSetFullSizeBoxa(pixa: ?*PIXA) l_ok;
pub extern fn pixaDisplay(pixa: ?*PIXA, w: l_int32, h: l_int32) ?*PIX;
pub extern fn pixaDisplayRandomCmap(pixa: ?*PIXA, w: l_int32, h: l_int32) ?*PIX;
pub extern fn pixaDisplayLinearly(pixas: ?*PIXA, direction: l_int32, scalefactor: l_float32, background: l_int32, spacing: l_int32, border: l_int32, pboxa: [*c]?*BOXA) ?*PIX;
pub extern fn pixaDisplayOnLattice(pixa: ?*PIXA, cellw: l_int32, cellh: l_int32, pncols: [*c]l_int32, pboxa: [*c]?*BOXA) ?*PIX;
pub extern fn pixaDisplayUnsplit(pixa: ?*PIXA, nx: l_int32, ny: l_int32, borderwidth: l_int32, bordercolor: l_uint32) ?*PIX;
pub extern fn pixaDisplayTiled(pixa: ?*PIXA, maxwidth: l_int32, background: l_int32, spacing: l_int32) ?*PIX;
pub extern fn pixaDisplayTiledInRows(pixa: ?*PIXA, outdepth: l_int32, maxwidth: l_int32, scalefactor: l_float32, background: l_int32, spacing: l_int32, border: l_int32) ?*PIX;
pub extern fn pixaDisplayTiledInColumns(pixas: ?*PIXA, nx: l_int32, scalefactor: l_float32, spacing: l_int32, border: l_int32) ?*PIX;
pub extern fn pixaDisplayTiledAndScaled(pixa: ?*PIXA, outdepth: l_int32, tilewidth: l_int32, ncols: l_int32, background: l_int32, spacing: l_int32, border: l_int32) ?*PIX;
pub extern fn pixaDisplayTiledWithText(pixa: ?*PIXA, maxwidth: l_int32, scalefactor: l_float32, spacing: l_int32, border: l_int32, fontsize: l_int32, textcolor: l_uint32) ?*PIX;
pub extern fn pixaDisplayTiledByIndex(pixa: ?*PIXA, na: ?*NUMA, width: l_int32, spacing: l_int32, border: l_int32, fontsize: l_int32, textcolor: l_uint32) ?*PIX;
pub extern fn pixaDisplayPairTiledInColumns(pixas1: ?*PIXA, pixas2: ?*PIXA, nx: l_int32, scalefactor: l_float32, spacing1: l_int32, spacing2: l_int32, border1: l_int32, border2: l_int32, fontsize: l_int32, startindex: l_int32, sa: ?*SARRAY) ?*PIX;
pub extern fn pixaaDisplay(paa: ?*PIXAA, w: l_int32, h: l_int32) ?*PIX;
pub extern fn pixaaDisplayByPixa(paa: ?*PIXAA, maxnx: l_int32, scalefactor: l_float32, hspacing: l_int32, vspacing: l_int32, border: l_int32) ?*PIX;
pub extern fn pixaaDisplayTiledAndScaled(paa: ?*PIXAA, outdepth: l_int32, tilewidth: l_int32, ncols: l_int32, background: l_int32, spacing: l_int32, border: l_int32) ?*PIXA;
pub extern fn pixaConvertTo1(pixas: ?*PIXA, thresh: l_int32) ?*PIXA;
pub extern fn pixaConvertTo8(pixas: ?*PIXA, cmapflag: l_int32) ?*PIXA;
pub extern fn pixaConvertTo8Colormap(pixas: ?*PIXA, dither: l_int32) ?*PIXA;
pub extern fn pixaConvertTo32(pixas: ?*PIXA) ?*PIXA;
pub extern fn pixaConstrainedSelect(pixas: ?*PIXA, first: l_int32, last: l_int32, nmax: l_int32, use_pairs: l_int32, copyflag: l_int32) ?*PIXA;
pub extern fn pixaSelectToPdf(pixas: ?*PIXA, first: l_int32, last: l_int32, res: l_int32, scalefactor: l_float32, @"type": l_int32, quality: l_int32, color: l_uint32, fontsize: l_int32, fileout: [*c]const u8) l_ok;
pub extern fn pixaMakeFromTiledPixa(pixas: ?*PIXA, w: l_int32, h: l_int32, nsamp: l_int32) ?*PIXA;
pub extern fn pixaMakeFromTiledPix(pixs: ?*PIX, w: l_int32, h: l_int32, start: l_int32, num: l_int32, boxa: ?*BOXA) ?*PIXA;
pub extern fn pixGetTileCount(pix: ?*PIX, pn: [*c]l_int32) l_ok;
pub extern fn pixaDisplayMultiTiled(pixas: ?*PIXA, nx: l_int32, ny: l_int32, maxw: l_int32, maxh: l_int32, scalefactor: l_float32, spacing: l_int32, border: l_int32) ?*PIXA;
pub extern fn pixaSplitIntoFiles(pixas: ?*PIXA, nsplit: l_int32, scale: l_float32, outwidth: l_int32, write_pixa: l_int32, write_pix: l_int32, write_pdf: l_int32) l_ok;
pub extern fn convertToNUpFiles(dir: [*c]const u8, substr: [*c]const u8, nx: l_int32, ny: l_int32, tw: l_int32, spacing: l_int32, border: l_int32, fontsize: l_int32, outdir: [*c]const u8) l_ok;
pub extern fn convertToNUpPixa(dir: [*c]const u8, substr: [*c]const u8, nx: l_int32, ny: l_int32, tw: l_int32, spacing: l_int32, border: l_int32, fontsize: l_int32) ?*PIXA;
pub extern fn pixaConvertToNUpPixa(pixas: ?*PIXA, sa: ?*SARRAY, nx: l_int32, ny: l_int32, tw: l_int32, spacing: l_int32, border: l_int32, fontsize: l_int32) ?*PIXA;
pub extern fn pixaCompareInPdf(pixa1: ?*PIXA, pixa2: ?*PIXA, nx: l_int32, ny: l_int32, tw: l_int32, spacing: l_int32, border: l_int32, fontsize: l_int32, fileout: [*c]const u8) l_ok;
pub extern fn pmsCreate(minsize: usize, smallest: usize, numalloc: ?*NUMA, logfile: [*c]const u8) l_ok;
pub extern fn pmsDestroy() void;
pub extern fn pmsCustomAlloc(nbytes: usize) ?*anyopaque;
pub extern fn pmsCustomDealloc(data: ?*anyopaque) void;
pub extern fn pmsGetAlloc(nbytes: usize) ?*anyopaque;
pub extern fn pmsGetLevelForAlloc(nbytes: usize, plevel: [*c]l_int32) l_ok;
pub extern fn pmsGetLevelForDealloc(data: ?*anyopaque, plevel: [*c]l_int32) l_ok;
pub extern fn pmsLogInfo() void;
pub extern fn pixAddConstantGray(pixs: ?*PIX, val: l_int32) l_ok;
pub extern fn pixMultConstantGray(pixs: ?*PIX, val: l_float32) l_ok;
pub extern fn pixAddGray(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX) ?*PIX;
pub extern fn pixSubtractGray(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX) ?*PIX;
pub extern fn pixMultiplyGray(pixs: ?*PIX, pixg: ?*PIX, norm: l_float32) ?*PIX;
pub extern fn pixThresholdToValue(pixd: ?*PIX, pixs: ?*PIX, threshval: l_int32, setval: l_int32) ?*PIX;
pub extern fn pixInitAccumulate(w: l_int32, h: l_int32, offset: l_uint32) ?*PIX;
pub extern fn pixFinalAccumulate(pixs: ?*PIX, offset: l_uint32, depth: l_int32) ?*PIX;
pub extern fn pixFinalAccumulateThreshold(pixs: ?*PIX, offset: l_uint32, threshold: l_uint32) ?*PIX;
pub extern fn pixAccumulate(pixd: ?*PIX, pixs: ?*PIX, op: l_int32) l_ok;
pub extern fn pixMultConstAccumulate(pixs: ?*PIX, factor: l_float32, offset: l_uint32) l_ok;
pub extern fn pixAbsDifference(pixs1: ?*PIX, pixs2: ?*PIX) ?*PIX;
pub extern fn pixAddRGB(pixs1: ?*PIX, pixs2: ?*PIX) ?*PIX;
pub extern fn pixMinOrMax(pixd: ?*PIX, pixs1: ?*PIX, pixs2: ?*PIX, @"type": l_int32) ?*PIX;
pub extern fn pixMaxDynamicRange(pixs: ?*PIX, @"type": l_int32) ?*PIX;
pub extern fn pixMaxDynamicRangeRGB(pixs: ?*PIX, @"type": l_int32) ?*PIX;
pub extern fn linearScaleRGBVal(sval: l_uint32, factor: l_float32) l_uint32;
pub extern fn logScaleRGBVal(sval: l_uint32, tab: [*c]l_float32, factor: l_float32) l_uint32;
pub extern fn makeLogBase2Tab() [*c]l_float32;
pub extern fn getLogBase2(val: l_int32, logtab: [*c]l_float32) l_float32;
pub extern fn pixcompCreateFromPix(pix: ?*PIX, comptype: l_int32) ?*PIXC;
pub extern fn pixcompCreateFromString(data: [*c]l_uint8, size: usize, copyflag: l_int32) ?*PIXC;
pub extern fn pixcompCreateFromFile(filename: [*c]const u8, comptype: l_int32) ?*PIXC;
pub extern fn pixcompDestroy(ppixc: [*c]?*PIXC) void;
pub extern fn pixcompCopy(pixcs: ?*PIXC) ?*PIXC;
pub extern fn pixcompGetDimensions(pixc: ?*PIXC, pw: [*c]l_int32, ph: [*c]l_int32, pd: [*c]l_int32) l_ok;
pub extern fn pixcompGetParameters(pixc: ?*PIXC, pxres: [*c]l_int32, pyres: [*c]l_int32, pcomptype: [*c]l_int32, pcmapflag: [*c]l_int32) l_ok;
pub extern fn pixcompDetermineFormat(comptype: l_int32, d: l_int32, cmapflag: l_int32, pformat: [*c]l_int32) l_ok;
pub extern fn pixCreateFromPixcomp(pixc: ?*PIXC) ?*PIX;
pub extern fn pixacompCreate(n: l_int32) ?*PIXAC;
pub extern fn pixacompCreateWithInit(n: l_int32, offset: l_int32, pix: ?*PIX, comptype: l_int32) ?*PIXAC;
pub extern fn pixacompCreateFromPixa(pixa: ?*PIXA, comptype: l_int32, accesstype: l_int32) ?*PIXAC;
pub extern fn pixacompCreateFromFiles(dirname: [*c]const u8, substr: [*c]const u8, comptype: l_int32) ?*PIXAC;
pub extern fn pixacompCreateFromSA(sa: ?*SARRAY, comptype: l_int32) ?*PIXAC;
pub extern fn pixacompDestroy(ppixac: [*c]?*PIXAC) void;
pub extern fn pixacompAddPix(pixac: ?*PIXAC, pix: ?*PIX, comptype: l_int32) l_ok;
pub extern fn pixacompAddPixcomp(pixac: ?*PIXAC, pixc: ?*PIXC, copyflag: l_int32) l_ok;
pub extern fn pixacompReplacePix(pixac: ?*PIXAC, index: l_int32, pix: ?*PIX, comptype: l_int32) l_ok;
pub extern fn pixacompReplacePixcomp(pixac: ?*PIXAC, index: l_int32, pixc: ?*PIXC) l_ok;
pub extern fn pixacompAddBox(pixac: ?*PIXAC, box: ?*BOX, copyflag: l_int32) l_ok;
pub extern fn pixacompGetCount(pixac: ?*PIXAC) l_int32;
pub extern fn pixacompGetPixcomp(pixac: ?*PIXAC, index: l_int32, copyflag: l_int32) ?*PIXC;
pub extern fn pixacompGetPix(pixac: ?*PIXAC, index: l_int32) ?*PIX;
pub extern fn pixacompGetPixDimensions(pixac: ?*PIXAC, index: l_int32, pw: [*c]l_int32, ph: [*c]l_int32, pd: [*c]l_int32) l_ok;
pub extern fn pixacompGetBoxa(pixac: ?*PIXAC, accesstype: l_int32) ?*BOXA;
pub extern fn pixacompGetBoxaCount(pixac: ?*PIXAC) l_int32;
pub extern fn pixacompGetBox(pixac: ?*PIXAC, index: l_int32, accesstype: l_int32) ?*BOX;
pub extern fn pixacompGetBoxGeometry(pixac: ?*PIXAC, index: l_int32, px: [*c]l_int32, py: [*c]l_int32, pw: [*c]l_int32, ph: [*c]l_int32) l_ok;
pub extern fn pixacompGetOffset(pixac: ?*PIXAC) l_int32;
pub extern fn pixacompSetOffset(pixac: ?*PIXAC, offset: l_int32) l_ok;
pub extern fn pixaCreateFromPixacomp(pixac: ?*PIXAC, accesstype: l_int32) ?*PIXA;
pub extern fn pixacompJoin(pixacd: ?*PIXAC, pixacs: ?*PIXAC, istart: l_int32, iend: l_int32) l_ok;
pub extern fn pixacompInterleave(pixac1: ?*PIXAC, pixac2: ?*PIXAC) ?*PIXAC;
pub extern fn pixacompRead(filename: [*c]const u8) ?*PIXAC;
pub extern fn pixacompReadStream(fp: ?*FILE) ?*PIXAC;
pub extern fn pixacompReadMem(data: [*c]const l_uint8, size: usize) ?*PIXAC;
pub extern fn pixacompWrite(filename: [*c]const u8, pixac: ?*PIXAC) l_ok;
pub extern fn pixacompWriteStream(fp: ?*FILE, pixac: ?*PIXAC) l_ok;
pub extern fn pixacompWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, pixac: ?*PIXAC) l_ok;
pub extern fn pixacompConvertToPdf(pixac: ?*PIXAC, res: l_int32, scalefactor: l_float32, @"type": l_int32, quality: l_int32, title: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn pixacompConvertToPdfData(pixac: ?*PIXAC, res: l_int32, scalefactor: l_float32, @"type": l_int32, quality: l_int32, title: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn pixacompFastConvertToPdfData(pixac: ?*PIXAC, title: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize) l_ok;
pub extern fn pixacompWriteStreamInfo(fp: ?*FILE, pixac: ?*PIXAC, text: [*c]const u8) l_ok;
pub extern fn pixcompWriteStreamInfo(fp: ?*FILE, pixc: ?*PIXC, text: [*c]const u8) l_ok;
pub extern fn pixacompDisplayTiledAndScaled(pixac: ?*PIXAC, outdepth: l_int32, tilewidth: l_int32, ncols: l_int32, background: l_int32, spacing: l_int32, border: l_int32) ?*PIX;
pub extern fn pixacompWriteFiles(pixac: ?*PIXAC, subdir: [*c]const u8) l_ok;
pub extern fn pixcompWriteFile(rootname: [*c]const u8, pixc: ?*PIXC) l_ok;
pub extern fn pixThreshold8(pixs: ?*PIX, d: l_int32, nlevels: l_int32, cmapflag: l_int32) ?*PIX;
pub extern fn pixRemoveColormapGeneral(pixs: ?*PIX, @"type": l_int32, ifnocmap: l_int32) ?*PIX;
pub extern fn pixRemoveColormap(pixs: ?*PIX, @"type": l_int32) ?*PIX;
pub extern fn pixAddGrayColormap8(pixs: ?*PIX) l_ok;
pub extern fn pixAddMinimalGrayColormap8(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertRGBToLuminance(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertRGBToGrayGeneral(pixs: ?*PIX, @"type": l_int32, rwt: l_float32, gwt: l_float32, bwt: l_float32) ?*PIX;
pub extern fn pixConvertRGBToGray(pixs: ?*PIX, rwt: l_float32, gwt: l_float32, bwt: l_float32) ?*PIX;
pub extern fn pixConvertRGBToGrayFast(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertRGBToGrayMinMax(pixs: ?*PIX, @"type": l_int32) ?*PIX;
pub extern fn pixConvertRGBToGraySatBoost(pixs: ?*PIX, refval: l_int32) ?*PIX;
pub extern fn pixConvertRGBToGrayArb(pixs: ?*PIX, rc: l_float32, gc: l_float32, bc: l_float32) ?*PIX;
pub extern fn pixConvertRGBToBinaryArb(pixs: ?*PIX, rc: l_float32, gc: l_float32, bc: l_float32, thresh: l_int32, relation: l_int32) ?*PIX;
pub extern fn pixConvertGrayToColormap(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertGrayToColormap8(pixs: ?*PIX, mindepth: l_int32) ?*PIX;
pub extern fn pixColorizeGray(pixs: ?*PIX, color: l_uint32, cmapflag: l_int32) ?*PIX;
pub extern fn pixConvertRGBToColormap(pixs: ?*PIX, ditherflag: l_int32) ?*PIX;
pub extern fn pixConvertCmapTo1(pixs: ?*PIX) ?*PIX;
pub extern fn pixQuantizeIfFewColors(pixs: ?*PIX, maxcolors: l_int32, mingraycolors: l_int32, octlevel: l_int32, ppixd: [*c]?*PIX) l_ok;
pub extern fn pixConvert16To8(pixs: ?*PIX, @"type": l_int32) ?*PIX;
pub extern fn pixConvertGrayToFalseColor(pixs: ?*PIX, gamma: l_float32) ?*PIX;
pub extern fn pixUnpackBinary(pixs: ?*PIX, depth: l_int32, invert: l_int32) ?*PIX;
pub extern fn pixConvert1To16(pixd: ?*PIX, pixs: ?*PIX, val0: l_uint16, val1: l_uint16) ?*PIX;
pub extern fn pixConvert1To32(pixd: ?*PIX, pixs: ?*PIX, val0: l_uint32, val1: l_uint32) ?*PIX;
pub extern fn pixConvert1To2Cmap(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvert1To2(pixd: ?*PIX, pixs: ?*PIX, val0: l_int32, val1: l_int32) ?*PIX;
pub extern fn pixConvert1To4Cmap(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvert1To4(pixd: ?*PIX, pixs: ?*PIX, val0: l_int32, val1: l_int32) ?*PIX;
pub extern fn pixConvert1To8Cmap(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvert1To8(pixd: ?*PIX, pixs: ?*PIX, val0: l_uint8, val1: l_uint8) ?*PIX;
pub extern fn pixConvert2To8(pixs: ?*PIX, val0: l_uint8, val1: l_uint8, val2: l_uint8, val3: l_uint8, cmapflag: l_int32) ?*PIX;
pub extern fn pixConvert4To8(pixs: ?*PIX, cmapflag: l_int32) ?*PIX;
pub extern fn pixConvert8To16(pixs: ?*PIX, leftshift: l_int32) ?*PIX;
pub extern fn pixConvertTo2(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvert8To2(pix: ?*PIX) ?*PIX;
pub extern fn pixConvertTo4(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvert8To4(pix: ?*PIX) ?*PIX;
pub extern fn pixConvertTo1Adaptive(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertTo1(pixs: ?*PIX, threshold: l_int32) ?*PIX;
pub extern fn pixConvertTo1BySampling(pixs: ?*PIX, factor: l_int32, threshold: l_int32) ?*PIX;
pub extern fn pixConvertTo8(pixs: ?*PIX, cmapflag: l_int32) ?*PIX;
pub extern fn pixConvertTo8BySampling(pixs: ?*PIX, factor: l_int32, cmapflag: l_int32) ?*PIX;
pub extern fn pixConvertTo8Colormap(pixs: ?*PIX, dither: l_int32) ?*PIX;
pub extern fn pixConvertTo16(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertTo32(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertTo32BySampling(pixs: ?*PIX, factor: l_int32) ?*PIX;
pub extern fn pixConvert8To32(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertTo8Or32(pixs: ?*PIX, copyflag: l_int32, warnflag: l_int32) ?*PIX;
pub extern fn pixConvert24To32(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvert32To24(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvert32To16(pixs: ?*PIX, @"type": l_int32) ?*PIX;
pub extern fn pixConvert32To8(pixs: ?*PIX, type16: l_int32, type8: l_int32) ?*PIX;
pub extern fn pixRemoveAlpha(pixs: ?*PIX) ?*PIX;
pub extern fn pixAddAlphaTo1bpp(pixd: ?*PIX, pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertLossless(pixs: ?*PIX, d: l_int32) ?*PIX;
pub extern fn pixConvertForPSWrap(pixs: ?*PIX) ?*PIX;
pub extern fn pixConvertToSubpixelRGB(pixs: ?*PIX, scalex: l_float32, scaley: l_float32, order: l_int32) ?*PIX;
pub extern fn pixConvertGrayToSubpixelRGB(pixs: ?*PIX, scalex: l_float32, scaley: l_float32, order: l_int32) ?*PIX;
pub extern fn pixConvertColorToSubpixelRGB(pixs: ?*PIX, scalex: l_float32, scaley: l_float32, order: l_int32) ?*PIX;
pub extern fn l_setNeutralBoostVal(val: l_int32) void;
pub extern fn pixConnCompTransform(pixs: ?*PIX, connect: l_int32, depth: l_int32) ?*PIX;
pub extern fn pixConnCompAreaTransform(pixs: ?*PIX, connect: l_int32) ?*PIX;
pub extern fn pixConnCompIncrInit(pixs: ?*PIX, conn: l_int32, ppixd: [*c]?*PIX, pptaa: [*c]?*PTAA, pncc: [*c]l_int32) l_ok;
pub extern fn pixConnCompIncrAdd(pixs: ?*PIX, ptaa: ?*PTAA, pncc: [*c]l_int32, x: l_float32, y: l_float32, debug: l_int32) l_int32;
pub extern fn pixGetSortedNeighborValues(pixs: ?*PIX, x: l_int32, y: l_int32, conn: l_int32, pneigh: [*c][*c]l_int32, pnvals: [*c]l_int32) l_ok;
pub extern fn pixLocToColorTransform(pixs: ?*PIX) ?*PIX;
pub extern fn pixTilingCreate(pixs: ?*PIX, nx: l_int32, ny: l_int32, w: l_int32, h: l_int32, xoverlap: l_int32, yoverlap: l_int32) ?*PIXTILING;
pub extern fn pixTilingDestroy(ppt: [*c]?*PIXTILING) void;
pub extern fn pixTilingGetCount(pt: ?*PIXTILING, pnx: [*c]l_int32, pny: [*c]l_int32) l_ok;
pub extern fn pixTilingGetSize(pt: ?*PIXTILING, pw: [*c]l_int32, ph: [*c]l_int32) l_ok;
pub extern fn pixTilingGetTile(pt: ?*PIXTILING, i: l_int32, j: l_int32) ?*PIX;
pub extern fn pixTilingNoStripOnPaint(pt: ?*PIXTILING) l_ok;
pub extern fn pixTilingPaintTile(pixd: ?*PIX, i: l_int32, j: l_int32, pixs: ?*PIX, pt: ?*PIXTILING) l_ok;
pub extern fn pixReadStreamPng(fp: ?*FILE) ?*PIX;
pub extern fn readHeaderPng(filename: [*c]const u8, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, piscmap: [*c]l_int32) l_ok;
pub extern fn freadHeaderPng(fp: ?*FILE, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, piscmap: [*c]l_int32) l_ok;
pub extern fn readHeaderMemPng(data: [*c]const l_uint8, size: usize, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, piscmap: [*c]l_int32) l_ok;
pub extern fn fgetPngResolution(fp: ?*FILE, pxres: [*c]l_int32, pyres: [*c]l_int32) l_int32;
pub extern fn isPngInterlaced(filename: [*c]const u8, pinterlaced: [*c]l_int32) l_ok;
pub extern fn fgetPngColormapInfo(fp: ?*FILE, pcmap: [*c]?*PIXCMAP, ptransparency: [*c]l_int32) l_ok;
pub extern fn pixWritePng(filename: [*c]const u8, pix: ?*PIX, gamma: l_float32) l_ok;
pub extern fn pixWriteStreamPng(fp: ?*FILE, pix: ?*PIX, gamma: l_float32) l_ok;
pub extern fn pixSetZlibCompression(pix: ?*PIX, compval: l_int32) l_ok;
pub extern fn l_pngSetReadStrip16To8(flag: l_int32) void;
pub extern fn pixReadMemPng(filedata: [*c]const l_uint8, filesize: usize) ?*PIX;
pub extern fn pixWriteMemPng(pfiledata: [*c][*c]l_uint8, pfilesize: [*c]usize, pix: ?*PIX, gamma: l_float32) l_ok;
pub extern fn pixReadStreamPnm(fp: ?*FILE) ?*PIX;
pub extern fn readHeaderPnm(filename: [*c]const u8, pw: [*c]l_int32, ph: [*c]l_int32, pd: [*c]l_int32, ptype: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32) l_ok;
pub extern fn freadHeaderPnm(fp: ?*FILE, pw: [*c]l_int32, ph: [*c]l_int32, pd: [*c]l_int32, ptype: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32) l_ok;
pub extern fn pixWriteStreamPnm(fp: ?*FILE, pix: ?*PIX) l_ok;
pub extern fn pixWriteStreamAsciiPnm(fp: ?*FILE, pix: ?*PIX) l_ok;
pub extern fn pixWriteStreamPam(fp: ?*FILE, pix: ?*PIX) l_ok;
pub extern fn pixReadMemPnm(data: [*c]const l_uint8, size: usize) ?*PIX;
pub extern fn readHeaderMemPnm(data: [*c]const l_uint8, size: usize, pw: [*c]l_int32, ph: [*c]l_int32, pd: [*c]l_int32, ptype: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32) l_ok;
pub extern fn pixWriteMemPnm(pdata: [*c][*c]l_uint8, psize: [*c]usize, pix: ?*PIX) l_ok;
pub extern fn pixWriteMemPam(pdata: [*c][*c]l_uint8, psize: [*c]usize, pix: ?*PIX) l_ok;
pub extern fn pixProjectiveSampledPta(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, incolor: l_int32) ?*PIX;
pub extern fn pixProjectiveSampled(pixs: ?*PIX, vc: [*c]l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixProjectivePta(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, incolor: l_int32) ?*PIX;
pub extern fn pixProjective(pixs: ?*PIX, vc: [*c]l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixProjectivePtaColor(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, colorval: l_uint32) ?*PIX;
pub extern fn pixProjectiveColor(pixs: ?*PIX, vc: [*c]l_float32, colorval: l_uint32) ?*PIX;
pub extern fn pixProjectivePtaGray(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, grayval: l_uint8) ?*PIX;
pub extern fn pixProjectiveGray(pixs: ?*PIX, vc: [*c]l_float32, grayval: l_uint8) ?*PIX;
pub extern fn pixProjectivePtaWithAlpha(pixs: ?*PIX, ptad: ?*PTA, ptas: ?*PTA, pixg: ?*PIX, fract: l_float32, border: l_int32) ?*PIX;
pub extern fn getProjectiveXformCoeffs(ptas: ?*PTA, ptad: ?*PTA, pvc: [*c][*c]l_float32) l_ok;
pub extern fn projectiveXformSampledPt(vc: [*c]l_float32, x: l_int32, y: l_int32, pxp: [*c]l_int32, pyp: [*c]l_int32) l_ok;
pub extern fn projectiveXformPt(vc: [*c]l_float32, x: l_int32, y: l_int32, pxp: [*c]l_float32, pyp: [*c]l_float32) l_ok;
pub extern fn convertFilesToPS(dirin: [*c]const u8, substr: [*c]const u8, res: l_int32, fileout: [*c]const u8) l_ok;
pub extern fn sarrayConvertFilesToPS(sa: ?*SARRAY, res: l_int32, fileout: [*c]const u8) l_ok;
pub extern fn convertFilesFittedToPS(dirin: [*c]const u8, substr: [*c]const u8, xpts: l_float32, ypts: l_float32, fileout: [*c]const u8) l_ok;
pub extern fn sarrayConvertFilesFittedToPS(sa: ?*SARRAY, xpts: l_float32, ypts: l_float32, fileout: [*c]const u8) l_ok;
pub extern fn writeImageCompressedToPSFile(filein: [*c]const u8, fileout: [*c]const u8, res: l_int32, pindex: [*c]l_int32) l_ok;
pub extern fn convertSegmentedPagesToPS(pagedir: [*c]const u8, pagestr: [*c]const u8, page_numpre: l_int32, maskdir: [*c]const u8, maskstr: [*c]const u8, mask_numpre: l_int32, numpost: l_int32, maxnum: l_int32, textscale: l_float32, imagescale: l_float32, threshold: l_int32, fileout: [*c]const u8) l_ok;
pub extern fn pixWriteSegmentedPageToPS(pixs: ?*PIX, pixm: ?*PIX, textscale: l_float32, imagescale: l_float32, threshold: l_int32, pageno: l_int32, fileout: [*c]const u8) l_ok;
pub extern fn pixWriteMixedToPS(pixb: ?*PIX, pixc: ?*PIX, scale: l_float32, pageno: l_int32, fileout: [*c]const u8) l_ok;
pub extern fn convertToPSEmbed(filein: [*c]const u8, fileout: [*c]const u8, level: l_int32) l_ok;
pub extern fn pixaWriteCompressedToPS(pixa: ?*PIXA, fileout: [*c]const u8, res: l_int32, level: l_int32) l_ok;
pub extern fn pixWriteCompressedToPS(pix: ?*PIX, fileout: [*c]const u8, res: l_int32, level: l_int32, pindex: [*c]l_int32) l_ok;
pub extern fn pixWritePSEmbed(filein: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn pixWriteStreamPS(fp: ?*FILE, pix: ?*PIX, box: ?*BOX, res: l_int32, scale: l_float32) l_ok;
pub extern fn pixWriteStringPS(pixs: ?*PIX, box: ?*BOX, res: l_int32, scale: l_float32) [*c]u8;
pub extern fn generateUncompressedPS(hexdata: [*c]u8, w: l_int32, h: l_int32, d: l_int32, psbpl: l_int32, bps: l_int32, xpt: l_float32, ypt: l_float32, wpt: l_float32, hpt: l_float32, boxflag: l_int32) [*c]u8;
pub extern fn convertJpegToPSEmbed(filein: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn convertJpegToPS(filein: [*c]const u8, fileout: [*c]const u8, operation: [*c]const u8, x: l_int32, y: l_int32, res: l_int32, scale: l_float32, pageno: l_int32, endpage: l_int32) l_ok;
pub extern fn convertG4ToPSEmbed(filein: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn convertG4ToPS(filein: [*c]const u8, fileout: [*c]const u8, operation: [*c]const u8, x: l_int32, y: l_int32, res: l_int32, scale: l_float32, pageno: l_int32, maskflag: l_int32, endpage: l_int32) l_ok;
pub extern fn convertTiffMultipageToPS(filein: [*c]const u8, fileout: [*c]const u8, fillfract: l_float32) l_ok;
pub extern fn convertFlateToPSEmbed(filein: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn convertFlateToPS(filein: [*c]const u8, fileout: [*c]const u8, operation: [*c]const u8, x: l_int32, y: l_int32, res: l_int32, scale: l_float32, pageno: l_int32, endpage: l_int32) l_ok;
pub extern fn pixWriteMemPS(pdata: [*c][*c]l_uint8, psize: [*c]usize, pix: ?*PIX, box: ?*BOX, res: l_int32, scale: l_float32) l_ok;
pub extern fn getResLetterPage(w: l_int32, h: l_int32, fillfract: l_float32) l_int32;
pub extern fn getResA4Page(w: l_int32, h: l_int32, fillfract: l_float32) l_int32;
pub extern fn l_psWriteBoundingBox(flag: l_int32) void;
pub extern fn ptaCreate(n: l_int32) ?*PTA;
pub extern fn ptaCreateFromNuma(nax: ?*NUMA, nay: ?*NUMA) ?*PTA;
pub extern fn ptaDestroy(ppta: [*c]?*PTA) void;
pub extern fn ptaCopy(pta: ?*PTA) ?*PTA;
pub extern fn ptaCopyRange(ptas: ?*PTA, istart: l_int32, iend: l_int32) ?*PTA;
pub extern fn ptaClone(pta: ?*PTA) ?*PTA;
pub extern fn ptaEmpty(pta: ?*PTA) l_ok;
pub extern fn ptaAddPt(pta: ?*PTA, x: l_float32, y: l_float32) l_ok;
pub extern fn ptaInsertPt(pta: ?*PTA, index: l_int32, x: l_int32, y: l_int32) l_ok;
pub extern fn ptaRemovePt(pta: ?*PTA, index: l_int32) l_ok;
pub extern fn ptaGetCount(pta: ?*PTA) l_int32;
pub extern fn ptaGetPt(pta: ?*PTA, index: l_int32, px: [*c]l_float32, py: [*c]l_float32) l_ok;
pub extern fn ptaGetIPt(pta: ?*PTA, index: l_int32, px: [*c]l_int32, py: [*c]l_int32) l_ok;
pub extern fn ptaSetPt(pta: ?*PTA, index: l_int32, x: l_float32, y: l_float32) l_ok;
pub extern fn ptaGetArrays(pta: ?*PTA, pnax: [*c]?*NUMA, pnay: [*c]?*NUMA) l_ok;
pub extern fn ptaRead(filename: [*c]const u8) ?*PTA;
pub extern fn ptaReadStream(fp: ?*FILE) ?*PTA;
pub extern fn ptaReadMem(data: [*c]const l_uint8, size: usize) ?*PTA;
pub extern fn ptaWriteDebug(filename: [*c]const u8, pta: ?*PTA, @"type": l_int32) l_ok;
pub extern fn ptaWrite(filename: [*c]const u8, pta: ?*PTA, @"type": l_int32) l_ok;
pub extern fn ptaWriteStream(fp: ?*FILE, pta: ?*PTA, @"type": l_int32) l_ok;
pub extern fn ptaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, pta: ?*PTA, @"type": l_int32) l_ok;
pub extern fn ptaaCreate(n: l_int32) ?*PTAA;
pub extern fn ptaaDestroy(pptaa: [*c]?*PTAA) void;
pub extern fn ptaaAddPta(ptaa: ?*PTAA, pta: ?*PTA, copyflag: l_int32) l_ok;
pub extern fn ptaaGetCount(ptaa: ?*PTAA) l_int32;
pub extern fn ptaaGetPta(ptaa: ?*PTAA, index: l_int32, accessflag: l_int32) ?*PTA;
pub extern fn ptaaGetPt(ptaa: ?*PTAA, ipta: l_int32, jpt: l_int32, px: [*c]l_float32, py: [*c]l_float32) l_ok;
pub extern fn ptaaInitFull(ptaa: ?*PTAA, pta: ?*PTA) l_ok;
pub extern fn ptaaReplacePta(ptaa: ?*PTAA, index: l_int32, pta: ?*PTA) l_ok;
pub extern fn ptaaAddPt(ptaa: ?*PTAA, ipta: l_int32, x: l_float32, y: l_float32) l_ok;
pub extern fn ptaaTruncate(ptaa: ?*PTAA) l_ok;
pub extern fn ptaaRead(filename: [*c]const u8) ?*PTAA;
pub extern fn ptaaReadStream(fp: ?*FILE) ?*PTAA;
pub extern fn ptaaReadMem(data: [*c]const l_uint8, size: usize) ?*PTAA;
pub extern fn ptaaWriteDebug(filename: [*c]const u8, ptaa: ?*PTAA, @"type": l_int32) l_ok;
pub extern fn ptaaWrite(filename: [*c]const u8, ptaa: ?*PTAA, @"type": l_int32) l_ok;
pub extern fn ptaaWriteStream(fp: ?*FILE, ptaa: ?*PTAA, @"type": l_int32) l_ok;
pub extern fn ptaaWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, ptaa: ?*PTAA, @"type": l_int32) l_ok;
pub extern fn ptaSubsample(ptas: ?*PTA, subfactor: l_int32) ?*PTA;
pub extern fn ptaJoin(ptad: ?*PTA, ptas: ?*PTA, istart: l_int32, iend: l_int32) l_ok;
pub extern fn ptaaJoin(ptaad: ?*PTAA, ptaas: ?*PTAA, istart: l_int32, iend: l_int32) l_ok;
pub extern fn ptaReverse(ptas: ?*PTA, @"type": l_int32) ?*PTA;
pub extern fn ptaTranspose(ptas: ?*PTA) ?*PTA;
pub extern fn ptaCyclicPerm(ptas: ?*PTA, xs: l_int32, ys: l_int32) ?*PTA;
pub extern fn ptaSelectRange(ptas: ?*PTA, first: l_int32, last: l_int32) ?*PTA;
pub extern fn ptaGetBoundingRegion(pta: ?*PTA) ?*BOX;
pub extern fn ptaGetRange(pta: ?*PTA, pminx: [*c]l_float32, pmaxx: [*c]l_float32, pminy: [*c]l_float32, pmaxy: [*c]l_float32) l_ok;
pub extern fn ptaGetInsideBox(ptas: ?*PTA, box: ?*BOX) ?*PTA;
pub extern fn pixFindCornerPixels(pixs: ?*PIX) ?*PTA;
pub extern fn ptaContainsPt(pta: ?*PTA, x: l_int32, y: l_int32) l_int32;
pub extern fn ptaTestIntersection(pta1: ?*PTA, pta2: ?*PTA) l_int32;
pub extern fn ptaTransform(ptas: ?*PTA, shiftx: l_int32, shifty: l_int32, scalex: l_float32, scaley: l_float32) ?*PTA;
pub extern fn ptaPtInsidePolygon(pta: ?*PTA, x: l_float32, y: l_float32, pinside: [*c]l_int32) l_int32;
pub extern fn l_angleBetweenVectors(x1: l_float32, y1: l_float32, x2: l_float32, y2: l_float32) l_float32;
pub extern fn ptaPolygonIsConvex(pta: ?*PTA, pisconvex: [*c]l_int32) l_int32;
pub extern fn ptaGetMinMax(pta: ?*PTA, pxmin: [*c]l_float32, pymin: [*c]l_float32, pxmax: [*c]l_float32, pymax: [*c]l_float32) l_ok;
pub extern fn ptaSelectByValue(ptas: ?*PTA, xth: l_float32, yth: l_float32, @"type": l_int32, relation: l_int32) ?*PTA;
pub extern fn ptaCropToMask(ptas: ?*PTA, pixm: ?*PIX) ?*PTA;
pub extern fn ptaGetLinearLSF(pta: ?*PTA, pa: [*c]l_float32, pb: [*c]l_float32, pnafit: [*c]?*NUMA) l_ok;
pub extern fn ptaGetQuadraticLSF(pta: ?*PTA, pa: [*c]l_float32, pb: [*c]l_float32, pc: [*c]l_float32, pnafit: [*c]?*NUMA) l_ok;
pub extern fn ptaGetCubicLSF(pta: ?*PTA, pa: [*c]l_float32, pb: [*c]l_float32, pc: [*c]l_float32, pd: [*c]l_float32, pnafit: [*c]?*NUMA) l_ok;
pub extern fn ptaGetQuarticLSF(pta: ?*PTA, pa: [*c]l_float32, pb: [*c]l_float32, pc: [*c]l_float32, pd: [*c]l_float32, pe: [*c]l_float32, pnafit: [*c]?*NUMA) l_ok;
pub extern fn ptaNoisyLinearLSF(pta: ?*PTA, factor: l_float32, pptad: [*c]?*PTA, pa: [*c]l_float32, pb: [*c]l_float32, pmederr: [*c]l_float32, pnafit: [*c]?*NUMA) l_ok;
pub extern fn ptaNoisyQuadraticLSF(pta: ?*PTA, factor: l_float32, pptad: [*c]?*PTA, pa: [*c]l_float32, pb: [*c]l_float32, pc: [*c]l_float32, pmederr: [*c]l_float32, pnafit: [*c]?*NUMA) l_ok;
pub extern fn applyLinearFit(a: l_float32, b: l_float32, x: l_float32, py: [*c]l_float32) l_ok;
pub extern fn applyQuadraticFit(a: l_float32, b: l_float32, c: l_float32, x: l_float32, py: [*c]l_float32) l_ok;
pub extern fn applyCubicFit(a: l_float32, b: l_float32, c: l_float32, d: l_float32, x: l_float32, py: [*c]l_float32) l_ok;
pub extern fn applyQuarticFit(a: l_float32, b: l_float32, c: l_float32, d: l_float32, e: l_float32, x: l_float32, py: [*c]l_float32) l_ok;
pub extern fn pixPlotAlongPta(pixs: ?*PIX, pta: ?*PTA, outformat: l_int32, title: [*c]const u8) l_ok;
pub extern fn ptaGetPixelsFromPix(pixs: ?*PIX, box: ?*BOX) ?*PTA;
pub extern fn pixGenerateFromPta(pta: ?*PTA, w: l_int32, h: l_int32) ?*PIX;
pub extern fn ptaGetBoundaryPixels(pixs: ?*PIX, @"type": l_int32) ?*PTA;
pub extern fn ptaaGetBoundaryPixels(pixs: ?*PIX, @"type": l_int32, connectivity: l_int32, pboxa: [*c]?*BOXA, ppixa: [*c]?*PIXA) ?*PTAA;
pub extern fn ptaaIndexLabeledPixels(pixs: ?*PIX, pncc: [*c]l_int32) ?*PTAA;
pub extern fn ptaGetNeighborPixLocs(pixs: ?*PIX, x: l_int32, y: l_int32, conn: l_int32) ?*PTA;
pub extern fn numaConvertToPta1(na: ?*NUMA) ?*PTA;
pub extern fn numaConvertToPta2(nax: ?*NUMA, nay: ?*NUMA) ?*PTA;
pub extern fn ptaConvertToNuma(pta: ?*PTA, pnax: [*c]?*NUMA, pnay: [*c]?*NUMA) l_ok;
pub extern fn pixDisplayPta(pixd: ?*PIX, pixs: ?*PIX, pta: ?*PTA) ?*PIX;
pub extern fn pixDisplayPtaaPattern(pixd: ?*PIX, pixs: ?*PIX, ptaa: ?*PTAA, pixp: ?*PIX, cx: l_int32, cy: l_int32) ?*PIX;
pub extern fn pixDisplayPtaPattern(pixd: ?*PIX, pixs: ?*PIX, pta: ?*PTA, pixp: ?*PIX, cx: l_int32, cy: l_int32, color: l_uint32) ?*PIX;
pub extern fn ptaReplicatePattern(ptas: ?*PTA, pixp: ?*PIX, ptap: ?*PTA, cx: l_int32, cy: l_int32, w: l_int32, h: l_int32) ?*PTA;
pub extern fn pixDisplayPtaa(pixs: ?*PIX, ptaa: ?*PTAA) ?*PIX;
pub extern fn ptaSort(ptas: ?*PTA, sorttype: l_int32, sortorder: l_int32, pnaindex: [*c]?*NUMA) ?*PTA;
pub extern fn ptaGetSortIndex(ptas: ?*PTA, sorttype: l_int32, sortorder: l_int32, pnaindex: [*c]?*NUMA) l_ok;
pub extern fn ptaSortByIndex(ptas: ?*PTA, naindex: ?*NUMA) ?*PTA;
pub extern fn ptaaSortByIndex(ptaas: ?*PTAA, naindex: ?*NUMA) ?*PTAA;
pub extern fn ptaGetRankValue(pta: ?*PTA, fract: l_float32, ptasort: ?*PTA, sorttype: l_int32, pval: [*c]l_float32) l_ok;
pub extern fn ptaSort2d(pta: ?*PTA) ?*PTA;
pub extern fn ptaEqual(pta1: ?*PTA, pta2: ?*PTA, psame: [*c]l_int32) l_ok;
pub extern fn l_asetCreateFromPta(pta: ?*PTA) [*c]L_ASET;
pub extern fn ptaRemoveDupsByAset(ptas: ?*PTA, pptad: [*c]?*PTA) l_ok;
pub extern fn ptaUnionByAset(pta1: ?*PTA, pta2: ?*PTA, pptad: [*c]?*PTA) l_ok;
pub extern fn ptaIntersectionByAset(pta1: ?*PTA, pta2: ?*PTA, pptad: [*c]?*PTA) l_ok;
pub extern fn l_hmapCreateFromPta(pta: ?*PTA) [*c]L_HASHMAP;
pub extern fn ptaRemoveDupsByHmap(ptas: ?*PTA, pptad: [*c]?*PTA, phmap: [*c][*c]L_HASHMAP) l_ok;
pub extern fn ptaUnionByHmap(pta1: ?*PTA, pta2: ?*PTA, pptad: [*c]?*PTA) l_ok;
pub extern fn ptaIntersectionByHmap(pta1: ?*PTA, pta2: ?*PTA, pptad: [*c]?*PTA) l_ok;
pub extern fn ptraCreate(n: l_int32) [*c]L_PTRA;
pub extern fn ptraDestroy(ppa: [*c][*c]L_PTRA, freeflag: l_int32, warnflag: l_int32) void;
pub extern fn ptraAdd(pa: [*c]L_PTRA, item: ?*anyopaque) l_ok;
pub extern fn ptraInsert(pa: [*c]L_PTRA, index: l_int32, item: ?*anyopaque, shiftflag: l_int32) l_ok;
pub extern fn ptraRemove(pa: [*c]L_PTRA, index: l_int32, flag: l_int32) ?*anyopaque;
pub extern fn ptraRemoveLast(pa: [*c]L_PTRA) ?*anyopaque;
pub extern fn ptraReplace(pa: [*c]L_PTRA, index: l_int32, item: ?*anyopaque, freeflag: l_int32) ?*anyopaque;
pub extern fn ptraSwap(pa: [*c]L_PTRA, index1: l_int32, index2: l_int32) l_ok;
pub extern fn ptraCompactArray(pa: [*c]L_PTRA) l_ok;
pub extern fn ptraReverse(pa: [*c]L_PTRA) l_ok;
pub extern fn ptraJoin(pa1: [*c]L_PTRA, pa2: [*c]L_PTRA) l_ok;
pub extern fn ptraGetMaxIndex(pa: [*c]L_PTRA, pmaxindex: [*c]l_int32) l_ok;
pub extern fn ptraGetActualCount(pa: [*c]L_PTRA, pcount: [*c]l_int32) l_ok;
pub extern fn ptraGetPtrToItem(pa: [*c]L_PTRA, index: l_int32) ?*anyopaque;
pub extern fn ptraaCreate(n: l_int32) [*c]L_PTRAA;
pub extern fn ptraaDestroy(ppaa: [*c][*c]L_PTRAA, freeflag: l_int32, warnflag: l_int32) void;
pub extern fn ptraaGetSize(paa: [*c]L_PTRAA, psize: [*c]l_int32) l_ok;
pub extern fn ptraaInsertPtra(paa: [*c]L_PTRAA, index: l_int32, pa: [*c]L_PTRA) l_ok;
pub extern fn ptraaGetPtra(paa: [*c]L_PTRAA, index: l_int32, accessflag: l_int32) [*c]L_PTRA;
pub extern fn ptraaFlattenToPtra(paa: [*c]L_PTRAA) [*c]L_PTRA;
pub extern fn pixQuadtreeMean(pixs: ?*PIX, nlevels: l_int32, pix_ma: ?*PIX, pfpixa: [*c]?*FPIXA) l_ok;
pub extern fn pixQuadtreeVariance(pixs: ?*PIX, nlevels: l_int32, pix_ma: ?*PIX, dpix_msa: ?*DPIX, pfpixa_v: [*c]?*FPIXA, pfpixa_rv: [*c]?*FPIXA) l_ok;
pub extern fn pixMeanInRectangle(pixs: ?*PIX, box: ?*BOX, pixma: ?*PIX, pval: [*c]l_float32) l_ok;
pub extern fn pixVarianceInRectangle(pixs: ?*PIX, box: ?*BOX, pix_ma: ?*PIX, dpix_msa: ?*DPIX, pvar: [*c]l_float32, prvar: [*c]l_float32) l_ok;
pub extern fn boxaaQuadtreeRegions(w: l_int32, h: l_int32, nlevels: l_int32) ?*BOXAA;
pub extern fn quadtreeGetParent(fpixa: ?*FPIXA, level: l_int32, x: l_int32, y: l_int32, pval: [*c]l_float32) l_ok;
pub extern fn quadtreeGetChildren(fpixa: ?*FPIXA, level: l_int32, x: l_int32, y: l_int32, pval00: [*c]l_float32, pval10: [*c]l_float32, pval01: [*c]l_float32, pval11: [*c]l_float32) l_ok;
pub extern fn quadtreeMaxLevels(w: l_int32, h: l_int32) l_int32;
pub extern fn fpixaDisplayQuadtree(fpixa: ?*FPIXA, factor: l_int32, fontsize: l_int32) ?*PIX;
pub extern fn lqueueCreate(nalloc: l_int32) [*c]L_QUEUE;
pub extern fn lqueueDestroy(plq: [*c][*c]L_QUEUE, freeflag: l_int32) void;
pub extern fn lqueueAdd(lq: [*c]L_QUEUE, item: ?*anyopaque) l_ok;
pub extern fn lqueueRemove(lq: [*c]L_QUEUE) ?*anyopaque;
pub extern fn lqueueGetCount(lq: [*c]L_QUEUE) l_int32;
pub extern fn lqueuePrint(fp: ?*FILE, lq: [*c]L_QUEUE) l_ok;
pub extern fn pixRankFilter(pixs: ?*PIX, wf: l_int32, hf: l_int32, rank: l_float32) ?*PIX;
pub extern fn pixRankFilterRGB(pixs: ?*PIX, wf: l_int32, hf: l_int32, rank: l_float32) ?*PIX;
pub extern fn pixRankFilterGray(pixs: ?*PIX, wf: l_int32, hf: l_int32, rank: l_float32) ?*PIX;
pub extern fn pixMedianFilter(pixs: ?*PIX, wf: l_int32, hf: l_int32) ?*PIX;
pub extern fn pixRankFilterWithScaling(pixs: ?*PIX, wf: l_int32, hf: l_int32, rank: l_float32, scalefactor: l_float32) ?*PIX;
pub extern fn l_rbtreeCreate(keytype: l_int32) [*c]L_RBTREE;
pub extern fn l_rbtreeLookup(t: [*c]L_RBTREE, key: RB_TYPE) [*c]RB_TYPE;
pub extern fn l_rbtreeInsert(t: [*c]L_RBTREE, key: RB_TYPE, value: RB_TYPE) void;
pub extern fn l_rbtreeDelete(t: [*c]L_RBTREE, key: RB_TYPE) void;
pub extern fn l_rbtreeDestroy(pt: [*c][*c]L_RBTREE) void;
pub extern fn l_rbtreeGetFirst(t: [*c]L_RBTREE) [*c]L_RBTREE_NODE;
pub extern fn l_rbtreeGetNext(n: [*c]L_RBTREE_NODE) [*c]L_RBTREE_NODE;
pub extern fn l_rbtreeGetLast(t: [*c]L_RBTREE) [*c]L_RBTREE_NODE;
pub extern fn l_rbtreeGetPrev(n: [*c]L_RBTREE_NODE) [*c]L_RBTREE_NODE;
pub extern fn l_rbtreeGetCount(t: [*c]L_RBTREE) l_int32;
pub extern fn l_rbtreePrint(fp: ?*FILE, t: [*c]L_RBTREE) void;
pub extern fn pixProcessBarcodes(pixs: ?*PIX, format: l_int32, method: l_int32, psaw: [*c]?*SARRAY, debugflag: l_int32) ?*SARRAY;
pub extern fn pixExtractBarcodes(pixs: ?*PIX, debugflag: l_int32) ?*PIXA;
pub extern fn pixReadBarcodes(pixa: ?*PIXA, format: l_int32, method: l_int32, psaw: [*c]?*SARRAY, debugflag: l_int32) ?*SARRAY;
pub extern fn pixReadBarcodeWidths(pixs: ?*PIX, method: l_int32, debugflag: l_int32) ?*NUMA;
pub extern fn pixLocateBarcodes(pixs: ?*PIX, thresh: l_int32, ppixb: [*c]?*PIX, ppixm: [*c]?*PIX) ?*BOXA;
pub extern fn pixDeskewBarcode(pixs: ?*PIX, pixb: ?*PIX, box: ?*BOX, margin: l_int32, threshold: l_int32, pangle: [*c]l_float32, pconf: [*c]l_float32) ?*PIX;
pub extern fn pixExtractBarcodeWidths1(pixs: ?*PIX, thresh: l_float32, binfract: l_float32, pnaehist: [*c]?*NUMA, pnaohist: [*c]?*NUMA, debugflag: l_int32) ?*NUMA;
pub extern fn pixExtractBarcodeWidths2(pixs: ?*PIX, thresh: l_float32, pwidth: [*c]l_float32, pnac: [*c]?*NUMA, debugflag: l_int32) ?*NUMA;
pub extern fn pixExtractBarcodeCrossings(pixs: ?*PIX, thresh: l_float32, debugflag: l_int32) ?*NUMA;
pub extern fn numaQuantizeCrossingsByWidth(nas: ?*NUMA, binfract: l_float32, pnaehist: [*c]?*NUMA, pnaohist: [*c]?*NUMA, debugflag: l_int32) ?*NUMA;
pub extern fn numaQuantizeCrossingsByWindow(nas: ?*NUMA, ratio: l_float32, pwidth: [*c]l_float32, pfirstloc: [*c]l_float32, pnac: [*c]?*NUMA, debugflag: l_int32) ?*NUMA;
pub extern fn pixaReadFiles(dirname: [*c]const u8, substr: [*c]const u8) ?*PIXA;
pub extern fn pixaReadFilesSA(sa: ?*SARRAY) ?*PIXA;
pub extern fn pixRead(filename: [*c]const u8) ?*PIX;
pub extern fn pixReadWithHint(filename: [*c]const u8, hint: l_int32) ?*PIX;
pub extern fn pixReadIndexed(sa: ?*SARRAY, index: l_int32) ?*PIX;
pub extern fn pixReadStream(fp: ?*FILE, hint: l_int32) ?*PIX;
pub extern fn pixReadHeader(filename: [*c]const u8, pformat: [*c]l_int32, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, piscmap: [*c]l_int32) l_ok;
pub extern fn findFileFormat(filename: [*c]const u8, pformat: [*c]l_int32) l_ok;
pub extern fn findFileFormatStream(fp: ?*FILE, pformat: [*c]l_int32) l_ok;
pub extern fn findFileFormatBuffer(buf: [*c]const l_uint8, pformat: [*c]l_int32) l_ok;
pub extern fn fileFormatIsTiff(fp: ?*FILE) l_int32;
pub extern fn pixReadMem(data: [*c]const l_uint8, size: usize) ?*PIX;
pub extern fn pixReadHeaderMem(data: [*c]const l_uint8, size: usize, pformat: [*c]l_int32, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, piscmap: [*c]l_int32) l_ok;
pub extern fn writeImageFileInfo(filename: [*c]const u8, fpout: ?*FILE, headeronly: l_int32) l_ok;
pub extern fn ioFormatTest(filename: [*c]const u8) l_ok;
pub extern fn recogCreateFromRecog(recs: [*c]L_RECOG, scalew: l_int32, scaleh: l_int32, linew: l_int32, threshold: l_int32, maxyshift: l_int32) [*c]L_RECOG;
pub extern fn recogCreateFromPixa(pixa: ?*PIXA, scalew: l_int32, scaleh: l_int32, linew: l_int32, threshold: l_int32, maxyshift: l_int32) [*c]L_RECOG;
pub extern fn recogCreateFromPixaNoFinish(pixa: ?*PIXA, scalew: l_int32, scaleh: l_int32, linew: l_int32, threshold: l_int32, maxyshift: l_int32) [*c]L_RECOG;
pub extern fn recogCreate(scalew: l_int32, scaleh: l_int32, linew: l_int32, threshold: l_int32, maxyshift: l_int32) [*c]L_RECOG;
pub extern fn recogDestroy(precog: [*c][*c]L_RECOG) void;
pub extern fn recogGetCount(recog: [*c]L_RECOG) l_int32;
pub extern fn recogSetParams(recog: [*c]L_RECOG, @"type": l_int32, min_nopad: l_int32, max_wh_ratio: l_float32, max_ht_ratio: l_float32) l_ok;
pub extern fn recogGetClassIndex(recog: [*c]L_RECOG, val: l_int32, text: [*c]u8, pindex: [*c]l_int32) l_int32;
pub extern fn recogStringToIndex(recog: [*c]L_RECOG, text: [*c]u8, pindex: [*c]l_int32) l_ok;
pub extern fn recogGetClassString(recog: [*c]L_RECOG, index: l_int32, pcharstr: [*c][*c]u8) l_int32;
pub extern fn l_convertCharstrToInt(str: [*c]const u8, pval: [*c]l_int32) l_ok;
pub extern fn recogRead(filename: [*c]const u8) [*c]L_RECOG;
pub extern fn recogReadStream(fp: ?*FILE) [*c]L_RECOG;
pub extern fn recogReadMem(data: [*c]const l_uint8, size: usize) [*c]L_RECOG;
pub extern fn recogWrite(filename: [*c]const u8, recog: [*c]L_RECOG) l_ok;
pub extern fn recogWriteStream(fp: ?*FILE, recog: [*c]L_RECOG) l_ok;
pub extern fn recogWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, recog: [*c]L_RECOG) l_ok;
pub extern fn recogExtractPixa(recog: [*c]L_RECOG) ?*PIXA;
pub extern fn recogDecode(recog: [*c]L_RECOG, pixs: ?*PIX, nlevels: l_int32, ppixdb: [*c]?*PIX) ?*BOXA;
pub extern fn recogCreateDid(recog: [*c]L_RECOG, pixs: ?*PIX) l_ok;
pub extern fn recogDestroyDid(recog: [*c]L_RECOG) l_ok;
pub extern fn recogDidExists(recog: [*c]L_RECOG) l_int32;
pub extern fn recogGetDid(recog: [*c]L_RECOG) [*c]L_RDID;
pub extern fn recogSetChannelParams(recog: [*c]L_RECOG, nlevels: l_int32) l_ok;
pub extern fn recogIdentifyMultiple(recog: [*c]L_RECOG, pixs: ?*PIX, minh: l_int32, skipsplit: l_int32, pboxa: [*c]?*BOXA, ppixa: [*c]?*PIXA, ppixdb: [*c]?*PIX, debugsplit: l_int32) l_ok;
pub extern fn recogSplitIntoCharacters(recog: [*c]L_RECOG, pixs: ?*PIX, minh: l_int32, skipsplit: l_int32, pboxa: [*c]?*BOXA, ppixa: [*c]?*PIXA, debug: l_int32) l_ok;
pub extern fn recogCorrelationBestRow(recog: [*c]L_RECOG, pixs: ?*PIX, pboxa: [*c]?*BOXA, pnascore: [*c]?*NUMA, pnaindex: [*c]?*NUMA, psachar: [*c]?*SARRAY, debug: l_int32) l_ok;
pub extern fn recogCorrelationBestChar(recog: [*c]L_RECOG, pixs: ?*PIX, pbox: [*c]?*BOX, pscore: [*c]l_float32, pindex: [*c]l_int32, pcharstr: [*c][*c]u8, ppixdb: [*c]?*PIX) l_ok;
pub extern fn recogIdentifyPixa(recog: [*c]L_RECOG, pixa: ?*PIXA, ppixdb: [*c]?*PIX) l_ok;
pub extern fn recogIdentifyPix(recog: [*c]L_RECOG, pixs: ?*PIX, ppixdb: [*c]?*PIX) l_ok;
pub extern fn recogSkipIdentify(recog: [*c]L_RECOG) l_ok;
pub extern fn rchaDestroy(prcha: [*c][*c]L_RCHA) void;
pub extern fn rchDestroy(prch: [*c][*c]L_RCH) void;
pub extern fn rchaExtract(rcha: [*c]L_RCHA, pnaindex: [*c]?*NUMA, pnascore: [*c]?*NUMA, psatext: [*c]?*SARRAY, pnasample: [*c]?*NUMA, pnaxloc: [*c]?*NUMA, pnayloc: [*c]?*NUMA, pnawidth: [*c]?*NUMA) l_ok;
pub extern fn rchExtract(rch: [*c]L_RCH, pindex: [*c]l_int32, pscore: [*c]l_float32, ptext: [*c][*c]u8, psample: [*c]l_int32, pxloc: [*c]l_int32, pyloc: [*c]l_int32, pwidth: [*c]l_int32) l_ok;
pub extern fn recogProcessToIdentify(recog: [*c]L_RECOG, pixs: ?*PIX, pad: l_int32) ?*PIX;
pub extern fn recogExtractNumbers(recog: [*c]L_RECOG, boxas: ?*BOXA, scorethresh: l_float32, spacethresh: l_int32, pbaa: [*c]?*BOXAA, pnaa: [*c]?*NUMAA) ?*SARRAY;
pub extern fn showExtractNumbers(pixs: ?*PIX, sa: ?*SARRAY, baa: ?*BOXAA, naa: ?*NUMAA, ppixdb: [*c]?*PIX) ?*PIXA;
pub extern fn recogTrainLabeled(recog: [*c]L_RECOG, pixs: ?*PIX, box: ?*BOX, text: [*c]u8, debug: l_int32) l_ok;
pub extern fn recogProcessLabeled(recog: [*c]L_RECOG, pixs: ?*PIX, box: ?*BOX, text: [*c]u8, ppix: [*c]?*PIX) l_ok;
pub extern fn recogAddSample(recog: [*c]L_RECOG, pix: ?*PIX, debug: l_int32) l_ok;
pub extern fn recogModifyTemplate(recog: [*c]L_RECOG, pixs: ?*PIX) ?*PIX;
pub extern fn recogAverageSamples(recog: [*c]L_RECOG, debug: l_int32) l_int32;
pub extern fn pixaAccumulateSamples(pixa: ?*PIXA, pta: ?*PTA, ppixd: [*c]?*PIX, px: [*c]l_float32, py: [*c]l_float32) l_int32;
pub extern fn recogTrainingFinished(precog: [*c][*c]L_RECOG, modifyflag: l_int32, minsize: l_int32, minfract: l_float32) l_ok;
pub extern fn recogFilterPixaBySize(pixas: ?*PIXA, setsize: l_int32, maxkeep: l_int32, max_ht_ratio: l_float32, pna: [*c]?*NUMA) ?*PIXA;
pub extern fn recogSortPixaByClass(pixa: ?*PIXA, setsize: l_int32) ?*PIXAA;
pub extern fn recogRemoveOutliers1(precog: [*c][*c]L_RECOG, minscore: l_float32, mintarget: l_int32, minsize: l_int32, ppixsave: [*c]?*PIX, ppixrem: [*c]?*PIX) l_ok;
pub extern fn pixaRemoveOutliers1(pixas: ?*PIXA, minscore: l_float32, mintarget: l_int32, minsize: l_int32, ppixsave: [*c]?*PIX, ppixrem: [*c]?*PIX) ?*PIXA;
pub extern fn recogRemoveOutliers2(precog: [*c][*c]L_RECOG, minscore: l_float32, minsize: l_int32, ppixsave: [*c]?*PIX, ppixrem: [*c]?*PIX) l_ok;
pub extern fn pixaRemoveOutliers2(pixas: ?*PIXA, minscore: l_float32, minsize: l_int32, ppixsave: [*c]?*PIX, ppixrem: [*c]?*PIX) ?*PIXA;
pub extern fn recogTrainFromBoot(recogboot: [*c]L_RECOG, pixas: ?*PIXA, minscore: l_float32, threshold: l_int32, debug: l_int32) ?*PIXA;
pub extern fn recogPadDigitTrainingSet(precog: [*c][*c]L_RECOG, scaleh: l_int32, linew: l_int32) l_ok;
pub extern fn recogIsPaddingNeeded(recog: [*c]L_RECOG, psa: [*c]?*SARRAY) l_int32;
pub extern fn recogAddDigitPadTemplates(recog: [*c]L_RECOG, sa: ?*SARRAY) ?*PIXA;
pub extern fn recogMakeBootDigitRecog(nsamp: l_int32, scaleh: l_int32, linew: l_int32, maxyshift: l_int32, debug: l_int32) [*c]L_RECOG;
pub extern fn recogMakeBootDigitTemplates(nsamp: l_int32, debug: l_int32) ?*PIXA;
pub extern fn recogShowContent(fp: ?*FILE, recog: [*c]L_RECOG, index: l_int32, display: l_int32) l_ok;
pub extern fn recogDebugAverages(recog: [*c]L_RECOG, debug: l_int32) l_ok;
pub extern fn recogShowAverageTemplates(recog: [*c]L_RECOG) l_int32;
pub extern fn recogShowMatchesInRange(recog: [*c]L_RECOG, pixa: ?*PIXA, minscore: l_float32, maxscore: l_float32, display: l_int32) l_ok;
pub extern fn recogShowMatch(recog: [*c]L_RECOG, pix1: ?*PIX, pix2: ?*PIX, box: ?*BOX, index: l_int32, score: l_float32) ?*PIX;
pub extern fn regTestSetup(argc: l_int32, argv: [*c][*c]u8, prp: [*c][*c]L_REGPARAMS) l_ok;
pub extern fn regTestCleanup(rp: [*c]L_REGPARAMS) l_ok;
pub extern fn regTestCompareValues(rp: [*c]L_REGPARAMS, val1: l_float32, val2: l_float32, delta: l_float32) l_ok;
pub extern fn regTestCompareStrings(rp: [*c]L_REGPARAMS, string1: [*c]l_uint8, bytes1: usize, string2: [*c]l_uint8, bytes2: usize) l_ok;
pub extern fn regTestComparePix(rp: [*c]L_REGPARAMS, pix1: ?*PIX, pix2: ?*PIX) l_ok;
pub extern fn regTestCompareSimilarPix(rp: [*c]L_REGPARAMS, pix1: ?*PIX, pix2: ?*PIX, mindiff: l_int32, maxfract: l_float32, printstats: l_int32) l_ok;
pub extern fn regTestCheckFile(rp: [*c]L_REGPARAMS, localname: [*c]const u8) l_ok;
pub extern fn regTestCompareFiles(rp: [*c]L_REGPARAMS, index1: l_int32, index2: l_int32) l_ok;
pub extern fn regTestWritePixAndCheck(rp: [*c]L_REGPARAMS, pix: ?*PIX, format: l_int32) l_ok;
pub extern fn regTestWriteDataAndCheck(rp: [*c]L_REGPARAMS, data: ?*anyopaque, nbytes: usize, ext: [*c]const u8) l_ok;
pub extern fn regTestGenLocalFilename(rp: [*c]L_REGPARAMS, index: l_int32, format: l_int32) [*c]u8;
pub extern fn l_pdfRenderFile(filename: [*c]const u8, res: l_int32, psaout: [*c]?*SARRAY) l_ok;
pub extern fn l_pdfRenderFiles(dir: [*c]const u8, sain: ?*SARRAY, res: l_int32, psaout: [*c]?*SARRAY) l_ok;
pub extern fn pixRasterop(pixd: ?*PIX, dx: l_int32, dy: l_int32, dw: l_int32, dh: l_int32, op: l_int32, pixs: ?*PIX, sx: l_int32, sy: l_int32) l_ok;
pub extern fn pixRasteropVip(pixd: ?*PIX, bx: l_int32, bw: l_int32, vshift: l_int32, incolor: l_int32) l_ok;
pub extern fn pixRasteropHip(pixd: ?*PIX, by: l_int32, bh: l_int32, hshift: l_int32, incolor: l_int32) l_ok;
pub extern fn pixTranslate(pixd: ?*PIX, pixs: ?*PIX, hshift: l_int32, vshift: l_int32, incolor: l_int32) ?*PIX;
pub extern fn pixRasteropIP(pixd: ?*PIX, hshift: l_int32, vshift: l_int32, incolor: l_int32) l_ok;
pub extern fn pixRasteropFullImage(pixd: ?*PIX, pixs: ?*PIX, op: l_int32) l_ok;
pub extern fn rasteropUniLow(datad: [*c]l_uint32, dpixw: l_int32, dpixh: l_int32, depth: l_int32, dwpl: l_int32, dx: l_int32, dy: l_int32, dw: l_int32, dh: l_int32, op: l_int32) void;
pub extern fn rasteropLow(datad: [*c]l_uint32, dpixw: l_int32, dpixh: l_int32, depth: l_int32, dwpl: l_int32, dx: l_int32, dy: l_int32, dw: l_int32, dh: l_int32, op: l_int32, datas: [*c]l_uint32, spixw: l_int32, spixh: l_int32, swpl: l_int32, sx: l_int32, sy: l_int32) void;
pub extern fn rasteropVipLow(data: [*c]l_uint32, pixw: l_int32, pixh: l_int32, depth: l_int32, wpl: l_int32, x: l_int32, w: l_int32, shift: l_int32) void;
pub extern fn rasteropHipLow(data: [*c]l_uint32, pixh: l_int32, depth: l_int32, wpl: l_int32, y: l_int32, h: l_int32, shift: l_int32) void;
pub extern fn pixRotate(pixs: ?*PIX, angle: l_float32, @"type": l_int32, incolor: l_int32, width: l_int32, height: l_int32) ?*PIX;
pub extern fn pixEmbedForRotation(pixs: ?*PIX, angle: l_float32, incolor: l_int32, width: l_int32, height: l_int32) ?*PIX;
pub extern fn pixRotateBySampling(pixs: ?*PIX, xcen: l_int32, ycen: l_int32, angle: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixRotateBinaryNice(pixs: ?*PIX, angle: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixRotateWithAlpha(pixs: ?*PIX, angle: l_float32, pixg: ?*PIX, fract: l_float32) ?*PIX;
pub extern fn pixRotateAM(pixs: ?*PIX, angle: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixRotateAMColor(pixs: ?*PIX, angle: l_float32, colorval: l_uint32) ?*PIX;
pub extern fn pixRotateAMGray(pixs: ?*PIX, angle: l_float32, grayval: l_uint8) ?*PIX;
pub extern fn pixRotateAMCorner(pixs: ?*PIX, angle: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixRotateAMColorCorner(pixs: ?*PIX, angle: l_float32, fillval: l_uint32) ?*PIX;
pub extern fn pixRotateAMGrayCorner(pixs: ?*PIX, angle: l_float32, grayval: l_uint8) ?*PIX;
pub extern fn pixRotateAMColorFast(pixs: ?*PIX, angle: l_float32, colorval: l_uint32) ?*PIX;
pub extern fn pixRotateOrth(pixs: ?*PIX, quads: l_int32) ?*PIX;
pub extern fn pixRotate180(pixd: ?*PIX, pixs: ?*PIX) ?*PIX;
pub extern fn pixRotate90(pixs: ?*PIX, direction: l_int32) ?*PIX;
pub extern fn pixFlipLR(pixd: ?*PIX, pixs: ?*PIX) ?*PIX;
pub extern fn pixFlipTB(pixd: ?*PIX, pixs: ?*PIX) ?*PIX;
pub extern fn pixRotateShear(pixs: ?*PIX, xcen: l_int32, ycen: l_int32, angle: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixRotate2Shear(pixs: ?*PIX, xcen: l_int32, ycen: l_int32, angle: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixRotate3Shear(pixs: ?*PIX, xcen: l_int32, ycen: l_int32, angle: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixRotateShearIP(pixs: ?*PIX, xcen: l_int32, ycen: l_int32, angle: l_float32, incolor: l_int32) l_ok;
pub extern fn pixRotateShearCenter(pixs: ?*PIX, angle: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixRotateShearCenterIP(pixs: ?*PIX, angle: l_float32, incolor: l_int32) l_ok;
pub extern fn pixStrokeWidthTransform(pixs: ?*PIX, color: l_int32, depth: l_int32, nangles: l_int32) ?*PIX;
pub extern fn pixRunlengthTransform(pixs: ?*PIX, color: l_int32, direction: l_int32, depth: l_int32) ?*PIX;
pub extern fn pixFindHorizontalRuns(pix: ?*PIX, y: l_int32, xstart: [*c]l_int32, xend: [*c]l_int32, pn: [*c]l_int32) l_ok;
pub extern fn pixFindVerticalRuns(pix: ?*PIX, x: l_int32, ystart: [*c]l_int32, yend: [*c]l_int32, pn: [*c]l_int32) l_ok;
pub extern fn pixFindMaxRuns(pix: ?*PIX, direction: l_int32, pnastart: [*c]?*NUMA) ?*NUMA;
pub extern fn pixFindMaxHorizontalRunOnLine(pix: ?*PIX, y: l_int32, pxstart: [*c]l_int32, psize: [*c]l_int32) l_ok;
pub extern fn pixFindMaxVerticalRunOnLine(pix: ?*PIX, x: l_int32, pystart: [*c]l_int32, psize: [*c]l_int32) l_ok;
pub extern fn runlengthMembershipOnLine(buffer: [*c]l_int32, size: l_int32, depth: l_int32, start: [*c]l_int32, end: [*c]l_int32, n: l_int32) l_ok;
pub extern fn makeMSBitLocTab(bitval: l_int32) [*c]l_int32;
pub extern fn sarrayCreate(n: l_int32) ?*SARRAY;
pub extern fn sarrayCreateInitialized(n: l_int32, initstr: [*c]const u8) ?*SARRAY;
pub extern fn sarrayCreateWordsFromString(string: [*c]const u8) ?*SARRAY;
pub extern fn sarrayCreateLinesFromString(string: [*c]const u8, blankflag: l_int32) ?*SARRAY;
pub extern fn sarrayDestroy(psa: [*c]?*SARRAY) void;
pub extern fn sarrayCopy(sa: ?*SARRAY) ?*SARRAY;
pub extern fn sarrayClone(sa: ?*SARRAY) ?*SARRAY;
pub extern fn sarrayAddString(sa: ?*SARRAY, string: [*c]const u8, copyflag: l_int32) l_ok;
pub extern fn sarrayRemoveString(sa: ?*SARRAY, index: l_int32) [*c]u8;
pub extern fn sarrayReplaceString(sa: ?*SARRAY, index: l_int32, newstr: [*c]u8, copyflag: l_int32) l_ok;
pub extern fn sarrayClear(sa: ?*SARRAY) l_ok;
pub extern fn sarrayGetCount(sa: ?*SARRAY) l_int32;
pub extern fn sarrayGetArray(sa: ?*SARRAY, pnalloc: [*c]l_int32, pn: [*c]l_int32) [*c][*c]u8;
pub extern fn sarrayGetString(sa: ?*SARRAY, index: l_int32, copyflag: l_int32) [*c]u8;
pub extern fn sarrayToString(sa: ?*SARRAY, addnlflag: l_int32) [*c]u8;
pub extern fn sarrayToStringRange(sa: ?*SARRAY, first: l_int32, nstrings: l_int32, addnlflag: l_int32) [*c]u8;
pub extern fn sarrayConcatUniformly(sa: ?*SARRAY, n: l_int32, addnlflag: l_int32) ?*SARRAY;
pub extern fn sarrayJoin(sa1: ?*SARRAY, sa2: ?*SARRAY) l_ok;
pub extern fn sarrayAppendRange(sa1: ?*SARRAY, sa2: ?*SARRAY, start: l_int32, end: l_int32) l_ok;
pub extern fn sarrayPadToSameSize(sa1: ?*SARRAY, sa2: ?*SARRAY, padstring: [*c]const u8) l_ok;
pub extern fn sarrayConvertWordsToLines(sa: ?*SARRAY, linesize: l_int32) ?*SARRAY;
pub extern fn sarraySplitString(sa: ?*SARRAY, str: [*c]const u8, separators: [*c]const u8) l_int32;
pub extern fn sarraySelectBySubstring(sain: ?*SARRAY, substr: [*c]const u8) ?*SARRAY;
pub extern fn sarraySelectRange(sain: ?*SARRAY, first: l_int32, last: l_int32) ?*SARRAY;
pub extern fn sarrayParseRange(sa: ?*SARRAY, start: l_int32, pactualstart: [*c]l_int32, pend: [*c]l_int32, pnewstart: [*c]l_int32, substr: [*c]const u8, loc: l_int32) l_int32;
pub extern fn sarrayRead(filename: [*c]const u8) ?*SARRAY;
pub extern fn sarrayReadStream(fp: ?*FILE) ?*SARRAY;
pub extern fn sarrayReadMem(data: [*c]const l_uint8, size: usize) ?*SARRAY;
pub extern fn sarrayWrite(filename: [*c]const u8, sa: ?*SARRAY) l_ok;
pub extern fn sarrayWriteStream(fp: ?*FILE, sa: ?*SARRAY) l_ok;
pub extern fn sarrayWriteStderr(sa: ?*SARRAY) l_ok;
pub extern fn sarrayWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, sa: ?*SARRAY) l_ok;
pub extern fn sarrayAppend(filename: [*c]const u8, sa: ?*SARRAY) l_ok;
pub extern fn getNumberedPathnamesInDirectory(dirname: [*c]const u8, substr: [*c]const u8, numpre: l_int32, numpost: l_int32, maxnum: l_int32) ?*SARRAY;
pub extern fn getSortedPathnamesInDirectory(dirname: [*c]const u8, substr: [*c]const u8, first: l_int32, nfiles: l_int32) ?*SARRAY;
pub extern fn convertSortedToNumberedPathnames(sa: ?*SARRAY, numpre: l_int32, numpost: l_int32, maxnum: l_int32) ?*SARRAY;
pub extern fn getFilenamesInDirectory(dirname: [*c]const u8) ?*SARRAY;
pub extern fn sarraySort(saout: ?*SARRAY, sain: ?*SARRAY, sortorder: l_int32) ?*SARRAY;
pub extern fn sarraySortByIndex(sain: ?*SARRAY, naindex: ?*NUMA) ?*SARRAY;
pub extern fn stringCompareLexical(str1: [*c]const u8, str2: [*c]const u8) l_int32;
pub extern fn l_asetCreateFromSarray(sa: ?*SARRAY) [*c]L_ASET;
pub extern fn sarrayRemoveDupsByAset(sas: ?*SARRAY, psad: [*c]?*SARRAY) l_ok;
pub extern fn sarrayUnionByAset(sa1: ?*SARRAY, sa2: ?*SARRAY, psad: [*c]?*SARRAY) l_ok;
pub extern fn sarrayIntersectionByAset(sa1: ?*SARRAY, sa2: ?*SARRAY, psad: [*c]?*SARRAY) l_ok;
pub extern fn l_hmapCreateFromSarray(sa: ?*SARRAY) [*c]L_HASHMAP;
pub extern fn sarrayRemoveDupsByHmap(sas: ?*SARRAY, psad: [*c]?*SARRAY, phmap: [*c][*c]L_HASHMAP) l_ok;
pub extern fn sarrayUnionByHmap(sa1: ?*SARRAY, sa2: ?*SARRAY, psad: [*c]?*SARRAY) l_ok;
pub extern fn sarrayIntersectionByHmap(sa1: ?*SARRAY, sa2: ?*SARRAY, psad: [*c]?*SARRAY) l_ok;
pub extern fn sarrayGenerateIntegers(n: l_int32) ?*SARRAY;
pub extern fn sarrayLookupCSKV(sa: ?*SARRAY, keystring: [*c]const u8, pvalstring: [*c][*c]u8) l_ok;
pub extern fn pixScale(pixs: ?*PIX, scalex: l_float32, scaley: l_float32) ?*PIX;
pub extern fn pixScaleToSizeRel(pixs: ?*PIX, delw: l_int32, delh: l_int32) ?*PIX;
pub extern fn pixScaleToSize(pixs: ?*PIX, wd: l_int32, hd: l_int32) ?*PIX;
pub extern fn pixScaleToResolution(pixs: ?*PIX, target: l_float32, assumed: l_float32, pscalefact: [*c]l_float32) ?*PIX;
pub extern fn pixScaleGeneral(pixs: ?*PIX, scalex: l_float32, scaley: l_float32, sharpfract: l_float32, sharpwidth: l_int32) ?*PIX;
pub extern fn pixScaleLI(pixs: ?*PIX, scalex: l_float32, scaley: l_float32) ?*PIX;
pub extern fn pixScaleColorLI(pixs: ?*PIX, scalex: l_float32, scaley: l_float32) ?*PIX;
pub extern fn pixScaleColor2xLI(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleColor4xLI(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleGrayLI(pixs: ?*PIX, scalex: l_float32, scaley: l_float32) ?*PIX;
pub extern fn pixScaleGray2xLI(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleGray4xLI(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleGray2xLIThresh(pixs: ?*PIX, thresh: l_int32) ?*PIX;
pub extern fn pixScaleGray2xLIDither(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleGray4xLIThresh(pixs: ?*PIX, thresh: l_int32) ?*PIX;
pub extern fn pixScaleGray4xLIDither(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleBySampling(pixs: ?*PIX, scalex: l_float32, scaley: l_float32) ?*PIX;
pub extern fn pixScaleBySamplingWithShift(pixs: ?*PIX, scalex: l_float32, scaley: l_float32, shiftx: l_float32, shifty: l_float32) ?*PIX;
pub extern fn pixScaleBySamplingToSize(pixs: ?*PIX, wd: l_int32, hd: l_int32) ?*PIX;
pub extern fn pixScaleByIntSampling(pixs: ?*PIX, factor: l_int32) ?*PIX;
pub extern fn pixScaleRGBToGrayFast(pixs: ?*PIX, factor: l_int32, color: l_int32) ?*PIX;
pub extern fn pixScaleRGBToBinaryFast(pixs: ?*PIX, factor: l_int32, thresh: l_int32) ?*PIX;
pub extern fn pixScaleGrayToBinaryFast(pixs: ?*PIX, factor: l_int32, thresh: l_int32) ?*PIX;
pub extern fn pixScaleSmooth(pix: ?*PIX, scalex: l_float32, scaley: l_float32) ?*PIX;
pub extern fn pixScaleSmoothToSize(pixs: ?*PIX, wd: l_int32, hd: l_int32) ?*PIX;
pub extern fn pixScaleRGBToGray2(pixs: ?*PIX, rwt: l_float32, gwt: l_float32, bwt: l_float32) ?*PIX;
pub extern fn pixScaleAreaMap(pix: ?*PIX, scalex: l_float32, scaley: l_float32) ?*PIX;
pub extern fn pixScaleAreaMap2(pix: ?*PIX) ?*PIX;
pub extern fn pixScaleAreaMapToSize(pixs: ?*PIX, wd: l_int32, hd: l_int32) ?*PIX;
pub extern fn pixScaleBinary(pixs: ?*PIX, scalex: l_float32, scaley: l_float32) ?*PIX;
pub extern fn pixScaleBinaryWithShift(pixs: ?*PIX, scalex: l_float32, scaley: l_float32, shiftx: l_float32, shifty: l_float32) ?*PIX;
pub extern fn pixScaleToGray(pixs: ?*PIX, scalefactor: l_float32) ?*PIX;
pub extern fn pixScaleToGrayFast(pixs: ?*PIX, scalefactor: l_float32) ?*PIX;
pub extern fn pixScaleToGray2(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleToGray3(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleToGray4(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleToGray6(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleToGray8(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleToGray16(pixs: ?*PIX) ?*PIX;
pub extern fn pixScaleToGrayMipmap(pixs: ?*PIX, scalefactor: l_float32) ?*PIX;
pub extern fn pixScaleMipmap(pixs1: ?*PIX, pixs2: ?*PIX, scale: l_float32) ?*PIX;
pub extern fn pixExpandReplicate(pixs: ?*PIX, factor: l_int32) ?*PIX;
pub extern fn pixScaleGrayMinMax(pixs: ?*PIX, xfact: l_int32, yfact: l_int32, @"type": l_int32) ?*PIX;
pub extern fn pixScaleGrayMinMax2(pixs: ?*PIX, @"type": l_int32) ?*PIX;
pub extern fn pixScaleGrayRankCascade(pixs: ?*PIX, level1: l_int32, level2: l_int32, level3: l_int32, level4: l_int32) ?*PIX;
pub extern fn pixScaleGrayRank2(pixs: ?*PIX, rank: l_int32) ?*PIX;
pub extern fn pixScaleAndTransferAlpha(pixd: ?*PIX, pixs: ?*PIX, scalex: l_float32, scaley: l_float32) l_ok;
pub extern fn pixScaleWithAlpha(pixs: ?*PIX, scalex: l_float32, scaley: l_float32, pixg: ?*PIX, fract: l_float32) ?*PIX;
pub extern fn pixSeedfillBinary(pixd: ?*PIX, pixs: ?*PIX, pixm: ?*PIX, connectivity: l_int32) ?*PIX;
pub extern fn pixSeedfillBinaryRestricted(pixd: ?*PIX, pixs: ?*PIX, pixm: ?*PIX, connectivity: l_int32, xmax: l_int32, ymax: l_int32) ?*PIX;
pub extern fn pixHolesByFilling(pixs: ?*PIX, connectivity: l_int32) ?*PIX;
pub extern fn pixFillClosedBorders(pixs: ?*PIX, connectivity: l_int32) ?*PIX;
pub extern fn pixExtractBorderConnComps(pixs: ?*PIX, connectivity: l_int32) ?*PIX;
pub extern fn pixRemoveBorderConnComps(pixs: ?*PIX, connectivity: l_int32) ?*PIX;
pub extern fn pixFillBgFromBorder(pixs: ?*PIX, connectivity: l_int32) ?*PIX;
pub extern fn pixFillHolesToBoundingRect(pixs: ?*PIX, minsize: l_int32, maxhfract: l_float32, minfgfract: l_float32) ?*PIX;
pub extern fn pixSeedfillGray(pixs: ?*PIX, pixm: ?*PIX, connectivity: l_int32) l_ok;
pub extern fn pixSeedfillGrayInv(pixs: ?*PIX, pixm: ?*PIX, connectivity: l_int32) l_ok;
pub extern fn pixSeedfillGraySimple(pixs: ?*PIX, pixm: ?*PIX, connectivity: l_int32) l_ok;
pub extern fn pixSeedfillGrayInvSimple(pixs: ?*PIX, pixm: ?*PIX, connectivity: l_int32) l_ok;
pub extern fn pixSeedfillGrayBasin(pixb: ?*PIX, pixm: ?*PIX, delta: l_int32, connectivity: l_int32) ?*PIX;
pub extern fn pixDistanceFunction(pixs: ?*PIX, connectivity: l_int32, outdepth: l_int32, boundcond: l_int32) ?*PIX;
pub extern fn pixSeedspread(pixs: ?*PIX, connectivity: l_int32) ?*PIX;
pub extern fn pixLocalExtrema(pixs: ?*PIX, maxmin: l_int32, minmax: l_int32, ppixmin: [*c]?*PIX, ppixmax: [*c]?*PIX) l_ok;
pub extern fn pixSelectedLocalExtrema(pixs: ?*PIX, mindist: l_int32, ppixmin: [*c]?*PIX, ppixmax: [*c]?*PIX) l_ok;
pub extern fn pixFindEqualValues(pixs1: ?*PIX, pixs2: ?*PIX) ?*PIX;
pub extern fn pixSelectMinInConnComp(pixs: ?*PIX, pixm: ?*PIX, ppta: [*c]?*PTA, pnav: [*c]?*NUMA) l_ok;
pub extern fn pixRemoveSeededComponents(pixd: ?*PIX, pixs: ?*PIX, pixm: ?*PIX, connectivity: l_int32, bordersize: l_int32) ?*PIX;
pub extern fn selaCreate(n: l_int32) [*c]SELA;
pub extern fn selaDestroy(psela: [*c][*c]SELA) void;
pub extern fn selCreate(height: l_int32, width: l_int32, name: [*c]const u8) [*c]SEL;
pub extern fn selDestroy(psel: [*c][*c]SEL) void;
pub extern fn selCopy(sel: [*c]SEL) [*c]SEL;
pub extern fn selCreateBrick(h: l_int32, w: l_int32, cy: l_int32, cx: l_int32, @"type": l_int32) [*c]SEL;
pub extern fn selCreateComb(factor1: l_int32, factor2: l_int32, direction: l_int32) [*c]SEL;
pub extern fn create2dIntArray(sy: l_int32, sx: l_int32) [*c][*c]l_int32;
pub extern fn selaAddSel(sela: [*c]SELA, sel: [*c]SEL, selname: [*c]const u8, copyflag: l_int32) l_ok;
pub extern fn selaGetCount(sela: [*c]SELA) l_int32;
pub extern fn selaGetSel(sela: [*c]SELA, i: l_int32) [*c]SEL;
pub extern fn selGetName(sel: [*c]SEL) [*c]u8;
pub extern fn selSetName(sel: [*c]SEL, name: [*c]const u8) l_ok;
pub extern fn selaFindSelByName(sela: [*c]SELA, name: [*c]const u8, pindex: [*c]l_int32, psel: [*c][*c]SEL) l_ok;
pub extern fn selGetElement(sel: [*c]SEL, row: l_int32, col: l_int32, ptype: [*c]l_int32) l_ok;
pub extern fn selSetElement(sel: [*c]SEL, row: l_int32, col: l_int32, @"type": l_int32) l_ok;
pub extern fn selGetParameters(sel: [*c]SEL, psy: [*c]l_int32, psx: [*c]l_int32, pcy: [*c]l_int32, pcx: [*c]l_int32) l_ok;
pub extern fn selSetOrigin(sel: [*c]SEL, cy: l_int32, cx: l_int32) l_ok;
pub extern fn selGetTypeAtOrigin(sel: [*c]SEL, ptype: [*c]l_int32) l_ok;
pub extern fn selaGetBrickName(sela: [*c]SELA, hsize: l_int32, vsize: l_int32) [*c]u8;
pub extern fn selaGetCombName(sela: [*c]SELA, size: l_int32, direction: l_int32) [*c]u8;
pub extern fn getCompositeParameters(size: l_int32, psize1: [*c]l_int32, psize2: [*c]l_int32, pnameh1: [*c][*c]u8, pnameh2: [*c][*c]u8, pnamev1: [*c][*c]u8, pnamev2: [*c][*c]u8) l_ok;
pub extern fn selaGetSelnames(sela: [*c]SELA) ?*SARRAY;
pub extern fn selFindMaxTranslations(sel: [*c]SEL, pxp: [*c]l_int32, pyp: [*c]l_int32, pxn: [*c]l_int32, pyn: [*c]l_int32) l_ok;
pub extern fn selRotateOrth(sel: [*c]SEL, quads: l_int32) [*c]SEL;
pub extern fn selaRead(fname: [*c]const u8) [*c]SELA;
pub extern fn selaReadStream(fp: ?*FILE) [*c]SELA;
pub extern fn selRead(fname: [*c]const u8) [*c]SEL;
pub extern fn selReadStream(fp: ?*FILE) [*c]SEL;
pub extern fn selaWrite(fname: [*c]const u8, sela: [*c]SELA) l_ok;
pub extern fn selaWriteStream(fp: ?*FILE, sela: [*c]SELA) l_ok;
pub extern fn selWrite(fname: [*c]const u8, sel: [*c]SEL) l_ok;
pub extern fn selWriteStream(fp: ?*FILE, sel: [*c]SEL) l_ok;
pub extern fn selCreateFromString(text: [*c]const u8, h: l_int32, w: l_int32, name: [*c]const u8) [*c]SEL;
pub extern fn selPrintToString(sel: [*c]SEL) [*c]u8;
pub extern fn selaCreateFromFile(filename: [*c]const u8) [*c]SELA;
pub extern fn selCreateFromPta(pta: ?*PTA, cy: l_int32, cx: l_int32, name: [*c]const u8) [*c]SEL;
pub extern fn selCreateFromPix(pix: ?*PIX, cy: l_int32, cx: l_int32, name: [*c]const u8) [*c]SEL;
pub extern fn selReadFromColorImage(pathname: [*c]const u8) [*c]SEL;
pub extern fn selCreateFromColorPix(pixs: ?*PIX, selname: [*c]const u8) [*c]SEL;
pub extern fn selaCreateFromColorPixa(pixa: ?*PIXA, sa: ?*SARRAY) [*c]SELA;
pub extern fn selDisplayInPix(sel: [*c]SEL, size: l_int32, gthick: l_int32) ?*PIX;
pub extern fn selaDisplayInPix(sela: [*c]SELA, size: l_int32, gthick: l_int32, spacing: l_int32, ncols: l_int32) ?*PIX;
pub extern fn selaAddBasic(sela: [*c]SELA) [*c]SELA;
pub extern fn selaAddHitMiss(sela: [*c]SELA) [*c]SELA;
pub extern fn selaAddDwaLinear(sela: [*c]SELA) [*c]SELA;
pub extern fn selaAddDwaCombs(sela: [*c]SELA) [*c]SELA;
pub extern fn selaAddCrossJunctions(sela: [*c]SELA, hlsize: l_float32, mdist: l_float32, norient: l_int32, debugflag: l_int32) [*c]SELA;
pub extern fn selaAddTJunctions(sela: [*c]SELA, hlsize: l_float32, mdist: l_float32, norient: l_int32, debugflag: l_int32) [*c]SELA;
pub extern fn sela4ccThin(sela: [*c]SELA) [*c]SELA;
pub extern fn sela8ccThin(sela: [*c]SELA) [*c]SELA;
pub extern fn sela4and8ccThin(sela: [*c]SELA) [*c]SELA;
pub extern fn selMakePlusSign(size: l_int32, linewidth: l_int32) [*c]SEL;
pub extern fn pixGenerateSelBoundary(pixs: ?*PIX, hitdist: l_int32, missdist: l_int32, hitskip: l_int32, missskip: l_int32, topflag: l_int32, botflag: l_int32, leftflag: l_int32, rightflag: l_int32, ppixe: [*c]?*PIX) [*c]SEL;
pub extern fn pixGenerateSelWithRuns(pixs: ?*PIX, nhlines: l_int32, nvlines: l_int32, distance: l_int32, minlength: l_int32, toppix: l_int32, botpix: l_int32, leftpix: l_int32, rightpix: l_int32, ppixe: [*c]?*PIX) [*c]SEL;
pub extern fn pixGenerateSelRandom(pixs: ?*PIX, hitfract: l_float32, missfract: l_float32, distance: l_int32, toppix: l_int32, botpix: l_int32, leftpix: l_int32, rightpix: l_int32, ppixe: [*c]?*PIX) [*c]SEL;
pub extern fn pixGetRunCentersOnLine(pixs: ?*PIX, x: l_int32, y: l_int32, minlength: l_int32) ?*NUMA;
pub extern fn pixGetRunsOnLine(pixs: ?*PIX, x1: l_int32, y1: l_int32, x2: l_int32, y2: l_int32) ?*NUMA;
pub extern fn pixSubsampleBoundaryPixels(pixs: ?*PIX, skip: l_int32) ?*PTA;
pub extern fn adjacentOnPixelInRaster(pixs: ?*PIX, x: l_int32, y: l_int32, pxa: [*c]l_int32, pya: [*c]l_int32) l_int32;
pub extern fn pixDisplayHitMissSel(pixs: ?*PIX, sel: [*c]SEL, scalefactor: l_int32, hitcolor: l_uint32, misscolor: l_uint32) ?*PIX;
pub extern fn pixHShear(pixd: ?*PIX, pixs: ?*PIX, yloc: l_int32, radang: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixVShear(pixd: ?*PIX, pixs: ?*PIX, xloc: l_int32, radang: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixHShearCorner(pixd: ?*PIX, pixs: ?*PIX, radang: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixVShearCorner(pixd: ?*PIX, pixs: ?*PIX, radang: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixHShearCenter(pixd: ?*PIX, pixs: ?*PIX, radang: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixVShearCenter(pixd: ?*PIX, pixs: ?*PIX, radang: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixHShearIP(pixs: ?*PIX, yloc: l_int32, radang: l_float32, incolor: l_int32) l_ok;
pub extern fn pixVShearIP(pixs: ?*PIX, xloc: l_int32, radang: l_float32, incolor: l_int32) l_ok;
pub extern fn pixHShearLI(pixs: ?*PIX, yloc: l_int32, radang: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixVShearLI(pixs: ?*PIX, xloc: l_int32, radang: l_float32, incolor: l_int32) ?*PIX;
pub extern fn pixDeskewBoth(pixs: ?*PIX, redsearch: l_int32) ?*PIX;
pub extern fn pixDeskew(pixs: ?*PIX, redsearch: l_int32) ?*PIX;
pub extern fn pixFindSkewAndDeskew(pixs: ?*PIX, redsearch: l_int32, pangle: [*c]l_float32, pconf: [*c]l_float32) ?*PIX;
pub extern fn pixDeskewGeneral(pixs: ?*PIX, redsweep: l_int32, sweeprange: l_float32, sweepdelta: l_float32, redsearch: l_int32, thresh: l_int32, pangle: [*c]l_float32, pconf: [*c]l_float32) ?*PIX;
pub extern fn pixFindSkew(pixs: ?*PIX, pangle: [*c]l_float32, pconf: [*c]l_float32) l_ok;
pub extern fn pixFindSkewSweep(pixs: ?*PIX, pangle: [*c]l_float32, reduction: l_int32, sweeprange: l_float32, sweepdelta: l_float32) l_ok;
pub extern fn pixFindSkewSweepAndSearch(pixs: ?*PIX, pangle: [*c]l_float32, pconf: [*c]l_float32, redsweep: l_int32, redsearch: l_int32, sweeprange: l_float32, sweepdelta: l_float32, minbsdelta: l_float32) l_ok;
pub extern fn pixFindSkewSweepAndSearchScore(pixs: ?*PIX, pangle: [*c]l_float32, pconf: [*c]l_float32, pendscore: [*c]l_float32, redsweep: l_int32, redsearch: l_int32, sweepcenter: l_float32, sweeprange: l_float32, sweepdelta: l_float32, minbsdelta: l_float32) l_ok;
pub extern fn pixFindSkewSweepAndSearchScorePivot(pixs: ?*PIX, pangle: [*c]l_float32, pconf: [*c]l_float32, pendscore: [*c]l_float32, redsweep: l_int32, redsearch: l_int32, sweepcenter: l_float32, sweeprange: l_float32, sweepdelta: l_float32, minbsdelta: l_float32, pivot: l_int32) l_ok;
pub extern fn pixFindSkewOrthogonalRange(pixs: ?*PIX, pangle: [*c]l_float32, pconf: [*c]l_float32, redsweep: l_int32, redsearch: l_int32, sweeprange: l_float32, sweepdelta: l_float32, minbsdelta: l_float32, confprior: l_float32) l_int32;
pub extern fn pixFindDifferentialSquareSum(pixs: ?*PIX, psum: [*c]l_float32) l_ok;
pub extern fn pixFindNormalizedSquareSum(pixs: ?*PIX, phratio: [*c]l_float32, pvratio: [*c]l_float32, pfract: [*c]l_float32) l_ok;
pub extern fn pixReadStreamSpix(fp: ?*FILE) ?*PIX;
pub extern fn readHeaderSpix(filename: [*c]const u8, pwidth: [*c]l_int32, pheight: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, piscmap: [*c]l_int32) l_ok;
pub extern fn freadHeaderSpix(fp: ?*FILE, pwidth: [*c]l_int32, pheight: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, piscmap: [*c]l_int32) l_ok;
pub extern fn sreadHeaderSpix(data: [*c]const l_uint32, size: usize, pwidth: [*c]l_int32, pheight: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, piscmap: [*c]l_int32) l_ok;
pub extern fn pixWriteStreamSpix(fp: ?*FILE, pix: ?*PIX) l_ok;
pub extern fn pixReadMemSpix(data: [*c]const l_uint8, size: usize) ?*PIX;
pub extern fn pixWriteMemSpix(pdata: [*c][*c]l_uint8, psize: [*c]usize, pix: ?*PIX) l_ok;
pub extern fn pixSerializeToMemory(pixs: ?*PIX, pdata: [*c][*c]l_uint32, pnbytes: [*c]usize) l_ok;
pub extern fn pixDeserializeFromMemory(data: [*c]const l_uint32, nbytes: usize) ?*PIX;
pub extern fn lstackCreate(n: l_int32) [*c]L_STACK;
pub extern fn lstackDestroy(plstack: [*c][*c]L_STACK, freeflag: l_int32) void;
pub extern fn lstackAdd(lstack: [*c]L_STACK, item: ?*anyopaque) l_ok;
pub extern fn lstackRemove(lstack: [*c]L_STACK) ?*anyopaque;
pub extern fn lstackGetCount(lstack: [*c]L_STACK) l_int32;
pub extern fn lstackPrint(fp: ?*FILE, lstack: [*c]L_STACK) l_ok;
pub extern fn strcodeCreate(fileno: l_int32) [*c]L_STRCODE;
pub extern fn strcodeCreateFromFile(filein: [*c]const u8, fileno: l_int32, outdir: [*c]const u8) l_ok;
pub extern fn strcodeGenerate(strcode: [*c]L_STRCODE, filein: [*c]const u8, @"type": [*c]const u8) l_ok;
pub extern fn strcodeFinalize(pstrcode: [*c][*c]L_STRCODE, outdir: [*c]const u8) l_int32;
pub extern fn l_getStructStrFromFile(filename: [*c]const u8, field: l_int32, pstr: [*c][*c]u8) l_int32;
pub extern fn pixFindStrokeLength(pixs: ?*PIX, tab8: [*c]l_int32, plength: [*c]l_int32) l_ok;
pub extern fn pixFindStrokeWidth(pixs: ?*PIX, thresh: l_float32, tab8: [*c]l_int32, pwidth: [*c]l_float32, pnahisto: [*c]?*NUMA) l_ok;
pub extern fn pixaFindStrokeWidth(pixa: ?*PIXA, thresh: l_float32, tab8: [*c]l_int32, debug: l_int32) ?*NUMA;
pub extern fn pixaModifyStrokeWidth(pixas: ?*PIXA, targetw: l_float32) ?*PIXA;
pub extern fn pixModifyStrokeWidth(pixs: ?*PIX, width: l_float32, targetw: l_float32) ?*PIX;
pub extern fn pixaSetStrokeWidth(pixas: ?*PIXA, width: l_int32, thinfirst: l_int32, connectivity: l_int32) ?*PIXA;
pub extern fn pixSetStrokeWidth(pixs: ?*PIX, width: l_int32, thinfirst: l_int32, connectivity: l_int32) ?*PIX;
pub extern fn sudokuReadFile(filename: [*c]const u8) [*c]l_int32;
pub extern fn sudokuReadString(str: [*c]const u8) [*c]l_int32;
pub extern fn sudokuCreate(array: [*c]l_int32) [*c]L_SUDOKU;
pub extern fn sudokuDestroy(psud: [*c][*c]L_SUDOKU) void;
pub extern fn sudokuSolve(sud: [*c]L_SUDOKU) l_int32;
pub extern fn sudokuTestUniqueness(array: [*c]l_int32, punique: [*c]l_int32) l_ok;
pub extern fn sudokuGenerate(array: [*c]l_int32, seed: l_int32, minelems: l_int32, maxtries: l_int32) [*c]L_SUDOKU;
pub extern fn sudokuOutput(sud: [*c]L_SUDOKU, arraytype: l_int32) l_int32;
pub extern fn pixAddSingleTextblock(pixs: ?*PIX, bmf: [*c]L_BMF, textstr: [*c]const u8, val: l_uint32, location: l_int32, poverflow: [*c]l_int32) ?*PIX;
pub extern fn pixAddTextlines(pixs: ?*PIX, bmf: [*c]L_BMF, textstr: [*c]const u8, val: l_uint32, location: l_int32) ?*PIX;
pub extern fn pixSetTextblock(pixs: ?*PIX, bmf: [*c]L_BMF, textstr: [*c]const u8, val: l_uint32, x0: l_int32, y0: l_int32, wtext: l_int32, firstindent: l_int32, poverflow: [*c]l_int32) l_ok;
pub extern fn pixSetTextline(pixs: ?*PIX, bmf: [*c]L_BMF, textstr: [*c]const u8, val: l_uint32, x0: l_int32, y0: l_int32, pwidth: [*c]l_int32, poverflow: [*c]l_int32) l_ok;
pub extern fn pixaAddTextNumber(pixas: ?*PIXA, bmf: [*c]L_BMF, na: ?*NUMA, val: l_uint32, location: l_int32) ?*PIXA;
pub extern fn pixaAddTextlines(pixas: ?*PIXA, bmf: [*c]L_BMF, sa: ?*SARRAY, val: l_uint32, location: l_int32) ?*PIXA;
pub extern fn pixaAddPixWithText(pixa: ?*PIXA, pixs: ?*PIX, reduction: l_int32, bmf: [*c]L_BMF, textstr: [*c]const u8, val: l_uint32, location: l_int32) l_ok;
pub extern fn bmfGetLineStrings(bmf: [*c]L_BMF, textstr: [*c]const u8, maxw: l_int32, firstindent: l_int32, ph: [*c]l_int32) ?*SARRAY;
pub extern fn bmfGetWordWidths(bmf: [*c]L_BMF, textstr: [*c]const u8, sa: ?*SARRAY) ?*NUMA;
pub extern fn bmfGetStringWidth(bmf: [*c]L_BMF, textstr: [*c]const u8, pw: [*c]l_int32) l_ok;
pub extern fn splitStringToParagraphs(textstr: [*c]u8, splitflag: l_int32) ?*SARRAY;
pub extern fn pixReadTiff(filename: [*c]const u8, n: l_int32) ?*PIX;
pub extern fn pixReadStreamTiff(fp: ?*FILE, n: l_int32) ?*PIX;
pub extern fn pixWriteTiff(filename: [*c]const u8, pix: ?*PIX, comptype: l_int32, modestr: [*c]const u8) l_ok;
pub extern fn pixWriteTiffCustom(filename: [*c]const u8, pix: ?*PIX, comptype: l_int32, modestr: [*c]const u8, natags: ?*NUMA, savals: ?*SARRAY, satypes: ?*SARRAY, nasizes: ?*NUMA) l_ok;
pub extern fn pixWriteStreamTiff(fp: ?*FILE, pix: ?*PIX, comptype: l_int32) l_ok;
pub extern fn pixWriteStreamTiffWA(fp: ?*FILE, pix: ?*PIX, comptype: l_int32, modestr: [*c]const u8) l_ok;
pub extern fn pixReadFromMultipageTiff(fname: [*c]const u8, poffset: [*c]usize) ?*PIX;
pub extern fn pixaReadMultipageTiff(filename: [*c]const u8) ?*PIXA;
pub extern fn pixaWriteMultipageTiff(fname: [*c]const u8, pixa: ?*PIXA) l_ok;
pub extern fn writeMultipageTiff(dirin: [*c]const u8, substr: [*c]const u8, fileout: [*c]const u8) l_ok;
pub extern fn writeMultipageTiffSA(sa: ?*SARRAY, fileout: [*c]const u8) l_ok;
pub extern fn fprintTiffInfo(fpout: ?*FILE, tiffile: [*c]const u8) l_ok;
pub extern fn tiffGetCount(fp: ?*FILE, pn: [*c]l_int32) l_ok;
pub extern fn getTiffResolution(fp: ?*FILE, pxres: [*c]l_int32, pyres: [*c]l_int32) l_ok;
pub extern fn readHeaderTiff(filename: [*c]const u8, n: l_int32, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, pres: [*c]l_int32, pcmap: [*c]l_int32, pformat: [*c]l_int32) l_ok;
pub extern fn freadHeaderTiff(fp: ?*FILE, n: l_int32, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, pres: [*c]l_int32, pcmap: [*c]l_int32, pformat: [*c]l_int32) l_ok;
pub extern fn readHeaderMemTiff(cdata: [*c]const l_uint8, size: usize, n: l_int32, pw: [*c]l_int32, ph: [*c]l_int32, pbps: [*c]l_int32, pspp: [*c]l_int32, pres: [*c]l_int32, pcmap: [*c]l_int32, pformat: [*c]l_int32) l_ok;
pub extern fn findTiffCompression(fp: ?*FILE, pcomptype: [*c]l_int32) l_ok;
pub extern fn extractG4DataFromFile(filein: [*c]const u8, pdata: [*c][*c]l_uint8, pnbytes: [*c]usize, pw: [*c]l_int32, ph: [*c]l_int32, pminisblack: [*c]l_int32) l_ok;
pub extern fn pixReadMemTiff(cdata: [*c]const l_uint8, size: usize, n: l_int32) ?*PIX;
pub extern fn pixReadMemFromMultipageTiff(cdata: [*c]const l_uint8, size: usize, poffset: [*c]usize) ?*PIX;
pub extern fn pixaReadMemMultipageTiff(data: [*c]const l_uint8, size: usize) ?*PIXA;
pub extern fn pixaWriteMemMultipageTiff(pdata: [*c][*c]l_uint8, psize: [*c]usize, pixa: ?*PIXA) l_ok;
pub extern fn pixWriteMemTiff(pdata: [*c][*c]l_uint8, psize: [*c]usize, pix: ?*PIX, comptype: l_int32) l_ok;
pub extern fn pixWriteMemTiffCustom(pdata: [*c][*c]l_uint8, psize: [*c]usize, pix: ?*PIX, comptype: l_int32, natags: ?*NUMA, savals: ?*SARRAY, satypes: ?*SARRAY, nasizes: ?*NUMA) l_ok;
pub extern fn setMsgSeverity(newsev: l_int32) l_int32;
pub extern fn returnErrorInt(msg: [*c]const u8, procname: [*c]const u8, ival: l_int32) l_int32;
pub extern fn returnErrorFloat(msg: [*c]const u8, procname: [*c]const u8, fval: l_float32) l_float32;
pub extern fn returnErrorPtr(msg: [*c]const u8, procname: [*c]const u8, pval: ?*anyopaque) ?*anyopaque;
pub extern fn returnErrorInt1(msg: [*c]const u8, arg: [*c]const u8, procname: [*c]const u8, ival: l_int32) l_int32;
pub extern fn returnErrorFloat1(msg: [*c]const u8, arg: [*c]const u8, procname: [*c]const u8, fval: l_float32) l_float32;
pub extern fn returnErrorPtr1(msg: [*c]const u8, arg: [*c]const u8, procname: [*c]const u8, pval: ?*anyopaque) ?*anyopaque;
pub extern fn leptSetStderrHandler(handler: ?*const fn ([*c]const u8) callconv(.c) void) void;
pub extern fn lept_stderr(fmt: [*c]const u8, ...) void;
pub extern fn filesAreIdentical(fname1: [*c]const u8, fname2: [*c]const u8, psame: [*c]l_int32) l_ok;
pub extern fn convertOnLittleEnd16(shortin: l_uint16) l_uint16;
pub extern fn convertOnBigEnd16(shortin: l_uint16) l_uint16;
pub extern fn convertOnLittleEnd32(wordin: l_uint32) l_uint32;
pub extern fn convertOnBigEnd32(wordin: l_uint32) l_uint32;
pub extern fn fileCorruptByDeletion(filein: [*c]const u8, loc: l_float32, size: l_float32, fileout: [*c]const u8) l_ok;
pub extern fn fileCorruptByMutation(filein: [*c]const u8, loc: l_float32, size: l_float32, fileout: [*c]const u8) l_ok;
pub extern fn fileReplaceBytes(filein: [*c]const u8, start: l_int32, nbytes: l_int32, newdata: [*c]l_uint8, newsize: usize, fileout: [*c]const u8) l_ok;
pub extern fn genRandomIntOnInterval(start: l_int32, end: l_int32, seed: l_int32, pval: [*c]l_int32) l_ok;
pub extern fn lept_roundftoi(fval: l_float32) l_int32;
pub extern fn lept_floor(fval: l_float32) l_int32;
pub extern fn lept_ceiling(fval: l_float32) l_int32;
pub extern fn l_hashStringToUint64(str: [*c]const u8, phash: [*c]l_uint64) l_ok;
pub extern fn l_hashStringToUint64Fast(str: [*c]const u8, phash: [*c]l_uint64) l_ok;
pub extern fn l_hashPtToUint64(x: l_int32, y: l_int32, phash: [*c]l_uint64) l_ok;
pub extern fn l_hashFloat64ToUint64(val: l_float64, phash: [*c]l_uint64) l_ok;
pub extern fn findNextLargerPrime(start: l_int32, pprime: [*c]l_uint32) l_ok;
pub extern fn lept_isPrime(n: l_uint64, pis_prime: [*c]l_int32, pfactor: [*c]l_uint32) l_ok;
pub extern fn convertIntToGrayCode(val: l_uint32) l_uint32;
pub extern fn convertGrayCodeToInt(val: l_uint32) l_uint32;
pub extern fn getLeptonicaVersion() [*c]u8;
pub extern fn startTimer() void;
pub extern fn stopTimer() l_float32;
pub extern fn startTimerNested() L_TIMER;
pub extern fn stopTimerNested(rusage_start: L_TIMER) l_float32;
pub extern fn l_getCurrentTime(sec: [*c]l_int32, usec: [*c]l_int32) void;
pub extern fn startWallTimer() [*c]L_WALLTIMER;
pub extern fn stopWallTimer(ptimer: [*c][*c]L_WALLTIMER) l_float32;
pub extern fn l_getFormattedDate() [*c]u8;
pub extern fn stringNew(src: [*c]const u8) [*c]u8;
pub extern fn stringCopy(dest: [*c]u8, src: [*c]const u8, n: l_int32) l_ok;
pub extern fn stringCopySegment(src: [*c]const u8, start: l_int32, nbytes: l_int32) [*c]u8;
pub extern fn stringReplace(pdest: [*c][*c]u8, src: [*c]const u8) l_ok;
pub extern fn stringLength(src: [*c]const u8, size: usize) l_int32;
pub extern fn stringCat(dest: [*c]u8, size: usize, src: [*c]const u8) l_int32;
pub extern fn stringConcatNew(first: [*c]const u8, ...) [*c]u8;
pub extern fn stringJoin(src1: [*c]const u8, src2: [*c]const u8) [*c]u8;
pub extern fn stringJoinIP(psrc1: [*c][*c]u8, src2: [*c]const u8) l_ok;
pub extern fn stringReverse(src: [*c]const u8) [*c]u8;
pub extern fn strtokSafe(cstr: [*c]u8, seps: [*c]const u8, psaveptr: [*c][*c]u8) [*c]u8;
pub extern fn stringSplitOnToken(cstr: [*c]u8, seps: [*c]const u8, phead: [*c][*c]u8, ptail: [*c][*c]u8) l_ok;
pub extern fn stringCheckForChars(src: [*c]const u8, chars: [*c]const u8, pfound: [*c]l_int32) l_ok;
pub extern fn stringRemoveChars(src: [*c]const u8, remchars: [*c]const u8) [*c]u8;
pub extern fn stringReplaceEachSubstr(src: [*c]const u8, sub1: [*c]const u8, sub2: [*c]const u8, pcount: [*c]l_int32) [*c]u8;
pub extern fn stringReplaceSubstr(src: [*c]const u8, sub1: [*c]const u8, sub2: [*c]const u8, ploc: [*c]l_int32, pfound: [*c]l_int32) [*c]u8;
pub extern fn stringFindEachSubstr(src: [*c]const u8, sub: [*c]const u8) ?*L_DNA;
pub extern fn stringFindSubstr(src: [*c]const u8, sub: [*c]const u8, ploc: [*c]l_int32) l_int32;
pub extern fn arrayReplaceEachSequence(datas: [*c]const l_uint8, dataslen: usize, seq: [*c]const l_uint8, seqlen: usize, newseq: [*c]const l_uint8, newseqlen: usize, pdatadlen: [*c]usize, pcount: [*c]l_int32) [*c]l_uint8;
pub extern fn arrayFindEachSequence(data: [*c]const l_uint8, datalen: usize, sequence: [*c]const l_uint8, seqlen: usize) ?*L_DNA;
pub extern fn arrayFindSequence(data: [*c]const l_uint8, datalen: usize, sequence: [*c]const l_uint8, seqlen: usize, poffset: [*c]l_int32, pfound: [*c]l_int32) l_ok;
pub extern fn reallocNew(pindata: [*c]?*anyopaque, oldsize: usize, newsize: usize) ?*anyopaque;
pub extern fn l_binaryRead(filename: [*c]const u8, pnbytes: [*c]usize) [*c]l_uint8;
pub extern fn l_binaryReadStream(fp: ?*FILE, pnbytes: [*c]usize) [*c]l_uint8;
pub extern fn l_binaryReadSelect(filename: [*c]const u8, start: usize, nbytes: usize, pnread: [*c]usize) [*c]l_uint8;
pub extern fn l_binaryReadSelectStream(fp: ?*FILE, start: usize, nbytes: usize, pnread: [*c]usize) [*c]l_uint8;
pub extern fn l_binaryWrite(filename: [*c]const u8, operation: [*c]const u8, data: ?*const anyopaque, nbytes: usize) l_ok;
pub extern fn nbytesInFile(filename: [*c]const u8) usize;
pub extern fn fnbytesInFile(fp: ?*FILE) usize;
pub extern fn l_binaryCopy(datas: [*c]const l_uint8, size: usize) [*c]l_uint8;
pub extern fn l_binaryCompare(data1: [*c]const l_uint8, size1: usize, data2: [*c]const l_uint8, size2: usize, psame: [*c]l_int32) l_ok;
pub extern fn fileCopy(srcfile: [*c]const u8, newfile: [*c]const u8) l_ok;
pub extern fn fileConcatenate(srcfile: [*c]const u8, destfile: [*c]const u8) l_ok;
pub extern fn fileAppendString(filename: [*c]const u8, str: [*c]const u8) l_ok;
pub extern fn fileSplitLinesUniform(filename: [*c]const u8, n: l_int32, save_empty: l_int32, rootpath: [*c]const u8, ext: [*c]const u8) l_ok;
pub extern fn fopenReadStream(filename: [*c]const u8) ?*FILE;
pub extern fn fopenWriteStream(filename: [*c]const u8, modestring: [*c]const u8) ?*FILE;
pub extern fn fopenReadFromMemory(data: [*c]const l_uint8, size: usize) ?*FILE;
pub extern fn fopenWriteWinTempfile() ?*FILE;
pub extern fn lept_fopen(filename: [*c]const u8, mode: [*c]const u8) ?*FILE;
pub extern fn lept_fclose(fp: ?*FILE) l_ok;
pub extern fn lept_calloc(nmemb: usize, size: usize) ?*anyopaque;
pub extern fn lept_free(ptr: ?*anyopaque) void;
pub extern fn lept_mkdir(subdir: [*c]const u8) l_int32;
pub extern fn lept_rmdir(subdir: [*c]const u8) l_int32;
pub extern fn lept_direxists(dir: [*c]const u8, pexists: [*c]l_int32) void;
pub extern fn lept_rm_match(subdir: [*c]const u8, substr: [*c]const u8) l_int32;
pub extern fn lept_rm(subdir: [*c]const u8, tail: [*c]const u8) l_int32;
pub extern fn lept_rmfile(filepath: [*c]const u8) l_int32;
pub extern fn lept_mv(srcfile: [*c]const u8, newdir: [*c]const u8, newtail: [*c]const u8, pnewpath: [*c][*c]u8) l_int32;
pub extern fn lept_cp(srcfile: [*c]const u8, newdir: [*c]const u8, newtail: [*c]const u8, pnewpath: [*c][*c]u8) l_int32;
pub extern fn callSystemDebug(cmd: [*c]const u8) l_int32;
pub extern fn splitPathAtDirectory(pathname: [*c]const u8, pdir: [*c][*c]u8, ptail: [*c][*c]u8) l_ok;
pub extern fn splitPathAtExtension(pathname: [*c]const u8, pbasename: [*c][*c]u8, pextension: [*c][*c]u8) l_ok;
pub extern fn pathJoin(dir: [*c]const u8, fname: [*c]const u8) [*c]u8;
pub extern fn appendSubdirs(basedir: [*c]const u8, subdirs: [*c]const u8) [*c]u8;
pub extern fn convertSepCharsInPath(path: [*c]u8, @"type": l_int32) l_ok;
pub extern fn genPathname(dir: [*c]const u8, fname: [*c]const u8) [*c]u8;
pub extern fn makeTempDirname(result: [*c]u8, nbytes: usize, subdir: [*c]const u8) l_ok;
pub extern fn modifyTrailingSlash(path: [*c]u8, nbytes: usize, flag: l_int32) l_ok;
pub extern fn l_makeTempFilename() [*c]u8;
pub extern fn extractNumberFromFilename(fname: [*c]const u8, numpre: l_int32, numpost: l_int32) l_int32;
pub extern fn pixSimpleCaptcha(pixs: ?*PIX, border: l_int32, nterms: l_int32, seed: l_uint32, color: l_uint32, cmapflag: l_int32) ?*PIX;
pub extern fn pixRandomHarmonicWarp(pixs: ?*PIX, xmag: l_float32, ymag: l_float32, xfreq: l_float32, yfreq: l_float32, nx: l_int32, ny: l_int32, seed: l_uint32, grayval: l_int32) ?*PIX;
pub extern fn pixWarpStereoscopic(pixs: ?*PIX, zbend: l_int32, zshiftt: l_int32, zshiftb: l_int32, ybendt: l_int32, ybendb: l_int32, redleft: l_int32) ?*PIX;
pub extern fn pixStretchHorizontal(pixs: ?*PIX, dir: l_int32, @"type": l_int32, hmax: l_int32, operation: l_int32, incolor: l_int32) ?*PIX;
pub extern fn pixStretchHorizontalSampled(pixs: ?*PIX, dir: l_int32, @"type": l_int32, hmax: l_int32, incolor: l_int32) ?*PIX;
pub extern fn pixStretchHorizontalLI(pixs: ?*PIX, dir: l_int32, @"type": l_int32, hmax: l_int32, incolor: l_int32) ?*PIX;
pub extern fn pixQuadraticVShear(pixs: ?*PIX, dir: l_int32, vmaxt: l_int32, vmaxb: l_int32, operation: l_int32, incolor: l_int32) ?*PIX;
pub extern fn pixQuadraticVShearSampled(pixs: ?*PIX, dir: l_int32, vmaxt: l_int32, vmaxb: l_int32, incolor: l_int32) ?*PIX;
pub extern fn pixQuadraticVShearLI(pixs: ?*PIX, dir: l_int32, vmaxt: l_int32, vmaxb: l_int32, incolor: l_int32) ?*PIX;
pub extern fn pixStereoFromPair(pix1: ?*PIX, pix2: ?*PIX, rwt: l_float32, gwt: l_float32, bwt: l_float32) ?*PIX;
pub extern fn wshedCreate(pixs: ?*PIX, pixm: ?*PIX, mindepth: l_int32, debugflag: l_int32) [*c]L_WSHED;
pub extern fn wshedDestroy(pwshed: [*c][*c]L_WSHED) void;
pub extern fn wshedApply(wshed: [*c]L_WSHED) l_ok;
pub extern fn wshedBasins(wshed: [*c]L_WSHED, ppixa: [*c]?*PIXA, pnalevels: [*c]?*NUMA) l_ok;
pub extern fn wshedRenderFill(wshed: [*c]L_WSHED) ?*PIX;
pub extern fn wshedRenderColors(wshed: [*c]L_WSHED) ?*PIX;
pub extern fn pixaWriteWebPAnim(filename: [*c]const u8, pixa: ?*PIXA, loopcount: l_int32, duration: l_int32, quality: l_int32, lossless: l_int32) l_ok;
pub extern fn pixaWriteStreamWebPAnim(fp: ?*FILE, pixa: ?*PIXA, loopcount: l_int32, duration: l_int32, quality: l_int32, lossless: l_int32) l_ok;
pub extern fn pixaWriteMemWebPAnim(pencdata: [*c][*c]l_uint8, pencsize: [*c]usize, pixa: ?*PIXA, loopcount: l_int32, duration: l_int32, quality: l_int32, lossless: l_int32) l_ok;
pub extern fn pixReadStreamWebP(fp: ?*FILE) ?*PIX;
pub extern fn pixReadMemWebP(filedata: [*c]const l_uint8, filesize: usize) ?*PIX;
pub extern fn readHeaderWebP(filename: [*c]const u8, pw: [*c]l_int32, ph: [*c]l_int32, pspp: [*c]l_int32) l_ok;
pub extern fn readHeaderMemWebP(data: [*c]const l_uint8, size: usize, pw: [*c]l_int32, ph: [*c]l_int32, pspp: [*c]l_int32) l_ok;
pub extern fn pixWriteWebP(filename: [*c]const u8, pixs: ?*PIX, quality: l_int32, lossless: l_int32) l_ok;
pub extern fn pixWriteStreamWebP(fp: ?*FILE, pixs: ?*PIX, quality: l_int32, lossless: l_int32) l_ok;
pub extern fn pixWriteMemWebP(pencdata: [*c][*c]l_uint8, pencsize: [*c]usize, pixs: ?*PIX, quality: l_int32, lossless: l_int32) l_ok;
pub extern fn l_jpegSetQuality(new_quality: l_int32) l_int32;
pub extern fn setLeptDebugOK(allow: l_int32) void;
pub extern fn pixaWriteFiles(rootname: [*c]const u8, pixa: ?*PIXA, format: l_int32) l_ok;
pub extern fn pixWriteDebug(fname: [*c]const u8, pix: ?*PIX, format: l_int32) l_ok;
pub extern fn pixWrite(fname: [*c]const u8, pix: ?*PIX, format: l_int32) l_ok;
pub extern fn pixWriteAutoFormat(filename: [*c]const u8, pix: ?*PIX) l_ok;
pub extern fn pixWriteStream(fp: ?*FILE, pix: ?*PIX, format: l_int32) l_ok;
pub extern fn pixWriteImpliedFormat(filename: [*c]const u8, pix: ?*PIX, quality: l_int32, progressive: l_int32) l_ok;
pub extern fn pixChooseOutputFormat(pix: ?*PIX) l_int32;
pub extern fn getImpliedFileFormat(filename: [*c]const u8) l_int32;
pub extern fn getFormatFromExtension(extension: [*c]const u8) l_int32;
pub extern fn pixGetAutoFormat(pix: ?*PIX, pformat: [*c]l_int32) l_ok;
pub extern fn getFormatExtension(format: l_int32) [*c]const u8;
pub extern fn pixWriteMem(pdata: [*c][*c]l_uint8, psize: [*c]usize, pix: ?*PIX, format: l_int32) l_ok;
pub extern fn l_fileDisplay(fname: [*c]const u8, x: l_int32, y: l_int32, scale: l_float32) l_ok;
pub extern fn pixDisplay(pixs: ?*PIX, x: l_int32, y: l_int32) l_ok;
pub extern fn pixDisplayWithTitle(pixs: ?*PIX, x: l_int32, y: l_int32, title: [*c]const u8, dispflag: l_int32) l_ok;
pub extern fn pixMakeColorSquare(color: l_uint32, size: l_int32, addlabel: l_int32, location: l_int32, textcolor: l_uint32) ?*PIX;
pub extern fn l_chooseDisplayProg(selection: l_int32) void;
pub extern fn changeFormatForMissingLib(pformat: [*c]l_int32) void;
pub extern fn pixDisplayWrite(pixs: ?*PIX, reduction: l_int32) l_ok;
pub extern fn zlibCompress(datain: [*c]const l_uint8, nin: usize, pnout: [*c]usize) [*c]l_uint8;
pub extern fn zlibUncompress(datain: [*c]const l_uint8, nin: usize, pnout: [*c]usize) [*c]l_uint8;
pub const struct_TessResultRenderer = opaque {
    pub const TessDeleteResultRenderer = __root.TessDeleteResultRenderer;
    pub const TessResultRendererInsert = __root.TessResultRendererInsert;
    pub const TessResultRendererNext = __root.TessResultRendererNext;
    pub const TessResultRendererBeginDocument = __root.TessResultRendererBeginDocument;
    pub const TessResultRendererAddImage = __root.TessResultRendererAddImage;
    pub const TessResultRendererEndDocument = __root.TessResultRendererEndDocument;
    pub const TessResultRendererExtention = __root.TessResultRendererExtention;
    pub const TessResultRendererTitle = __root.TessResultRendererTitle;
    pub const TessResultRendererImageNum = __root.TessResultRendererImageNum;
};
pub const TessResultRenderer = struct_TessResultRenderer;
pub const struct_TessBaseAPI = opaque {
    pub const TessBaseAPIDelete = __root.TessBaseAPIDelete;
    pub const TessBaseAPISetInputName = __root.TessBaseAPISetInputName;
    pub const TessBaseAPIGetInputName = __root.TessBaseAPIGetInputName;
    pub const TessBaseAPISetInputImage = __root.TessBaseAPISetInputImage;
    pub const TessBaseAPIGetInputImage = __root.TessBaseAPIGetInputImage;
    pub const TessBaseAPIGetSourceYResolution = __root.TessBaseAPIGetSourceYResolution;
    pub const TessBaseAPIGetDatapath = __root.TessBaseAPIGetDatapath;
    pub const TessBaseAPISetOutputName = __root.TessBaseAPISetOutputName;
    pub const TessBaseAPISetVariable = __root.TessBaseAPISetVariable;
    pub const TessBaseAPISetDebugVariable = __root.TessBaseAPISetDebugVariable;
    pub const TessBaseAPIGetIntVariable = __root.TessBaseAPIGetIntVariable;
    pub const TessBaseAPIGetBoolVariable = __root.TessBaseAPIGetBoolVariable;
    pub const TessBaseAPIGetDoubleVariable = __root.TessBaseAPIGetDoubleVariable;
    pub const TessBaseAPIGetStringVariable = __root.TessBaseAPIGetStringVariable;
    pub const TessBaseAPIPrintVariables = __root.TessBaseAPIPrintVariables;
    pub const TessBaseAPIPrintVariablesToFile = __root.TessBaseAPIPrintVariablesToFile;
    pub const TessBaseAPIInit1 = __root.TessBaseAPIInit1;
    pub const TessBaseAPIInit2 = __root.TessBaseAPIInit2;
    pub const TessBaseAPIInit3 = __root.TessBaseAPIInit3;
    pub const TessBaseAPIInit4 = __root.TessBaseAPIInit4;
    pub const TessBaseAPIInit5 = __root.TessBaseAPIInit5;
    pub const TessBaseAPIGetInitLanguagesAsString = __root.TessBaseAPIGetInitLanguagesAsString;
    pub const TessBaseAPIGetLoadedLanguagesAsVector = __root.TessBaseAPIGetLoadedLanguagesAsVector;
    pub const TessBaseAPIGetAvailableLanguagesAsVector = __root.TessBaseAPIGetAvailableLanguagesAsVector;
    pub const TessBaseAPIInitForAnalysePage = __root.TessBaseAPIInitForAnalysePage;
    pub const TessBaseAPIReadConfigFile = __root.TessBaseAPIReadConfigFile;
    pub const TessBaseAPIReadDebugConfigFile = __root.TessBaseAPIReadDebugConfigFile;
    pub const TessBaseAPISetPageSegMode = __root.TessBaseAPISetPageSegMode;
    pub const TessBaseAPIGetPageSegMode = __root.TessBaseAPIGetPageSegMode;
    pub const TessBaseAPIRect = __root.TessBaseAPIRect;
    pub const TessBaseAPIClearAdaptiveClassifier = __root.TessBaseAPIClearAdaptiveClassifier;
    pub const TessBaseAPISetImage = __root.TessBaseAPISetImage;
    pub const TessBaseAPISetImage2 = __root.TessBaseAPISetImage2;
    pub const TessBaseAPISetSourceResolution = __root.TessBaseAPISetSourceResolution;
    pub const TessBaseAPISetRectangle = __root.TessBaseAPISetRectangle;
    pub const TessBaseAPIGetThresholdedImage = __root.TessBaseAPIGetThresholdedImage;
    pub const TessBaseAPIGetGradient = __root.TessBaseAPIGetGradient;
    pub const TessBaseAPIGetRegions = __root.TessBaseAPIGetRegions;
    pub const TessBaseAPIGetTextlines = __root.TessBaseAPIGetTextlines;
    pub const TessBaseAPIGetTextlines1 = __root.TessBaseAPIGetTextlines1;
    pub const TessBaseAPIGetStrips = __root.TessBaseAPIGetStrips;
    pub const TessBaseAPIGetWords = __root.TessBaseAPIGetWords;
    pub const TessBaseAPIGetConnectedComponents = __root.TessBaseAPIGetConnectedComponents;
    pub const TessBaseAPIGetComponentImages = __root.TessBaseAPIGetComponentImages;
    pub const TessBaseAPIGetComponentImages1 = __root.TessBaseAPIGetComponentImages1;
    pub const TessBaseAPIGetThresholdedImageScaleFactor = __root.TessBaseAPIGetThresholdedImageScaleFactor;
    pub const TessBaseAPIAnalyseLayout = __root.TessBaseAPIAnalyseLayout;
    pub const TessBaseAPIRecognize = __root.TessBaseAPIRecognize;
    pub const TessBaseAPIProcessPages = __root.TessBaseAPIProcessPages;
    pub const TessBaseAPIProcessPage = __root.TessBaseAPIProcessPage;
    pub const TessBaseAPIGetIterator = __root.TessBaseAPIGetIterator;
    pub const TessBaseAPIGetMutableIterator = __root.TessBaseAPIGetMutableIterator;
    pub const TessBaseAPIGetUTF8Text = __root.TessBaseAPIGetUTF8Text;
    pub const TessBaseAPIGetHOCRText = __root.TessBaseAPIGetHOCRText;
    pub const TessBaseAPIGetAltoText = __root.TessBaseAPIGetAltoText;
    pub const TessBaseAPIGetPAGEText = __root.TessBaseAPIGetPAGEText;
    pub const TessBaseAPIGetTsvText = __root.TessBaseAPIGetTsvText;
    pub const TessBaseAPIGetBoxText = __root.TessBaseAPIGetBoxText;
    pub const TessBaseAPIGetLSTMBoxText = __root.TessBaseAPIGetLSTMBoxText;
    pub const TessBaseAPIGetWordStrBoxText = __root.TessBaseAPIGetWordStrBoxText;
    pub const TessBaseAPIGetUNLVText = __root.TessBaseAPIGetUNLVText;
    pub const TessBaseAPIMeanTextConf = __root.TessBaseAPIMeanTextConf;
    pub const TessBaseAPIAllWordConfidences = __root.TessBaseAPIAllWordConfidences;
    pub const TessBaseAPIAdaptToWordStr = __root.TessBaseAPIAdaptToWordStr;
    pub const TessBaseAPIClear = __root.TessBaseAPIClear;
    pub const TessBaseAPIEnd = __root.TessBaseAPIEnd;
    pub const TessBaseAPIIsValidWord = __root.TessBaseAPIIsValidWord;
    pub const TessBaseAPIGetTextDirection = __root.TessBaseAPIGetTextDirection;
    pub const TessBaseAPIGetUnichar = __root.TessBaseAPIGetUnichar;
    pub const TessBaseAPIClearPersistentCache = __root.TessBaseAPIClearPersistentCache;
    pub const TessBaseAPIDetectOrientationScript = __root.TessBaseAPIDetectOrientationScript;
    pub const TessBaseAPISetMinOrientationMargin = __root.TessBaseAPISetMinOrientationMargin;
    pub const TessBaseAPINumDawgs = __root.TessBaseAPINumDawgs;
    pub const TessBaseAPIOem = __root.TessBaseAPIOem;
    pub const TessBaseGetBlockTextOrientations = __root.TessBaseGetBlockTextOrientations;
};
pub const TessBaseAPI = struct_TessBaseAPI;
pub const struct_TessPageIterator = opaque {
    pub const TessPageIteratorDelete = __root.TessPageIteratorDelete;
    pub const TessPageIteratorCopy = __root.TessPageIteratorCopy;
    pub const TessPageIteratorBegin = __root.TessPageIteratorBegin;
    pub const TessPageIteratorNext = __root.TessPageIteratorNext;
    pub const TessPageIteratorIsAtBeginningOf = __root.TessPageIteratorIsAtBeginningOf;
    pub const TessPageIteratorIsAtFinalElement = __root.TessPageIteratorIsAtFinalElement;
    pub const TessPageIteratorBoundingBox = __root.TessPageIteratorBoundingBox;
    pub const TessPageIteratorBlockType = __root.TessPageIteratorBlockType;
    pub const TessPageIteratorGetBinaryImage = __root.TessPageIteratorGetBinaryImage;
    pub const TessPageIteratorGetImage = __root.TessPageIteratorGetImage;
    pub const TessPageIteratorBaseline = __root.TessPageIteratorBaseline;
    pub const TessPageIteratorOrientation = __root.TessPageIteratorOrientation;
    pub const TessPageIteratorParagraphInfo = __root.TessPageIteratorParagraphInfo;
};
pub const TessPageIterator = struct_TessPageIterator;
pub const struct_TessResultIterator = opaque {
    pub const TessResultIteratorDelete = __root.TessResultIteratorDelete;
    pub const TessResultIteratorCopy = __root.TessResultIteratorCopy;
    pub const TessResultIteratorGetPageIterator = __root.TessResultIteratorGetPageIterator;
    pub const TessResultIteratorGetPageIteratorConst = __root.TessResultIteratorGetPageIteratorConst;
    pub const TessResultIteratorGetChoiceIterator = __root.TessResultIteratorGetChoiceIterator;
    pub const TessResultIteratorNext = __root.TessResultIteratorNext;
    pub const TessResultIteratorGetUTF8Text = __root.TessResultIteratorGetUTF8Text;
    pub const TessResultIteratorConfidence = __root.TessResultIteratorConfidence;
    pub const TessResultIteratorWordRecognitionLanguage = __root.TessResultIteratorWordRecognitionLanguage;
    pub const TessResultIteratorWordFontAttributes = __root.TessResultIteratorWordFontAttributes;
    pub const TessResultIteratorWordIsFromDictionary = __root.TessResultIteratorWordIsFromDictionary;
    pub const TessResultIteratorWordIsNumeric = __root.TessResultIteratorWordIsNumeric;
    pub const TessResultIteratorSymbolIsSuperscript = __root.TessResultIteratorSymbolIsSuperscript;
    pub const TessResultIteratorSymbolIsSubscript = __root.TessResultIteratorSymbolIsSubscript;
    pub const TessResultIteratorSymbolIsDropcap = __root.TessResultIteratorSymbolIsDropcap;
};
pub const TessResultIterator = struct_TessResultIterator;
pub const struct_TessMutableIterator = opaque {};
pub const TessMutableIterator = struct_TessMutableIterator;
pub const struct_TessChoiceIterator = opaque {
    pub const TessChoiceIteratorDelete = __root.TessChoiceIteratorDelete;
    pub const TessChoiceIteratorNext = __root.TessChoiceIteratorNext;
    pub const TessChoiceIteratorGetUTF8Text = __root.TessChoiceIteratorGetUTF8Text;
    pub const TessChoiceIteratorConfidence = __root.TessChoiceIteratorConfidence;
};
pub const TessChoiceIterator = struct_TessChoiceIterator;
pub const OEM_TESSERACT_ONLY: c_int = 0;
pub const OEM_LSTM_ONLY: c_int = 1;
pub const OEM_TESSERACT_LSTM_COMBINED: c_int = 2;
pub const OEM_DEFAULT: c_int = 3;
pub const enum_TessOcrEngineMode = c_uint;
pub const TessOcrEngineMode = enum_TessOcrEngineMode;
pub const PSM_OSD_ONLY: c_int = 0;
pub const PSM_AUTO_OSD: c_int = 1;
pub const PSM_AUTO_ONLY: c_int = 2;
pub const PSM_AUTO: c_int = 3;
pub const PSM_SINGLE_COLUMN: c_int = 4;
pub const PSM_SINGLE_BLOCK_VERT_TEXT: c_int = 5;
pub const PSM_SINGLE_BLOCK: c_int = 6;
pub const PSM_SINGLE_LINE: c_int = 7;
pub const PSM_SINGLE_WORD: c_int = 8;
pub const PSM_CIRCLE_WORD: c_int = 9;
pub const PSM_SINGLE_CHAR: c_int = 10;
pub const PSM_SPARSE_TEXT: c_int = 11;
pub const PSM_SPARSE_TEXT_OSD: c_int = 12;
pub const PSM_RAW_LINE: c_int = 13;
pub const PSM_COUNT: c_int = 14;
pub const enum_TessPageSegMode = c_uint;
pub const TessPageSegMode = enum_TessPageSegMode;
pub const RIL_BLOCK: c_int = 0;
pub const RIL_PARA: c_int = 1;
pub const RIL_TEXTLINE: c_int = 2;
pub const RIL_WORD: c_int = 3;
pub const RIL_SYMBOL: c_int = 4;
pub const enum_TessPageIteratorLevel = c_uint;
pub const TessPageIteratorLevel = enum_TessPageIteratorLevel;
pub const PT_UNKNOWN: c_int = 0;
pub const PT_FLOWING_TEXT: c_int = 1;
pub const PT_HEADING_TEXT: c_int = 2;
pub const PT_PULLOUT_TEXT: c_int = 3;
pub const PT_EQUATION: c_int = 4;
pub const PT_INLINE_EQUATION: c_int = 5;
pub const PT_TABLE: c_int = 6;
pub const PT_VERTICAL_TEXT: c_int = 7;
pub const PT_CAPTION_TEXT: c_int = 8;
pub const PT_FLOWING_IMAGE: c_int = 9;
pub const PT_HEADING_IMAGE: c_int = 10;
pub const PT_PULLOUT_IMAGE: c_int = 11;
pub const PT_HORZ_LINE: c_int = 12;
pub const PT_VERT_LINE: c_int = 13;
pub const PT_NOISE: c_int = 14;
pub const PT_COUNT: c_int = 15;
pub const enum_TessPolyBlockType = c_uint;
pub const TessPolyBlockType = enum_TessPolyBlockType;
pub const ORIENTATION_PAGE_UP: c_int = 0;
pub const ORIENTATION_PAGE_RIGHT: c_int = 1;
pub const ORIENTATION_PAGE_DOWN: c_int = 2;
pub const ORIENTATION_PAGE_LEFT: c_int = 3;
pub const enum_TessOrientation = c_uint;
pub const TessOrientation = enum_TessOrientation;
pub const JUSTIFICATION_UNKNOWN: c_int = 0;
pub const JUSTIFICATION_LEFT: c_int = 1;
pub const JUSTIFICATION_CENTER: c_int = 2;
pub const JUSTIFICATION_RIGHT: c_int = 3;
pub const enum_TessParagraphJustification = c_uint;
pub const TessParagraphJustification = enum_TessParagraphJustification;
pub const WRITING_DIRECTION_LEFT_TO_RIGHT: c_int = 0;
pub const WRITING_DIRECTION_RIGHT_TO_LEFT: c_int = 1;
pub const WRITING_DIRECTION_TOP_TO_BOTTOM: c_int = 2;
pub const enum_TessWritingDirection = c_uint;
pub const TessWritingDirection = enum_TessWritingDirection;
pub const TEXTLINE_ORDER_LEFT_TO_RIGHT: c_int = 0;
pub const TEXTLINE_ORDER_RIGHT_TO_LEFT: c_int = 1;
pub const TEXTLINE_ORDER_TOP_TO_BOTTOM: c_int = 2;
pub const enum_TessTextlineOrder = c_uint;
pub const TessTextlineOrder = enum_TessTextlineOrder;
pub const struct_ETEXT_DESC = opaque {
    pub const TessMonitorDelete = __root.TessMonitorDelete;
    pub const TessMonitorSetCancelFunc = __root.TessMonitorSetCancelFunc;
    pub const TessMonitorSetCancelThis = __root.TessMonitorSetCancelThis;
    pub const TessMonitorGetCancelThis = __root.TessMonitorGetCancelThis;
    pub const TessMonitorSetProgressFunc = __root.TessMonitorSetProgressFunc;
    pub const TessMonitorGetProgress = __root.TessMonitorGetProgress;
    pub const TessMonitorSetDeadlineMSecs = __root.TessMonitorSetDeadlineMSecs;
};
pub const ETEXT_DESC = struct_ETEXT_DESC;
pub const TessCancelFunc = ?*const fn (cancel_this: ?*anyopaque, words: c_int) callconv(.c) bool;
pub const TessProgressFunc = ?*const fn (ths: ?*ETEXT_DESC, left: c_int, right: c_int, top: c_int, bottom: c_int) callconv(.c) bool;
pub extern fn TessVersion(...) [*c]const u8;
pub extern fn TessDeleteText(text: [*c]const u8) void;
pub extern fn TessDeleteTextArray(arr: [*c][*c]u8) void;
pub extern fn TessDeleteIntArray(arr: [*c]const c_int) void;
pub extern fn TessTextRendererCreate(outputbase: [*c]const u8) ?*TessResultRenderer;
pub extern fn TessHOcrRendererCreate(outputbase: [*c]const u8) ?*TessResultRenderer;
pub extern fn TessHOcrRendererCreate2(outputbase: [*c]const u8, font_info: c_int) ?*TessResultRenderer;
pub extern fn TessAltoRendererCreate(outputbase: [*c]const u8) ?*TessResultRenderer;
pub extern fn TessPAGERendererCreate(outputbase: [*c]const u8) ?*TessResultRenderer;
pub extern fn TessTsvRendererCreate(outputbase: [*c]const u8) ?*TessResultRenderer;
pub extern fn TessPDFRendererCreate(outputbase: [*c]const u8, datadir: [*c]const u8, textonly: c_int) ?*TessResultRenderer;
pub extern fn TessUnlvRendererCreate(outputbase: [*c]const u8) ?*TessResultRenderer;
pub extern fn TessBoxTextRendererCreate(outputbase: [*c]const u8) ?*TessResultRenderer;
pub extern fn TessLSTMBoxRendererCreate(outputbase: [*c]const u8) ?*TessResultRenderer;
pub extern fn TessWordStrBoxRendererCreate(outputbase: [*c]const u8) ?*TessResultRenderer;
pub extern fn TessDeleteResultRenderer(renderer: ?*TessResultRenderer) void;
pub extern fn TessResultRendererInsert(renderer: ?*TessResultRenderer, next: ?*TessResultRenderer) void;
pub extern fn TessResultRendererNext(renderer: ?*TessResultRenderer) ?*TessResultRenderer;
pub extern fn TessResultRendererBeginDocument(renderer: ?*TessResultRenderer, title: [*c]const u8) c_int;
pub extern fn TessResultRendererAddImage(renderer: ?*TessResultRenderer, api: ?*TessBaseAPI) c_int;
pub extern fn TessResultRendererEndDocument(renderer: ?*TessResultRenderer) c_int;
pub extern fn TessResultRendererExtention(renderer: ?*TessResultRenderer) [*c]const u8;
pub extern fn TessResultRendererTitle(renderer: ?*TessResultRenderer) [*c]const u8;
pub extern fn TessResultRendererImageNum(renderer: ?*TessResultRenderer) c_int;
pub extern fn TessBaseAPICreate(...) ?*TessBaseAPI;
pub extern fn TessBaseAPIDelete(handle: ?*TessBaseAPI) void;
pub extern fn TessBaseAPISetInputName(handle: ?*TessBaseAPI, name: [*c]const u8) void;
pub extern fn TessBaseAPIGetInputName(handle: ?*TessBaseAPI) [*c]const u8;
pub extern fn TessBaseAPISetInputImage(handle: ?*TessBaseAPI, pix: ?*struct_Pix_38) void;
pub extern fn TessBaseAPIGetInputImage(handle: ?*TessBaseAPI) ?*struct_Pix_38;
pub extern fn TessBaseAPIGetSourceYResolution(handle: ?*TessBaseAPI) c_int;
pub extern fn TessBaseAPIGetDatapath(handle: ?*TessBaseAPI) [*c]const u8;
pub extern fn TessBaseAPISetOutputName(handle: ?*TessBaseAPI, name: [*c]const u8) void;
pub extern fn TessBaseAPISetVariable(handle: ?*TessBaseAPI, name: [*c]const u8, value: [*c]const u8) c_int;
pub extern fn TessBaseAPISetDebugVariable(handle: ?*TessBaseAPI, name: [*c]const u8, value: [*c]const u8) c_int;
pub extern fn TessBaseAPIGetIntVariable(handle: ?*const TessBaseAPI, name: [*c]const u8, value: [*c]c_int) c_int;
pub extern fn TessBaseAPIGetBoolVariable(handle: ?*const TessBaseAPI, name: [*c]const u8, value: [*c]c_int) c_int;
pub extern fn TessBaseAPIGetDoubleVariable(handle: ?*const TessBaseAPI, name: [*c]const u8, value: [*c]f64) c_int;
pub extern fn TessBaseAPIGetStringVariable(handle: ?*const TessBaseAPI, name: [*c]const u8) [*c]const u8;
pub extern fn TessBaseAPIPrintVariables(handle: ?*const TessBaseAPI, fp: ?*FILE) void;
pub extern fn TessBaseAPIPrintVariablesToFile(handle: ?*const TessBaseAPI, filename: [*c]const u8) c_int;
pub extern fn TessBaseAPIInit1(handle: ?*TessBaseAPI, datapath: [*c]const u8, language: [*c]const u8, oem: TessOcrEngineMode, configs: [*c][*c]u8, configs_size: c_int) c_int;
pub extern fn TessBaseAPIInit2(handle: ?*TessBaseAPI, datapath: [*c]const u8, language: [*c]const u8, oem: TessOcrEngineMode) c_int;
pub extern fn TessBaseAPIInit3(handle: ?*TessBaseAPI, datapath: [*c]const u8, language: [*c]const u8) c_int;
pub extern fn TessBaseAPIInit4(handle: ?*TessBaseAPI, datapath: [*c]const u8, language: [*c]const u8, mode: TessOcrEngineMode, configs: [*c][*c]u8, configs_size: c_int, vars_vec: [*c][*c]u8, vars_values: [*c][*c]u8, vars_vec_size: usize, set_only_non_debug_params: c_int) c_int;
pub extern fn TessBaseAPIInit5(handle: ?*TessBaseAPI, data: [*c]const u8, data_size: c_int, language: [*c]const u8, mode: TessOcrEngineMode, configs: [*c][*c]u8, configs_size: c_int, vars_vec: [*c][*c]u8, vars_values: [*c][*c]u8, vars_vec_size: usize, set_only_non_debug_params: c_int) c_int;
pub extern fn TessBaseAPIGetInitLanguagesAsString(handle: ?*const TessBaseAPI) [*c]const u8;
pub extern fn TessBaseAPIGetLoadedLanguagesAsVector(handle: ?*const TessBaseAPI) [*c][*c]u8;
pub extern fn TessBaseAPIGetAvailableLanguagesAsVector(handle: ?*const TessBaseAPI) [*c][*c]u8;
pub extern fn TessBaseAPIInitForAnalysePage(handle: ?*TessBaseAPI) void;
pub extern fn TessBaseAPIReadConfigFile(handle: ?*TessBaseAPI, filename: [*c]const u8) void;
pub extern fn TessBaseAPIReadDebugConfigFile(handle: ?*TessBaseAPI, filename: [*c]const u8) void;
pub extern fn TessBaseAPISetPageSegMode(handle: ?*TessBaseAPI, mode: TessPageSegMode) void;
pub extern fn TessBaseAPIGetPageSegMode(handle: ?*const TessBaseAPI) TessPageSegMode;
pub extern fn TessBaseAPIRect(handle: ?*TessBaseAPI, imagedata: [*c]const u8, bytes_per_pixel: c_int, bytes_per_line: c_int, left: c_int, top: c_int, width: c_int, height: c_int) [*c]u8;
pub extern fn TessBaseAPIClearAdaptiveClassifier(handle: ?*TessBaseAPI) void;
pub extern fn TessBaseAPISetImage(handle: ?*TessBaseAPI, imagedata: [*c]const u8, width: c_int, height: c_int, bytes_per_pixel: c_int, bytes_per_line: c_int) void;
pub extern fn TessBaseAPISetImage2(handle: ?*TessBaseAPI, pix: ?*struct_Pix_38) void;
pub extern fn TessBaseAPISetSourceResolution(handle: ?*TessBaseAPI, ppi: c_int) void;
pub extern fn TessBaseAPISetRectangle(handle: ?*TessBaseAPI, left: c_int, top: c_int, width: c_int, height: c_int) void;
pub extern fn TessBaseAPIGetThresholdedImage(handle: ?*TessBaseAPI) ?*struct_Pix_38;
pub extern fn TessBaseAPIGetGradient(handle: ?*TessBaseAPI) f32;
pub extern fn TessBaseAPIGetRegions(handle: ?*TessBaseAPI, pixa: [*c]?*struct_Pixa_35) ?*struct_Boxa_39;
pub extern fn TessBaseAPIGetTextlines(handle: ?*TessBaseAPI, pixa: [*c]?*struct_Pixa_35, blockids: [*c][*c]c_int) ?*struct_Boxa_39;
pub extern fn TessBaseAPIGetTextlines1(handle: ?*TessBaseAPI, raw_image: c_int, raw_padding: c_int, pixa: [*c]?*struct_Pixa_35, blockids: [*c][*c]c_int, paraids: [*c][*c]c_int) ?*struct_Boxa_39;
pub extern fn TessBaseAPIGetStrips(handle: ?*TessBaseAPI, pixa: [*c]?*struct_Pixa_35, blockids: [*c][*c]c_int) ?*struct_Boxa_39;
pub extern fn TessBaseAPIGetWords(handle: ?*TessBaseAPI, pixa: [*c]?*struct_Pixa_35) ?*struct_Boxa_39;
pub extern fn TessBaseAPIGetConnectedComponents(handle: ?*TessBaseAPI, cc: [*c]?*struct_Pixa_35) ?*struct_Boxa_39;
pub extern fn TessBaseAPIGetComponentImages(handle: ?*TessBaseAPI, level: TessPageIteratorLevel, text_only: c_int, pixa: [*c]?*struct_Pixa_35, blockids: [*c][*c]c_int) ?*struct_Boxa_39;
pub extern fn TessBaseAPIGetComponentImages1(handle: ?*TessBaseAPI, level: TessPageIteratorLevel, text_only: c_int, raw_image: c_int, raw_padding: c_int, pixa: [*c]?*struct_Pixa_35, blockids: [*c][*c]c_int, paraids: [*c][*c]c_int) ?*struct_Boxa_39;
pub extern fn TessBaseAPIGetThresholdedImageScaleFactor(handle: ?*const TessBaseAPI) c_int;
pub extern fn TessBaseAPIAnalyseLayout(handle: ?*TessBaseAPI) ?*TessPageIterator;
pub extern fn TessBaseAPIRecognize(handle: ?*TessBaseAPI, monitor: ?*ETEXT_DESC) c_int;
pub extern fn TessBaseAPIProcessPages(handle: ?*TessBaseAPI, filename: [*c]const u8, retry_config: [*c]const u8, timeout_millisec: c_int, renderer: ?*TessResultRenderer) c_int;
pub extern fn TessBaseAPIProcessPage(handle: ?*TessBaseAPI, pix: ?*struct_Pix_38, page_index: c_int, filename: [*c]const u8, retry_config: [*c]const u8, timeout_millisec: c_int, renderer: ?*TessResultRenderer) c_int;
pub extern fn TessBaseAPIGetIterator(handle: ?*TessBaseAPI) ?*TessResultIterator;
pub extern fn TessBaseAPIGetMutableIterator(handle: ?*TessBaseAPI) ?*TessMutableIterator;
pub extern fn TessBaseAPIGetUTF8Text(handle: ?*TessBaseAPI) [*c]u8;
pub extern fn TessBaseAPIGetHOCRText(handle: ?*TessBaseAPI, page_number: c_int) [*c]u8;
pub extern fn TessBaseAPIGetAltoText(handle: ?*TessBaseAPI, page_number: c_int) [*c]u8;
pub extern fn TessBaseAPIGetPAGEText(handle: ?*TessBaseAPI, page_number: c_int) [*c]u8;
pub extern fn TessBaseAPIGetTsvText(handle: ?*TessBaseAPI, page_number: c_int) [*c]u8;
pub extern fn TessBaseAPIGetBoxText(handle: ?*TessBaseAPI, page_number: c_int) [*c]u8;
pub extern fn TessBaseAPIGetLSTMBoxText(handle: ?*TessBaseAPI, page_number: c_int) [*c]u8;
pub extern fn TessBaseAPIGetWordStrBoxText(handle: ?*TessBaseAPI, page_number: c_int) [*c]u8;
pub extern fn TessBaseAPIGetUNLVText(handle: ?*TessBaseAPI) [*c]u8;
pub extern fn TessBaseAPIMeanTextConf(handle: ?*TessBaseAPI) c_int;
pub extern fn TessBaseAPIAllWordConfidences(handle: ?*TessBaseAPI) [*c]c_int;
pub extern fn TessBaseAPIAdaptToWordStr(handle: ?*TessBaseAPI, mode: TessPageSegMode, wordstr: [*c]const u8) c_int;
pub extern fn TessBaseAPIClear(handle: ?*TessBaseAPI) void;
pub extern fn TessBaseAPIEnd(handle: ?*TessBaseAPI) void;
pub extern fn TessBaseAPIIsValidWord(handle: ?*TessBaseAPI, word: [*c]const u8) c_int;
pub extern fn TessBaseAPIGetTextDirection(handle: ?*TessBaseAPI, out_offset: [*c]c_int, out_slope: [*c]f32) c_int;
pub extern fn TessBaseAPIGetUnichar(handle: ?*TessBaseAPI, unichar_id: c_int) [*c]const u8;
pub extern fn TessBaseAPIClearPersistentCache(handle: ?*TessBaseAPI) void;
pub extern fn TessBaseAPIDetectOrientationScript(handle: ?*TessBaseAPI, orient_deg: [*c]c_int, orient_conf: [*c]f32, script_name: [*c][*c]const u8, script_conf: [*c]f32) c_int;
pub extern fn TessBaseAPISetMinOrientationMargin(handle: ?*TessBaseAPI, margin: f64) void;
pub extern fn TessBaseAPINumDawgs(handle: ?*const TessBaseAPI) c_int;
pub extern fn TessBaseAPIOem(handle: ?*const TessBaseAPI) TessOcrEngineMode;
pub extern fn TessBaseGetBlockTextOrientations(handle: ?*TessBaseAPI, block_orientation: [*c][*c]c_int, vertical_writing: [*c][*c]bool) void;
pub extern fn TessPageIteratorDelete(handle: ?*TessPageIterator) void;
pub extern fn TessPageIteratorCopy(handle: ?*const TessPageIterator) ?*TessPageIterator;
pub extern fn TessPageIteratorBegin(handle: ?*TessPageIterator) void;
pub extern fn TessPageIteratorNext(handle: ?*TessPageIterator, level: TessPageIteratorLevel) c_int;
pub extern fn TessPageIteratorIsAtBeginningOf(handle: ?*const TessPageIterator, level: TessPageIteratorLevel) c_int;
pub extern fn TessPageIteratorIsAtFinalElement(handle: ?*const TessPageIterator, level: TessPageIteratorLevel, element: TessPageIteratorLevel) c_int;
pub extern fn TessPageIteratorBoundingBox(handle: ?*const TessPageIterator, level: TessPageIteratorLevel, left: [*c]c_int, top: [*c]c_int, right: [*c]c_int, bottom: [*c]c_int) c_int;
pub extern fn TessPageIteratorBlockType(handle: ?*const TessPageIterator) TessPolyBlockType;
pub extern fn TessPageIteratorGetBinaryImage(handle: ?*const TessPageIterator, level: TessPageIteratorLevel) ?*struct_Pix_38;
pub extern fn TessPageIteratorGetImage(handle: ?*const TessPageIterator, level: TessPageIteratorLevel, padding: c_int, original_image: ?*struct_Pix_38, left: [*c]c_int, top: [*c]c_int) ?*struct_Pix_38;
pub extern fn TessPageIteratorBaseline(handle: ?*const TessPageIterator, level: TessPageIteratorLevel, x1: [*c]c_int, y1: [*c]c_int, x2: [*c]c_int, y2: [*c]c_int) c_int;
pub extern fn TessPageIteratorOrientation(handle: ?*TessPageIterator, orientation: [*c]TessOrientation, writing_direction: [*c]TessWritingDirection, textline_order: [*c]TessTextlineOrder, deskew_angle: [*c]f32) void;
pub extern fn TessPageIteratorParagraphInfo(handle: ?*TessPageIterator, justification: [*c]TessParagraphJustification, is_list_item: [*c]c_int, is_crown: [*c]c_int, first_line_indent: [*c]c_int) void;
pub extern fn TessResultIteratorDelete(handle: ?*TessResultIterator) void;
pub extern fn TessResultIteratorCopy(handle: ?*const TessResultIterator) ?*TessResultIterator;
pub extern fn TessResultIteratorGetPageIterator(handle: ?*TessResultIterator) ?*TessPageIterator;
pub extern fn TessResultIteratorGetPageIteratorConst(handle: ?*const TessResultIterator) ?*const TessPageIterator;
pub extern fn TessResultIteratorGetChoiceIterator(handle: ?*const TessResultIterator) ?*TessChoiceIterator;
pub extern fn TessResultIteratorNext(handle: ?*TessResultIterator, level: TessPageIteratorLevel) c_int;
pub extern fn TessResultIteratorGetUTF8Text(handle: ?*const TessResultIterator, level: TessPageIteratorLevel) [*c]u8;
pub extern fn TessResultIteratorConfidence(handle: ?*const TessResultIterator, level: TessPageIteratorLevel) f32;
pub extern fn TessResultIteratorWordRecognitionLanguage(handle: ?*const TessResultIterator) [*c]const u8;
pub extern fn TessResultIteratorWordFontAttributes(handle: ?*const TessResultIterator, is_bold: [*c]c_int, is_italic: [*c]c_int, is_underlined: [*c]c_int, is_monospace: [*c]c_int, is_serif: [*c]c_int, is_smallcaps: [*c]c_int, pointsize: [*c]c_int, font_id: [*c]c_int) [*c]const u8;
pub extern fn TessResultIteratorWordIsFromDictionary(handle: ?*const TessResultIterator) c_int;
pub extern fn TessResultIteratorWordIsNumeric(handle: ?*const TessResultIterator) c_int;
pub extern fn TessResultIteratorSymbolIsSuperscript(handle: ?*const TessResultIterator) c_int;
pub extern fn TessResultIteratorSymbolIsSubscript(handle: ?*const TessResultIterator) c_int;
pub extern fn TessResultIteratorSymbolIsDropcap(handle: ?*const TessResultIterator) c_int;
pub extern fn TessChoiceIteratorDelete(handle: ?*TessChoiceIterator) void;
pub extern fn TessChoiceIteratorNext(handle: ?*TessChoiceIterator) c_int;
pub extern fn TessChoiceIteratorGetUTF8Text(handle: ?*const TessChoiceIterator) [*c]const u8;
pub extern fn TessChoiceIteratorConfidence(handle: ?*const TessChoiceIterator) f32;
pub extern fn TessMonitorCreate(...) ?*ETEXT_DESC;
pub extern fn TessMonitorDelete(monitor: ?*ETEXT_DESC) void;
pub extern fn TessMonitorSetCancelFunc(monitor: ?*ETEXT_DESC, cancelFunc: TessCancelFunc) void;
pub extern fn TessMonitorSetCancelThis(monitor: ?*ETEXT_DESC, cancelThis: ?*anyopaque) void;
pub extern fn TessMonitorGetCancelThis(monitor: ?*ETEXT_DESC) ?*anyopaque;
pub extern fn TessMonitorSetProgressFunc(monitor: ?*ETEXT_DESC, progressFunc: TessProgressFunc) void;
pub extern fn TessMonitorGetProgress(monitor: ?*ETEXT_DESC) c_int;
pub extern fn TessMonitorSetDeadlineMSecs(monitor: ?*ETEXT_DESC, deadline: c_int) void;
pub const time_t = c_long;
pub const suseconds_t = c_long;
pub const struct_timeval = extern struct {
    tv_sec: time_t = 0,
    tv_usec: suseconds_t = 0,
    pub const gettimeofday = __root.gettimeofday;
}; // /home/vrtx/code/zig/zig/lib/libc/include/x86_64-linux-musl/bits/alltypes.h:50:1: warning: struct demoted to opaque type - has bitfield
pub const struct_timespec = opaque {};
pub const struct___sigset_t = extern struct {
    __bits: [16]c_ulong = @import("std").mem.zeroes([16]c_ulong),
};
pub const sigset_t = struct___sigset_t;
pub const fd_mask = c_ulong;
pub const fd_set = extern struct {
    fds_bits: [16]c_ulong = @import("std").mem.zeroes([16]c_ulong),
};
pub extern fn select(c_int, noalias [*c]fd_set, noalias [*c]fd_set, noalias [*c]fd_set, noalias [*c]struct_timeval) c_int;
pub extern fn pselect(c_int, noalias [*c]fd_set, noalias [*c]fd_set, noalias [*c]fd_set, noalias ?*const struct_timespec, noalias [*c]const sigset_t) c_int;
pub extern fn gettimeofday(noalias [*c]struct_timeval, noalias ?*anyopaque) c_int;
pub const struct_itimerval = extern struct {
    it_interval: struct_timeval = @import("std").mem.zeroes(struct_timeval),
    it_value: struct_timeval = @import("std").mem.zeroes(struct_timeval),
};
pub extern fn getitimer(c_int, [*c]struct_itimerval) c_int;
pub extern fn setitimer(c_int, noalias [*c]const struct_itimerval, noalias [*c]struct_itimerval) c_int;
pub extern fn utimes([*c]const u8, [*c]const struct_timeval) c_int;
pub const struct_timezone = extern struct {
    tz_minuteswest: c_int = 0,
    tz_dsttime: c_int = 0,
};
pub extern fn futimes(c_int, [*c]const struct_timeval) c_int;
pub extern fn futimesat(c_int, [*c]const u8, [*c]const struct_timeval) c_int;
pub extern fn lutimes([*c]const u8, [*c]const struct_timeval) c_int;
pub extern fn settimeofday([*c]const struct_timeval, [*c]const struct_timezone) c_int;
pub extern fn adjtime([*c]const struct_timeval, [*c]struct_timeval) c_int;
pub const __s8 = i8;
pub const __u8 = u8;
pub const __s16 = c_short;
pub const __u16 = c_ushort;
pub const __s32 = c_int;
pub const __u32 = c_uint;
pub const __s64 = c_longlong;
pub const __u64 = c_ulonglong;
pub const __kernel_fd_set = extern struct {
    fds_bits: [16]c_ulong = @import("std").mem.zeroes([16]c_ulong),
};
pub const __kernel_sighandler_t = ?*const fn (c_int) callconv(.c) void;
pub const __kernel_key_t = c_int;
pub const __kernel_mqd_t = c_int;
pub const __kernel_old_uid_t = c_ushort;
pub const __kernel_old_gid_t = c_ushort;
pub const __kernel_old_dev_t = c_ulong;
pub const __kernel_long_t = c_long;
pub const __kernel_ulong_t = c_ulong;
pub const __kernel_ino_t = __kernel_ulong_t;
pub const __kernel_mode_t = c_uint;
pub const __kernel_pid_t = c_int;
pub const __kernel_ipc_pid_t = c_int;
pub const __kernel_uid_t = c_uint;
pub const __kernel_gid_t = c_uint;
pub const __kernel_suseconds_t = __kernel_long_t;
pub const __kernel_daddr_t = c_int;
pub const __kernel_uid32_t = c_uint;
pub const __kernel_gid32_t = c_uint;
pub const __kernel_size_t = __kernel_ulong_t;
pub const __kernel_ssize_t = __kernel_long_t;
pub const __kernel_ptrdiff_t = __kernel_long_t;
pub const __kernel_fsid_t = extern struct {
    val: [2]c_int = @import("std").mem.zeroes([2]c_int),
};
pub const __kernel_off_t = __kernel_long_t;
pub const __kernel_loff_t = c_longlong;
pub const __kernel_old_time_t = __kernel_long_t;
pub const __kernel_time_t = __kernel_long_t;
pub const __kernel_time64_t = c_longlong;
pub const __kernel_clock_t = __kernel_long_t;
pub const __kernel_timer_t = c_int;
pub const __kernel_clockid_t = c_int;
pub const __kernel_caddr_t = [*c]u8;
pub const __kernel_uid16_t = c_ushort;
pub const __kernel_gid16_t = c_ushort;
pub const __s128 = i128;
pub const __u128 = u128;
pub const __le16 = __u16;
pub const __be16 = __u16;
pub const __le32 = __u32;
pub const __be32 = __u32;
pub const __le64 = __u64;
pub const __be64 = __u64;
pub const __sum16 = __u16;
pub const __wsum = __u32;
pub const __poll_t = c_uint;
pub const struct_v4l2_edid = extern struct {
    pad: __u32 = 0,
    start_block: __u32 = 0,
    blocks: __u32 = 0,
    reserved: [5]__u32 = @import("std").mem.zeroes([5]__u32),
    edid: [*c]__u8 = null,
};
pub const V4L2_CID_POWER_LINE_FREQUENCY_DISABLED: c_int = 0;
pub const V4L2_CID_POWER_LINE_FREQUENCY_50HZ: c_int = 1;
pub const V4L2_CID_POWER_LINE_FREQUENCY_60HZ: c_int = 2;
pub const V4L2_CID_POWER_LINE_FREQUENCY_AUTO: c_int = 3;
pub const enum_v4l2_power_line_frequency = c_uint;
pub const V4L2_COLORFX_NONE: c_int = 0;
pub const V4L2_COLORFX_BW: c_int = 1;
pub const V4L2_COLORFX_SEPIA: c_int = 2;
pub const V4L2_COLORFX_NEGATIVE: c_int = 3;
pub const V4L2_COLORFX_EMBOSS: c_int = 4;
pub const V4L2_COLORFX_SKETCH: c_int = 5;
pub const V4L2_COLORFX_SKY_BLUE: c_int = 6;
pub const V4L2_COLORFX_GRASS_GREEN: c_int = 7;
pub const V4L2_COLORFX_SKIN_WHITEN: c_int = 8;
pub const V4L2_COLORFX_VIVID: c_int = 9;
pub const V4L2_COLORFX_AQUA: c_int = 10;
pub const V4L2_COLORFX_ART_FREEZE: c_int = 11;
pub const V4L2_COLORFX_SILHOUETTE: c_int = 12;
pub const V4L2_COLORFX_SOLARIZATION: c_int = 13;
pub const V4L2_COLORFX_ANTIQUE: c_int = 14;
pub const V4L2_COLORFX_SET_CBCR: c_int = 15;
pub const V4L2_COLORFX_SET_RGB: c_int = 16;
pub const enum_v4l2_colorfx = c_uint;
pub const V4L2_MPEG_STREAM_TYPE_MPEG2_PS: c_int = 0;
pub const V4L2_MPEG_STREAM_TYPE_MPEG2_TS: c_int = 1;
pub const V4L2_MPEG_STREAM_TYPE_MPEG1_SS: c_int = 2;
pub const V4L2_MPEG_STREAM_TYPE_MPEG2_DVD: c_int = 3;
pub const V4L2_MPEG_STREAM_TYPE_MPEG1_VCD: c_int = 4;
pub const V4L2_MPEG_STREAM_TYPE_MPEG2_SVCD: c_int = 5;
pub const enum_v4l2_mpeg_stream_type = c_uint;
pub const V4L2_MPEG_STREAM_VBI_FMT_NONE: c_int = 0;
pub const V4L2_MPEG_STREAM_VBI_FMT_IVTV: c_int = 1;
pub const enum_v4l2_mpeg_stream_vbi_fmt = c_uint;
pub const V4L2_MPEG_AUDIO_SAMPLING_FREQ_44100: c_int = 0;
pub const V4L2_MPEG_AUDIO_SAMPLING_FREQ_48000: c_int = 1;
pub const V4L2_MPEG_AUDIO_SAMPLING_FREQ_32000: c_int = 2;
pub const enum_v4l2_mpeg_audio_sampling_freq = c_uint;
pub const V4L2_MPEG_AUDIO_ENCODING_LAYER_1: c_int = 0;
pub const V4L2_MPEG_AUDIO_ENCODING_LAYER_2: c_int = 1;
pub const V4L2_MPEG_AUDIO_ENCODING_LAYER_3: c_int = 2;
pub const V4L2_MPEG_AUDIO_ENCODING_AAC: c_int = 3;
pub const V4L2_MPEG_AUDIO_ENCODING_AC3: c_int = 4;
pub const enum_v4l2_mpeg_audio_encoding = c_uint;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_32K: c_int = 0;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_64K: c_int = 1;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_96K: c_int = 2;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_128K: c_int = 3;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_160K: c_int = 4;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_192K: c_int = 5;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_224K: c_int = 6;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_256K: c_int = 7;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_288K: c_int = 8;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_320K: c_int = 9;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_352K: c_int = 10;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_384K: c_int = 11;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_416K: c_int = 12;
pub const V4L2_MPEG_AUDIO_L1_BITRATE_448K: c_int = 13;
pub const enum_v4l2_mpeg_audio_l1_bitrate = c_uint;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_32K: c_int = 0;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_48K: c_int = 1;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_56K: c_int = 2;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_64K: c_int = 3;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_80K: c_int = 4;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_96K: c_int = 5;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_112K: c_int = 6;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_128K: c_int = 7;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_160K: c_int = 8;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_192K: c_int = 9;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_224K: c_int = 10;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_256K: c_int = 11;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_320K: c_int = 12;
pub const V4L2_MPEG_AUDIO_L2_BITRATE_384K: c_int = 13;
pub const enum_v4l2_mpeg_audio_l2_bitrate = c_uint;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_32K: c_int = 0;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_40K: c_int = 1;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_48K: c_int = 2;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_56K: c_int = 3;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_64K: c_int = 4;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_80K: c_int = 5;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_96K: c_int = 6;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_112K: c_int = 7;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_128K: c_int = 8;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_160K: c_int = 9;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_192K: c_int = 10;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_224K: c_int = 11;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_256K: c_int = 12;
pub const V4L2_MPEG_AUDIO_L3_BITRATE_320K: c_int = 13;
pub const enum_v4l2_mpeg_audio_l3_bitrate = c_uint;
pub const V4L2_MPEG_AUDIO_MODE_STEREO: c_int = 0;
pub const V4L2_MPEG_AUDIO_MODE_JOINT_STEREO: c_int = 1;
pub const V4L2_MPEG_AUDIO_MODE_DUAL: c_int = 2;
pub const V4L2_MPEG_AUDIO_MODE_MONO: c_int = 3;
pub const enum_v4l2_mpeg_audio_mode = c_uint;
pub const V4L2_MPEG_AUDIO_MODE_EXTENSION_BOUND_4: c_int = 0;
pub const V4L2_MPEG_AUDIO_MODE_EXTENSION_BOUND_8: c_int = 1;
pub const V4L2_MPEG_AUDIO_MODE_EXTENSION_BOUND_12: c_int = 2;
pub const V4L2_MPEG_AUDIO_MODE_EXTENSION_BOUND_16: c_int = 3;
pub const enum_v4l2_mpeg_audio_mode_extension = c_uint;
pub const V4L2_MPEG_AUDIO_EMPHASIS_NONE: c_int = 0;
pub const V4L2_MPEG_AUDIO_EMPHASIS_50_DIV_15_uS: c_int = 1;
pub const V4L2_MPEG_AUDIO_EMPHASIS_CCITT_J17: c_int = 2;
pub const enum_v4l2_mpeg_audio_emphasis = c_uint;
pub const V4L2_MPEG_AUDIO_CRC_NONE: c_int = 0;
pub const V4L2_MPEG_AUDIO_CRC_CRC16: c_int = 1;
pub const enum_v4l2_mpeg_audio_crc = c_uint;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_32K: c_int = 0;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_40K: c_int = 1;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_48K: c_int = 2;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_56K: c_int = 3;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_64K: c_int = 4;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_80K: c_int = 5;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_96K: c_int = 6;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_112K: c_int = 7;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_128K: c_int = 8;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_160K: c_int = 9;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_192K: c_int = 10;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_224K: c_int = 11;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_256K: c_int = 12;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_320K: c_int = 13;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_384K: c_int = 14;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_448K: c_int = 15;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_512K: c_int = 16;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_576K: c_int = 17;
pub const V4L2_MPEG_AUDIO_AC3_BITRATE_640K: c_int = 18;
pub const enum_v4l2_mpeg_audio_ac3_bitrate = c_uint;
pub const V4L2_MPEG_AUDIO_DEC_PLAYBACK_AUTO: c_int = 0;
pub const V4L2_MPEG_AUDIO_DEC_PLAYBACK_STEREO: c_int = 1;
pub const V4L2_MPEG_AUDIO_DEC_PLAYBACK_LEFT: c_int = 2;
pub const V4L2_MPEG_AUDIO_DEC_PLAYBACK_RIGHT: c_int = 3;
pub const V4L2_MPEG_AUDIO_DEC_PLAYBACK_MONO: c_int = 4;
pub const V4L2_MPEG_AUDIO_DEC_PLAYBACK_SWAPPED_STEREO: c_int = 5;
pub const enum_v4l2_mpeg_audio_dec_playback = c_uint;
pub const V4L2_MPEG_VIDEO_ENCODING_MPEG_1: c_int = 0;
pub const V4L2_MPEG_VIDEO_ENCODING_MPEG_2: c_int = 1;
pub const V4L2_MPEG_VIDEO_ENCODING_MPEG_4_AVC: c_int = 2;
pub const enum_v4l2_mpeg_video_encoding = c_uint;
pub const V4L2_MPEG_VIDEO_ASPECT_1x1: c_int = 0;
pub const V4L2_MPEG_VIDEO_ASPECT_4x3: c_int = 1;
pub const V4L2_MPEG_VIDEO_ASPECT_16x9: c_int = 2;
pub const V4L2_MPEG_VIDEO_ASPECT_221x100: c_int = 3;
pub const enum_v4l2_mpeg_video_aspect = c_uint;
pub const V4L2_MPEG_VIDEO_BITRATE_MODE_VBR: c_int = 0;
pub const V4L2_MPEG_VIDEO_BITRATE_MODE_CBR: c_int = 1;
pub const V4L2_MPEG_VIDEO_BITRATE_MODE_CQ: c_int = 2;
pub const enum_v4l2_mpeg_video_bitrate_mode = c_uint;
pub const V4L2_MPEG_VIDEO_HEADER_MODE_SEPARATE: c_int = 0;
pub const V4L2_MPEG_VIDEO_HEADER_MODE_JOINED_WITH_1ST_FRAME: c_int = 1;
pub const enum_v4l2_mpeg_video_header_mode = c_uint;
pub const V4L2_MPEG_VIDEO_MULTI_SLICE_MODE_SINGLE: c_int = 0;
pub const V4L2_MPEG_VIDEO_MULTI_SLICE_MODE_MAX_MB: c_int = 1;
pub const V4L2_MPEG_VIDEO_MULTI_SLICE_MODE_MAX_BYTES: c_int = 2;
pub const V4L2_MPEG_VIDEO_MULTI_SICE_MODE_MAX_MB: c_int = 1;
pub const V4L2_MPEG_VIDEO_MULTI_SICE_MODE_MAX_BYTES: c_int = 2;
pub const enum_v4l2_mpeg_video_multi_slice_mode = c_uint;
pub const V4L2_CID_MPEG_VIDEO_INTRA_REFRESH_PERIOD_TYPE_RANDOM: c_int = 0;
pub const V4L2_CID_MPEG_VIDEO_INTRA_REFRESH_PERIOD_TYPE_CYCLIC: c_int = 1;
pub const enum_v4l2_mpeg_video_intra_refresh_period_type = c_uint;
pub const V4L2_MPEG_VIDEO_MPEG2_LEVEL_LOW: c_int = 0;
pub const V4L2_MPEG_VIDEO_MPEG2_LEVEL_MAIN: c_int = 1;
pub const V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH_1440: c_int = 2;
pub const V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH: c_int = 3;
pub const enum_v4l2_mpeg_video_mpeg2_level = c_uint;
pub const V4L2_MPEG_VIDEO_MPEG2_PROFILE_SIMPLE: c_int = 0;
pub const V4L2_MPEG_VIDEO_MPEG2_PROFILE_MAIN: c_int = 1;
pub const V4L2_MPEG_VIDEO_MPEG2_PROFILE_SNR_SCALABLE: c_int = 2;
pub const V4L2_MPEG_VIDEO_MPEG2_PROFILE_SPATIALLY_SCALABLE: c_int = 3;
pub const V4L2_MPEG_VIDEO_MPEG2_PROFILE_HIGH: c_int = 4;
pub const V4L2_MPEG_VIDEO_MPEG2_PROFILE_MULTIVIEW: c_int = 5;
pub const enum_v4l2_mpeg_video_mpeg2_profile = c_uint;
pub const V4L2_MPEG_VIDEO_H264_ENTROPY_MODE_CAVLC: c_int = 0;
pub const V4L2_MPEG_VIDEO_H264_ENTROPY_MODE_CABAC: c_int = 1;
pub const enum_v4l2_mpeg_video_h264_entropy_mode = c_uint;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_1_0: c_int = 0;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_1B: c_int = 1;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_1_1: c_int = 2;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_1_2: c_int = 3;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_1_3: c_int = 4;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_2_0: c_int = 5;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_2_1: c_int = 6;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_2_2: c_int = 7;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_3_0: c_int = 8;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_3_1: c_int = 9;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_3_2: c_int = 10;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_4_0: c_int = 11;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_4_1: c_int = 12;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_4_2: c_int = 13;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_5_0: c_int = 14;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_5_1: c_int = 15;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_5_2: c_int = 16;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_6_0: c_int = 17;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_6_1: c_int = 18;
pub const V4L2_MPEG_VIDEO_H264_LEVEL_6_2: c_int = 19;
pub const enum_v4l2_mpeg_video_h264_level = c_uint;
pub const V4L2_MPEG_VIDEO_H264_LOOP_FILTER_MODE_ENABLED: c_int = 0;
pub const V4L2_MPEG_VIDEO_H264_LOOP_FILTER_MODE_DISABLED: c_int = 1;
pub const V4L2_MPEG_VIDEO_H264_LOOP_FILTER_MODE_DISABLED_AT_SLICE_BOUNDARY: c_int = 2;
pub const enum_v4l2_mpeg_video_h264_loop_filter_mode = c_uint;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE: c_int = 0;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE: c_int = 1;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_MAIN: c_int = 2;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_EXTENDED: c_int = 3;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_HIGH: c_int = 4;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_10: c_int = 5;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_422: c_int = 6;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_444_PREDICTIVE: c_int = 7;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_10_INTRA: c_int = 8;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_422_INTRA: c_int = 9;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_HIGH_444_INTRA: c_int = 10;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_CAVLC_444_INTRA: c_int = 11;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_SCALABLE_BASELINE: c_int = 12;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_SCALABLE_HIGH: c_int = 13;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_SCALABLE_HIGH_INTRA: c_int = 14;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_STEREO_HIGH: c_int = 15;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_MULTIVIEW_HIGH: c_int = 16;
pub const V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH: c_int = 17;
pub const enum_v4l2_mpeg_video_h264_profile = c_uint;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_UNSPECIFIED: c_int = 0;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_1x1: c_int = 1;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_12x11: c_int = 2;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_10x11: c_int = 3;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_16x11: c_int = 4;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_40x33: c_int = 5;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_24x11: c_int = 6;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_20x11: c_int = 7;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_32x11: c_int = 8;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_80x33: c_int = 9;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_18x11: c_int = 10;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_15x11: c_int = 11;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_64x33: c_int = 12;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_160x99: c_int = 13;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_4x3: c_int = 14;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_3x2: c_int = 15;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_2x1: c_int = 16;
pub const V4L2_MPEG_VIDEO_H264_VUI_SAR_IDC_EXTENDED: c_int = 17;
pub const enum_v4l2_mpeg_video_h264_vui_sar_idc = c_uint;
pub const V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_CHECKERBOARD: c_int = 0;
pub const V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_COLUMN: c_int = 1;
pub const V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_ROW: c_int = 2;
pub const V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_SIDE_BY_SIDE: c_int = 3;
pub const V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_TOP_BOTTOM: c_int = 4;
pub const V4L2_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE_TEMPORAL: c_int = 5;
pub const enum_v4l2_mpeg_video_h264_sei_fp_arrangement_type = c_uint;
pub const V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_INTERLEAVED_SLICES: c_int = 0;
pub const V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_SCATTERED_SLICES: c_int = 1;
pub const V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_FOREGROUND_WITH_LEFT_OVER: c_int = 2;
pub const V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_BOX_OUT: c_int = 3;
pub const V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_RASTER_SCAN: c_int = 4;
pub const V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_WIPE_SCAN: c_int = 5;
pub const V4L2_MPEG_VIDEO_H264_FMO_MAP_TYPE_EXPLICIT: c_int = 6;
pub const enum_v4l2_mpeg_video_h264_fmo_map_type = c_uint;
pub const V4L2_MPEG_VIDEO_H264_FMO_CHANGE_DIR_RIGHT: c_int = 0;
pub const V4L2_MPEG_VIDEO_H264_FMO_CHANGE_DIR_LEFT: c_int = 1;
pub const enum_v4l2_mpeg_video_h264_fmo_change_dir = c_uint;
pub const V4L2_MPEG_VIDEO_H264_HIERARCHICAL_CODING_B: c_int = 0;
pub const V4L2_MPEG_VIDEO_H264_HIERARCHICAL_CODING_P: c_int = 1;
pub const enum_v4l2_mpeg_video_h264_hierarchical_coding_type = c_uint;
pub const V4L2_MPEG_VIDEO_MPEG4_LEVEL_0: c_int = 0;
pub const V4L2_MPEG_VIDEO_MPEG4_LEVEL_0B: c_int = 1;
pub const V4L2_MPEG_VIDEO_MPEG4_LEVEL_1: c_int = 2;
pub const V4L2_MPEG_VIDEO_MPEG4_LEVEL_2: c_int = 3;
pub const V4L2_MPEG_VIDEO_MPEG4_LEVEL_3: c_int = 4;
pub const V4L2_MPEG_VIDEO_MPEG4_LEVEL_3B: c_int = 5;
pub const V4L2_MPEG_VIDEO_MPEG4_LEVEL_4: c_int = 6;
pub const V4L2_MPEG_VIDEO_MPEG4_LEVEL_5: c_int = 7;
pub const enum_v4l2_mpeg_video_mpeg4_level = c_uint;
pub const V4L2_MPEG_VIDEO_MPEG4_PROFILE_SIMPLE: c_int = 0;
pub const V4L2_MPEG_VIDEO_MPEG4_PROFILE_ADVANCED_SIMPLE: c_int = 1;
pub const V4L2_MPEG_VIDEO_MPEG4_PROFILE_CORE: c_int = 2;
pub const V4L2_MPEG_VIDEO_MPEG4_PROFILE_SIMPLE_SCALABLE: c_int = 3;
pub const V4L2_MPEG_VIDEO_MPEG4_PROFILE_ADVANCED_CODING_EFFICIENCY: c_int = 4;
pub const enum_v4l2_mpeg_video_mpeg4_profile = c_uint;
pub const V4L2_CID_MPEG_VIDEO_VPX_1_PARTITION: c_int = 0;
pub const V4L2_CID_MPEG_VIDEO_VPX_2_PARTITIONS: c_int = 1;
pub const V4L2_CID_MPEG_VIDEO_VPX_4_PARTITIONS: c_int = 2;
pub const V4L2_CID_MPEG_VIDEO_VPX_8_PARTITIONS: c_int = 3;
pub const enum_v4l2_vp8_num_partitions = c_uint;
pub const V4L2_CID_MPEG_VIDEO_VPX_1_REF_FRAME: c_int = 0;
pub const V4L2_CID_MPEG_VIDEO_VPX_2_REF_FRAME: c_int = 1;
pub const V4L2_CID_MPEG_VIDEO_VPX_3_REF_FRAME: c_int = 2;
pub const enum_v4l2_vp8_num_ref_frames = c_uint;
pub const V4L2_CID_MPEG_VIDEO_VPX_GOLDEN_FRAME_USE_PREV: c_int = 0;
pub const V4L2_CID_MPEG_VIDEO_VPX_GOLDEN_FRAME_USE_REF_PERIOD: c_int = 1;
pub const enum_v4l2_vp8_golden_frame_sel = c_uint;
pub const V4L2_MPEG_VIDEO_VP8_PROFILE_0: c_int = 0;
pub const V4L2_MPEG_VIDEO_VP8_PROFILE_1: c_int = 1;
pub const V4L2_MPEG_VIDEO_VP8_PROFILE_2: c_int = 2;
pub const V4L2_MPEG_VIDEO_VP8_PROFILE_3: c_int = 3;
pub const enum_v4l2_mpeg_video_vp8_profile = c_uint;
pub const V4L2_MPEG_VIDEO_VP9_PROFILE_0: c_int = 0;
pub const V4L2_MPEG_VIDEO_VP9_PROFILE_1: c_int = 1;
pub const V4L2_MPEG_VIDEO_VP9_PROFILE_2: c_int = 2;
pub const V4L2_MPEG_VIDEO_VP9_PROFILE_3: c_int = 3;
pub const enum_v4l2_mpeg_video_vp9_profile = c_uint;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_1_0: c_int = 0;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_1_1: c_int = 1;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_2_0: c_int = 2;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_2_1: c_int = 3;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_3_0: c_int = 4;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_3_1: c_int = 5;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_4_0: c_int = 6;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_4_1: c_int = 7;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_5_0: c_int = 8;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_5_1: c_int = 9;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_5_2: c_int = 10;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_6_0: c_int = 11;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_6_1: c_int = 12;
pub const V4L2_MPEG_VIDEO_VP9_LEVEL_6_2: c_int = 13;
pub const enum_v4l2_mpeg_video_vp9_level = c_uint;
pub const V4L2_MPEG_VIDEO_HEVC_HIERARCHICAL_CODING_B: c_int = 0;
pub const V4L2_MPEG_VIDEO_HEVC_HIERARCHICAL_CODING_P: c_int = 1;
pub const enum_v4l2_mpeg_video_hevc_hier_coding_type = c_uint;
pub const V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN: c_int = 0;
pub const V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_STILL_PICTURE: c_int = 1;
pub const V4L2_MPEG_VIDEO_HEVC_PROFILE_MAIN_10: c_int = 2;
pub const enum_v4l2_mpeg_video_hevc_profile = c_uint;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_1: c_int = 0;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_2: c_int = 1;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_2_1: c_int = 2;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_3: c_int = 3;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1: c_int = 4;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_4: c_int = 5;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1: c_int = 6;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_5: c_int = 7;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1: c_int = 8;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_5_2: c_int = 9;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_6: c_int = 10;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1: c_int = 11;
pub const V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2: c_int = 12;
pub const enum_v4l2_mpeg_video_hevc_level = c_uint;
pub const V4L2_MPEG_VIDEO_HEVC_TIER_MAIN: c_int = 0;
pub const V4L2_MPEG_VIDEO_HEVC_TIER_HIGH: c_int = 1;
pub const enum_v4l2_mpeg_video_hevc_tier = c_uint;
pub const V4L2_MPEG_VIDEO_HEVC_LOOP_FILTER_MODE_DISABLED: c_int = 0;
pub const V4L2_MPEG_VIDEO_HEVC_LOOP_FILTER_MODE_ENABLED: c_int = 1;
pub const V4L2_MPEG_VIDEO_HEVC_LOOP_FILTER_MODE_DISABLED_AT_SLICE_BOUNDARY: c_int = 2;
pub const enum_v4l2_cid_mpeg_video_hevc_loop_filter_mode = c_uint;
pub const V4L2_MPEG_VIDEO_HEVC_REFRESH_NONE: c_int = 0;
pub const V4L2_MPEG_VIDEO_HEVC_REFRESH_CRA: c_int = 1;
pub const V4L2_MPEG_VIDEO_HEVC_REFRESH_IDR: c_int = 2;
pub const enum_v4l2_cid_mpeg_video_hevc_refresh_type = c_uint;
pub const V4L2_MPEG_VIDEO_HEVC_SIZE_0: c_int = 0;
pub const V4L2_MPEG_VIDEO_HEVC_SIZE_1: c_int = 1;
pub const V4L2_MPEG_VIDEO_HEVC_SIZE_2: c_int = 2;
pub const V4L2_MPEG_VIDEO_HEVC_SIZE_4: c_int = 3;
pub const enum_v4l2_cid_mpeg_video_hevc_size_of_length_field = c_uint;
pub const V4L2_MPEG_VIDEO_FRAME_SKIP_MODE_DISABLED: c_int = 0;
pub const V4L2_MPEG_VIDEO_FRAME_SKIP_MODE_LEVEL_LIMIT: c_int = 1;
pub const V4L2_MPEG_VIDEO_FRAME_SKIP_MODE_BUF_LIMIT: c_int = 2;
pub const enum_v4l2_mpeg_video_frame_skip_mode = c_uint;
pub const V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN: c_int = 0;
pub const V4L2_MPEG_VIDEO_AV1_PROFILE_HIGH: c_int = 1;
pub const V4L2_MPEG_VIDEO_AV1_PROFILE_PROFESSIONAL: c_int = 2;
pub const enum_v4l2_mpeg_video_av1_profile = c_uint;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_2_0: c_int = 0;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_2_1: c_int = 1;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_2_2: c_int = 2;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_2_3: c_int = 3;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_3_0: c_int = 4;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_3_1: c_int = 5;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_3_2: c_int = 6;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_3_3: c_int = 7;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_4_0: c_int = 8;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_4_1: c_int = 9;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_4_2: c_int = 10;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_4_3: c_int = 11;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_5_0: c_int = 12;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_5_1: c_int = 13;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_5_2: c_int = 14;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_5_3: c_int = 15;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_6_0: c_int = 16;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_6_1: c_int = 17;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_6_2: c_int = 18;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_6_3: c_int = 19;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_7_0: c_int = 20;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_7_1: c_int = 21;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_7_2: c_int = 22;
pub const V4L2_MPEG_VIDEO_AV1_LEVEL_7_3: c_int = 23;
pub const enum_v4l2_mpeg_video_av1_level = c_uint;
pub const V4L2_MPEG_CX2341X_VIDEO_SPATIAL_FILTER_MODE_MANUAL: c_int = 0;
pub const V4L2_MPEG_CX2341X_VIDEO_SPATIAL_FILTER_MODE_AUTO: c_int = 1;
pub const enum_v4l2_mpeg_cx2341x_video_spatial_filter_mode = c_uint;
pub const V4L2_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE_OFF: c_int = 0;
pub const V4L2_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE_1D_HOR: c_int = 1;
pub const V4L2_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE_1D_VERT: c_int = 2;
pub const V4L2_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE_2D_HV_SEPARABLE: c_int = 3;
pub const V4L2_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE_2D_SYM_NON_SEPARABLE: c_int = 4;
pub const enum_v4l2_mpeg_cx2341x_video_luma_spatial_filter_type = c_uint;
pub const V4L2_MPEG_CX2341X_VIDEO_CHROMA_SPATIAL_FILTER_TYPE_OFF: c_int = 0;
pub const V4L2_MPEG_CX2341X_VIDEO_CHROMA_SPATIAL_FILTER_TYPE_1D_HOR: c_int = 1;
pub const enum_v4l2_mpeg_cx2341x_video_chroma_spatial_filter_type = c_uint;
pub const V4L2_MPEG_CX2341X_VIDEO_TEMPORAL_FILTER_MODE_MANUAL: c_int = 0;
pub const V4L2_MPEG_CX2341X_VIDEO_TEMPORAL_FILTER_MODE_AUTO: c_int = 1;
pub const enum_v4l2_mpeg_cx2341x_video_temporal_filter_mode = c_uint;
pub const V4L2_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE_OFF: c_int = 0;
pub const V4L2_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE_HOR: c_int = 1;
pub const V4L2_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE_VERT: c_int = 2;
pub const V4L2_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE_HOR_VERT: c_int = 3;
pub const V4L2_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE_DIAG: c_int = 4;
pub const enum_v4l2_mpeg_cx2341x_video_median_filter_type = c_uint;
pub const V4L2_MPEG_MFC51_VIDEO_FRAME_SKIP_MODE_DISABLED: c_int = 0;
pub const V4L2_MPEG_MFC51_VIDEO_FRAME_SKIP_MODE_LEVEL_LIMIT: c_int = 1;
pub const V4L2_MPEG_MFC51_VIDEO_FRAME_SKIP_MODE_BUF_LIMIT: c_int = 2;
pub const enum_v4l2_mpeg_mfc51_video_frame_skip_mode = c_uint;
pub const V4L2_MPEG_MFC51_VIDEO_FORCE_FRAME_TYPE_DISABLED: c_int = 0;
pub const V4L2_MPEG_MFC51_VIDEO_FORCE_FRAME_TYPE_I_FRAME: c_int = 1;
pub const V4L2_MPEG_MFC51_VIDEO_FORCE_FRAME_TYPE_NOT_CODED: c_int = 2;
pub const enum_v4l2_mpeg_mfc51_video_force_frame_type = c_uint;
pub const V4L2_EXPOSURE_AUTO: c_int = 0;
pub const V4L2_EXPOSURE_MANUAL: c_int = 1;
pub const V4L2_EXPOSURE_SHUTTER_PRIORITY: c_int = 2;
pub const V4L2_EXPOSURE_APERTURE_PRIORITY: c_int = 3;
pub const enum_v4l2_exposure_auto_type = c_uint;
pub const V4L2_WHITE_BALANCE_MANUAL: c_int = 0;
pub const V4L2_WHITE_BALANCE_AUTO: c_int = 1;
pub const V4L2_WHITE_BALANCE_INCANDESCENT: c_int = 2;
pub const V4L2_WHITE_BALANCE_FLUORESCENT: c_int = 3;
pub const V4L2_WHITE_BALANCE_FLUORESCENT_H: c_int = 4;
pub const V4L2_WHITE_BALANCE_HORIZON: c_int = 5;
pub const V4L2_WHITE_BALANCE_DAYLIGHT: c_int = 6;
pub const V4L2_WHITE_BALANCE_FLASH: c_int = 7;
pub const V4L2_WHITE_BALANCE_CLOUDY: c_int = 8;
pub const V4L2_WHITE_BALANCE_SHADE: c_int = 9;
pub const enum_v4l2_auto_n_preset_white_balance = c_uint;
pub const V4L2_ISO_SENSITIVITY_MANUAL: c_int = 0;
pub const V4L2_ISO_SENSITIVITY_AUTO: c_int = 1;
pub const enum_v4l2_iso_sensitivity_auto_type = c_uint;
pub const V4L2_EXPOSURE_METERING_AVERAGE: c_int = 0;
pub const V4L2_EXPOSURE_METERING_CENTER_WEIGHTED: c_int = 1;
pub const V4L2_EXPOSURE_METERING_SPOT: c_int = 2;
pub const V4L2_EXPOSURE_METERING_MATRIX: c_int = 3;
pub const enum_v4l2_exposure_metering = c_uint;
pub const V4L2_SCENE_MODE_NONE: c_int = 0;
pub const V4L2_SCENE_MODE_BACKLIGHT: c_int = 1;
pub const V4L2_SCENE_MODE_BEACH_SNOW: c_int = 2;
pub const V4L2_SCENE_MODE_CANDLE_LIGHT: c_int = 3;
pub const V4L2_SCENE_MODE_DAWN_DUSK: c_int = 4;
pub const V4L2_SCENE_MODE_FALL_COLORS: c_int = 5;
pub const V4L2_SCENE_MODE_FIREWORKS: c_int = 6;
pub const V4L2_SCENE_MODE_LANDSCAPE: c_int = 7;
pub const V4L2_SCENE_MODE_NIGHT: c_int = 8;
pub const V4L2_SCENE_MODE_PARTY_INDOOR: c_int = 9;
pub const V4L2_SCENE_MODE_PORTRAIT: c_int = 10;
pub const V4L2_SCENE_MODE_SPORTS: c_int = 11;
pub const V4L2_SCENE_MODE_SUNSET: c_int = 12;
pub const V4L2_SCENE_MODE_TEXT: c_int = 13;
pub const enum_v4l2_scene_mode = c_uint;
pub const V4L2_AUTO_FOCUS_RANGE_AUTO: c_int = 0;
pub const V4L2_AUTO_FOCUS_RANGE_NORMAL: c_int = 1;
pub const V4L2_AUTO_FOCUS_RANGE_MACRO: c_int = 2;
pub const V4L2_AUTO_FOCUS_RANGE_INFINITY: c_int = 3;
pub const enum_v4l2_auto_focus_range = c_uint;
pub const V4L2_PREEMPHASIS_DISABLED: c_int = 0;
pub const V4L2_PREEMPHASIS_50_uS: c_int = 1;
pub const V4L2_PREEMPHASIS_75_uS: c_int = 2;
pub const enum_v4l2_preemphasis = c_uint;
pub const V4L2_FLASH_LED_MODE_NONE: c_int = 0;
pub const V4L2_FLASH_LED_MODE_FLASH: c_int = 1;
pub const V4L2_FLASH_LED_MODE_TORCH: c_int = 2;
pub const enum_v4l2_flash_led_mode = c_uint;
pub const V4L2_FLASH_STROBE_SOURCE_SOFTWARE: c_int = 0;
pub const V4L2_FLASH_STROBE_SOURCE_EXTERNAL: c_int = 1;
pub const enum_v4l2_flash_strobe_source = c_uint;
pub const V4L2_JPEG_CHROMA_SUBSAMPLING_444: c_int = 0;
pub const V4L2_JPEG_CHROMA_SUBSAMPLING_422: c_int = 1;
pub const V4L2_JPEG_CHROMA_SUBSAMPLING_420: c_int = 2;
pub const V4L2_JPEG_CHROMA_SUBSAMPLING_411: c_int = 3;
pub const V4L2_JPEG_CHROMA_SUBSAMPLING_410: c_int = 4;
pub const V4L2_JPEG_CHROMA_SUBSAMPLING_GRAY: c_int = 5;
pub const enum_v4l2_jpeg_chroma_subsampling = c_uint;
pub const V4L2_DV_TX_MODE_DVI_D: c_int = 0;
pub const V4L2_DV_TX_MODE_HDMI: c_int = 1;
pub const enum_v4l2_dv_tx_mode = c_uint;
pub const V4L2_DV_RGB_RANGE_AUTO: c_int = 0;
pub const V4L2_DV_RGB_RANGE_LIMITED: c_int = 1;
pub const V4L2_DV_RGB_RANGE_FULL: c_int = 2;
pub const enum_v4l2_dv_rgb_range = c_uint;
pub const V4L2_DV_IT_CONTENT_TYPE_GRAPHICS: c_int = 0;
pub const V4L2_DV_IT_CONTENT_TYPE_PHOTO: c_int = 1;
pub const V4L2_DV_IT_CONTENT_TYPE_CINEMA: c_int = 2;
pub const V4L2_DV_IT_CONTENT_TYPE_GAME: c_int = 3;
pub const V4L2_DV_IT_CONTENT_TYPE_NO_ITC: c_int = 4;
pub const enum_v4l2_dv_it_content_type = c_uint;
pub const V4L2_DEEMPHASIS_DISABLED: c_int = 0;
pub const V4L2_DEEMPHASIS_50_uS: c_int = 1;
pub const V4L2_DEEMPHASIS_75_uS: c_int = 2;
pub const enum_v4l2_deemphasis = c_uint;
pub const V4L2_DETECT_MD_MODE_DISABLED: c_int = 0;
pub const V4L2_DETECT_MD_MODE_GLOBAL: c_int = 1;
pub const V4L2_DETECT_MD_MODE_THRESHOLD_GRID: c_int = 2;
pub const V4L2_DETECT_MD_MODE_REGION_GRID: c_int = 3;
pub const enum_v4l2_detect_md_mode = c_uint;
pub const V4L2_STATELESS_H264_DECODE_MODE_SLICE_BASED: c_int = 0;
pub const V4L2_STATELESS_H264_DECODE_MODE_FRAME_BASED: c_int = 1;
pub const enum_v4l2_stateless_h264_decode_mode = c_uint;
pub const V4L2_STATELESS_H264_START_CODE_NONE: c_int = 0;
pub const V4L2_STATELESS_H264_START_CODE_ANNEX_B: c_int = 1;
pub const enum_v4l2_stateless_h264_start_code = c_uint;
pub const struct_v4l2_ctrl_h264_sps = extern struct {
    profile_idc: __u8 = 0,
    constraint_set_flags: __u8 = 0,
    level_idc: __u8 = 0,
    seq_parameter_set_id: __u8 = 0,
    chroma_format_idc: __u8 = 0,
    bit_depth_luma_minus8: __u8 = 0,
    bit_depth_chroma_minus8: __u8 = 0,
    log2_max_frame_num_minus4: __u8 = 0,
    pic_order_cnt_type: __u8 = 0,
    log2_max_pic_order_cnt_lsb_minus4: __u8 = 0,
    max_num_ref_frames: __u8 = 0,
    num_ref_frames_in_pic_order_cnt_cycle: __u8 = 0,
    offset_for_ref_frame: [255]__s32 = @import("std").mem.zeroes([255]__s32),
    offset_for_non_ref_pic: __s32 = 0,
    offset_for_top_to_bottom_field: __s32 = 0,
    pic_width_in_mbs_minus1: __u16 = 0,
    pic_height_in_map_units_minus1: __u16 = 0,
    flags: __u32 = 0,
};
pub const struct_v4l2_ctrl_h264_pps = extern struct {
    pic_parameter_set_id: __u8 = 0,
    seq_parameter_set_id: __u8 = 0,
    num_slice_groups_minus1: __u8 = 0,
    num_ref_idx_l0_default_active_minus1: __u8 = 0,
    num_ref_idx_l1_default_active_minus1: __u8 = 0,
    weighted_bipred_idc: __u8 = 0,
    pic_init_qp_minus26: __s8 = 0,
    pic_init_qs_minus26: __s8 = 0,
    chroma_qp_index_offset: __s8 = 0,
    second_chroma_qp_index_offset: __s8 = 0,
    flags: __u16 = 0,
};
pub const struct_v4l2_ctrl_h264_scaling_matrix = extern struct {
    scaling_list_4x4: [6][16]__u8 = @import("std").mem.zeroes([6][16]__u8),
    scaling_list_8x8: [6][64]__u8 = @import("std").mem.zeroes([6][64]__u8),
};
pub const struct_v4l2_h264_weight_factors = extern struct {
    luma_weight: [32]__s16 = @import("std").mem.zeroes([32]__s16),
    luma_offset: [32]__s16 = @import("std").mem.zeroes([32]__s16),
    chroma_weight: [32][2]__s16 = @import("std").mem.zeroes([32][2]__s16),
    chroma_offset: [32][2]__s16 = @import("std").mem.zeroes([32][2]__s16),
};
pub const struct_v4l2_ctrl_h264_pred_weights = extern struct {
    luma_log2_weight_denom: __u16 = 0,
    chroma_log2_weight_denom: __u16 = 0,
    weight_factors: [2]struct_v4l2_h264_weight_factors = @import("std").mem.zeroes([2]struct_v4l2_h264_weight_factors),
};
pub const struct_v4l2_h264_reference = extern struct {
    fields: __u8 = 0,
    index: __u8 = 0,
};
pub const struct_v4l2_ctrl_h264_slice_params = extern struct {
    header_bit_size: __u32 = 0,
    first_mb_in_slice: __u32 = 0,
    slice_type: __u8 = 0,
    colour_plane_id: __u8 = 0,
    redundant_pic_cnt: __u8 = 0,
    cabac_init_idc: __u8 = 0,
    slice_qp_delta: __s8 = 0,
    slice_qs_delta: __s8 = 0,
    disable_deblocking_filter_idc: __u8 = 0,
    slice_alpha_c0_offset_div2: __s8 = 0,
    slice_beta_offset_div2: __s8 = 0,
    num_ref_idx_l0_active_minus1: __u8 = 0,
    num_ref_idx_l1_active_minus1: __u8 = 0,
    reserved: __u8 = 0,
    ref_pic_list0: [32]struct_v4l2_h264_reference = @import("std").mem.zeroes([32]struct_v4l2_h264_reference),
    ref_pic_list1: [32]struct_v4l2_h264_reference = @import("std").mem.zeroes([32]struct_v4l2_h264_reference),
    flags: __u32 = 0,
};
pub const struct_v4l2_h264_dpb_entry = extern struct {
    reference_ts: __u64 = 0,
    pic_num: __u32 = 0,
    frame_num: __u16 = 0,
    fields: __u8 = 0,
    reserved: [5]__u8 = @import("std").mem.zeroes([5]__u8),
    top_field_order_cnt: __s32 = 0,
    bottom_field_order_cnt: __s32 = 0,
    flags: __u32 = 0,
};
pub const struct_v4l2_ctrl_h264_decode_params = extern struct {
    dpb: [16]struct_v4l2_h264_dpb_entry = @import("std").mem.zeroes([16]struct_v4l2_h264_dpb_entry),
    nal_ref_idc: __u16 = 0,
    frame_num: __u16 = 0,
    top_field_order_cnt: __s32 = 0,
    bottom_field_order_cnt: __s32 = 0,
    idr_pic_id: __u16 = 0,
    pic_order_cnt_lsb: __u16 = 0,
    delta_pic_order_cnt_bottom: __s32 = 0,
    delta_pic_order_cnt0: __s32 = 0,
    delta_pic_order_cnt1: __s32 = 0,
    dec_ref_pic_marking_bit_size: __u32 = 0,
    pic_order_cnt_bit_size: __u32 = 0,
    slice_group_change_cycle: __u32 = 0,
    reserved: __u32 = 0,
    flags: __u32 = 0,
};
pub const struct_v4l2_ctrl_fwht_params = extern struct {
    backward_ref_ts: __u64 = 0,
    version: __u32 = 0,
    width: __u32 = 0,
    height: __u32 = 0,
    flags: __u32 = 0,
    colorspace: __u32 = 0,
    xfer_func: __u32 = 0,
    ycbcr_enc: __u32 = 0,
    quantization: __u32 = 0,
};
pub const struct_v4l2_vp8_segment = extern struct {
    quant_update: [4]__s8 = @import("std").mem.zeroes([4]__s8),
    lf_update: [4]__s8 = @import("std").mem.zeroes([4]__s8),
    segment_probs: [3]__u8 = @import("std").mem.zeroes([3]__u8),
    padding: __u8 = 0,
    flags: __u32 = 0,
};
pub const struct_v4l2_vp8_loop_filter = extern struct {
    ref_frm_delta: [4]__s8 = @import("std").mem.zeroes([4]__s8),
    mb_mode_delta: [4]__s8 = @import("std").mem.zeroes([4]__s8),
    sharpness_level: __u8 = 0,
    level: __u8 = 0,
    padding: __u16 = 0,
    flags: __u32 = 0,
};
pub const struct_v4l2_vp8_quantization = extern struct {
    y_ac_qi: __u8 = 0,
    y_dc_delta: __s8 = 0,
    y2_dc_delta: __s8 = 0,
    y2_ac_delta: __s8 = 0,
    uv_dc_delta: __s8 = 0,
    uv_ac_delta: __s8 = 0,
    padding: __u16 = 0,
};
pub const struct_v4l2_vp8_entropy = extern struct {
    coeff_probs: [4][8][3][11]__u8 = @import("std").mem.zeroes([4][8][3][11]__u8),
    y_mode_probs: [4]__u8 = @import("std").mem.zeroes([4]__u8),
    uv_mode_probs: [3]__u8 = @import("std").mem.zeroes([3]__u8),
    mv_probs: [2][19]__u8 = @import("std").mem.zeroes([2][19]__u8),
    padding: [3]__u8 = @import("std").mem.zeroes([3]__u8),
};
pub const struct_v4l2_vp8_entropy_coder_state = extern struct {
    range: __u8 = 0,
    value: __u8 = 0,
    bit_count: __u8 = 0,
    padding: __u8 = 0,
};
pub const struct_v4l2_ctrl_vp8_frame = extern struct {
    segment: struct_v4l2_vp8_segment = @import("std").mem.zeroes(struct_v4l2_vp8_segment),
    lf: struct_v4l2_vp8_loop_filter = @import("std").mem.zeroes(struct_v4l2_vp8_loop_filter),
    quant: struct_v4l2_vp8_quantization = @import("std").mem.zeroes(struct_v4l2_vp8_quantization),
    entropy: struct_v4l2_vp8_entropy = @import("std").mem.zeroes(struct_v4l2_vp8_entropy),
    coder_state: struct_v4l2_vp8_entropy_coder_state = @import("std").mem.zeroes(struct_v4l2_vp8_entropy_coder_state),
    width: __u16 = 0,
    height: __u16 = 0,
    horizontal_scale: __u8 = 0,
    vertical_scale: __u8 = 0,
    version: __u8 = 0,
    prob_skip_false: __u8 = 0,
    prob_intra: __u8 = 0,
    prob_last: __u8 = 0,
    prob_gf: __u8 = 0,
    num_dct_parts: __u8 = 0,
    first_part_size: __u32 = 0,
    first_part_header_bits: __u32 = 0,
    dct_part_sizes: [8]__u32 = @import("std").mem.zeroes([8]__u32),
    last_frame_ts: __u64 = 0,
    golden_frame_ts: __u64 = 0,
    alt_frame_ts: __u64 = 0,
    flags: __u64 = 0,
};
pub const struct_v4l2_ctrl_mpeg2_sequence = extern struct {
    horizontal_size: __u16 = 0,
    vertical_size: __u16 = 0,
    vbv_buffer_size: __u32 = 0,
    profile_and_level_indication: __u16 = 0,
    chroma_format: __u8 = 0,
    flags: __u8 = 0,
};
pub const struct_v4l2_ctrl_mpeg2_picture = extern struct {
    backward_ref_ts: __u64 = 0,
    forward_ref_ts: __u64 = 0,
    flags: __u32 = 0,
    f_code: [2][2]__u8 = @import("std").mem.zeroes([2][2]__u8),
    picture_coding_type: __u8 = 0,
    picture_structure: __u8 = 0,
    intra_dc_precision: __u8 = 0,
    reserved: [5]__u8 = @import("std").mem.zeroes([5]__u8),
};
pub const struct_v4l2_ctrl_mpeg2_quantisation = extern struct {
    intra_quantiser_matrix: [64]__u8 = @import("std").mem.zeroes([64]__u8),
    non_intra_quantiser_matrix: [64]__u8 = @import("std").mem.zeroes([64]__u8),
    chroma_intra_quantiser_matrix: [64]__u8 = @import("std").mem.zeroes([64]__u8),
    chroma_non_intra_quantiser_matrix: [64]__u8 = @import("std").mem.zeroes([64]__u8),
};
pub const V4L2_STATELESS_HEVC_DECODE_MODE_SLICE_BASED: c_int = 0;
pub const V4L2_STATELESS_HEVC_DECODE_MODE_FRAME_BASED: c_int = 1;
pub const enum_v4l2_stateless_hevc_decode_mode = c_uint;
pub const V4L2_STATELESS_HEVC_START_CODE_NONE: c_int = 0;
pub const V4L2_STATELESS_HEVC_START_CODE_ANNEX_B: c_int = 1;
pub const enum_v4l2_stateless_hevc_start_code = c_uint;
pub const struct_v4l2_ctrl_hevc_sps = extern struct {
    video_parameter_set_id: __u8 = 0,
    seq_parameter_set_id: __u8 = 0,
    pic_width_in_luma_samples: __u16 = 0,
    pic_height_in_luma_samples: __u16 = 0,
    bit_depth_luma_minus8: __u8 = 0,
    bit_depth_chroma_minus8: __u8 = 0,
    log2_max_pic_order_cnt_lsb_minus4: __u8 = 0,
    sps_max_dec_pic_buffering_minus1: __u8 = 0,
    sps_max_num_reorder_pics: __u8 = 0,
    sps_max_latency_increase_plus1: __u8 = 0,
    log2_min_luma_coding_block_size_minus3: __u8 = 0,
    log2_diff_max_min_luma_coding_block_size: __u8 = 0,
    log2_min_luma_transform_block_size_minus2: __u8 = 0,
    log2_diff_max_min_luma_transform_block_size: __u8 = 0,
    max_transform_hierarchy_depth_inter: __u8 = 0,
    max_transform_hierarchy_depth_intra: __u8 = 0,
    pcm_sample_bit_depth_luma_minus1: __u8 = 0,
    pcm_sample_bit_depth_chroma_minus1: __u8 = 0,
    log2_min_pcm_luma_coding_block_size_minus3: __u8 = 0,
    log2_diff_max_min_pcm_luma_coding_block_size: __u8 = 0,
    num_short_term_ref_pic_sets: __u8 = 0,
    num_long_term_ref_pics_sps: __u8 = 0,
    chroma_format_idc: __u8 = 0,
    sps_max_sub_layers_minus1: __u8 = 0,
    reserved: [6]__u8 = @import("std").mem.zeroes([6]__u8),
    flags: __u64 = 0,
};
pub const struct_v4l2_ctrl_hevc_pps = extern struct {
    pic_parameter_set_id: __u8 = 0,
    num_extra_slice_header_bits: __u8 = 0,
    num_ref_idx_l0_default_active_minus1: __u8 = 0,
    num_ref_idx_l1_default_active_minus1: __u8 = 0,
    init_qp_minus26: __s8 = 0,
    diff_cu_qp_delta_depth: __u8 = 0,
    pps_cb_qp_offset: __s8 = 0,
    pps_cr_qp_offset: __s8 = 0,
    num_tile_columns_minus1: __u8 = 0,
    num_tile_rows_minus1: __u8 = 0,
    column_width_minus1: [20]__u8 = @import("std").mem.zeroes([20]__u8),
    row_height_minus1: [22]__u8 = @import("std").mem.zeroes([22]__u8),
    pps_beta_offset_div2: __s8 = 0,
    pps_tc_offset_div2: __s8 = 0,
    log2_parallel_merge_level_minus2: __u8 = 0,
    reserved: __u8 = 0,
    flags: __u64 = 0,
};
pub const struct_v4l2_hevc_dpb_entry = extern struct {
    timestamp: __u64 = 0,
    flags: __u8 = 0,
    field_pic: __u8 = 0,
    reserved: __u16 = 0,
    pic_order_cnt_val: __s32 = 0,
};
pub const struct_v4l2_hevc_pred_weight_table = extern struct {
    delta_luma_weight_l0: [16]__s8 = @import("std").mem.zeroes([16]__s8),
    luma_offset_l0: [16]__s8 = @import("std").mem.zeroes([16]__s8),
    delta_chroma_weight_l0: [16][2]__s8 = @import("std").mem.zeroes([16][2]__s8),
    chroma_offset_l0: [16][2]__s8 = @import("std").mem.zeroes([16][2]__s8),
    delta_luma_weight_l1: [16]__s8 = @import("std").mem.zeroes([16]__s8),
    luma_offset_l1: [16]__s8 = @import("std").mem.zeroes([16]__s8),
    delta_chroma_weight_l1: [16][2]__s8 = @import("std").mem.zeroes([16][2]__s8),
    chroma_offset_l1: [16][2]__s8 = @import("std").mem.zeroes([16][2]__s8),
    luma_log2_weight_denom: __u8 = 0,
    delta_chroma_log2_weight_denom: __s8 = 0,
};
pub const struct_v4l2_ctrl_hevc_slice_params = extern struct {
    bit_size: __u32 = 0,
    data_byte_offset: __u32 = 0,
    num_entry_point_offsets: __u32 = 0,
    nal_unit_type: __u8 = 0,
    nuh_temporal_id_plus1: __u8 = 0,
    slice_type: __u8 = 0,
    colour_plane_id: __u8 = 0,
    slice_pic_order_cnt: __s32 = 0,
    num_ref_idx_l0_active_minus1: __u8 = 0,
    num_ref_idx_l1_active_minus1: __u8 = 0,
    collocated_ref_idx: __u8 = 0,
    five_minus_max_num_merge_cand: __u8 = 0,
    slice_qp_delta: __s8 = 0,
    slice_cb_qp_offset: __s8 = 0,
    slice_cr_qp_offset: __s8 = 0,
    slice_act_y_qp_offset: __s8 = 0,
    slice_act_cb_qp_offset: __s8 = 0,
    slice_act_cr_qp_offset: __s8 = 0,
    slice_beta_offset_div2: __s8 = 0,
    slice_tc_offset_div2: __s8 = 0,
    pic_struct: __u8 = 0,
    reserved0: [3]__u8 = @import("std").mem.zeroes([3]__u8),
    slice_segment_addr: __u32 = 0,
    ref_idx_l0: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    ref_idx_l1: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    short_term_ref_pic_set_size: __u16 = 0,
    long_term_ref_pic_set_size: __u16 = 0,
    pred_weight_table: struct_v4l2_hevc_pred_weight_table = @import("std").mem.zeroes(struct_v4l2_hevc_pred_weight_table),
    reserved1: [2]__u8 = @import("std").mem.zeroes([2]__u8),
    flags: __u64 = 0,
};
pub const struct_v4l2_ctrl_hevc_decode_params = extern struct {
    pic_order_cnt_val: __s32 = 0,
    short_term_ref_pic_set_size: __u16 = 0,
    long_term_ref_pic_set_size: __u16 = 0,
    num_active_dpb_entries: __u8 = 0,
    num_poc_st_curr_before: __u8 = 0,
    num_poc_st_curr_after: __u8 = 0,
    num_poc_lt_curr: __u8 = 0,
    poc_st_curr_before: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    poc_st_curr_after: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    poc_lt_curr: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    num_delta_pocs_of_ref_rps_idx: __u8 = 0,
    reserved: [3]__u8 = @import("std").mem.zeroes([3]__u8),
    dpb: [16]struct_v4l2_hevc_dpb_entry = @import("std").mem.zeroes([16]struct_v4l2_hevc_dpb_entry),
    flags: __u64 = 0,
};
pub const struct_v4l2_ctrl_hevc_scaling_matrix = extern struct {
    scaling_list_4x4: [6][16]__u8 = @import("std").mem.zeroes([6][16]__u8),
    scaling_list_8x8: [6][64]__u8 = @import("std").mem.zeroes([6][64]__u8),
    scaling_list_16x16: [6][64]__u8 = @import("std").mem.zeroes([6][64]__u8),
    scaling_list_32x32: [2][64]__u8 = @import("std").mem.zeroes([2][64]__u8),
    scaling_list_dc_coef_16x16: [6]__u8 = @import("std").mem.zeroes([6]__u8),
    scaling_list_dc_coef_32x32: [2]__u8 = @import("std").mem.zeroes([2]__u8),
};
pub const struct_v4l2_ctrl_hdr10_cll_info = extern struct {
    max_content_light_level: __u16 = 0,
    max_pic_average_light_level: __u16 = 0,
};
pub const struct_v4l2_ctrl_hdr10_mastering_display = extern struct {
    display_primaries_x: [3]__u16 = @import("std").mem.zeroes([3]__u16),
    display_primaries_y: [3]__u16 = @import("std").mem.zeroes([3]__u16),
    white_point_x: __u16 = 0,
    white_point_y: __u16 = 0,
    max_display_mastering_luminance: __u32 = 0,
    min_display_mastering_luminance: __u32 = 0,
};
pub const struct_v4l2_vp9_loop_filter = extern struct {
    ref_deltas: [4]__s8 = @import("std").mem.zeroes([4]__s8),
    mode_deltas: [2]__s8 = @import("std").mem.zeroes([2]__s8),
    level: __u8 = 0,
    sharpness: __u8 = 0,
    flags: __u8 = 0,
    reserved: [7]__u8 = @import("std").mem.zeroes([7]__u8),
};
pub const struct_v4l2_vp9_quantization = extern struct {
    base_q_idx: __u8 = 0,
    delta_q_y_dc: __s8 = 0,
    delta_q_uv_dc: __s8 = 0,
    delta_q_uv_ac: __s8 = 0,
    reserved: [4]__u8 = @import("std").mem.zeroes([4]__u8),
};
pub const struct_v4l2_vp9_segmentation = extern struct {
    feature_data: [8][4]__s16 = @import("std").mem.zeroes([8][4]__s16),
    feature_enabled: [8]__u8 = @import("std").mem.zeroes([8]__u8),
    tree_probs: [7]__u8 = @import("std").mem.zeroes([7]__u8),
    pred_probs: [3]__u8 = @import("std").mem.zeroes([3]__u8),
    flags: __u8 = 0,
    reserved: [5]__u8 = @import("std").mem.zeroes([5]__u8),
};
pub const struct_v4l2_ctrl_vp9_frame = extern struct {
    lf: struct_v4l2_vp9_loop_filter = @import("std").mem.zeroes(struct_v4l2_vp9_loop_filter),
    quant: struct_v4l2_vp9_quantization = @import("std").mem.zeroes(struct_v4l2_vp9_quantization),
    seg: struct_v4l2_vp9_segmentation = @import("std").mem.zeroes(struct_v4l2_vp9_segmentation),
    flags: __u32 = 0,
    compressed_header_size: __u16 = 0,
    uncompressed_header_size: __u16 = 0,
    frame_width_minus_1: __u16 = 0,
    frame_height_minus_1: __u16 = 0,
    render_width_minus_1: __u16 = 0,
    render_height_minus_1: __u16 = 0,
    last_frame_ts: __u64 = 0,
    golden_frame_ts: __u64 = 0,
    alt_frame_ts: __u64 = 0,
    ref_frame_sign_bias: __u8 = 0,
    reset_frame_context: __u8 = 0,
    frame_context_idx: __u8 = 0,
    profile: __u8 = 0,
    bit_depth: __u8 = 0,
    interpolation_filter: __u8 = 0,
    tile_cols_log2: __u8 = 0,
    tile_rows_log2: __u8 = 0,
    reference_mode: __u8 = 0,
    reserved: [7]__u8 = @import("std").mem.zeroes([7]__u8),
};
pub const struct_v4l2_vp9_mv_probs = extern struct {
    joint: [3]__u8 = @import("std").mem.zeroes([3]__u8),
    sign: [2]__u8 = @import("std").mem.zeroes([2]__u8),
    classes: [2][10]__u8 = @import("std").mem.zeroes([2][10]__u8),
    class0_bit: [2]__u8 = @import("std").mem.zeroes([2]__u8),
    bits: [2][10]__u8 = @import("std").mem.zeroes([2][10]__u8),
    class0_fr: [2][2][3]__u8 = @import("std").mem.zeroes([2][2][3]__u8),
    fr: [2][3]__u8 = @import("std").mem.zeroes([2][3]__u8),
    class0_hp: [2]__u8 = @import("std").mem.zeroes([2]__u8),
    hp: [2]__u8 = @import("std").mem.zeroes([2]__u8),
};
pub const struct_v4l2_ctrl_vp9_compressed_hdr = extern struct {
    tx_mode: __u8 = 0,
    tx8: [2][1]__u8 = @import("std").mem.zeroes([2][1]__u8),
    tx16: [2][2]__u8 = @import("std").mem.zeroes([2][2]__u8),
    tx32: [2][3]__u8 = @import("std").mem.zeroes([2][3]__u8),
    coef: [4][2][2][6][6][3]__u8 = @import("std").mem.zeroes([4][2][2][6][6][3]__u8),
    skip: [3]__u8 = @import("std").mem.zeroes([3]__u8),
    inter_mode: [7][3]__u8 = @import("std").mem.zeroes([7][3]__u8),
    interp_filter: [4][2]__u8 = @import("std").mem.zeroes([4][2]__u8),
    is_inter: [4]__u8 = @import("std").mem.zeroes([4]__u8),
    comp_mode: [5]__u8 = @import("std").mem.zeroes([5]__u8),
    single_ref: [5][2]__u8 = @import("std").mem.zeroes([5][2]__u8),
    comp_ref: [5]__u8 = @import("std").mem.zeroes([5]__u8),
    y_mode: [4][9]__u8 = @import("std").mem.zeroes([4][9]__u8),
    uv_mode: [10][9]__u8 = @import("std").mem.zeroes([10][9]__u8),
    partition: [16][3]__u8 = @import("std").mem.zeroes([16][3]__u8),
    mv: struct_v4l2_vp9_mv_probs = @import("std").mem.zeroes(struct_v4l2_vp9_mv_probs),
};
pub const struct_v4l2_ctrl_av1_sequence = extern struct {
    flags: __u32 = 0,
    seq_profile: __u8 = 0,
    order_hint_bits: __u8 = 0,
    bit_depth: __u8 = 0,
    reserved: __u8 = 0,
    max_frame_width_minus_1: __u16 = 0,
    max_frame_height_minus_1: __u16 = 0,
};
pub const struct_v4l2_ctrl_av1_tile_group_entry = extern struct {
    tile_offset: __u32 = 0,
    tile_size: __u32 = 0,
    tile_row: __u32 = 0,
    tile_col: __u32 = 0,
};
pub const V4L2_AV1_WARP_MODEL_IDENTITY: c_int = 0;
pub const V4L2_AV1_WARP_MODEL_TRANSLATION: c_int = 1;
pub const V4L2_AV1_WARP_MODEL_ROTZOOM: c_int = 2;
pub const V4L2_AV1_WARP_MODEL_AFFINE: c_int = 3;
pub const enum_v4l2_av1_warp_model = c_uint;
pub const V4L2_AV1_REF_INTRA_FRAME: c_int = 0;
pub const V4L2_AV1_REF_LAST_FRAME: c_int = 1;
pub const V4L2_AV1_REF_LAST2_FRAME: c_int = 2;
pub const V4L2_AV1_REF_LAST3_FRAME: c_int = 3;
pub const V4L2_AV1_REF_GOLDEN_FRAME: c_int = 4;
pub const V4L2_AV1_REF_BWDREF_FRAME: c_int = 5;
pub const V4L2_AV1_REF_ALTREF2_FRAME: c_int = 6;
pub const V4L2_AV1_REF_ALTREF_FRAME: c_int = 7;
pub const enum_v4l2_av1_reference_frame = c_uint;
pub const struct_v4l2_av1_global_motion = extern struct {
    flags: [8]__u8 = @import("std").mem.zeroes([8]__u8),
    type: [8]enum_v4l2_av1_warp_model = @import("std").mem.zeroes([8]enum_v4l2_av1_warp_model),
    params: [8][6]__s32 = @import("std").mem.zeroes([8][6]__s32),
    invalid: __u8 = 0,
    reserved: [3]__u8 = @import("std").mem.zeroes([3]__u8),
};
pub const V4L2_AV1_FRAME_RESTORE_NONE: c_int = 0;
pub const V4L2_AV1_FRAME_RESTORE_WIENER: c_int = 1;
pub const V4L2_AV1_FRAME_RESTORE_SGRPROJ: c_int = 2;
pub const V4L2_AV1_FRAME_RESTORE_SWITCHABLE: c_int = 3;
pub const enum_v4l2_av1_frame_restoration_type = c_uint;
pub const struct_v4l2_av1_loop_restoration = extern struct {
    flags: __u8 = 0,
    lr_unit_shift: __u8 = 0,
    lr_uv_shift: __u8 = 0,
    reserved: __u8 = 0,
    frame_restoration_type: [3]enum_v4l2_av1_frame_restoration_type = @import("std").mem.zeroes([3]enum_v4l2_av1_frame_restoration_type),
    loop_restoration_size: [3]__u32 = @import("std").mem.zeroes([3]__u32),
};
pub const struct_v4l2_av1_cdef = extern struct {
    damping_minus_3: __u8 = 0,
    bits: __u8 = 0,
    y_pri_strength: [8]__u8 = @import("std").mem.zeroes([8]__u8),
    y_sec_strength: [8]__u8 = @import("std").mem.zeroes([8]__u8),
    uv_pri_strength: [8]__u8 = @import("std").mem.zeroes([8]__u8),
    uv_sec_strength: [8]__u8 = @import("std").mem.zeroes([8]__u8),
};
pub const V4L2_AV1_SEG_LVL_ALT_Q: c_int = 0;
pub const V4L2_AV1_SEG_LVL_ALT_LF_Y_V: c_int = 1;
pub const V4L2_AV1_SEG_LVL_REF_FRAME: c_int = 5;
pub const V4L2_AV1_SEG_LVL_REF_SKIP: c_int = 6;
pub const V4L2_AV1_SEG_LVL_REF_GLOBALMV: c_int = 7;
pub const V4L2_AV1_SEG_LVL_MAX: c_int = 8;
pub const enum_v4l2_av1_segment_feature = c_uint;
pub const struct_v4l2_av1_segmentation = extern struct {
    flags: __u8 = 0,
    last_active_seg_id: __u8 = 0,
    feature_enabled: [8]__u8 = @import("std").mem.zeroes([8]__u8),
    feature_data: [8][8]__s16 = @import("std").mem.zeroes([8][8]__s16),
};
pub const struct_v4l2_av1_loop_filter = extern struct {
    flags: __u8 = 0,
    level: [4]__u8 = @import("std").mem.zeroes([4]__u8),
    sharpness: __u8 = 0,
    ref_deltas: [8]__s8 = @import("std").mem.zeroes([8]__s8),
    mode_deltas: [2]__s8 = @import("std").mem.zeroes([2]__s8),
    delta_lf_res: __u8 = 0,
};
pub const struct_v4l2_av1_quantization = extern struct {
    flags: __u8 = 0,
    base_q_idx: __u8 = 0,
    delta_q_y_dc: __s8 = 0,
    delta_q_u_dc: __s8 = 0,
    delta_q_u_ac: __s8 = 0,
    delta_q_v_dc: __s8 = 0,
    delta_q_v_ac: __s8 = 0,
    qm_y: __u8 = 0,
    qm_u: __u8 = 0,
    qm_v: __u8 = 0,
    delta_q_res: __u8 = 0,
};
pub const struct_v4l2_av1_tile_info = extern struct {
    flags: __u8 = 0,
    context_update_tile_id: __u8 = 0,
    tile_cols: __u8 = 0,
    tile_rows: __u8 = 0,
    mi_col_starts: [65]__u32 = @import("std").mem.zeroes([65]__u32),
    mi_row_starts: [65]__u32 = @import("std").mem.zeroes([65]__u32),
    width_in_sbs_minus_1: [64]__u32 = @import("std").mem.zeroes([64]__u32),
    height_in_sbs_minus_1: [64]__u32 = @import("std").mem.zeroes([64]__u32),
    tile_size_bytes: __u8 = 0,
    reserved: [3]__u8 = @import("std").mem.zeroes([3]__u8),
};
pub const V4L2_AV1_KEY_FRAME: c_int = 0;
pub const V4L2_AV1_INTER_FRAME: c_int = 1;
pub const V4L2_AV1_INTRA_ONLY_FRAME: c_int = 2;
pub const V4L2_AV1_SWITCH_FRAME: c_int = 3;
pub const enum_v4l2_av1_frame_type = c_uint;
pub const V4L2_AV1_INTERPOLATION_FILTER_EIGHTTAP: c_int = 0;
pub const V4L2_AV1_INTERPOLATION_FILTER_EIGHTTAP_SMOOTH: c_int = 1;
pub const V4L2_AV1_INTERPOLATION_FILTER_EIGHTTAP_SHARP: c_int = 2;
pub const V4L2_AV1_INTERPOLATION_FILTER_BILINEAR: c_int = 3;
pub const V4L2_AV1_INTERPOLATION_FILTER_SWITCHABLE: c_int = 4;
pub const enum_v4l2_av1_interpolation_filter = c_uint;
pub const V4L2_AV1_TX_MODE_ONLY_4X4: c_int = 0;
pub const V4L2_AV1_TX_MODE_LARGEST: c_int = 1;
pub const V4L2_AV1_TX_MODE_SELECT: c_int = 2;
pub const enum_v4l2_av1_tx_mode = c_uint;
pub const struct_v4l2_ctrl_av1_frame = extern struct {
    tile_info: struct_v4l2_av1_tile_info = @import("std").mem.zeroes(struct_v4l2_av1_tile_info),
    quantization: struct_v4l2_av1_quantization = @import("std").mem.zeroes(struct_v4l2_av1_quantization),
    superres_denom: __u8 = 0,
    segmentation: struct_v4l2_av1_segmentation = @import("std").mem.zeroes(struct_v4l2_av1_segmentation),
    loop_filter: struct_v4l2_av1_loop_filter = @import("std").mem.zeroes(struct_v4l2_av1_loop_filter),
    cdef: struct_v4l2_av1_cdef = @import("std").mem.zeroes(struct_v4l2_av1_cdef),
    skip_mode_frame: [2]__u8 = @import("std").mem.zeroes([2]__u8),
    primary_ref_frame: __u8 = 0,
    loop_restoration: struct_v4l2_av1_loop_restoration = @import("std").mem.zeroes(struct_v4l2_av1_loop_restoration),
    global_motion: struct_v4l2_av1_global_motion = @import("std").mem.zeroes(struct_v4l2_av1_global_motion),
    flags: __u32 = 0,
    frame_type: enum_v4l2_av1_frame_type = @import("std").mem.zeroes(enum_v4l2_av1_frame_type),
    order_hint: __u32 = 0,
    upscaled_width: __u32 = 0,
    interpolation_filter: enum_v4l2_av1_interpolation_filter = @import("std").mem.zeroes(enum_v4l2_av1_interpolation_filter),
    tx_mode: enum_v4l2_av1_tx_mode = @import("std").mem.zeroes(enum_v4l2_av1_tx_mode),
    frame_width_minus_1: __u32 = 0,
    frame_height_minus_1: __u32 = 0,
    render_width_minus_1: __u16 = 0,
    render_height_minus_1: __u16 = 0,
    current_frame_id: __u32 = 0,
    buffer_removal_time: [32]__u32 = @import("std").mem.zeroes([32]__u32),
    reserved: [4]__u8 = @import("std").mem.zeroes([4]__u8),
    order_hints: [8]__u32 = @import("std").mem.zeroes([8]__u32),
    reference_frame_ts: [8]__u64 = @import("std").mem.zeroes([8]__u64),
    ref_frame_idx: [7]__s8 = @import("std").mem.zeroes([7]__s8),
    refresh_frame_flags: __u8 = 0,
};
pub const struct_v4l2_ctrl_av1_film_grain = extern struct {
    flags: __u8 = 0,
    cr_mult: __u8 = 0,
    grain_seed: __u16 = 0,
    film_grain_params_ref_idx: __u8 = 0,
    num_y_points: __u8 = 0,
    point_y_value: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    point_y_scaling: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    num_cb_points: __u8 = 0,
    point_cb_value: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    point_cb_scaling: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    num_cr_points: __u8 = 0,
    point_cr_value: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    point_cr_scaling: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    grain_scaling_minus_8: __u8 = 0,
    ar_coeff_lag: __u8 = 0,
    ar_coeffs_y_plus_128: [25]__u8 = @import("std").mem.zeroes([25]__u8),
    ar_coeffs_cb_plus_128: [25]__u8 = @import("std").mem.zeroes([25]__u8),
    ar_coeffs_cr_plus_128: [25]__u8 = @import("std").mem.zeroes([25]__u8),
    ar_coeff_shift_minus_6: __u8 = 0,
    grain_scale_shift: __u8 = 0,
    cb_mult: __u8 = 0,
    cb_luma_mult: __u8 = 0,
    cr_luma_mult: __u8 = 0,
    cb_offset: __u16 = 0,
    cr_offset: __u16 = 0,
    reserved: [4]__u8 = @import("std").mem.zeroes([4]__u8),
};
pub const V4L2_FIELD_ANY: c_int = 0;
pub const V4L2_FIELD_NONE: c_int = 1;
pub const V4L2_FIELD_TOP: c_int = 2;
pub const V4L2_FIELD_BOTTOM: c_int = 3;
pub const V4L2_FIELD_INTERLACED: c_int = 4;
pub const V4L2_FIELD_SEQ_TB: c_int = 5;
pub const V4L2_FIELD_SEQ_BT: c_int = 6;
pub const V4L2_FIELD_ALTERNATE: c_int = 7;
pub const V4L2_FIELD_INTERLACED_TB: c_int = 8;
pub const V4L2_FIELD_INTERLACED_BT: c_int = 9;
pub const enum_v4l2_field = c_uint;
pub const V4L2_BUF_TYPE_VIDEO_CAPTURE: c_int = 1;
pub const V4L2_BUF_TYPE_VIDEO_OUTPUT: c_int = 2;
pub const V4L2_BUF_TYPE_VIDEO_OVERLAY: c_int = 3;
pub const V4L2_BUF_TYPE_VBI_CAPTURE: c_int = 4;
pub const V4L2_BUF_TYPE_VBI_OUTPUT: c_int = 5;
pub const V4L2_BUF_TYPE_SLICED_VBI_CAPTURE: c_int = 6;
pub const V4L2_BUF_TYPE_SLICED_VBI_OUTPUT: c_int = 7;
pub const V4L2_BUF_TYPE_VIDEO_OUTPUT_OVERLAY: c_int = 8;
pub const V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE: c_int = 9;
pub const V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE: c_int = 10;
pub const V4L2_BUF_TYPE_SDR_CAPTURE: c_int = 11;
pub const V4L2_BUF_TYPE_SDR_OUTPUT: c_int = 12;
pub const V4L2_BUF_TYPE_META_CAPTURE: c_int = 13;
pub const V4L2_BUF_TYPE_META_OUTPUT: c_int = 14;
pub const V4L2_BUF_TYPE_PRIVATE: c_int = 128;
pub const enum_v4l2_buf_type = c_uint;
pub const V4L2_TUNER_RADIO: c_int = 1;
pub const V4L2_TUNER_ANALOG_TV: c_int = 2;
pub const V4L2_TUNER_DIGITAL_TV: c_int = 3;
pub const V4L2_TUNER_SDR: c_int = 4;
pub const V4L2_TUNER_RF: c_int = 5;
pub const enum_v4l2_tuner_type = c_uint;
pub const V4L2_MEMORY_MMAP: c_int = 1;
pub const V4L2_MEMORY_USERPTR: c_int = 2;
pub const V4L2_MEMORY_OVERLAY: c_int = 3;
pub const V4L2_MEMORY_DMABUF: c_int = 4;
pub const enum_v4l2_memory = c_uint;
pub const V4L2_COLORSPACE_DEFAULT: c_int = 0;
pub const V4L2_COLORSPACE_SMPTE170M: c_int = 1;
pub const V4L2_COLORSPACE_SMPTE240M: c_int = 2;
pub const V4L2_COLORSPACE_REC709: c_int = 3;
pub const V4L2_COLORSPACE_BT878: c_int = 4;
pub const V4L2_COLORSPACE_470_SYSTEM_M: c_int = 5;
pub const V4L2_COLORSPACE_470_SYSTEM_BG: c_int = 6;
pub const V4L2_COLORSPACE_JPEG: c_int = 7;
pub const V4L2_COLORSPACE_SRGB: c_int = 8;
pub const V4L2_COLORSPACE_OPRGB: c_int = 9;
pub const V4L2_COLORSPACE_BT2020: c_int = 10;
pub const V4L2_COLORSPACE_RAW: c_int = 11;
pub const V4L2_COLORSPACE_DCI_P3: c_int = 12;
pub const enum_v4l2_colorspace = c_uint;
pub const V4L2_XFER_FUNC_DEFAULT: c_int = 0;
pub const V4L2_XFER_FUNC_709: c_int = 1;
pub const V4L2_XFER_FUNC_SRGB: c_int = 2;
pub const V4L2_XFER_FUNC_OPRGB: c_int = 3;
pub const V4L2_XFER_FUNC_SMPTE240M: c_int = 4;
pub const V4L2_XFER_FUNC_NONE: c_int = 5;
pub const V4L2_XFER_FUNC_DCI_P3: c_int = 6;
pub const V4L2_XFER_FUNC_SMPTE2084: c_int = 7;
pub const enum_v4l2_xfer_func = c_uint;
pub const V4L2_YCBCR_ENC_DEFAULT: c_int = 0;
pub const V4L2_YCBCR_ENC_601: c_int = 1;
pub const V4L2_YCBCR_ENC_709: c_int = 2;
pub const V4L2_YCBCR_ENC_XV601: c_int = 3;
pub const V4L2_YCBCR_ENC_XV709: c_int = 4;
pub const V4L2_YCBCR_ENC_SYCC: c_int = 5;
pub const V4L2_YCBCR_ENC_BT2020: c_int = 6;
pub const V4L2_YCBCR_ENC_BT2020_CONST_LUM: c_int = 7;
pub const V4L2_YCBCR_ENC_SMPTE240M: c_int = 8;
pub const enum_v4l2_ycbcr_encoding = c_uint;
pub const V4L2_HSV_ENC_180: c_int = 128;
pub const V4L2_HSV_ENC_256: c_int = 129;
pub const enum_v4l2_hsv_encoding = c_uint;
pub const V4L2_QUANTIZATION_DEFAULT: c_int = 0;
pub const V4L2_QUANTIZATION_FULL_RANGE: c_int = 1;
pub const V4L2_QUANTIZATION_LIM_RANGE: c_int = 2;
pub const enum_v4l2_quantization = c_uint;
pub const V4L2_PRIORITY_UNSET: c_int = 0;
pub const V4L2_PRIORITY_BACKGROUND: c_int = 1;
pub const V4L2_PRIORITY_INTERACTIVE: c_int = 2;
pub const V4L2_PRIORITY_RECORD: c_int = 3;
pub const V4L2_PRIORITY_DEFAULT: c_int = 2;
pub const enum_v4l2_priority = c_uint;
pub const struct_v4l2_rect = extern struct {
    left: __s32 = 0,
    top: __s32 = 0,
    width: __u32 = 0,
    height: __u32 = 0,
};
pub const struct_v4l2_fract = extern struct {
    numerator: __u32 = 0,
    denominator: __u32 = 0,
};
pub const struct_v4l2_area = extern struct {
    width: __u32 = 0,
    height: __u32 = 0,
};
pub const struct_v4l2_capability = extern struct {
    driver: [16]__u8 = @import("std").mem.zeroes([16]__u8),
    card: [32]__u8 = @import("std").mem.zeroes([32]__u8),
    bus_info: [32]__u8 = @import("std").mem.zeroes([32]__u8),
    version: __u32 = 0,
    capabilities: __u32 = 0,
    device_caps: __u32 = 0,
    reserved: [3]__u32 = @import("std").mem.zeroes([3]__u32),
};
const union_unnamed_126 = extern union {
    ycbcr_enc: __u32,
    hsv_enc: __u32,
};
pub const struct_v4l2_pix_format = extern struct {
    width: __u32 = 0,
    height: __u32 = 0,
    pixelformat: __u32 = 0,
    field: __u32 = 0,
    bytesperline: __u32 = 0,
    sizeimage: __u32 = 0,
    colorspace: __u32 = 0,
    priv: __u32 = 0,
    flags: __u32 = 0,
    unnamed_0: union_unnamed_126 = @import("std").mem.zeroes(union_unnamed_126),
    quantization: __u32 = 0,
    xfer_func: __u32 = 0,
};
pub const struct_v4l2_fmtdesc = extern struct {
    index: __u32 = 0,
    type: __u32 = 0,
    flags: __u32 = 0,
    description: [32]__u8 = @import("std").mem.zeroes([32]__u8),
    pixelformat: __u32 = 0,
    mbus_code: __u32 = 0,
    reserved: [3]__u32 = @import("std").mem.zeroes([3]__u32),
};
pub const V4L2_FRMSIZE_TYPE_DISCRETE: c_int = 1;
pub const V4L2_FRMSIZE_TYPE_CONTINUOUS: c_int = 2;
pub const V4L2_FRMSIZE_TYPE_STEPWISE: c_int = 3;
pub const enum_v4l2_frmsizetypes = c_uint;
pub const struct_v4l2_frmsize_discrete = extern struct {
    width: __u32 = 0,
    height: __u32 = 0,
};
pub const struct_v4l2_frmsize_stepwise = extern struct {
    min_width: __u32 = 0,
    max_width: __u32 = 0,
    step_width: __u32 = 0,
    min_height: __u32 = 0,
    max_height: __u32 = 0,
    step_height: __u32 = 0,
};
const union_unnamed_127 = extern union {
    discrete: struct_v4l2_frmsize_discrete,
    stepwise: struct_v4l2_frmsize_stepwise,
};
pub const struct_v4l2_frmsizeenum = extern struct {
    index: __u32 = 0,
    pixel_format: __u32 = 0,
    type: __u32 = 0,
    unnamed_0: union_unnamed_127 = @import("std").mem.zeroes(union_unnamed_127),
    reserved: [2]__u32 = @import("std").mem.zeroes([2]__u32),
};
pub const V4L2_FRMIVAL_TYPE_DISCRETE: c_int = 1;
pub const V4L2_FRMIVAL_TYPE_CONTINUOUS: c_int = 2;
pub const V4L2_FRMIVAL_TYPE_STEPWISE: c_int = 3;
pub const enum_v4l2_frmivaltypes = c_uint;
pub const struct_v4l2_frmival_stepwise = extern struct {
    min: struct_v4l2_fract = @import("std").mem.zeroes(struct_v4l2_fract),
    max: struct_v4l2_fract = @import("std").mem.zeroes(struct_v4l2_fract),
    step: struct_v4l2_fract = @import("std").mem.zeroes(struct_v4l2_fract),
};
const union_unnamed_128 = extern union {
    discrete: struct_v4l2_fract,
    stepwise: struct_v4l2_frmival_stepwise,
};
pub const struct_v4l2_frmivalenum = extern struct {
    index: __u32 = 0,
    pixel_format: __u32 = 0,
    width: __u32 = 0,
    height: __u32 = 0,
    type: __u32 = 0,
    unnamed_0: union_unnamed_128 = @import("std").mem.zeroes(union_unnamed_128),
    reserved: [2]__u32 = @import("std").mem.zeroes([2]__u32),
};
pub const struct_v4l2_timecode = extern struct {
    type: __u32 = 0,
    flags: __u32 = 0,
    frames: __u8 = 0,
    seconds: __u8 = 0,
    minutes: __u8 = 0,
    hours: __u8 = 0,
    userbits: [4]__u8 = @import("std").mem.zeroes([4]__u8),
};
pub const struct_v4l2_jpegcompression = extern struct {
    quality: c_int = 0,
    APPn: c_int = 0,
    APP_len: c_int = 0,
    APP_data: [60]u8 = @import("std").mem.zeroes([60]u8),
    COM_len: c_int = 0,
    COM_data: [60]u8 = @import("std").mem.zeroes([60]u8),
    jpeg_markers: __u32 = 0,
};
pub const struct_v4l2_requestbuffers = extern struct {
    count: __u32 = 0,
    type: __u32 = 0,
    memory: __u32 = 0,
    capabilities: __u32 = 0,
    flags: __u8 = 0,
    reserved: [3]__u8 = @import("std").mem.zeroes([3]__u8),
};
const union_unnamed_129 = extern union {
    mem_offset: __u32,
    userptr: c_ulong,
    fd: __s32,
};
pub const struct_v4l2_plane = extern struct {
    bytesused: __u32 = 0,
    length: __u32 = 0,
    m: union_unnamed_129 = @import("std").mem.zeroes(union_unnamed_129),
    data_offset: __u32 = 0,
    reserved: [11]__u32 = @import("std").mem.zeroes([11]__u32),
};
const union_unnamed_130 = extern union {
    offset: __u32,
    userptr: c_ulong,
    planes: [*c]struct_v4l2_plane,
    fd: __s32,
};
const union_unnamed_131 = extern union {
    request_fd: __s32,
    reserved: __u32,
};
pub const struct_v4l2_buffer = extern struct {
    index: __u32 = 0,
    type: __u32 = 0,
    bytesused: __u32 = 0,
    flags: __u32 = 0,
    field: __u32 = 0,
    timestamp: struct_timeval = @import("std").mem.zeroes(struct_timeval),
    timecode: struct_v4l2_timecode = @import("std").mem.zeroes(struct_v4l2_timecode),
    sequence: __u32 = 0,
    memory: __u32 = 0,
    m: union_unnamed_130 = @import("std").mem.zeroes(union_unnamed_130),
    length: __u32 = 0,
    reserved2: __u32 = 0,
    unnamed_0: union_unnamed_131 = @import("std").mem.zeroes(union_unnamed_131),
};
pub fn v4l2_timeval_to_ns(arg_tv: [*c]const struct_timeval) callconv(.c) __u64 {
    var tv = arg_tv;
    _ = &tv;
    return (@as(__u64, @bitCast(@as(c_longlong, tv.*.tv_sec))) *% @as(c_ulonglong, 1000000000)) +% @as(__u64, @bitCast(@as(c_longlong, tv.*.tv_usec * @as(suseconds_t, 1000))));
}
pub const struct_v4l2_exportbuffer = extern struct {
    type: __u32 = 0,
    index: __u32 = 0,
    plane: __u32 = 0,
    flags: __u32 = 0,
    fd: __s32 = 0,
    reserved: [11]__u32 = @import("std").mem.zeroes([11]__u32),
};
const struct_unnamed_132 = extern struct {
    width: __u32 = 0,
    height: __u32 = 0,
    pixelformat: __u32 = 0,
    field: __u32 = 0,
    bytesperline: __u32 = 0,
    sizeimage: __u32 = 0,
    colorspace: __u32 = 0,
    priv: __u32 = 0,
};
pub const struct_v4l2_framebuffer = extern struct {
    capability: __u32 = 0,
    flags: __u32 = 0,
    base: ?*anyopaque = null,
    fmt: struct_unnamed_132 = @import("std").mem.zeroes(struct_unnamed_132),
};
pub const struct_v4l2_clip = extern struct {
    c: struct_v4l2_rect = @import("std").mem.zeroes(struct_v4l2_rect),
    next: [*c]struct_v4l2_clip = null,
};
pub const struct_v4l2_window = extern struct {
    w: struct_v4l2_rect = @import("std").mem.zeroes(struct_v4l2_rect),
    field: __u32 = 0,
    chromakey: __u32 = 0,
    clips: [*c]struct_v4l2_clip = null,
    clipcount: __u32 = 0,
    bitmap: ?*anyopaque = null,
    global_alpha: __u8 = 0,
};
pub const struct_v4l2_captureparm = extern struct {
    capability: __u32 = 0,
    capturemode: __u32 = 0,
    timeperframe: struct_v4l2_fract = @import("std").mem.zeroes(struct_v4l2_fract),
    extendedmode: __u32 = 0,
    readbuffers: __u32 = 0,
    reserved: [4]__u32 = @import("std").mem.zeroes([4]__u32),
};
pub const struct_v4l2_outputparm = extern struct {
    capability: __u32 = 0,
    outputmode: __u32 = 0,
    timeperframe: struct_v4l2_fract = @import("std").mem.zeroes(struct_v4l2_fract),
    extendedmode: __u32 = 0,
    writebuffers: __u32 = 0,
    reserved: [4]__u32 = @import("std").mem.zeroes([4]__u32),
};
pub const struct_v4l2_cropcap = extern struct {
    type: __u32 = 0,
    bounds: struct_v4l2_rect = @import("std").mem.zeroes(struct_v4l2_rect),
    defrect: struct_v4l2_rect = @import("std").mem.zeroes(struct_v4l2_rect),
    pixelaspect: struct_v4l2_fract = @import("std").mem.zeroes(struct_v4l2_fract),
};
pub const struct_v4l2_crop = extern struct {
    type: __u32 = 0,
    c: struct_v4l2_rect = @import("std").mem.zeroes(struct_v4l2_rect),
};
pub const struct_v4l2_selection = extern struct {
    type: __u32 = 0,
    target: __u32 = 0,
    flags: __u32 = 0,
    r: struct_v4l2_rect = @import("std").mem.zeroes(struct_v4l2_rect),
    reserved: [9]__u32 = @import("std").mem.zeroes([9]__u32),
};
pub const v4l2_std_id = __u64;
pub const struct_v4l2_standard = extern struct {
    index: __u32 = 0,
    id: v4l2_std_id = 0,
    name: [24]__u8 = @import("std").mem.zeroes([24]__u8),
    frameperiod: struct_v4l2_fract = @import("std").mem.zeroes(struct_v4l2_fract),
    framelines: __u32 = 0,
    reserved: [4]__u32 = @import("std").mem.zeroes([4]__u32),
};
pub const struct_v4l2_bt_timings = extern struct {
    width: __u32 align(1) = 0,
    height: __u32 align(1) = 0,
    interlaced: __u32 align(1) = 0,
    polarities: __u32 align(1) = 0,
    pixelclock: __u64 align(1) = 0,
    hfrontporch: __u32 align(1) = 0,
    hsync: __u32 align(1) = 0,
    hbackporch: __u32 align(1) = 0,
    vfrontporch: __u32 align(1) = 0,
    vsync: __u32 align(1) = 0,
    vbackporch: __u32 align(1) = 0,
    il_vfrontporch: __u32 align(1) = 0,
    il_vsync: __u32 align(1) = 0,
    il_vbackporch: __u32 align(1) = 0,
    standards: __u32 align(1) = 0,
    flags: __u32 align(1) = 0,
    picture_aspect: struct_v4l2_fract align(1) = @import("std").mem.zeroes(struct_v4l2_fract),
    cea861_vic: __u8 = 0,
    hdmi_vic: __u8 = 0,
    reserved: [46]__u8 = @import("std").mem.zeroes([46]__u8),
};
const union_unnamed_133 = extern union {
    bt: struct_v4l2_bt_timings,
    reserved: [32]__u32,
};
pub const struct_v4l2_dv_timings = extern struct {
    type: __u32 align(1) = 0,
    unnamed_0: union_unnamed_133 align(1) = @import("std").mem.zeroes(union_unnamed_133),
};
pub const struct_v4l2_enum_dv_timings = extern struct {
    index: __u32 = 0,
    pad: __u32 = 0,
    reserved: [2]__u32 = @import("std").mem.zeroes([2]__u32),
    timings: struct_v4l2_dv_timings = @import("std").mem.zeroes(struct_v4l2_dv_timings),
};
pub const struct_v4l2_bt_timings_cap = extern struct {
    min_width: __u32 align(1) = 0,
    max_width: __u32 align(1) = 0,
    min_height: __u32 align(1) = 0,
    max_height: __u32 align(1) = 0,
    min_pixelclock: __u64 align(1) = 0,
    max_pixelclock: __u64 align(1) = 0,
    standards: __u32 align(1) = 0,
    capabilities: __u32 align(1) = 0,
    reserved: [16]__u32 align(1) = @import("std").mem.zeroes([16]__u32),
};
const union_unnamed_134 = extern union {
    bt: struct_v4l2_bt_timings_cap,
    raw_data: [32]__u32,
};
pub const struct_v4l2_dv_timings_cap = extern struct {
    type: __u32 = 0,
    pad: __u32 = 0,
    reserved: [2]__u32 = @import("std").mem.zeroes([2]__u32),
    unnamed_0: union_unnamed_134 = @import("std").mem.zeroes(union_unnamed_134),
};
pub const struct_v4l2_input = extern struct {
    index: __u32 = 0,
    name: [32]__u8 = @import("std").mem.zeroes([32]__u8),
    type: __u32 = 0,
    audioset: __u32 = 0,
    tuner: __u32 = 0,
    std: v4l2_std_id = 0,
    status: __u32 = 0,
    capabilities: __u32 = 0,
    reserved: [3]__u32 = @import("std").mem.zeroes([3]__u32),
};
pub const struct_v4l2_output = extern struct {
    index: __u32 = 0,
    name: [32]__u8 = @import("std").mem.zeroes([32]__u8),
    type: __u32 = 0,
    audioset: __u32 = 0,
    modulator: __u32 = 0,
    std: v4l2_std_id = 0,
    capabilities: __u32 = 0,
    reserved: [3]__u32 = @import("std").mem.zeroes([3]__u32),
};
pub const struct_v4l2_control = extern struct {
    id: __u32 = 0,
    value: __s32 = 0,
};
const union_unnamed_135 = extern union {
    value: __s32 align(1),
    value64: __s64 align(1),
    string: [*c]u8 align(1),
    p_u8: [*c]__u8 align(1),
    p_u16: [*c]__u16 align(1),
    p_u32: [*c]__u32 align(1),
    p_s32: [*c]__s32 align(1),
    p_s64: [*c]__s64 align(1),
    p_area: [*c]struct_v4l2_area align(1),
    p_rect: [*c]struct_v4l2_rect align(1),
    p_h264_sps: [*c]struct_v4l2_ctrl_h264_sps align(1),
    p_h264_pps: [*c]struct_v4l2_ctrl_h264_pps align(1),
    p_h264_scaling_matrix: [*c]struct_v4l2_ctrl_h264_scaling_matrix align(1),
    p_h264_pred_weights: [*c]struct_v4l2_ctrl_h264_pred_weights align(1),
    p_h264_slice_params: [*c]struct_v4l2_ctrl_h264_slice_params align(1),
    p_h264_decode_params: [*c]struct_v4l2_ctrl_h264_decode_params align(1),
    p_fwht_params: [*c]struct_v4l2_ctrl_fwht_params align(1),
    p_vp8_frame: [*c]struct_v4l2_ctrl_vp8_frame align(1),
    p_mpeg2_sequence: [*c]struct_v4l2_ctrl_mpeg2_sequence align(1),
    p_mpeg2_picture: [*c]struct_v4l2_ctrl_mpeg2_picture align(1),
    p_mpeg2_quantisation: [*c]struct_v4l2_ctrl_mpeg2_quantisation align(1),
    p_vp9_compressed_hdr_probs: [*c]struct_v4l2_ctrl_vp9_compressed_hdr align(1),
    p_vp9_frame: [*c]struct_v4l2_ctrl_vp9_frame align(1),
    p_hevc_sps: [*c]struct_v4l2_ctrl_hevc_sps align(1),
    p_hevc_pps: [*c]struct_v4l2_ctrl_hevc_pps align(1),
    p_hevc_slice_params: [*c]struct_v4l2_ctrl_hevc_slice_params align(1),
    p_hevc_scaling_matrix: [*c]struct_v4l2_ctrl_hevc_scaling_matrix align(1),
    p_hevc_decode_params: [*c]struct_v4l2_ctrl_hevc_decode_params align(1),
    p_av1_sequence: [*c]struct_v4l2_ctrl_av1_sequence align(1),
    p_av1_tile_group_entry: [*c]struct_v4l2_ctrl_av1_tile_group_entry align(1),
    p_av1_frame: [*c]struct_v4l2_ctrl_av1_frame align(1),
    p_av1_film_grain: [*c]struct_v4l2_ctrl_av1_film_grain align(1),
    p_hdr10_cll_info: [*c]struct_v4l2_ctrl_hdr10_cll_info align(1),
    p_hdr10_mastering_display: [*c]struct_v4l2_ctrl_hdr10_mastering_display align(1),
    ptr: ?*anyopaque align(1),
};
pub const struct_v4l2_ext_control = extern struct {
    id: __u32 align(1) = 0,
    size: __u32 align(1) = 0,
    reserved2: [1]__u32 align(1) = @import("std").mem.zeroes([1]__u32),
    unnamed_0: union_unnamed_135 = @import("std").mem.zeroes(union_unnamed_135),
};
const union_unnamed_136 = extern union {
    ctrl_class: __u32,
    which: __u32,
};
pub const struct_v4l2_ext_controls = extern struct {
    unnamed_0: union_unnamed_136 = @import("std").mem.zeroes(union_unnamed_136),
    count: __u32 = 0,
    error_idx: __u32 = 0,
    request_fd: __s32 = 0,
    reserved: [1]__u32 = @import("std").mem.zeroes([1]__u32),
    controls: [*c]struct_v4l2_ext_control = null,
};
pub const V4L2_CTRL_TYPE_INTEGER: c_int = 1;
pub const V4L2_CTRL_TYPE_BOOLEAN: c_int = 2;
pub const V4L2_CTRL_TYPE_MENU: c_int = 3;
pub const V4L2_CTRL_TYPE_BUTTON: c_int = 4;
pub const V4L2_CTRL_TYPE_INTEGER64: c_int = 5;
pub const V4L2_CTRL_TYPE_CTRL_CLASS: c_int = 6;
pub const V4L2_CTRL_TYPE_STRING: c_int = 7;
pub const V4L2_CTRL_TYPE_BITMASK: c_int = 8;
pub const V4L2_CTRL_TYPE_INTEGER_MENU: c_int = 9;
pub const V4L2_CTRL_COMPOUND_TYPES: c_int = 256;
pub const V4L2_CTRL_TYPE_U8: c_int = 256;
pub const V4L2_CTRL_TYPE_U16: c_int = 257;
pub const V4L2_CTRL_TYPE_U32: c_int = 258;
pub const V4L2_CTRL_TYPE_AREA: c_int = 262;
pub const V4L2_CTRL_TYPE_RECT: c_int = 263;
pub const V4L2_CTRL_TYPE_HDR10_CLL_INFO: c_int = 272;
pub const V4L2_CTRL_TYPE_HDR10_MASTERING_DISPLAY: c_int = 273;
pub const V4L2_CTRL_TYPE_H264_SPS: c_int = 512;
pub const V4L2_CTRL_TYPE_H264_PPS: c_int = 513;
pub const V4L2_CTRL_TYPE_H264_SCALING_MATRIX: c_int = 514;
pub const V4L2_CTRL_TYPE_H264_SLICE_PARAMS: c_int = 515;
pub const V4L2_CTRL_TYPE_H264_DECODE_PARAMS: c_int = 516;
pub const V4L2_CTRL_TYPE_H264_PRED_WEIGHTS: c_int = 517;
pub const V4L2_CTRL_TYPE_FWHT_PARAMS: c_int = 544;
pub const V4L2_CTRL_TYPE_VP8_FRAME: c_int = 576;
pub const V4L2_CTRL_TYPE_MPEG2_QUANTISATION: c_int = 592;
pub const V4L2_CTRL_TYPE_MPEG2_SEQUENCE: c_int = 593;
pub const V4L2_CTRL_TYPE_MPEG2_PICTURE: c_int = 594;
pub const V4L2_CTRL_TYPE_VP9_COMPRESSED_HDR: c_int = 608;
pub const V4L2_CTRL_TYPE_VP9_FRAME: c_int = 609;
pub const V4L2_CTRL_TYPE_HEVC_SPS: c_int = 624;
pub const V4L2_CTRL_TYPE_HEVC_PPS: c_int = 625;
pub const V4L2_CTRL_TYPE_HEVC_SLICE_PARAMS: c_int = 626;
pub const V4L2_CTRL_TYPE_HEVC_SCALING_MATRIX: c_int = 627;
pub const V4L2_CTRL_TYPE_HEVC_DECODE_PARAMS: c_int = 628;
pub const V4L2_CTRL_TYPE_AV1_SEQUENCE: c_int = 640;
pub const V4L2_CTRL_TYPE_AV1_TILE_GROUP_ENTRY: c_int = 641;
pub const V4L2_CTRL_TYPE_AV1_FRAME: c_int = 642;
pub const V4L2_CTRL_TYPE_AV1_FILM_GRAIN: c_int = 643;
pub const enum_v4l2_ctrl_type = c_uint;
pub const struct_v4l2_queryctrl = extern struct {
    id: __u32 = 0,
    type: __u32 = 0,
    name: [32]__u8 = @import("std").mem.zeroes([32]__u8),
    minimum: __s32 = 0,
    maximum: __s32 = 0,
    step: __s32 = 0,
    default_value: __s32 = 0,
    flags: __u32 = 0,
    reserved: [2]__u32 = @import("std").mem.zeroes([2]__u32),
};
pub const struct_v4l2_query_ext_ctrl = extern struct {
    id: __u32 = 0,
    type: __u32 = 0,
    name: [32]u8 = @import("std").mem.zeroes([32]u8),
    minimum: __s64 = 0,
    maximum: __s64 = 0,
    step: __u64 = 0,
    default_value: __s64 = 0,
    flags: __u32 = 0,
    elem_size: __u32 = 0,
    elems: __u32 = 0,
    nr_of_dims: __u32 = 0,
    dims: [4]__u32 = @import("std").mem.zeroes([4]__u32),
    reserved: [32]__u32 = @import("std").mem.zeroes([32]__u32),
};
const union_unnamed_137 = extern union {
    name: [32]__u8,
    value: __s64,
};
pub const struct_v4l2_querymenu = extern struct {
    id: __u32 align(1) = 0,
    index: __u32 align(1) = 0,
    unnamed_0: union_unnamed_137 align(1) = @import("std").mem.zeroes(union_unnamed_137),
    reserved: __u32 align(1) = 0,
};
pub const struct_v4l2_tuner = extern struct {
    index: __u32 = 0,
    name: [32]__u8 = @import("std").mem.zeroes([32]__u8),
    type: __u32 = 0,
    capability: __u32 = 0,
    rangelow: __u32 = 0,
    rangehigh: __u32 = 0,
    rxsubchans: __u32 = 0,
    audmode: __u32 = 0,
    signal: __s32 = 0,
    afc: __s32 = 0,
    reserved: [4]__u32 = @import("std").mem.zeroes([4]__u32),
};
pub const struct_v4l2_modulator = extern struct {
    index: __u32 = 0,
    name: [32]__u8 = @import("std").mem.zeroes([32]__u8),
    capability: __u32 = 0,
    rangelow: __u32 = 0,
    rangehigh: __u32 = 0,
    txsubchans: __u32 = 0,
    type: __u32 = 0,
    reserved: [3]__u32 = @import("std").mem.zeroes([3]__u32),
};
pub const struct_v4l2_frequency = extern struct {
    tuner: __u32 = 0,
    type: __u32 = 0,
    frequency: __u32 = 0,
    reserved: [8]__u32 = @import("std").mem.zeroes([8]__u32),
};
pub const struct_v4l2_frequency_band = extern struct {
    tuner: __u32 = 0,
    type: __u32 = 0,
    index: __u32 = 0,
    capability: __u32 = 0,
    rangelow: __u32 = 0,
    rangehigh: __u32 = 0,
    modulation: __u32 = 0,
    reserved: [9]__u32 = @import("std").mem.zeroes([9]__u32),
};
pub const struct_v4l2_hw_freq_seek = extern struct {
    tuner: __u32 = 0,
    type: __u32 = 0,
    seek_upward: __u32 = 0,
    wrap_around: __u32 = 0,
    spacing: __u32 = 0,
    rangelow: __u32 = 0,
    rangehigh: __u32 = 0,
    reserved: [5]__u32 = @import("std").mem.zeroes([5]__u32),
};
pub const struct_v4l2_rds_data = extern struct {
    lsb: __u8 = 0,
    msb: __u8 = 0,
    block: __u8 = 0,
};
pub const struct_v4l2_audio = extern struct {
    index: __u32 = 0,
    name: [32]__u8 = @import("std").mem.zeroes([32]__u8),
    capability: __u32 = 0,
    mode: __u32 = 0,
    reserved: [2]__u32 = @import("std").mem.zeroes([2]__u32),
};
pub const struct_v4l2_audioout = extern struct {
    index: __u32 = 0,
    name: [32]__u8 = @import("std").mem.zeroes([32]__u8),
    capability: __u32 = 0,
    mode: __u32 = 0,
    reserved: [2]__u32 = @import("std").mem.zeroes([2]__u32),
};
pub const struct_v4l2_enc_idx_entry = extern struct {
    offset: __u64 = 0,
    pts: __u64 = 0,
    length: __u32 = 0,
    flags: __u32 = 0,
    reserved: [2]__u32 = @import("std").mem.zeroes([2]__u32),
};
pub const struct_v4l2_enc_idx = extern struct {
    entries: __u32 = 0,
    entries_cap: __u32 = 0,
    reserved: [4]__u32 = @import("std").mem.zeroes([4]__u32),
    entry: [64]struct_v4l2_enc_idx_entry = @import("std").mem.zeroes([64]struct_v4l2_enc_idx_entry),
};
const struct_unnamed_139 = extern struct {
    data: [8]__u32 = @import("std").mem.zeroes([8]__u32),
};
const union_unnamed_138 = extern union {
    raw: struct_unnamed_139,
};
pub const struct_v4l2_encoder_cmd = extern struct {
    cmd: __u32 = 0,
    flags: __u32 = 0,
    unnamed_0: union_unnamed_138 = @import("std").mem.zeroes(union_unnamed_138),
};
const struct_unnamed_141 = extern struct {
    pts: __u64 = 0,
};
const struct_unnamed_142 = extern struct {
    speed: __s32 = 0,
    format: __u32 = 0,
};
const struct_unnamed_143 = extern struct {
    data: [16]__u32 = @import("std").mem.zeroes([16]__u32),
};
const union_unnamed_140 = extern union {
    stop: struct_unnamed_141,
    start: struct_unnamed_142,
    raw: struct_unnamed_143,
};
pub const struct_v4l2_decoder_cmd = extern struct {
    cmd: __u32 = 0,
    flags: __u32 = 0,
    unnamed_0: union_unnamed_140 = @import("std").mem.zeroes(union_unnamed_140),
};
pub const struct_v4l2_vbi_format = extern struct {
    sampling_rate: __u32 = 0,
    offset: __u32 = 0,
    samples_per_line: __u32 = 0,
    sample_format: __u32 = 0,
    start: [2]__s32 = @import("std").mem.zeroes([2]__s32),
    count: [2]__u32 = @import("std").mem.zeroes([2]__u32),
    flags: __u32 = 0,
    reserved: [2]__u32 = @import("std").mem.zeroes([2]__u32),
};
pub const struct_v4l2_sliced_vbi_format = extern struct {
    service_set: __u16 = 0,
    service_lines: [2][24]__u16 = @import("std").mem.zeroes([2][24]__u16),
    io_size: __u32 = 0,
    reserved: [2]__u32 = @import("std").mem.zeroes([2]__u32),
};
pub const struct_v4l2_sliced_vbi_cap = extern struct {
    service_set: __u16 = 0,
    service_lines: [2][24]__u16 = @import("std").mem.zeroes([2][24]__u16),
    type: __u32 = 0,
    reserved: [3]__u32 = @import("std").mem.zeroes([3]__u32),
};
pub const struct_v4l2_sliced_vbi_data = extern struct {
    id: __u32 = 0,
    field: __u32 = 0,
    line: __u32 = 0,
    reserved: __u32 = 0,
    data: [48]__u8 = @import("std").mem.zeroes([48]__u8),
};
pub const struct_v4l2_mpeg_vbi_itv0_line = extern struct {
    id: __u8 = 0,
    data: [42]__u8 = @import("std").mem.zeroes([42]__u8),
};
pub const struct_v4l2_mpeg_vbi_itv0 = extern struct {
    linemask: [2]__le32 align(1) = @import("std").mem.zeroes([2]__le32),
    line: [35]struct_v4l2_mpeg_vbi_itv0_line = @import("std").mem.zeroes([35]struct_v4l2_mpeg_vbi_itv0_line),
};
pub const struct_v4l2_mpeg_vbi_ITV0 = extern struct {
    line: [36]struct_v4l2_mpeg_vbi_itv0_line = @import("std").mem.zeroes([36]struct_v4l2_mpeg_vbi_itv0_line),
};
const union_unnamed_144 = extern union {
    itv0: struct_v4l2_mpeg_vbi_itv0,
    ITV0: struct_v4l2_mpeg_vbi_ITV0,
};
pub const struct_v4l2_mpeg_vbi_fmt_ivtv = extern struct {
    magic: [4]__u8 = @import("std").mem.zeroes([4]__u8),
    unnamed_0: union_unnamed_144 = @import("std").mem.zeroes(union_unnamed_144),
};
pub const struct_v4l2_plane_pix_format = extern struct {
    sizeimage: __u32 align(1) = 0,
    bytesperline: __u32 align(1) = 0,
    reserved: [6]__u16 align(1) = @import("std").mem.zeroes([6]__u16),
};
const union_unnamed_145 = extern union {
    ycbcr_enc: __u8,
    hsv_enc: __u8,
};
pub const struct_v4l2_pix_format_mplane = extern struct {
    width: __u32 align(1) = 0,
    height: __u32 align(1) = 0,
    pixelformat: __u32 align(1) = 0,
    field: __u32 align(1) = 0,
    colorspace: __u32 align(1) = 0,
    plane_fmt: [8]struct_v4l2_plane_pix_format = @import("std").mem.zeroes([8]struct_v4l2_plane_pix_format),
    num_planes: __u8 = 0,
    flags: __u8 = 0,
    unnamed_0: union_unnamed_145 = @import("std").mem.zeroes(union_unnamed_145),
    quantization: __u8 = 0,
    xfer_func: __u8 = 0,
    reserved: [7]__u8 = @import("std").mem.zeroes([7]__u8),
};
pub const struct_v4l2_sdr_format = extern struct {
    pixelformat: __u32 align(1) = 0,
    buffersize: __u32 align(1) = 0,
    reserved: [24]__u8 = @import("std").mem.zeroes([24]__u8),
};
pub const struct_v4l2_meta_format = extern struct {
    dataformat: __u32 align(1) = 0,
    buffersize: __u32 align(1) = 0,
    width: __u32 align(1) = 0,
    height: __u32 align(1) = 0,
    bytesperline: __u32 align(1) = 0,
};
const union_unnamed_146 = extern union {
    pix: struct_v4l2_pix_format,
    pix_mp: struct_v4l2_pix_format_mplane,
    win: struct_v4l2_window,
    vbi: struct_v4l2_vbi_format,
    sliced: struct_v4l2_sliced_vbi_format,
    sdr: struct_v4l2_sdr_format,
    meta: struct_v4l2_meta_format,
    raw_data: [200]__u8,
};
pub const struct_v4l2_format = extern struct {
    type: __u32 = 0,
    fmt: union_unnamed_146 = @import("std").mem.zeroes(union_unnamed_146),
};
const union_unnamed_147 = extern union {
    capture: struct_v4l2_captureparm,
    output: struct_v4l2_outputparm,
    raw_data: [200]__u8,
};
pub const struct_v4l2_streamparm = extern struct {
    type: __u32 = 0,
    parm: union_unnamed_147 = @import("std").mem.zeroes(union_unnamed_147),
};
pub const struct_v4l2_event_vsync = extern struct {
    field: __u8 = 0,
};
const union_unnamed_148 = extern union {
    value: __s32,
    value64: __s64,
};
pub const struct_v4l2_event_ctrl = extern struct {
    changes: __u32 = 0,
    type: __u32 = 0,
    unnamed_0: union_unnamed_148 = @import("std").mem.zeroes(union_unnamed_148),
    flags: __u32 = 0,
    minimum: __s32 = 0,
    maximum: __s32 = 0,
    step: __s32 = 0,
    default_value: __s32 = 0,
};
pub const struct_v4l2_event_frame_sync = extern struct {
    frame_sequence: __u32 = 0,
};
pub const struct_v4l2_event_src_change = extern struct {
    changes: __u32 = 0,
};
pub const struct_v4l2_event_motion_det = extern struct {
    flags: __u32 = 0,
    frame_sequence: __u32 = 0,
    region_mask: __u32 = 0,
};
const union_unnamed_149 = extern union {
    vsync: struct_v4l2_event_vsync,
    ctrl: struct_v4l2_event_ctrl,
    frame_sync: struct_v4l2_event_frame_sync,
    src_change: struct_v4l2_event_src_change,
    motion_det: struct_v4l2_event_motion_det,
    data: [64]__u8,
}; // /home/vrtx/.cache/zig/p/N-V-__8AAGj1kADNKR3kIMkI-RvE6UkaNrKlurT7G_Zf9vDi/include/linux/videodev2.h:2525:20: warning: struct demoted to opaque type - has opaque field
pub const struct_v4l2_event = opaque {};
pub const struct_v4l2_event_subscription = extern struct {
    type: __u32 = 0,
    id: __u32 = 0,
    flags: __u32 = 0,
    reserved: [5]__u32 = @import("std").mem.zeroes([5]__u32),
};
const union_unnamed_150 = extern union {
    addr: __u32,
    name: [32]u8,
};
pub const struct_v4l2_dbg_match = extern struct {
    type: __u32 align(1) = 0,
    unnamed_0: union_unnamed_150 align(1) = @import("std").mem.zeroes(union_unnamed_150),
};
pub const struct_v4l2_dbg_register = extern struct {
    match: struct_v4l2_dbg_match align(1) = @import("std").mem.zeroes(struct_v4l2_dbg_match),
    size: __u32 align(1) = 0,
    reg: __u64 align(1) = 0,
    val: __u64 align(1) = 0,
};
pub const struct_v4l2_dbg_chip_info = extern struct {
    match: struct_v4l2_dbg_match align(1) = @import("std").mem.zeroes(struct_v4l2_dbg_match),
    name: [32]u8 = @import("std").mem.zeroes([32]u8),
    flags: __u32 align(1) = 0,
    reserved: [32]__u32 align(1) = @import("std").mem.zeroes([32]__u32),
};
pub const struct_v4l2_create_buffers = extern struct {
    index: __u32 = 0,
    count: __u32 = 0,
    memory: __u32 = 0,
    format: struct_v4l2_format = @import("std").mem.zeroes(struct_v4l2_format),
    capabilities: __u32 = 0,
    flags: __u32 = 0,
    max_num_buffers: __u32 = 0,
    reserved: [5]__u32 = @import("std").mem.zeroes([5]__u32),
};
pub const struct_v4l2_remove_buffers = extern struct {
    index: __u32 = 0,
    count: __u32 = 0,
    type: __u32 = 0,
    reserved: [13]__u32 = @import("std").mem.zeroes([13]__u32),
};
pub const register_t = c_long;
pub const u_int64_t = c_ulong;
pub const mode_t = c_uint;
pub const nlink_t = c_ulong;
pub const ino_t = c_ulong;
pub const dev_t = c_ulong;
pub const blksize_t = c_long;
pub const blkcnt_t = c_long;
pub const fsblkcnt_t = c_ulong;
pub const fsfilcnt_t = c_ulong;
pub const timer_t = ?*anyopaque;
pub const clockid_t = c_int;
pub const clock_t = c_long;
pub const pid_t = c_int;
pub const id_t = c_uint;
pub const uid_t = c_uint;
pub const gid_t = c_uint;
pub const key_t = c_int;
pub const useconds_t = c_uint;
pub const struct___pthread = opaque {};
pub const pthread_t = ?*struct___pthread;
pub const pthread_once_t = c_int;
pub const pthread_key_t = c_uint;
pub const pthread_spinlock_t = c_int;
pub const pthread_mutexattr_t = extern struct {
    __attr: c_uint = 0,
};
pub const pthread_condattr_t = extern struct {
    __attr: c_uint = 0,
};
pub const pthread_barrierattr_t = extern struct {
    __attr: c_uint = 0,
};
pub const pthread_rwlockattr_t = extern struct {
    __attr: [2]c_uint = @import("std").mem.zeroes([2]c_uint),
};
const union_unnamed_151 = extern union {
    __i: [14]c_int,
    __vi: [14]c_int,
    __s: [7]c_ulong,
};
pub const pthread_attr_t = extern struct {
    __u: union_unnamed_151 = @import("std").mem.zeroes(union_unnamed_151),
};
const union_unnamed_152 = extern union {
    __i: [10]c_int,
    __vi: [10]c_int,
    __p: [5]?*volatile anyopaque,
};
pub const pthread_mutex_t = extern struct {
    __u: union_unnamed_152 = @import("std").mem.zeroes(union_unnamed_152),
};
const union_unnamed_153 = extern union {
    __i: [12]c_int,
    __vi: [12]c_int,
    __p: [6]?*anyopaque,
};
pub const pthread_cond_t = extern struct {
    __u: union_unnamed_153 = @import("std").mem.zeroes(union_unnamed_153),
};
const union_unnamed_154 = extern union {
    __i: [14]c_int,
    __vi: [14]c_int,
    __p: [7]?*anyopaque,
};
pub const pthread_rwlock_t = extern struct {
    __u: union_unnamed_154 = @import("std").mem.zeroes(union_unnamed_154),
};
const union_unnamed_155 = extern union {
    __i: [8]c_int,
    __vi: [8]c_int,
    __p: [4]?*anyopaque,
};
pub const pthread_barrier_t = extern struct {
    __u: union_unnamed_155 = @import("std").mem.zeroes(union_unnamed_155),
};
pub const u_int8_t = u8;
pub const u_int16_t = c_ushort;
pub const u_int32_t = c_uint;
pub const caddr_t = [*c]u8;
pub const u_char = u8;
pub const u_short = c_ushort;
pub const ushort = c_ushort;
pub const u_int = c_uint;
pub const uint = c_uint;
pub const u_long = c_ulong;
pub const ulong = c_ulong;
pub const quad_t = c_longlong;
pub const u_quad_t = c_ulonglong;
pub fn __bswap16(arg___x: u16) callconv(.c) u16 {
    var __x = arg___x;
    _ = &__x;
    return @bitCast(@as(c_short, @truncate((@as(c_int, __x) << @intCast(8)) | (@as(c_int, __x) >> @intCast(8)))));
}
pub fn __bswap32(arg___x: u32) callconv(.c) u32 {
    var __x = arg___x;
    _ = &__x;
    return (((__x >> @intCast(24)) | ((__x >> @intCast(8)) & @as(u32, 65280))) | ((__x << @intCast(8)) & @as(u32, 16711680))) | (__x << @intCast(24));
}
pub fn __bswap64(arg___x: u64) callconv(.c) u64 {
    var __x = arg___x;
    _ = &__x;
    return @truncate(((@as(c_ulonglong, __bswap32(@truncate(__x))) +% @as(c_ulonglong, 0)) << @intCast(32)) | @as(c_ulonglong, __bswap32(@truncate(__x >> @intCast(32)))));
}
pub const struct_flock = extern struct {
    l_type: c_short = 0,
    l_whence: c_short = 0,
    l_start: off_t = 0,
    l_len: off_t = 0,
    l_pid: pid_t = 0,
};
pub extern fn creat([*c]const u8, mode_t) c_int;
pub extern fn fcntl(c_int, c_int, ...) c_int;
pub extern fn open([*c]const u8, c_int, ...) c_int;
pub extern fn openat(c_int, [*c]const u8, c_int, ...) c_int;
pub extern fn posix_fadvise(c_int, off_t, off_t, c_int) c_int;
pub extern fn posix_fallocate(c_int, off_t, off_t) c_int;
pub extern fn lockf(c_int, c_int, off_t) c_int;
pub const __EPOLL_DUMMY: c_int = 0;
pub const enum_EPOLL_EVENTS = c_uint;
pub const union_epoll_data = extern union {
    ptr: ?*anyopaque,
    fd: c_int,
    u32: u32,
    u64: u64,
};
pub const epoll_data_t = union_epoll_data;
pub const struct_epoll_event = extern struct {
    events: u32 align(1) = 0,
    data: epoll_data_t align(1) = @import("std").mem.zeroes(epoll_data_t),
};
pub extern fn epoll_create(c_int) c_int;
pub extern fn epoll_create1(c_int) c_int;
pub extern fn epoll_ctl(c_int, c_int, c_int, [*c]struct_epoll_event) c_int;
pub extern fn epoll_wait(c_int, [*c]struct_epoll_event, c_int, c_int) c_int;
pub extern fn epoll_pwait(c_int, [*c]struct_epoll_event, c_int, c_int, [*c]const sigset_t) c_int;
pub const __jmp_buf = [8]c_ulong;
pub const struct___jmp_buf_tag = extern struct {
    __jb: __jmp_buf = @import("std").mem.zeroes(__jmp_buf),
    __fl: c_ulong = 0,
    __ss: [16]c_ulong = @import("std").mem.zeroes([16]c_ulong),
    pub const sigsetjmp = __root.sigsetjmp;
    pub const siglongjmp = __root.siglongjmp;
    pub const _setjmp = __root._setjmp;
    pub const _longjmp = __root._longjmp;
    pub const setjmp = __root.setjmp;
    pub const longjmp = __root.longjmp;
};
pub const jmp_buf = [1]struct___jmp_buf_tag;
pub const sigjmp_buf = jmp_buf;
pub extern fn sigsetjmp([*c]struct___jmp_buf_tag, c_int) c_int;
pub extern fn siglongjmp([*c]struct___jmp_buf_tag, c_int) noreturn;
pub extern fn _setjmp([*c]struct___jmp_buf_tag) c_int;
pub extern fn _longjmp([*c]struct___jmp_buf_tag, c_int) noreturn;
pub extern fn setjmp([*c]struct___jmp_buf_tag) c_int;
pub extern fn longjmp([*c]struct___jmp_buf_tag, c_int) noreturn;

pub const __VERSION__ = "Aro aro-zig";
pub const __Aro__ = "";
pub const __STDC__ = @as(c_int, 1);
pub const __STDC_HOSTED__ = @as(c_int, 1);
pub const __STDC_UTF_16__ = @as(c_int, 1);
pub const __STDC_UTF_32__ = @as(c_int, 1);
pub const __STDC_EMBED_NOT_FOUND__ = @as(c_int, 0);
pub const __STDC_EMBED_FOUND__ = @as(c_int, 1);
pub const __STDC_EMBED_EMPTY__ = @as(c_int, 2);
pub const __STDC_VERSION__ = @as(c_long, 201710);
pub const __GNUC__ = @as(c_int, 7);
pub const __GNUC_MINOR__ = @as(c_int, 1);
pub const __GNUC_PATCHLEVEL__ = @as(c_int, 0);
pub const __ARO_EMULATE_CLANG__ = @as(c_int, 1);
pub const __ARO_EMULATE_GCC__ = @as(c_int, 2);
pub const __ARO_EMULATE_MSVC__ = @as(c_int, 3);
pub const __ARO_EMULATE__ = __ARO_EMULATE_GCC__;
pub inline fn __building_module(x: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &x;
    return @as(c_int, 0);
}
pub const linux = @as(c_int, 1);
pub const __linux = @as(c_int, 1);
pub const __linux__ = @as(c_int, 1);
pub const unix = @as(c_int, 1);
pub const __unix = @as(c_int, 1);
pub const __unix__ = @as(c_int, 1);
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined identifier `address_space`"); // <builtin>:32:9
pub const __seg_fs = @compileError("unable to translate macro: undefined identifier `address_space`"); // <builtin>:33:9
pub const __LAHF_SAHF__ = @as(c_int, 1);
pub const __AES__ = @as(c_int, 1);
pub const __VAES__ = @as(c_int, 1);
pub const __PCLMUL__ = @as(c_int, 1);
pub const __VPCLMULQDQ__ = @as(c_int, 1);
pub const __LZCNT__ = @as(c_int, 1);
pub const __RDRND__ = @as(c_int, 1);
pub const __FSGSBASE__ = @as(c_int, 1);
pub const __BMI__ = @as(c_int, 1);
pub const __BMI2__ = @as(c_int, 1);
pub const __POPCNT__ = @as(c_int, 1);
pub const __PRFCHW__ = @as(c_int, 1);
pub const __RDSEED__ = @as(c_int, 1);
pub const __ADX__ = @as(c_int, 1);
pub const __MWAITX__ = @as(c_int, 1);
pub const __MOVBE__ = @as(c_int, 1);
pub const __SSE4A__ = @as(c_int, 1);
pub const __FMA__ = @as(c_int, 1);
pub const __F16C__ = @as(c_int, 1);
pub const __GFNI__ = @as(c_int, 1);
pub const __EVEX512__ = @as(c_int, 1);
pub const __AVX512CD__ = @as(c_int, 1);
pub const __AVX512VPOPCNTDQ__ = @as(c_int, 1);
pub const __AVX512VNNI__ = @as(c_int, 1);
pub const __AVX512BF16__ = @as(c_int, 1);
pub const __AVX512DQ__ = @as(c_int, 1);
pub const __AVX512BITALG__ = @as(c_int, 1);
pub const __AVX512BW__ = @as(c_int, 1);
pub const __AVX512VL__ = @as(c_int, 1);
pub const __EVEX256__ = @as(c_int, 1);
pub const __AVX512VBMI__ = @as(c_int, 1);
pub const __AVX512VBMI2__ = @as(c_int, 1);
pub const __AVX512IFMA__ = @as(c_int, 1);
pub const __SHA__ = @as(c_int, 1);
pub const __FXSR__ = @as(c_int, 1);
pub const __XSAVE__ = @as(c_int, 1);
pub const __XSAVEOPT__ = @as(c_int, 1);
pub const __XSAVEC__ = @as(c_int, 1);
pub const __XSAVES__ = @as(c_int, 1);
pub const __PKU__ = @as(c_int, 1);
pub const __CLFLUSHOPT__ = @as(c_int, 1);
pub const __CLWB__ = @as(c_int, 1);
pub const __WBNOINVD__ = @as(c_int, 1);
pub const __SHSTK__ = @as(c_int, 1);
pub const __CLZERO__ = @as(c_int, 1);
pub const __RDPID__ = @as(c_int, 1);
pub const __RDPRU__ = @as(c_int, 1);
pub const __INVPCID__ = @as(c_int, 1);
pub const __CRC32__ = @as(c_int, 1);
pub const __AVX512F__ = @as(c_int, 1);
pub const __AVX2__ = @as(c_int, 1);
pub const __AVX__ = @as(c_int, 1);
pub const __SSE4_2__ = @as(c_int, 1);
pub const __SSE4_1__ = @as(c_int, 1);
pub const __SSSE3__ = @as(c_int, 1);
pub const __SSE3__ = @as(c_int, 1);
pub const __SSE2__ = @as(c_int, 1);
pub const __SSE__ = @as(c_int, 1);
pub const __SSE_MATH__ = @as(c_int, 1);
pub const __MMX__ = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const __SIZEOF_FLOAT128__ = @as(c_int, 16);
pub const _LP64 = @as(c_int, 1);
pub const __LP64__ = @as(c_int, 1);
pub const __FLOAT128__ = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
pub const __ELF__ = @as(c_int, 1);
pub const __ATOMIC_RELAXED = @as(c_int, 0);
pub const __ATOMIC_CONSUME = @as(c_int, 1);
pub const __ATOMIC_ACQUIRE = @as(c_int, 2);
pub const __ATOMIC_RELEASE = @as(c_int, 3);
pub const __ATOMIC_ACQ_REL = @as(c_int, 4);
pub const __ATOMIC_SEQ_CST = @as(c_int, 5);
pub const __ATOMIC_BOOL_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR16_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR32_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WCHAR_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_SHORT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_INT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LLONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_POINTER_LOCK_FREE = @as(c_int, 1);
pub const __CHAR_BIT__ = @as(c_int, 8);
pub const __BOOL_WIDTH__ = @as(c_int, 8);
pub const __SCHAR_MAX__ = @as(c_int, 127);
pub const __SCHAR_WIDTH__ = @as(c_int, 8);
pub const __SHRT_MAX__ = @as(c_int, 32767);
pub const __SHRT_WIDTH__ = @as(c_int, 16);
pub const __INT_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __LONG_WIDTH__ = @as(c_int, 64);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 32);
pub const __INTMAX_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __SIZE_WIDTH__ = @as(c_int, 64);
pub const __UINTMAX_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 64);
pub const __INTPTR_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTPTR_WIDTH__ = @as(c_int, 64);
pub const __UINTPTR_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTPTR_WIDTH__ = @as(c_int, 64);
pub const __SIG_ATOMIC_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __SIZEOF_FLOAT__ = @as(c_int, 4);
pub const __SIZEOF_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_LONG_DOUBLE__ = @as(c_int, 10);
pub const __SIZEOF_SHORT__ = @as(c_int, 2);
pub const __SIZEOF_INT__ = @as(c_int, 4);
pub const __SIZEOF_LONG__ = @as(c_int, 8);
pub const __SIZEOF_LONG_LONG__ = @as(c_int, 8);
pub const __SIZEOF_POINTER__ = @as(c_int, 8);
pub const __SIZEOF_PTRDIFF_T__ = @as(c_int, 8);
pub const __SIZEOF_SIZE_T__ = @as(c_int, 8);
pub const __SIZEOF_WCHAR_T__ = @as(c_int, 4);
pub const __SIZEOF_INT128__ = @as(c_int, 16);
pub const __INTPTR_TYPE__ = c_long;
pub const __UINTPTR_TYPE__ = c_ulong;
pub const __INTMAX_TYPE__ = c_long;
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`"); // <builtin>:166:9
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`"); // <builtin>:168:9
pub const __PTRDIFF_TYPE__ = c_long;
pub const __SIZE_TYPE__ = c_ulong;
pub const __WCHAR_TYPE__ = c_int;
pub const __CHAR16_TYPE__ = c_ushort;
pub const __CHAR32_TYPE__ = c_uint;
pub const __INT8_TYPE__ = i8;
pub const __INT8_FMTd__ = "hhd";
pub const __INT8_FMTi__ = "hhi";
pub const __INT8_C_SUFFIX__ = "";
pub const __INT16_TYPE__ = c_short;
pub const __INT16_FMTd__ = "hd";
pub const __INT16_FMTi__ = "hi";
pub const __INT16_C_SUFFIX__ = "";
pub const __INT32_TYPE__ = c_int;
pub const __INT32_FMTd__ = "d";
pub const __INT32_FMTi__ = "i";
pub const __INT32_C_SUFFIX__ = "";
pub const __INT64_TYPE__ = c_long;
pub const __INT64_FMTd__ = "ld";
pub const __INT64_FMTi__ = "li";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`"); // <builtin>:189:9
pub const __UINT8_TYPE__ = u8;
pub const __UINT8_FMTo__ = "hho";
pub const __UINT8_FMTu__ = "hhu";
pub const __UINT8_FMTx__ = "hhx";
pub const __UINT8_FMTX__ = "hhX";
pub const __UINT8_C_SUFFIX__ = "";
pub const __UINT8_MAX__ = @as(c_int, 255);
pub const __INT8_MAX__ = @as(c_int, 127);
pub const __UINT16_TYPE__ = c_ushort;
pub const __UINT16_FMTo__ = "ho";
pub const __UINT16_FMTu__ = "hu";
pub const __UINT16_FMTx__ = "hx";
pub const __UINT16_FMTX__ = "hX";
pub const __UINT16_C_SUFFIX__ = "";
pub const __UINT16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`"); // <builtin>:211:9
pub const __UINT32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulong;
pub const __UINT64_FMTo__ = "lo";
pub const __UINT64_FMTu__ = "lu";
pub const __UINT64_FMTx__ = "lx";
pub const __UINT64_FMTX__ = "lX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`"); // <builtin>:219:9
pub const __UINT64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __INT64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST8_TYPE__ = i8;
pub const __INT_LEAST8_MAX__ = @as(c_int, 127);
pub const __INT_LEAST8_WIDTH__ = @as(c_int, 8);
pub const INT_LEAST8_FMTd__ = "hhd";
pub const INT_LEAST8_FMTi__ = "hhi";
pub const __UINT_LEAST8_TYPE__ = u8;
pub const __UINT_LEAST8_MAX__ = @as(c_int, 255);
pub const UINT_LEAST8_FMTo__ = "hho";
pub const UINT_LEAST8_FMTu__ = "hhu";
pub const UINT_LEAST8_FMTx__ = "hhx";
pub const UINT_LEAST8_FMTX__ = "hhX";
pub const __INT_FAST8_TYPE__ = i8;
pub const __INT_FAST8_MAX__ = @as(c_int, 127);
pub const __INT_FAST8_WIDTH__ = @as(c_int, 8);
pub const INT_FAST8_FMTd__ = "hhd";
pub const INT_FAST8_FMTi__ = "hhi";
pub const __UINT_FAST8_TYPE__ = u8;
pub const __UINT_FAST8_MAX__ = @as(c_int, 255);
pub const UINT_FAST8_FMTo__ = "hho";
pub const UINT_FAST8_FMTu__ = "hhu";
pub const UINT_FAST8_FMTx__ = "hhx";
pub const UINT_FAST8_FMTX__ = "hhX";
pub const __INT_LEAST16_TYPE__ = c_short;
pub const __INT_LEAST16_MAX__ = @as(c_int, 32767);
pub const __INT_LEAST16_WIDTH__ = @as(c_int, 16);
pub const INT_LEAST16_FMTd__ = "hd";
pub const INT_LEAST16_FMTi__ = "hi";
pub const __UINT_LEAST16_TYPE__ = c_ushort;
pub const __UINT_LEAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_LEAST16_FMTo__ = "ho";
pub const UINT_LEAST16_FMTu__ = "hu";
pub const UINT_LEAST16_FMTx__ = "hx";
pub const UINT_LEAST16_FMTX__ = "hX";
pub const __INT_FAST16_TYPE__ = c_short;
pub const __INT_FAST16_MAX__ = @as(c_int, 32767);
pub const __INT_FAST16_WIDTH__ = @as(c_int, 16);
pub const INT_FAST16_FMTd__ = "hd";
pub const INT_FAST16_FMTi__ = "hi";
pub const __UINT_FAST16_TYPE__ = c_ushort;
pub const __UINT_FAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_FAST16_FMTo__ = "ho";
pub const UINT_FAST16_FMTu__ = "hu";
pub const UINT_FAST16_FMTx__ = "hx";
pub const UINT_FAST16_FMTX__ = "hX";
pub const __INT_LEAST32_TYPE__ = c_int;
pub const __INT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_LEAST32_WIDTH__ = @as(c_int, 32);
pub const INT_LEAST32_FMTd__ = "d";
pub const INT_LEAST32_FMTi__ = "i";
pub const __UINT_LEAST32_TYPE__ = c_uint;
pub const __UINT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_LEAST32_FMTo__ = "o";
pub const UINT_LEAST32_FMTu__ = "u";
pub const UINT_LEAST32_FMTx__ = "x";
pub const UINT_LEAST32_FMTX__ = "X";
pub const __INT_FAST32_TYPE__ = c_int;
pub const __INT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_FAST32_WIDTH__ = @as(c_int, 32);
pub const INT_FAST32_FMTd__ = "d";
pub const INT_FAST32_FMTi__ = "i";
pub const __UINT_FAST32_TYPE__ = c_uint;
pub const __UINT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_FAST32_FMTo__ = "o";
pub const UINT_FAST32_FMTu__ = "u";
pub const UINT_FAST32_FMTx__ = "x";
pub const UINT_FAST32_FMTX__ = "X";
pub const __INT_LEAST64_TYPE__ = c_long;
pub const __INT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "ld";
pub const INT_LEAST64_FMTi__ = "li";
pub const __UINT_LEAST64_TYPE__ = c_ulong;
pub const __UINT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_LEAST64_FMTo__ = "lo";
pub const UINT_LEAST64_FMTu__ = "lu";
pub const UINT_LEAST64_FMTx__ = "lx";
pub const UINT_LEAST64_FMTX__ = "lX";
pub const __INT_FAST64_TYPE__ = c_long;
pub const __INT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "ld";
pub const INT_FAST64_FMTi__ = "li";
pub const __UINT_FAST64_TYPE__ = c_ulong;
pub const __UINT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST64_FMTo__ = "lo";
pub const UINT_FAST64_FMTu__ = "lu";
pub const UINT_FAST64_FMTx__ = "lx";
pub const UINT_FAST64_FMTX__ = "lX";
pub const __FLT16_DENORM_MIN__ = @as(f16, 5.9604644775390625e-8);
pub const __FLT16_HAS_DENORM__ = "";
pub const __FLT16_DIG__ = @as(c_int, 3);
pub const __FLT16_DECIMAL_DIG__ = @as(c_int, 5);
pub const __FLT16_EPSILON__ = @as(f16, 9.765625e-4);
pub const __FLT16_HAS_INFINITY__ = "";
pub const __FLT16_HAS_QUIET_NAN__ = "";
pub const __FLT16_MANT_DIG__ = @as(c_int, 11);
pub const __FLT16_MAX_10_EXP__ = @as(c_int, 4);
pub const __FLT16_MAX_EXP__ = @as(c_int, 16);
pub const __FLT16_MAX__ = @as(f16, 6.5504e+4);
pub const __FLT16_MIN_10_EXP__ = -@as(c_int, 4);
pub const __FLT16_MIN_EXP__ = -@as(c_int, 13);
pub const __FLT16_MIN__ = @as(f16, 6.103515625e-5);
pub const __FLT_DENORM_MIN__ = @as(f32, 1.40129846e-45);
pub const __FLT_HAS_DENORM__ = "";
pub const __FLT_DIG__ = @as(c_int, 6);
pub const __FLT_DECIMAL_DIG__ = @as(c_int, 9);
pub const __FLT_EPSILON__ = @as(f32, 1.19209290e-7);
pub const __FLT_HAS_INFINITY__ = "";
pub const __FLT_HAS_QUIET_NAN__ = "";
pub const __FLT_MANT_DIG__ = @as(c_int, 24);
pub const __FLT_MAX_10_EXP__ = @as(c_int, 38);
pub const __FLT_MAX_EXP__ = @as(c_int, 128);
pub const __FLT_MAX__ = @as(f32, 3.40282347e+38);
pub const __FLT_MIN_10_EXP__ = -@as(c_int, 37);
pub const __FLT_MIN_EXP__ = -@as(c_int, 125);
pub const __FLT_MIN__ = @as(f32, 1.17549435e-38);
pub const __DBL_DENORM_MIN__ = @as(f64, 4.9406564584124654e-324);
pub const __DBL_HAS_DENORM__ = "";
pub const __DBL_DIG__ = @as(c_int, 15);
pub const __DBL_DECIMAL_DIG__ = @as(c_int, 17);
pub const __DBL_EPSILON__ = @as(f64, 2.2204460492503131e-16);
pub const __DBL_HAS_INFINITY__ = "";
pub const __DBL_HAS_QUIET_NAN__ = "";
pub const __DBL_MANT_DIG__ = @as(c_int, 53);
pub const __DBL_MAX_10_EXP__ = @as(c_int, 308);
pub const __DBL_MAX_EXP__ = @as(c_int, 1024);
pub const __DBL_MAX__ = @as(f64, 1.7976931348623157e+308);
pub const __DBL_MIN_10_EXP__ = -@as(c_int, 307);
pub const __DBL_MIN_EXP__ = -@as(c_int, 1021);
pub const __DBL_MIN__ = @as(f64, 2.2250738585072014e-308);
pub const __LDBL_DENORM_MIN__ = @as(c_longdouble, 3.64519953188247460253e-4951);
pub const __LDBL_HAS_DENORM__ = "";
pub const __LDBL_DIG__ = @as(c_int, 18);
pub const __LDBL_DECIMAL_DIG__ = @as(c_int, 21);
pub const __LDBL_EPSILON__ = @as(c_longdouble, 1.08420217248550443401e-19);
pub const __LDBL_HAS_INFINITY__ = "";
pub const __LDBL_HAS_QUIET_NAN__ = "";
pub const __LDBL_MANT_DIG__ = @as(c_int, 64);
pub const __LDBL_MAX_10_EXP__ = @as(c_int, 4932);
pub const __LDBL_MAX_EXP__ = @as(c_int, 16384);
pub const __LDBL_MAX__ = @as(c_longdouble, 1.18973149535723176502e+4932);
pub const __LDBL_MIN_10_EXP__ = -@as(c_int, 4931);
pub const __LDBL_MIN_EXP__ = -@as(c_int, 16381);
pub const __LDBL_MIN__ = @as(c_longdouble, 3.36210314311209350626e-4932);
pub const __FLT_EVAL_METHOD__ = @as(c_int, 0);
pub const __FLT_RADIX__ = @as(c_int, 2);
pub const __DECIMAL_DIG__ = __LDBL_DECIMAL_DIG__;
pub const _STDIO_H = "";
pub const _FEATURES_H = "";
pub const _BSD_SOURCE = @as(c_int, 1);
pub const _XOPEN_SOURCE = @as(c_int, 700);
pub const __restrict = @compileError("unable to translate C expr: unexpected token 'restrict'"); // /home/vrtx/code/zig/zig/lib/libc/include/generic-musl/features.h:20:9
pub const __inline = @compileError("unable to translate C expr: unexpected token 'inline'"); // /home/vrtx/code/zig/zig/lib/libc/include/generic-musl/features.h:26:9
pub const __REDIR = @compileError("unable to translate C expr: unexpected token '__typeof__'"); // /home/vrtx/code/zig/zig/lib/libc/include/generic-musl/features.h:38:9
pub const __NEED_FILE = "";
pub const __NEED___isoc_va_list = "";
pub const __NEED_size_t = "";
pub const __NEED_ssize_t = "";
pub const __NEED_off_t = "";
pub const __NEED_va_list = "";
pub const __BYTE_ORDER = @as(c_int, 1234);
pub const __LONG_MAX = __helpers.promoteIntLiteral(c_long, 0x7fffffffffffffff, .hex);
pub const __LITTLE_ENDIAN = @as(c_int, 1234);
pub const __BIG_ENDIAN = @as(c_int, 4321);
pub const __USE_TIME_BITS64 = @as(c_int, 1);
pub const __DEFINED_size_t = "";
pub const __DEFINED_ssize_t = "";
pub const __DEFINED_off_t = "";
pub const __DEFINED_FILE = "";
pub const __DEFINED_va_list = "";
pub const __DEFINED___isoc_va_list = "";
pub const NULL = __helpers.cast(?*anyopaque, @as(c_int, 0));
pub const EOF = -@as(c_int, 1);
pub const _IOFBF = @as(c_int, 0);
pub const _IOLBF = @as(c_int, 1);
pub const _IONBF = @as(c_int, 2);
pub const BUFSIZ = @as(c_int, 1024);
pub const FILENAME_MAX = @as(c_int, 4096);
pub const FOPEN_MAX = @as(c_int, 1000);
pub const TMP_MAX = @as(c_int, 10000);
pub const L_tmpnam = @as(c_int, 20);
pub const L_ctermid = @as(c_int, 20);
pub const P_tmpdir = "/tmp";
pub const L_cuserid = @as(c_int, 20);
pub const JPEGLIB_H = "";
pub const JPEG_LIB_VERSION = @as(c_int, 80);
pub const LIBJPEG_TURBO_VERSION = @compileError("invalid number suffix: '.2'"); // .zig-cache/o/f1eb1fb9f3595d81e72231b7e76de508/build/./jconfig.h:7:9
pub const LIBJPEG_TURBO_VERSION_NUMBER = __helpers.promoteIntLiteral(c_int, 3001002, .decimal);
pub const C_ARITH_CODING_SUPPORTED = @as(c_int, 1);
pub const D_ARITH_CODING_SUPPORTED = @as(c_int, 1);
pub const MEM_SRCDST_SUPPORTED = @as(c_int, 1);
pub const WITH_SIMD = @as(c_int, 1);
pub const BITS_IN_JSAMPLE = @as(c_int, 8);
pub const MAX_COMPONENTS = @as(c_int, 10);
pub inline fn GETJSAMPLE(value: anytype) c_int {
    _ = &value;
    return __helpers.cast(c_int, value);
}
pub const MAXJSAMPLE = @as(c_int, 255);
pub const CENTERJSAMPLE = @as(c_int, 128);
pub const MAXJ12SAMPLE = @as(c_int, 4095);
pub const CENTERJ12SAMPLE = @as(c_int, 2048);
pub const MAXJ16SAMPLE = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const CENTERJ16SAMPLE = __helpers.promoteIntLiteral(c_int, 32768, .decimal);
pub inline fn GETJOCTET(value: anytype) @TypeOf(value) {
    _ = &value;
    return value;
}
pub const JPEG_MAX_DIMENSION = @as(c_long, 65500);
pub const METHODDEF = @compileError("unable to translate C expr: unexpected token 'static'"); // /home/vrtx/.cache/zig/p/N-V-__8AADa6lQBRlvydfpMyoUUw1t5JIfCqZ_Lb4k453Ioe/src/jmorecfg.h:168:9
pub const LOCAL = @compileError("unable to translate C expr: unexpected token 'static'"); // /home/vrtx/.cache/zig/p/N-V-__8AADa6lQBRlvydfpMyoUUw1t5JIfCqZ_Lb4k453Ioe/src/jmorecfg.h:170:9
pub inline fn GLOBAL(@"type": anytype) @TypeOf(@"type") {
    _ = &@"type";
    return @"type";
}
pub const EXTERN = @compileError("unable to translate C expr: unexpected token 'extern'"); // /home/vrtx/.cache/zig/p/N-V-__8AADa6lQBRlvydfpMyoUUw1t5JIfCqZ_Lb4k453Ioe/src/jmorecfg.h:174:9
pub const JMETHOD = @compileError("unable to translate C expr: unexpected token ''"); // /home/vrtx/.cache/zig/p/N-V-__8AADa6lQBRlvydfpMyoUUw1t5JIfCqZ_Lb4k453Ioe/src/jmorecfg.h:184:9
pub const FAR = "";
pub const FALSE = @as(c_int, 0);
pub const TRUE = @as(c_int, 1);
pub const DCTSIZE = @as(c_int, 8);
pub const DCTSIZE2 = @as(c_int, 64);
pub const NUM_QUANT_TBLS = @as(c_int, 4);
pub const NUM_HUFF_TBLS = @as(c_int, 4);
pub const NUM_ARITH_TBLS = @as(c_int, 16);
pub const MAX_COMPS_IN_SCAN = @as(c_int, 4);
pub const MAX_SAMP_FACTOR = @as(c_int, 4);
pub const C_MAX_BLOCKS_IN_MCU = @as(c_int, 10);
pub const D_MAX_BLOCKS_IN_MCU = @as(c_int, 10);
pub const JCS_EXTENSIONS = @as(c_int, 1);
pub const JCS_ALPHA_EXTENSIONS = @as(c_int, 1);
pub const JDCT_DEFAULT = JDCT_ISLOW;
pub const JDCT_FASTEST = JDCT_IFAST;
pub const jpeg_common_fields = @compileError("unable to translate macro: undefined identifier `err`"); // /home/vrtx/.cache/zig/p/N-V-__8AADa6lQBRlvydfpMyoUUw1t5JIfCqZ_Lb4k453Ioe/src/jpeglib.h:318:9
pub const JMSG_LENGTH_MAX = @as(c_int, 200);
pub const JMSG_STR_PARM_MAX = @as(c_int, 80);
pub const JPOOL_PERMANENT = @as(c_int, 0);
pub const JPOOL_IMAGE = @as(c_int, 1);
pub const JPOOL_NUMPOOLS = @as(c_int, 2);
pub inline fn JPP(arglist: anytype) @TypeOf(arglist) {
    _ = &arglist;
    return arglist;
}
pub inline fn jpeg_create_compress(cinfo: anytype) @TypeOf(jpeg_CreateCompress(cinfo, JPEG_LIB_VERSION, __helpers.cast(usize, __helpers.sizeof(struct_jpeg_compress_struct)))) {
    _ = &cinfo;
    return jpeg_CreateCompress(cinfo, JPEG_LIB_VERSION, __helpers.cast(usize, __helpers.sizeof(struct_jpeg_compress_struct)));
}
pub inline fn jpeg_create_decompress(cinfo: anytype) @TypeOf(jpeg_CreateDecompress(cinfo, JPEG_LIB_VERSION, __helpers.cast(usize, __helpers.sizeof(struct_jpeg_decompress_struct)))) {
    _ = &cinfo;
    return jpeg_CreateDecompress(cinfo, JPEG_LIB_VERSION, __helpers.cast(usize, __helpers.sizeof(struct_jpeg_decompress_struct)));
}
pub const JPEG_SUSPENDED = @as(c_int, 0);
pub const JPEG_HEADER_OK = @as(c_int, 1);
pub const JPEG_HEADER_TABLES_ONLY = @as(c_int, 2);
pub const JPEG_REACHED_SOS = @as(c_int, 1);
pub const JPEG_REACHED_EOI = @as(c_int, 2);
pub const JPEG_ROW_COMPLETED = @as(c_int, 3);
pub const JPEG_SCAN_COMPLETED = @as(c_int, 4);
pub const JPEG_RST0 = @as(c_int, 0xD0);
pub const JPEG_EOI = @as(c_int, 0xD9);
pub const JPEG_APP0 = @as(c_int, 0xE0);
pub const JPEG_COM = @as(c_int, 0xFE);
pub const __TURBOJPEG_H__ = "";
pub const __STDC_VERSION_STDDEF_H__ = @as(c_long, 202311);
pub const offsetof = @compileError("unable to translate macro: undefined identifier `__builtin_offsetof`"); // /home/vrtx/code/zig/zig/lib/compiler/aro/include/stddef.h:18:9
pub const DLLEXPORT = "";
pub const DLLCALL = "";
pub const TJ_NUMINIT = @as(c_int, 3);
pub const TJ_NUMSAMP = @as(c_int, 7);
pub const TJ_NUMPF = @as(c_int, 12);
pub const TJ_NUMCS = @as(c_int, 5);
pub const TJ_NUMERR = @as(c_int, 2);
pub const TJ_NUMXOP = @as(c_int, 8);
pub const TJXOPT_PERFECT = @as(c_int, 1) << @as(c_int, 0);
pub const TJXOPT_TRIM = @as(c_int, 1) << @as(c_int, 1);
pub const TJXOPT_CROP = @as(c_int, 1) << @as(c_int, 2);
pub const TJXOPT_GRAY = @as(c_int, 1) << @as(c_int, 3);
pub const TJXOPT_NOOUTPUT = @as(c_int, 1) << @as(c_int, 4);
pub const TJXOPT_PROGRESSIVE = @as(c_int, 1) << @as(c_int, 5);
pub const TJXOPT_COPYNONE = @as(c_int, 1) << @as(c_int, 6);
pub const TJXOPT_ARITHMETIC = @as(c_int, 1) << @as(c_int, 7);
pub const TJXOPT_OPTIMIZE = @as(c_int, 1) << @as(c_int, 8);
pub inline fn TJSCALED(dimension: anytype, scalingFactor: anytype) @TypeOf(__helpers.div(((dimension * scalingFactor.num) + scalingFactor.denom) - @as(c_int, 1), scalingFactor.denom)) {
    _ = &dimension;
    _ = &scalingFactor;
    return __helpers.div(((dimension * scalingFactor.num) + scalingFactor.denom) - @as(c_int, 1), scalingFactor.denom);
}
pub const NUMSUBOPT = TJ_NUMSAMP;
pub const TJ_444 = TJSAMP_444;
pub const TJ_422 = TJSAMP_422;
pub const TJ_420 = TJSAMP_420;
pub const TJ_411 = TJSAMP_420;
pub const TJ_GRAYSCALE = TJSAMP_GRAY;
pub const TJ_BGR = @as(c_int, 1);
pub const TJ_BOTTOMUP = TJFLAG_BOTTOMUP;
pub const TJ_FORCEMMX = TJFLAG_FORCEMMX;
pub const TJ_FORCESSE = TJFLAG_FORCESSE;
pub const TJ_FORCESSE2 = TJFLAG_FORCESSE2;
pub const TJ_ALPHAFIRST = @as(c_int, 64);
pub const TJ_FORCESSE3 = TJFLAG_FORCESSE3;
pub const TJ_FASTUPSAMPLE = TJFLAG_FASTUPSAMPLE;
pub inline fn TJPAD(width: anytype) @TypeOf((width + @as(c_int, 3)) & ~@as(c_int, 3)) {
    _ = &width;
    return (width + @as(c_int, 3)) & ~@as(c_int, 3);
}
pub const TJ_YUV = @as(c_int, 512);
pub const TJFLAG_BOTTOMUP = @as(c_int, 2);
pub const TJFLAG_FORCEMMX = @as(c_int, 8);
pub const TJFLAG_FORCESSE = @as(c_int, 16);
pub const TJFLAG_FORCESSE2 = @as(c_int, 32);
pub const TJFLAG_FORCESSE3 = @as(c_int, 128);
pub const TJFLAG_FASTUPSAMPLE = @as(c_int, 256);
pub const TJFLAG_NOREALLOC = @as(c_int, 1024);
pub const TJFLAG_FASTDCT = @as(c_int, 2048);
pub const TJFLAG_ACCURATEDCT = @as(c_int, 4096);
pub const TJFLAG_STOPONWARNING = @as(c_int, 8192);
pub const TJFLAG_PROGRESSIVE = @as(c_int, 16384);
pub const TJFLAG_LIMITSCANS = __helpers.promoteIntLiteral(c_int, 32768, .decimal);
pub const LEPTONICA_ALLHEADERS_H = "";
pub const LIBLEPT_MAJOR_VERSION = @as(c_int, 1);
pub const LIBLEPT_MINOR_VERSION = @as(c_int, 86);
pub const LIBLEPT_PATCH_VERSION = @as(c_int, 0);
pub const LEPTONICA_ALLTYPES_H = "";
pub const _STDLIB_H = "";
pub const __NEED_wchar_t = "";
pub const __DEFINED_wchar_t = "";
pub const EXIT_FAILURE = @as(c_int, 1);
pub const EXIT_SUCCESS = @as(c_int, 0);
pub const MB_CUR_MAX = __ctype_get_mb_cur_max();
pub const RAND_MAX = __helpers.promoteIntLiteral(c_int, 0x7fffffff, .hex);
pub const WNOHANG = @as(c_int, 1);
pub const WUNTRACED = @as(c_int, 2);
pub inline fn WEXITSTATUS(s: anytype) @TypeOf((s & __helpers.promoteIntLiteral(c_int, 0xff00, .hex)) >> @as(c_int, 8)) {
    _ = &s;
    return (s & __helpers.promoteIntLiteral(c_int, 0xff00, .hex)) >> @as(c_int, 8);
}
pub inline fn WTERMSIG(s: anytype) @TypeOf(s & @as(c_int, 0x7f)) {
    _ = &s;
    return s & @as(c_int, 0x7f);
}
pub inline fn WSTOPSIG(s: anytype) @TypeOf(WEXITSTATUS(s)) {
    _ = &s;
    return WEXITSTATUS(s);
}
pub inline fn WIFEXITED(s: anytype) @TypeOf(!(WTERMSIG(s) != 0)) {
    _ = &s;
    return !(WTERMSIG(s) != 0);
}
pub inline fn WIFSTOPPED(s: anytype) @TypeOf(__helpers.cast(c_short, ((s & __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) * __helpers.promoteIntLiteral(c_uint, 0x10001, .hex)) >> @as(c_int, 8)) > @as(c_int, 0x7f00)) {
    _ = &s;
    return __helpers.cast(c_short, ((s & __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) * __helpers.promoteIntLiteral(c_uint, 0x10001, .hex)) >> @as(c_int, 8)) > @as(c_int, 0x7f00);
}
pub inline fn WIFSIGNALED(s: anytype) @TypeOf(((s & __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) - @as(c_uint, 1)) < @as(c_uint, 0xff)) {
    _ = &s;
    return ((s & __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) - @as(c_uint, 1)) < @as(c_uint, 0xff);
}
pub const _ALLOCA_H = "";
pub inline fn WCOREDUMP(s: anytype) @TypeOf(s & @as(c_int, 0x80)) {
    _ = &s;
    return s & @as(c_int, 0x80);
}
pub inline fn WIFCONTINUED(s: anytype) @TypeOf(s == __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) {
    _ = &s;
    return s == __helpers.promoteIntLiteral(c_int, 0xffff, .hex);
}
pub const __STDC_VERSION_STDARG_H__ = @as(c_int, 0);
pub const va_start = @compileError("unable to translate macro: undefined identifier `__builtin_va_start`"); // /home/vrtx/code/zig/zig/lib/compiler/aro/include/stdarg.h:12:9
pub const va_end = @compileError("unable to translate macro: undefined identifier `__builtin_va_end`"); // /home/vrtx/code/zig/zig/lib/compiler/aro/include/stdarg.h:14:9
pub const va_arg = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg`"); // /home/vrtx/code/zig/zig/lib/compiler/aro/include/stdarg.h:15:9
pub const __va_copy = @compileError("unable to translate macro: undefined identifier `__builtin_va_copy`"); // /home/vrtx/code/zig/zig/lib/compiler/aro/include/stdarg.h:18:9
pub const va_copy = @compileError("unable to translate macro: undefined identifier `__builtin_va_copy`"); // /home/vrtx/code/zig/zig/lib/compiler/aro/include/stdarg.h:22:9
pub const __GNUC_VA_LIST = @as(c_int, 1);
pub const L_LITTLE_ENDIAN = "";
pub const LEPTONICA_ENVIRON_H = "";
pub const __CLANG_STDINT_H = "";
pub const _STDINT_H = "";
pub const __NEED_int8_t = "";
pub const __NEED_int16_t = "";
pub const __NEED_int32_t = "";
pub const __NEED_int64_t = "";
pub const __NEED_uint8_t = "";
pub const __NEED_uint16_t = "";
pub const __NEED_uint32_t = "";
pub const __NEED_uint64_t = "";
pub const __NEED_intptr_t = "";
pub const __NEED_uintptr_t = "";
pub const __NEED_intmax_t = "";
pub const __NEED_uintmax_t = "";
pub const __DEFINED_uintptr_t = "";
pub const __DEFINED_intptr_t = "";
pub const __DEFINED_int8_t = "";
pub const __DEFINED_int16_t = "";
pub const __DEFINED_int32_t = "";
pub const __DEFINED_int64_t = "";
pub const __DEFINED_intmax_t = "";
pub const __DEFINED_uint8_t = "";
pub const __DEFINED_uint16_t = "";
pub const __DEFINED_uint32_t = "";
pub const __DEFINED_uint64_t = "";
pub const __DEFINED_uintmax_t = "";
pub const INT8_MIN = -@as(c_int, 1) - @as(c_int, 0x7f);
pub const INT16_MIN = -@as(c_int, 1) - @as(c_int, 0x7fff);
pub const INT32_MIN = -@as(c_int, 1) - __helpers.promoteIntLiteral(c_int, 0x7fffffff, .hex);
pub const INT64_MIN = -@as(c_int, 1) - __helpers.promoteIntLiteral(c_int, 0x7fffffffffffffff, .hex);
pub const INT8_MAX = @as(c_int, 0x7f);
pub const INT16_MAX = @as(c_int, 0x7fff);
pub const INT32_MAX = __helpers.promoteIntLiteral(c_int, 0x7fffffff, .hex);
pub const INT64_MAX = __helpers.promoteIntLiteral(c_int, 0x7fffffffffffffff, .hex);
pub const UINT8_MAX = @as(c_int, 0xff);
pub const UINT16_MAX = __helpers.promoteIntLiteral(c_int, 0xffff, .hex);
pub const UINT32_MAX = __helpers.promoteIntLiteral(c_uint, 0xffffffff, .hex);
pub const UINT64_MAX = __helpers.promoteIntLiteral(c_uint, 0xffffffffffffffff, .hex);
pub const INT_FAST8_MIN = INT8_MIN;
pub const INT_FAST64_MIN = INT64_MIN;
pub const INT_LEAST8_MIN = INT8_MIN;
pub const INT_LEAST16_MIN = INT16_MIN;
pub const INT_LEAST32_MIN = INT32_MIN;
pub const INT_LEAST64_MIN = INT64_MIN;
pub const INT_FAST8_MAX = INT8_MAX;
pub const INT_FAST64_MAX = INT64_MAX;
pub const INT_LEAST8_MAX = INT8_MAX;
pub const INT_LEAST16_MAX = INT16_MAX;
pub const INT_LEAST32_MAX = INT32_MAX;
pub const INT_LEAST64_MAX = INT64_MAX;
pub const UINT_FAST8_MAX = UINT8_MAX;
pub const UINT_FAST64_MAX = UINT64_MAX;
pub const UINT_LEAST8_MAX = UINT8_MAX;
pub const UINT_LEAST16_MAX = UINT16_MAX;
pub const UINT_LEAST32_MAX = UINT32_MAX;
pub const UINT_LEAST64_MAX = UINT64_MAX;
pub const INTMAX_MIN = INT64_MIN;
pub const INTMAX_MAX = INT64_MAX;
pub const UINTMAX_MAX = UINT64_MAX;
pub const WINT_MIN = @as(c_uint, 0);
pub const WINT_MAX = UINT32_MAX;
pub const WCHAR_MAX = __helpers.promoteIntLiteral(c_int, 0x7fffffff, .hex) + '\x00';
pub const WCHAR_MIN = (-@as(c_int, 1) - __helpers.promoteIntLiteral(c_int, 0x7fffffff, .hex)) + '\x00';
pub const SIG_ATOMIC_MIN = INT32_MIN;
pub const SIG_ATOMIC_MAX = INT32_MAX;
pub const INT_FAST16_MIN = INT32_MIN;
pub const INT_FAST32_MIN = INT32_MIN;
pub const INT_FAST16_MAX = INT32_MAX;
pub const INT_FAST32_MAX = INT32_MAX;
pub const UINT_FAST16_MAX = UINT32_MAX;
pub const UINT_FAST32_MAX = UINT32_MAX;
pub const INTPTR_MIN = INT64_MIN;
pub const INTPTR_MAX = INT64_MAX;
pub const UINTPTR_MAX = UINT64_MAX;
pub const PTRDIFF_MIN = INT64_MIN;
pub const PTRDIFF_MAX = INT64_MAX;
pub const SIZE_MAX = UINT64_MAX;
pub inline fn INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const UINT32_C = __helpers.U_SUFFIX;
pub const INT64_C = __helpers.L_SUFFIX;
pub const UINT64_C = __helpers.UL_SUFFIX;
pub const INTMAX_C = __helpers.L_SUFFIX;
pub const UINTMAX_C = __helpers.UL_SUFFIX;
pub const __STDC_VERSION_STDATOMIC_H__ = @as(c_long, 202311);
pub const __CLANG_STDATOMIC_H = "";
pub const ATOMIC_BOOL_LOCK_FREE = @compileError("unable to translate macro: undefined identifier `__CLANG_ATOMIC_BOOL_LOCK_FREE`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:36:9
pub const ATOMIC_CHAR_LOCK_FREE = @compileError("unable to translate macro: undefined identifier `__CLANG_ATOMIC_CHAR_LOCK_FREE`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:37:9
pub const ATOMIC_CHAR16_T_LOCK_FREE = @compileError("unable to translate macro: undefined identifier `__CLANG_ATOMIC_CHAR16_T_LOCK_FREE`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:41:9
pub const ATOMIC_CHAR32_T_LOCK_FREE = @compileError("unable to translate macro: undefined identifier `__CLANG_ATOMIC_CHAR32_T_LOCK_FREE`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:42:9
pub const ATOMIC_WCHAR_T_LOCK_FREE = @compileError("unable to translate macro: undefined identifier `__CLANG_ATOMIC_WCHAR_T_LOCK_FREE`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:43:9
pub const ATOMIC_SHORT_LOCK_FREE = @compileError("unable to translate macro: undefined identifier `__CLANG_ATOMIC_SHORT_LOCK_FREE`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:44:9
pub const ATOMIC_INT_LOCK_FREE = @compileError("unable to translate macro: undefined identifier `__CLANG_ATOMIC_INT_LOCK_FREE`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:45:9
pub const ATOMIC_LONG_LOCK_FREE = @compileError("unable to translate macro: undefined identifier `__CLANG_ATOMIC_LONG_LOCK_FREE`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:46:9
pub const ATOMIC_LLONG_LOCK_FREE = @compileError("unable to translate macro: undefined identifier `__CLANG_ATOMIC_LLONG_LOCK_FREE`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:47:9
pub const ATOMIC_POINTER_LOCK_FREE = @compileError("unable to translate macro: undefined identifier `__CLANG_ATOMIC_POINTER_LOCK_FREE`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:48:9
pub inline fn ATOMIC_VAR_INIT(value: anytype) @TypeOf(value) {
    _ = &value;
    return value;
}
pub const atomic_init = @compileError("unable to translate macro: undefined identifier `__c11_atomic_init`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:64:9
pub inline fn kill_dependency(y: anytype) @TypeOf(y) {
    _ = &y;
    return y;
}
pub const atomic_is_lock_free = @compileError("unable to translate macro: undefined identifier `__c11_atomic_is_lock_free`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:90:9
pub const atomic_store = @compileError("unable to translate macro: undefined identifier `__c11_atomic_store`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:141:9
pub const atomic_store_explicit = @compileError("unable to translate macro: undefined identifier `__c11_atomic_store`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:142:9
pub const atomic_load = @compileError("unable to translate macro: undefined identifier `__c11_atomic_load`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:144:9
pub const atomic_load_explicit = @compileError("unable to translate macro: undefined identifier `__c11_atomic_load`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:145:9
pub const atomic_exchange = @compileError("unable to translate macro: undefined identifier `__c11_atomic_exchange`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:147:9
pub const atomic_exchange_explicit = @compileError("unable to translate macro: undefined identifier `__c11_atomic_exchange`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:148:9
pub const atomic_compare_exchange_strong = @compileError("unable to translate macro: undefined identifier `__c11_atomic_compare_exchange_strong`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:150:9
pub const atomic_compare_exchange_strong_explicit = @compileError("unable to translate macro: undefined identifier `__c11_atomic_compare_exchange_strong`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:151:9
pub const atomic_compare_exchange_weak = @compileError("unable to translate macro: undefined identifier `__c11_atomic_compare_exchange_weak`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:153:9
pub const atomic_compare_exchange_weak_explicit = @compileError("unable to translate macro: undefined identifier `__c11_atomic_compare_exchange_weak`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:154:9
pub const atomic_fetch_add = @compileError("unable to translate macro: undefined identifier `__c11_atomic_fetch_add`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:156:9
pub const atomic_fetch_add_explicit = @compileError("unable to translate macro: undefined identifier `__c11_atomic_fetch_add`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:157:9
pub const atomic_fetch_sub = @compileError("unable to translate macro: undefined identifier `__c11_atomic_fetch_sub`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:159:9
pub const atomic_fetch_sub_explicit = @compileError("unable to translate macro: undefined identifier `__c11_atomic_fetch_sub`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:160:9
pub const atomic_fetch_or = @compileError("unable to translate macro: undefined identifier `__c11_atomic_fetch_or`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:162:9
pub const atomic_fetch_or_explicit = @compileError("unable to translate macro: undefined identifier `__c11_atomic_fetch_or`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:163:9
pub const atomic_fetch_xor = @compileError("unable to translate macro: undefined identifier `__c11_atomic_fetch_xor`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:165:9
pub const atomic_fetch_xor_explicit = @compileError("unable to translate macro: undefined identifier `__c11_atomic_fetch_xor`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:166:9
pub const atomic_fetch_and = @compileError("unable to translate macro: undefined identifier `__c11_atomic_fetch_and`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:168:9
pub const atomic_fetch_and_explicit = @compileError("unable to translate macro: undefined identifier `__c11_atomic_fetch_and`"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:169:9
pub const ATOMIC_FLAG_INIT = @compileError("unable to translate C expr: unexpected token '{'"); // /home/vrtx/code/zig/zig/lib/include/stdatomic.h:178:9
pub const LEPT_DLL = "";
pub const HAVE_LIBJPEG = @as(c_int, 1);
pub const HAVE_LIBTIFF = @as(c_int, 1);
pub const HAVE_LIBPNG = @as(c_int, 1);
pub const HAVE_LIBZ = @as(c_int, 1);
pub const HAVE_LIBGIF = @as(c_int, 0);
pub const HAVE_LIBUNGIF = @as(c_int, 0);
pub const HAVE_LIBWEBP = @as(c_int, 0);
pub const HAVE_LIBWEBP_ANIM = @as(c_int, 0);
pub const HAVE_LIBJP2K = @as(c_int, 0);
pub const LIBJP2K_HEADER = @compileError("unable to translate macro: undefined identifier `openjpeg`"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/environ.h:151:12
pub const USE_BMPIO = @as(c_int, 1);
pub const USE_PNMIO = @as(c_int, 1);
pub const USE_JP2KHEADER = @as(c_int, 1);
pub const USE_PDFIO = @as(c_int, 1);
pub const USE_PSIO = @as(c_int, 1);
pub const HAVE_FMEMOPEN = @as(c_int, 1);
pub const HAVE_FSTATAT = @as(c_int, 0);
pub const HAVE_DIRFD = @as(c_int, 0);
pub inline fn L_MIN(x: anytype, y: anytype) @TypeOf(if (x < y) x else y) {
    _ = &x;
    _ = &y;
    return if (x < y) x else y;
}
pub inline fn L_MAX(x: anytype, y: anytype) @TypeOf(if (x > y) x else y) {
    _ = &x;
    _ = &y;
    return if (x > y) x else y;
}
pub inline fn L_ABS(x: anytype) @TypeOf(if (x < @as(c_int, 0)) -@as(c_int, 1) * x else x) {
    _ = &x;
    return if (x < @as(c_int, 0)) -@as(c_int, 1) * x else x;
}
pub inline fn L_SIGN(x: anytype) @TypeOf(if (x < @as(c_int, 0)) -@as(c_int, 1) else @as(c_int, 1)) {
    _ = &x;
    return if (x < @as(c_int, 0)) -@as(c_int, 1) else @as(c_int, 1);
}
pub const UNDEF = -@as(c_int, 1);
pub inline fn LEPT_MALLOC(blocksize: anytype) @TypeOf(malloc(blocksize)) {
    _ = &blocksize;
    return malloc(blocksize);
}
pub inline fn LEPT_CALLOC(numelem: anytype, elemsize: anytype) @TypeOf(calloc(numelem, elemsize)) {
    _ = &numelem;
    _ = &elemsize;
    return calloc(numelem, elemsize);
}
pub inline fn LEPT_REALLOC(ptr: anytype, blocksize: anytype) @TypeOf(realloc(ptr, blocksize)) {
    _ = &ptr;
    _ = &blocksize;
    return realloc(ptr, blocksize);
}
pub inline fn LEPT_FREE(ptr: anytype) @TypeOf(free(ptr)) {
    _ = &ptr;
    return free(ptr);
}
pub const MINIMUM_SEVERITY = L_SEVERITY_INFO;
pub const DEFAULT_SEVERITY = MINIMUM_SEVERITY;
pub const PROCNAME = @compileError("unable to translate macro: undefined identifier `procName`"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/environ.h:584:11
pub inline fn IF_SEV(l: anytype, t: anytype, f: anytype) @TypeOf(if ((l >= MINIMUM_SEVERITY) and (l >= LeptMsgSeverity)) t else f) {
    _ = &l;
    _ = &t;
    _ = &f;
    return if ((l >= MINIMUM_SEVERITY) and (l >= LeptMsgSeverity)) t else f;
}
pub inline fn ERROR_INT(a: anytype, b: anytype, c: anytype) @TypeOf(IF_SEV(L_SEVERITY_ERROR, returnErrorInt(a, b, c), __helpers.cast(l_int32, c))) {
    _ = &a;
    _ = &b;
    _ = &c;
    return IF_SEV(L_SEVERITY_ERROR, returnErrorInt(a, b, c), __helpers.cast(l_int32, c));
}
pub inline fn ERROR_FLOAT(a: anytype, b: anytype, c: anytype) @TypeOf(IF_SEV(L_SEVERITY_ERROR, returnErrorFloat(a, b, c), __helpers.cast(l_float32, c))) {
    _ = &a;
    _ = &b;
    _ = &c;
    return IF_SEV(L_SEVERITY_ERROR, returnErrorFloat(a, b, c), __helpers.cast(l_float32, c));
}
pub inline fn ERROR_PTR(a: anytype, b: anytype, c: anytype) @TypeOf(IF_SEV(L_SEVERITY_ERROR, returnErrorPtr(a, b, c), __helpers.cast(?*anyopaque, c))) {
    _ = &a;
    _ = &b;
    _ = &c;
    return IF_SEV(L_SEVERITY_ERROR, returnErrorPtr(a, b, c), __helpers.cast(?*anyopaque, c));
}
pub inline fn ERROR_INT_1(a: anytype, f: anytype, b: anytype, c: anytype) @TypeOf(IF_SEV(L_SEVERITY_ERROR, returnErrorInt1(a, f, b, c), __helpers.cast(l_int32, c))) {
    _ = &a;
    _ = &f;
    _ = &b;
    _ = &c;
    return IF_SEV(L_SEVERITY_ERROR, returnErrorInt1(a, f, b, c), __helpers.cast(l_int32, c));
}
pub inline fn ERROR_FLOAT_1(a: anytype, f: anytype, b: anytype, c: anytype) @TypeOf(IF_SEV(L_SEVERITY_ERROR, returnErrorFloat1(a, f, b, c), __helpers.cast(l_float32, c))) {
    _ = &a;
    _ = &f;
    _ = &b;
    _ = &c;
    return IF_SEV(L_SEVERITY_ERROR, returnErrorFloat1(a, f, b, c), __helpers.cast(l_float32, c));
}
pub inline fn ERROR_PTR_1(a: anytype, f: anytype, b: anytype, c: anytype) @TypeOf(IF_SEV(L_SEVERITY_ERROR, returnErrorPtr1(a, f, b, c), __helpers.cast(?*anyopaque, c))) {
    _ = &a;
    _ = &f;
    _ = &b;
    _ = &c;
    return IF_SEV(L_SEVERITY_ERROR, returnErrorPtr1(a, f, b, c), __helpers.cast(?*anyopaque, c));
}
pub const L_ERROR = @compileError("unable to translate C expr: expected ',' or ')' instead got ''"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/environ.h:605:11
pub const L_WARNING = @compileError("unable to translate C expr: expected ',' or ')' instead got ''"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/environ.h:609:11
pub const L_INFO = @compileError("unable to translate C expr: expected ',' or ')' instead got ''"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/environ.h:613:11
pub const LEPTONICA_ARRAY_H = "";
pub const LEPTONICA_BBUFFER_H = "";
pub const LEPTONICA_HASHMAP_H = "";
pub const LEPTONICA_HEAP_H = "";
pub const LEPTONICA_LIST_H = "";
pub const L_BEGIN_LIST_FORWARD = @compileError("unable to translate macro: undefined identifier `_leptvar_nextelem_`"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/list.h:71:9
pub const L_BEGIN_LIST_REVERSE = @compileError("unable to translate macro: undefined identifier `_leptvar_prevelem_`"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/list.h:79:9
pub const L_END_LIST = @compileError("unable to translate C expr: unexpected token '}'"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/list.h:87:9
pub const LEPTONICA_PTRA_H = "";
pub const LEPTONICA_QUEUE_H = "";
pub const LEPTONICA_RBTREE_H = "";
pub const LEPTONICA_STACK_H = "";
pub const LEPTONICA_ARRAY_ACCESS_H = "";
pub const USE_INLINE_ACCESSORS = @as(c_int, 1);
pub const GET_DATA_BIT = @compileError("unable to translate C expr: unexpected token 'const'"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:123:10
pub const SET_DATA_BIT = @compileError("unable to translate C expr: unexpected token '|='"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:127:10
pub const CLEAR_DATA_BIT = @compileError("unable to translate C expr: unexpected token '&='"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:131:10
pub const SET_DATA_BIT_VAL = @compileError("unable to translate C expr: unexpected token '='"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:135:10
pub const GET_DATA_DIBIT = @compileError("unable to translate C expr: unexpected token 'const'"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:145:10
pub const SET_DATA_DIBIT = @compileError("unable to translate C expr: unexpected token '='"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:149:10
pub const CLEAR_DATA_DIBIT = @compileError("unable to translate C expr: unexpected token '&='"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:156:10
pub const GET_DATA_QBIT = @compileError("unable to translate C expr: unexpected token 'const'"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:164:10
pub const SET_DATA_QBIT = @compileError("unable to translate C expr: unexpected token '='"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:168:10
pub const CLEAR_DATA_QBIT = @compileError("unable to translate C expr: unexpected token '&='"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:175:10
pub const GET_DATA_BYTE = @compileError("unable to translate C expr: unexpected token 'const'"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:188:10
pub const SET_DATA_BYTE = @compileError("unable to translate C expr: unexpected token '='"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:198:10
pub const GET_DATA_TWO_BYTES = @compileError("unable to translate C expr: unexpected token 'const'"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:212:10
pub const SET_DATA_TWO_BYTES = @compileError("unable to translate C expr: unexpected token '='"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:222:10
pub const GET_DATA_FOUR_BYTES = @compileError("unable to translate C expr: unexpected token 'const'"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:231:10
pub const SET_DATA_FOUR_BYTES = @compileError("unable to translate C expr: unexpected token '='"); // /home/vrtx/.cache/zig/p/N-V-__8AAIWovgGO92ZqMsvXg47clAppXLfEyEH0wfMEa2S0/src/arrayaccess.h:235:10
pub const LEPTONICA_BMF_H = "";
pub const LEPTONICA_CCBORD_H = "";
pub const LEPTONICA_COLORFILL_H = "";
pub const LEPTONICA_DEWARP_H = "";
pub const DEWARP_VERSION_NUMBER = @as(c_int, 4);
pub const LEPTONICA_GPLOT_H = "";
pub const GPLOT_VERSION_NUMBER = @as(c_int, 1);
pub const NUM_GPLOT_STYLES = @as(c_int, 5);
pub const NUM_GPLOT_OUTPUTS = @as(c_int, 6);
pub const LEPTONICA_IMAGEIO_H = "";
pub inline fn L_FORMAT_IS_TIFF(f: anytype) @TypeOf((((((((f == IFF_TIFF) or (f == IFF_TIFF_PACKBITS)) or (f == IFF_TIFF_RLE)) or (f == IFF_TIFF_G3)) or (f == IFF_TIFF_G4)) or (f == IFF_TIFF_LZW)) or (f == IFF_TIFF_ZIP)) or (f == IFF_TIFF_JPEG)) {
    _ = &f;
    return (((((((f == IFF_TIFF) or (f == IFF_TIFF_PACKBITS)) or (f == IFF_TIFF_RLE)) or (f == IFF_TIFF_G3)) or (f == IFF_TIFF_G4)) or (f == IFF_TIFF_LZW)) or (f == IFF_TIFF_ZIP)) or (f == IFF_TIFF_JPEG);
}
pub const LEPTONICA_JBCLASS_H = "";
pub const JB_TEMPLATE_EXT = ".templates.png";
pub const JB_DATA_EXT = ".data";
pub const LEPTONICA_MORPH_H = "";
pub const SEL_VERSION_NUMBER = @as(c_int, 1);
pub const KERNEL_VERSION_NUMBER = @as(c_int, 2);
pub const LEPTONICA_PIX_H = "";
pub const PIX_SRC = @as(c_int, 0xc);
pub const PIX_DST = @as(c_int, 0xa);
pub inline fn PIX_NOT(op: anytype) @TypeOf(op ^ @as(c_int, 0x0f)) {
    _ = &op;
    return op ^ @as(c_int, 0x0f);
}
pub const PIX_CLR = @as(c_int, 0x0);
pub const PIX_SET = @as(c_int, 0xf);
pub const PIX_PAINT = PIX_SRC | PIX_DST;
pub const PIX_MASK = PIX_SRC & PIX_DST;
pub const PIX_SUBTRACT = PIX_DST & PIX_NOT(PIX_SRC);
pub const PIX_XOR = PIX_SRC ^ PIX_DST;
pub const LEPTONICA_RECOG_H = "";
pub const RECOG_VERSION_NUMBER = @as(c_int, 2);
pub const LEPTONICA_REGUTILS_H = "";
pub const LEPTONICA_STRINGCODE_H = "";
pub const SUDOKU_H_INCLUDED = "";
pub const LEPTONICA_WATERSHED_H = "";
pub const API_CAPI_H_ = "";
pub const TESSERACT_PLATFORM_H_ = "";
pub const TESS_API = "";
pub const @"bool" = bool;
pub const @"true" = @as(c_int, 1);
pub const @"false" = @as(c_int, 0);
pub const __bool_true_false_are_defined = @as(c_int, 1);
pub const BOOL = c_int;
pub const __LINUX_VIDEODEV2_H = "";
pub const _SYS_TIME_H = "";
pub const _SYS_SELECT_H = "";
pub const __NEED_time_t = "";
pub const __NEED_suseconds_t = "";
pub const __NEED_struct_timeval = "";
pub const __NEED_struct_timespec = "";
pub const __NEED_sigset_t = "";
pub const __DEFINED_time_t = "";
pub const __DEFINED_suseconds_t = "";
pub const __DEFINED_struct_timeval = "";
pub const __DEFINED_struct_timespec = "";
pub const __DEFINED_sigset_t = "";
pub const FD_SETSIZE = @as(c_int, 1024);
pub const FD_ZERO = @compileError("unable to translate macro: undefined identifier `__i`"); // /home/vrtx/code/zig/zig/lib/libc/include/generic-musl/sys/select.h:26:9
pub const FD_SET = @compileError("unable to translate C expr: expected ')' instead got '|='"); // /home/vrtx/code/zig/zig/lib/libc/include/generic-musl/sys/select.h:27:9
pub const FD_CLR = @compileError("unable to translate C expr: expected ')' instead got '&='"); // /home/vrtx/code/zig/zig/lib/libc/include/generic-musl/sys/select.h:28:9
pub inline fn FD_ISSET(d: anytype, s: anytype) @TypeOf(!!((s.*.fds_bits[@as(usize, @intCast(__helpers.div(d, @as(c_int, 8) * __helpers.sizeof(c_long))))] & (@as(c_ulong, 1) << __helpers.rem(d, @as(c_int, 8) * __helpers.sizeof(c_long)))) != 0)) {
    _ = &d;
    _ = &s;
    return !!((s.*.fds_bits[@as(usize, @intCast(__helpers.div(d, @as(c_int, 8) * __helpers.sizeof(c_long))))] & (@as(c_ulong, 1) << __helpers.rem(d, @as(c_int, 8) * __helpers.sizeof(c_long)))) != 0);
}
pub const NFDBITS = @as(c_int, 8) * __helpers.cast(c_int, __helpers.sizeof(c_long));
pub const ITIMER_REAL = @as(c_int, 0);
pub const ITIMER_VIRTUAL = @as(c_int, 1);
pub const ITIMER_PROF = @as(c_int, 2);
pub inline fn timerisset(t: anytype) @TypeOf((t.*.tv_sec != 0) or (t.*.tv_usec != 0)) {
    _ = &t;
    return (t.*.tv_sec != 0) or (t.*.tv_usec != 0);
}
pub const timerclear = @compileError("unable to translate C expr: expected ')' instead got '='"); // /home/vrtx/code/zig/zig/lib/libc/include/generic-musl/sys/time.h:37:9
pub const timercmp = @compileError("unable to translate C expr: expected ':' instead got ''"); // /home/vrtx/code/zig/zig/lib/libc/include/generic-musl/sys/time.h:38:9
pub const timeradd = @compileError("unable to translate C expr: expected ')' instead got '='"); // /home/vrtx/code/zig/zig/lib/libc/include/generic-musl/sys/time.h:40:9
pub const timersub = @compileError("unable to translate C expr: expected ')' instead got '='"); // /home/vrtx/code/zig/zig/lib/libc/include/generic-musl/sys/time.h:43:9
pub const _LINUX_IOCTL_H = "";
pub const _ASM_GENERIC_IOCTL_H = "";
pub const _IOC_NRBITS = @as(c_int, 8);
pub const _IOC_TYPEBITS = @as(c_int, 8);
pub const _IOC_SIZEBITS = @as(c_int, 14);
pub const _IOC_DIRBITS = @as(c_int, 2);
pub const _IOC_NRMASK = (@as(c_int, 1) << _IOC_NRBITS) - @as(c_int, 1);
pub const _IOC_TYPEMASK = (@as(c_int, 1) << _IOC_TYPEBITS) - @as(c_int, 1);
pub const _IOC_SIZEMASK = (@as(c_int, 1) << _IOC_SIZEBITS) - @as(c_int, 1);
pub const _IOC_DIRMASK = (@as(c_int, 1) << _IOC_DIRBITS) - @as(c_int, 1);
pub const _IOC_NRSHIFT = @as(c_int, 0);
pub const _IOC_TYPESHIFT = _IOC_NRSHIFT + _IOC_NRBITS;
pub const _IOC_SIZESHIFT = _IOC_TYPESHIFT + _IOC_TYPEBITS;
pub const _IOC_DIRSHIFT = _IOC_SIZESHIFT + _IOC_SIZEBITS;
pub const _IOC_NONE = @as(c_uint, 0);
pub const _IOC_WRITE = @as(c_uint, 1);
pub const _IOC_READ = @as(c_uint, 2);
pub inline fn _IOC(dir: anytype, @"type": anytype, nr: anytype, size: anytype) @TypeOf((((dir << _IOC_DIRSHIFT) | (@"type" << _IOC_TYPESHIFT)) | (nr << _IOC_NRSHIFT)) | (size << _IOC_SIZESHIFT)) {
    _ = &dir;
    _ = &@"type";
    _ = &nr;
    _ = &size;
    return (((dir << _IOC_DIRSHIFT) | (@"type" << _IOC_TYPESHIFT)) | (nr << _IOC_NRSHIFT)) | (size << _IOC_SIZESHIFT);
}
pub inline fn _IOC_TYPECHECK(t: anytype) @TypeOf(__helpers.sizeof(t)) {
    _ = &t;
    return __helpers.sizeof(t);
}
pub inline fn _IO(@"type": anytype, nr: anytype) @TypeOf(_IOC(_IOC_NONE, @"type", nr, @as(c_int, 0))) {
    _ = &@"type";
    _ = &nr;
    return _IOC(_IOC_NONE, @"type", nr, @as(c_int, 0));
}
pub inline fn _IOR(@"type": anytype, nr: anytype, argtype: anytype) @TypeOf(_IOC(_IOC_READ, @"type", nr, _IOC_TYPECHECK(argtype))) {
    _ = &@"type";
    _ = &nr;
    _ = &argtype;
    return _IOC(_IOC_READ, @"type", nr, _IOC_TYPECHECK(argtype));
}
pub inline fn _IOW(@"type": anytype, nr: anytype, argtype: anytype) @TypeOf(_IOC(_IOC_WRITE, @"type", nr, _IOC_TYPECHECK(argtype))) {
    _ = &@"type";
    _ = &nr;
    _ = &argtype;
    return _IOC(_IOC_WRITE, @"type", nr, _IOC_TYPECHECK(argtype));
}
pub inline fn _IOWR(@"type": anytype, nr: anytype, argtype: anytype) @TypeOf(_IOC(_IOC_READ | _IOC_WRITE, @"type", nr, _IOC_TYPECHECK(argtype))) {
    _ = &@"type";
    _ = &nr;
    _ = &argtype;
    return _IOC(_IOC_READ | _IOC_WRITE, @"type", nr, _IOC_TYPECHECK(argtype));
}
pub inline fn _IOR_BAD(@"type": anytype, nr: anytype, argtype: anytype) @TypeOf(_IOC(_IOC_READ, @"type", nr, __helpers.sizeof(argtype))) {
    _ = &@"type";
    _ = &nr;
    _ = &argtype;
    return _IOC(_IOC_READ, @"type", nr, __helpers.sizeof(argtype));
}
pub inline fn _IOW_BAD(@"type": anytype, nr: anytype, argtype: anytype) @TypeOf(_IOC(_IOC_WRITE, @"type", nr, __helpers.sizeof(argtype))) {
    _ = &@"type";
    _ = &nr;
    _ = &argtype;
    return _IOC(_IOC_WRITE, @"type", nr, __helpers.sizeof(argtype));
}
pub inline fn _IOWR_BAD(@"type": anytype, nr: anytype, argtype: anytype) @TypeOf(_IOC(_IOC_READ | _IOC_WRITE, @"type", nr, __helpers.sizeof(argtype))) {
    _ = &@"type";
    _ = &nr;
    _ = &argtype;
    return _IOC(_IOC_READ | _IOC_WRITE, @"type", nr, __helpers.sizeof(argtype));
}
pub inline fn _IOC_DIR(nr: anytype) @TypeOf((nr >> _IOC_DIRSHIFT) & _IOC_DIRMASK) {
    _ = &nr;
    return (nr >> _IOC_DIRSHIFT) & _IOC_DIRMASK;
}
pub inline fn _IOC_TYPE(nr: anytype) @TypeOf((nr >> _IOC_TYPESHIFT) & _IOC_TYPEMASK) {
    _ = &nr;
    return (nr >> _IOC_TYPESHIFT) & _IOC_TYPEMASK;
}
pub inline fn _IOC_NR(nr: anytype) @TypeOf((nr >> _IOC_NRSHIFT) & _IOC_NRMASK) {
    _ = &nr;
    return (nr >> _IOC_NRSHIFT) & _IOC_NRMASK;
}
pub inline fn _IOC_SIZE(nr: anytype) @TypeOf((nr >> _IOC_SIZESHIFT) & _IOC_SIZEMASK) {
    _ = &nr;
    return (nr >> _IOC_SIZESHIFT) & _IOC_SIZEMASK;
}
pub const IOC_IN = _IOC_WRITE << _IOC_DIRSHIFT;
pub const IOC_OUT = _IOC_READ << _IOC_DIRSHIFT;
pub const IOC_INOUT = (_IOC_WRITE | _IOC_READ) << _IOC_DIRSHIFT;
pub const IOCSIZE_MASK = _IOC_SIZEMASK << _IOC_SIZESHIFT;
pub const IOCSIZE_SHIFT = _IOC_SIZESHIFT;
pub const _LINUX_TYPES_H = "";
pub const _ASM_GENERIC_TYPES_H = "";
pub const _ASM_GENERIC_INT_LL64_H = "";
pub const __ASM_X86_BITSPERLONG_H = "";
pub const __BITS_PER_LONG = @as(c_int, 64);
pub const __ASM_GENERIC_BITS_PER_LONG = "";
pub const __BITS_PER_LONG_LONG = @as(c_int, 64);
pub const _LINUX_POSIX_TYPES_H = "";
pub const _LINUX_STDDEF_H = "";
pub const __always_inline = @compileError("unable to translate C expr: unexpected token '__inline__'"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/stddef.h:8:9
pub inline fn __struct_group_tag(TAG: anytype) @TypeOf(TAG) {
    _ = &TAG;
    return TAG;
}
pub const __struct_group = @compileError("unable to translate C expr: unexpected token 'union'"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/stddef.h:33:9
pub const __DECLARE_FLEX_ARRAY = @compileError("unable to translate macro: undefined identifier `__empty_`"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/stddef.h:54:9
pub inline fn __counted_by(m: anytype) void {
    _ = &m;
    return;
}
pub inline fn __counted_by_le(m: anytype) void {
    _ = &m;
    return;
}
pub inline fn __counted_by_be(m: anytype) void {
    _ = &m;
    return;
}
pub const __kernel_nonstring = "";
pub const __FD_SETSIZE = @as(c_int, 1024);
pub const _ASM_X86_POSIX_TYPES_64_H = "";
pub const __ASM_GENERIC_POSIX_TYPES_H = "";
pub const __bitwise = "";
pub const __bitwise__ = "";
pub const __aligned_u64 = @compileError("unable to translate macro: undefined identifier `aligned`"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/types.h:50:9
pub const __aligned_s64 = @compileError("unable to translate macro: undefined identifier `aligned`"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/types.h:51:9
pub const __aligned_be64 = @compileError("unable to translate macro: undefined identifier `aligned`"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/types.h:52:9
pub const __aligned_le64 = @compileError("unable to translate macro: undefined identifier `aligned`"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/types.h:53:9
pub const __V4L2_COMMON__ = "";
pub const V4L2_SEL_TGT_CROP = @as(c_int, 0x0000);
pub const V4L2_SEL_TGT_CROP_DEFAULT = @as(c_int, 0x0001);
pub const V4L2_SEL_TGT_CROP_BOUNDS = @as(c_int, 0x0002);
pub const V4L2_SEL_TGT_NATIVE_SIZE = @as(c_int, 0x0003);
pub const V4L2_SEL_TGT_COMPOSE = @as(c_int, 0x0100);
pub const V4L2_SEL_TGT_COMPOSE_DEFAULT = @as(c_int, 0x0101);
pub const V4L2_SEL_TGT_COMPOSE_BOUNDS = @as(c_int, 0x0102);
pub const V4L2_SEL_TGT_COMPOSE_PADDED = @as(c_int, 0x0103);
pub const V4L2_SEL_FLAG_GE = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_SEL_FLAG_LE = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_SEL_FLAG_KEEP_CONFIG = @as(c_int, 1) << @as(c_int, 2);
pub const V4L2_SEL_TGT_CROP_ACTIVE = V4L2_SEL_TGT_CROP;
pub const V4L2_SEL_TGT_COMPOSE_ACTIVE = V4L2_SEL_TGT_COMPOSE;
pub const V4L2_SUBDEV_SEL_TGT_CROP_ACTUAL = V4L2_SEL_TGT_CROP;
pub const V4L2_SUBDEV_SEL_TGT_COMPOSE_ACTUAL = V4L2_SEL_TGT_COMPOSE;
pub const V4L2_SUBDEV_SEL_TGT_CROP_BOUNDS = V4L2_SEL_TGT_CROP_BOUNDS;
pub const V4L2_SUBDEV_SEL_TGT_COMPOSE_BOUNDS = V4L2_SEL_TGT_COMPOSE_BOUNDS;
pub const V4L2_SUBDEV_SEL_FLAG_SIZE_GE = V4L2_SEL_FLAG_GE;
pub const V4L2_SUBDEV_SEL_FLAG_SIZE_LE = V4L2_SEL_FLAG_LE;
pub const V4L2_SUBDEV_SEL_FLAG_KEEP_CONFIG = V4L2_SEL_FLAG_KEEP_CONFIG;
pub const __LINUX_V4L2_CONTROLS_H = "";
pub const _LINUX_CONST_H = "";
pub const __AC = @compileError("unable to translate C expr: expected ')' instead got '##'"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/const.h:20:9
pub inline fn _AC(X: anytype, Y: anytype) @TypeOf(__AC(X, Y)) {
    _ = &X;
    _ = &Y;
    return __AC(X, Y);
}
pub const _AT = __helpers.CAST_OR_CALL;
pub const _UL = @compileError("unable to translate macro: undefined identifier `UL`"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/const.h:25:9
pub const _ULL = @compileError("unable to translate macro: undefined identifier `ULL`"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/const.h:26:9
pub inline fn _BITUL(x: anytype) @TypeOf(_UL(@as(c_int, 1)) << x) {
    _ = &x;
    return _UL(@as(c_int, 1)) << x;
}
pub inline fn _BITULL(x: anytype) @TypeOf(_ULL(@as(c_int, 1)) << x) {
    _ = &x;
    return _ULL(@as(c_int, 1)) << x;
}
pub const _BIT128 = @compileError("unable to translate C expr: expected ')' instead got '__int128'"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/const.h:45:9
pub const __ALIGN_KERNEL = @compileError("unable to translate C expr: unexpected token '__typeof__'"); // /home/vrtx/code/zig/zig/lib/libc/include/any-linux-any/linux/const.h:48:9
pub inline fn __ALIGN_KERNEL_MASK(x: anytype, mask: anytype) @TypeOf((x + mask) & ~mask) {
    _ = &x;
    _ = &mask;
    return (x + mask) & ~mask;
}
pub inline fn __KERNEL_DIV_ROUND_UP(n: anytype, d: anytype) @TypeOf(__helpers.div((n + d) - @as(c_int, 1), d)) {
    _ = &n;
    _ = &d;
    return __helpers.div((n + d) - @as(c_int, 1), d);
}
pub const V4L2_CTRL_CLASS_USER = __helpers.promoteIntLiteral(c_int, 0x00980000, .hex);
pub const V4L2_CTRL_CLASS_CODEC = __helpers.promoteIntLiteral(c_int, 0x00990000, .hex);
pub const V4L2_CTRL_CLASS_CAMERA = __helpers.promoteIntLiteral(c_int, 0x009a0000, .hex);
pub const V4L2_CTRL_CLASS_FM_TX = __helpers.promoteIntLiteral(c_int, 0x009b0000, .hex);
pub const V4L2_CTRL_CLASS_FLASH = __helpers.promoteIntLiteral(c_int, 0x009c0000, .hex);
pub const V4L2_CTRL_CLASS_JPEG = __helpers.promoteIntLiteral(c_int, 0x009d0000, .hex);
pub const V4L2_CTRL_CLASS_IMAGE_SOURCE = __helpers.promoteIntLiteral(c_int, 0x009e0000, .hex);
pub const V4L2_CTRL_CLASS_IMAGE_PROC = __helpers.promoteIntLiteral(c_int, 0x009f0000, .hex);
pub const V4L2_CTRL_CLASS_DV = __helpers.promoteIntLiteral(c_int, 0x00a00000, .hex);
pub const V4L2_CTRL_CLASS_FM_RX = __helpers.promoteIntLiteral(c_int, 0x00a10000, .hex);
pub const V4L2_CTRL_CLASS_RF_TUNER = __helpers.promoteIntLiteral(c_int, 0x00a20000, .hex);
pub const V4L2_CTRL_CLASS_DETECT = __helpers.promoteIntLiteral(c_int, 0x00a30000, .hex);
pub const V4L2_CTRL_CLASS_CODEC_STATELESS = __helpers.promoteIntLiteral(c_int, 0x00a40000, .hex);
pub const V4L2_CTRL_CLASS_COLORIMETRY = __helpers.promoteIntLiteral(c_int, 0x00a50000, .hex);
pub const V4L2_CID_BASE = V4L2_CTRL_CLASS_USER | @as(c_int, 0x900);
pub const V4L2_CID_USER_BASE = V4L2_CID_BASE;
pub const V4L2_CID_USER_CLASS = V4L2_CTRL_CLASS_USER | @as(c_int, 1);
pub const V4L2_CID_BRIGHTNESS = V4L2_CID_BASE + @as(c_int, 0);
pub const V4L2_CID_CONTRAST = V4L2_CID_BASE + @as(c_int, 1);
pub const V4L2_CID_SATURATION = V4L2_CID_BASE + @as(c_int, 2);
pub const V4L2_CID_HUE = V4L2_CID_BASE + @as(c_int, 3);
pub const V4L2_CID_AUDIO_VOLUME = V4L2_CID_BASE + @as(c_int, 5);
pub const V4L2_CID_AUDIO_BALANCE = V4L2_CID_BASE + @as(c_int, 6);
pub const V4L2_CID_AUDIO_BASS = V4L2_CID_BASE + @as(c_int, 7);
pub const V4L2_CID_AUDIO_TREBLE = V4L2_CID_BASE + @as(c_int, 8);
pub const V4L2_CID_AUDIO_MUTE = V4L2_CID_BASE + @as(c_int, 9);
pub const V4L2_CID_AUDIO_LOUDNESS = V4L2_CID_BASE + @as(c_int, 10);
pub const V4L2_CID_BLACK_LEVEL = V4L2_CID_BASE + @as(c_int, 11);
pub const V4L2_CID_AUTO_WHITE_BALANCE = V4L2_CID_BASE + @as(c_int, 12);
pub const V4L2_CID_DO_WHITE_BALANCE = V4L2_CID_BASE + @as(c_int, 13);
pub const V4L2_CID_RED_BALANCE = V4L2_CID_BASE + @as(c_int, 14);
pub const V4L2_CID_BLUE_BALANCE = V4L2_CID_BASE + @as(c_int, 15);
pub const V4L2_CID_GAMMA = V4L2_CID_BASE + @as(c_int, 16);
pub const V4L2_CID_WHITENESS = V4L2_CID_GAMMA;
pub const V4L2_CID_EXPOSURE = V4L2_CID_BASE + @as(c_int, 17);
pub const V4L2_CID_AUTOGAIN = V4L2_CID_BASE + @as(c_int, 18);
pub const V4L2_CID_GAIN = V4L2_CID_BASE + @as(c_int, 19);
pub const V4L2_CID_HFLIP = V4L2_CID_BASE + @as(c_int, 20);
pub const V4L2_CID_VFLIP = V4L2_CID_BASE + @as(c_int, 21);
pub const V4L2_CID_POWER_LINE_FREQUENCY = V4L2_CID_BASE + @as(c_int, 24);
pub const V4L2_CID_HUE_AUTO = V4L2_CID_BASE + @as(c_int, 25);
pub const V4L2_CID_WHITE_BALANCE_TEMPERATURE = V4L2_CID_BASE + @as(c_int, 26);
pub const V4L2_CID_SHARPNESS = V4L2_CID_BASE + @as(c_int, 27);
pub const V4L2_CID_BACKLIGHT_COMPENSATION = V4L2_CID_BASE + @as(c_int, 28);
pub const V4L2_CID_CHROMA_AGC = V4L2_CID_BASE + @as(c_int, 29);
pub const V4L2_CID_COLOR_KILLER = V4L2_CID_BASE + @as(c_int, 30);
pub const V4L2_CID_COLORFX = V4L2_CID_BASE + @as(c_int, 31);
pub const V4L2_CID_AUTOBRIGHTNESS = V4L2_CID_BASE + @as(c_int, 32);
pub const V4L2_CID_BAND_STOP_FILTER = V4L2_CID_BASE + @as(c_int, 33);
pub const V4L2_CID_ROTATE = V4L2_CID_BASE + @as(c_int, 34);
pub const V4L2_CID_BG_COLOR = V4L2_CID_BASE + @as(c_int, 35);
pub const V4L2_CID_CHROMA_GAIN = V4L2_CID_BASE + @as(c_int, 36);
pub const V4L2_CID_ILLUMINATORS_1 = V4L2_CID_BASE + @as(c_int, 37);
pub const V4L2_CID_ILLUMINATORS_2 = V4L2_CID_BASE + @as(c_int, 38);
pub const V4L2_CID_MIN_BUFFERS_FOR_CAPTURE = V4L2_CID_BASE + @as(c_int, 39);
pub const V4L2_CID_MIN_BUFFERS_FOR_OUTPUT = V4L2_CID_BASE + @as(c_int, 40);
pub const V4L2_CID_ALPHA_COMPONENT = V4L2_CID_BASE + @as(c_int, 41);
pub const V4L2_CID_COLORFX_CBCR = V4L2_CID_BASE + @as(c_int, 42);
pub const V4L2_CID_COLORFX_RGB = V4L2_CID_BASE + @as(c_int, 43);
pub const V4L2_CID_LASTP1 = V4L2_CID_BASE + @as(c_int, 44);
pub const V4L2_CID_USER_MEYE_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1000);
pub const V4L2_CID_USER_BTTV_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1010);
pub const V4L2_CID_USER_S2255_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1030);
pub const V4L2_CID_USER_SI476X_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1040);
pub const V4L2_CID_USER_TI_VPE_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1050);
pub const V4L2_CID_USER_SAA7134_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1060);
pub const V4L2_CID_USER_ADV7180_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1070);
pub const V4L2_CID_USER_TC358743_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1080);
pub const V4L2_CID_USER_MAX217X_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1090);
pub const V4L2_CID_USER_IMX_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x10b0);
pub const V4L2_CID_USER_ATMEL_ISC_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x10c0);
pub const V4L2_CID_USER_CODA_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x10e0);
pub const V4L2_CID_USER_CCS_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x10f0);
pub const V4L2_CID_USER_ALLEGRO_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1170);
pub const V4L2_CID_USER_ISL7998X_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1180);
pub const V4L2_CID_USER_DW100_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x1190);
pub const V4L2_CID_USER_ASPEED_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x11a0);
pub const V4L2_CID_USER_NPCM_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x11b0);
pub const V4L2_CID_USER_THP7312_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x11c0);
pub const V4L2_CID_USER_UVC_BASE = V4L2_CID_USER_BASE + @as(c_int, 0x11e0);
pub const V4L2_CID_CODEC_BASE = V4L2_CTRL_CLASS_CODEC | @as(c_int, 0x900);
pub const V4L2_CID_CODEC_CLASS = V4L2_CTRL_CLASS_CODEC | @as(c_int, 1);
pub const V4L2_CID_MPEG_STREAM_TYPE = V4L2_CID_CODEC_BASE + @as(c_int, 0);
pub const V4L2_CID_MPEG_STREAM_PID_PMT = V4L2_CID_CODEC_BASE + @as(c_int, 1);
pub const V4L2_CID_MPEG_STREAM_PID_AUDIO = V4L2_CID_CODEC_BASE + @as(c_int, 2);
pub const V4L2_CID_MPEG_STREAM_PID_VIDEO = V4L2_CID_CODEC_BASE + @as(c_int, 3);
pub const V4L2_CID_MPEG_STREAM_PID_PCR = V4L2_CID_CODEC_BASE + @as(c_int, 4);
pub const V4L2_CID_MPEG_STREAM_PES_ID_AUDIO = V4L2_CID_CODEC_BASE + @as(c_int, 5);
pub const V4L2_CID_MPEG_STREAM_PES_ID_VIDEO = V4L2_CID_CODEC_BASE + @as(c_int, 6);
pub const V4L2_CID_MPEG_STREAM_VBI_FMT = V4L2_CID_CODEC_BASE + @as(c_int, 7);
pub const V4L2_CID_MPEG_AUDIO_SAMPLING_FREQ = V4L2_CID_CODEC_BASE + @as(c_int, 100);
pub const V4L2_CID_MPEG_AUDIO_ENCODING = V4L2_CID_CODEC_BASE + @as(c_int, 101);
pub const V4L2_CID_MPEG_AUDIO_L1_BITRATE = V4L2_CID_CODEC_BASE + @as(c_int, 102);
pub const V4L2_CID_MPEG_AUDIO_L2_BITRATE = V4L2_CID_CODEC_BASE + @as(c_int, 103);
pub const V4L2_CID_MPEG_AUDIO_L3_BITRATE = V4L2_CID_CODEC_BASE + @as(c_int, 104);
pub const V4L2_CID_MPEG_AUDIO_MODE = V4L2_CID_CODEC_BASE + @as(c_int, 105);
pub const V4L2_CID_MPEG_AUDIO_MODE_EXTENSION = V4L2_CID_CODEC_BASE + @as(c_int, 106);
pub const V4L2_CID_MPEG_AUDIO_EMPHASIS = V4L2_CID_CODEC_BASE + @as(c_int, 107);
pub const V4L2_CID_MPEG_AUDIO_CRC = V4L2_CID_CODEC_BASE + @as(c_int, 108);
pub const V4L2_CID_MPEG_AUDIO_MUTE = V4L2_CID_CODEC_BASE + @as(c_int, 109);
pub const V4L2_CID_MPEG_AUDIO_AAC_BITRATE = V4L2_CID_CODEC_BASE + @as(c_int, 110);
pub const V4L2_CID_MPEG_AUDIO_AC3_BITRATE = V4L2_CID_CODEC_BASE + @as(c_int, 111);
pub const V4L2_CID_MPEG_AUDIO_DEC_PLAYBACK = V4L2_CID_CODEC_BASE + @as(c_int, 112);
pub const V4L2_CID_MPEG_AUDIO_DEC_MULTILINGUAL_PLAYBACK = V4L2_CID_CODEC_BASE + @as(c_int, 113);
pub const V4L2_CID_MPEG_VIDEO_ENCODING = V4L2_CID_CODEC_BASE + @as(c_int, 200);
pub const V4L2_CID_MPEG_VIDEO_ASPECT = V4L2_CID_CODEC_BASE + @as(c_int, 201);
pub const V4L2_CID_MPEG_VIDEO_B_FRAMES = V4L2_CID_CODEC_BASE + @as(c_int, 202);
pub const V4L2_CID_MPEG_VIDEO_GOP_SIZE = V4L2_CID_CODEC_BASE + @as(c_int, 203);
pub const V4L2_CID_MPEG_VIDEO_GOP_CLOSURE = V4L2_CID_CODEC_BASE + @as(c_int, 204);
pub const V4L2_CID_MPEG_VIDEO_PULLDOWN = V4L2_CID_CODEC_BASE + @as(c_int, 205);
pub const V4L2_CID_MPEG_VIDEO_BITRATE_MODE = V4L2_CID_CODEC_BASE + @as(c_int, 206);
pub const V4L2_CID_MPEG_VIDEO_BITRATE = V4L2_CID_CODEC_BASE + @as(c_int, 207);
pub const V4L2_CID_MPEG_VIDEO_BITRATE_PEAK = V4L2_CID_CODEC_BASE + @as(c_int, 208);
pub const V4L2_CID_MPEG_VIDEO_TEMPORAL_DECIMATION = V4L2_CID_CODEC_BASE + @as(c_int, 209);
pub const V4L2_CID_MPEG_VIDEO_MUTE = V4L2_CID_CODEC_BASE + @as(c_int, 210);
pub const V4L2_CID_MPEG_VIDEO_MUTE_YUV = V4L2_CID_CODEC_BASE + @as(c_int, 211);
pub const V4L2_CID_MPEG_VIDEO_DECODER_SLICE_INTERFACE = V4L2_CID_CODEC_BASE + @as(c_int, 212);
pub const V4L2_CID_MPEG_VIDEO_DECODER_MPEG4_DEBLOCK_FILTER = V4L2_CID_CODEC_BASE + @as(c_int, 213);
pub const V4L2_CID_MPEG_VIDEO_CYCLIC_INTRA_REFRESH_MB = V4L2_CID_CODEC_BASE + @as(c_int, 214);
pub const V4L2_CID_MPEG_VIDEO_FRAME_RC_ENABLE = V4L2_CID_CODEC_BASE + @as(c_int, 215);
pub const V4L2_CID_MPEG_VIDEO_HEADER_MODE = V4L2_CID_CODEC_BASE + @as(c_int, 216);
pub const V4L2_CID_MPEG_VIDEO_MAX_REF_PIC = V4L2_CID_CODEC_BASE + @as(c_int, 217);
pub const V4L2_CID_MPEG_VIDEO_MB_RC_ENABLE = V4L2_CID_CODEC_BASE + @as(c_int, 218);
pub const V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_BYTES = V4L2_CID_CODEC_BASE + @as(c_int, 219);
pub const V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_MB = V4L2_CID_CODEC_BASE + @as(c_int, 220);
pub const V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MODE = V4L2_CID_CODEC_BASE + @as(c_int, 221);
pub const V4L2_CID_MPEG_VIDEO_VBV_SIZE = V4L2_CID_CODEC_BASE + @as(c_int, 222);
pub const V4L2_CID_MPEG_VIDEO_DEC_PTS = V4L2_CID_CODEC_BASE + @as(c_int, 223);
pub const V4L2_CID_MPEG_VIDEO_DEC_FRAME = V4L2_CID_CODEC_BASE + @as(c_int, 224);
pub const V4L2_CID_MPEG_VIDEO_VBV_DELAY = V4L2_CID_CODEC_BASE + @as(c_int, 225);
pub const V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER = V4L2_CID_CODEC_BASE + @as(c_int, 226);
pub const V4L2_CID_MPEG_VIDEO_MV_H_SEARCH_RANGE = V4L2_CID_CODEC_BASE + @as(c_int, 227);
pub const V4L2_CID_MPEG_VIDEO_MV_V_SEARCH_RANGE = V4L2_CID_CODEC_BASE + @as(c_int, 228);
pub const V4L2_CID_MPEG_VIDEO_FORCE_KEY_FRAME = V4L2_CID_CODEC_BASE + @as(c_int, 229);
pub const V4L2_CID_MPEG_VIDEO_BASELAYER_PRIORITY_ID = V4L2_CID_CODEC_BASE + @as(c_int, 230);
pub const V4L2_CID_MPEG_VIDEO_AU_DELIMITER = V4L2_CID_CODEC_BASE + @as(c_int, 231);
pub const V4L2_CID_MPEG_VIDEO_LTR_COUNT = V4L2_CID_CODEC_BASE + @as(c_int, 232);
pub const V4L2_CID_MPEG_VIDEO_FRAME_LTR_INDEX = V4L2_CID_CODEC_BASE + @as(c_int, 233);
pub const V4L2_CID_MPEG_VIDEO_USE_LTR_FRAMES = V4L2_CID_CODEC_BASE + @as(c_int, 234);
pub const V4L2_CID_MPEG_VIDEO_DEC_CONCEAL_COLOR = V4L2_CID_CODEC_BASE + @as(c_int, 235);
pub const V4L2_CID_MPEG_VIDEO_INTRA_REFRESH_PERIOD = V4L2_CID_CODEC_BASE + @as(c_int, 236);
pub const V4L2_CID_MPEG_VIDEO_INTRA_REFRESH_PERIOD_TYPE = V4L2_CID_CODEC_BASE + @as(c_int, 237);
pub const V4L2_CID_MPEG_VIDEO_MPEG2_LEVEL = V4L2_CID_CODEC_BASE + @as(c_int, 270);
pub const V4L2_CID_MPEG_VIDEO_MPEG2_PROFILE = V4L2_CID_CODEC_BASE + @as(c_int, 271);
pub const V4L2_CID_FWHT_I_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 290);
pub const V4L2_CID_FWHT_P_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 291);
pub const V4L2_CID_MPEG_VIDEO_H263_I_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 300);
pub const V4L2_CID_MPEG_VIDEO_H263_P_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 301);
pub const V4L2_CID_MPEG_VIDEO_H263_B_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 302);
pub const V4L2_CID_MPEG_VIDEO_H263_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 303);
pub const V4L2_CID_MPEG_VIDEO_H263_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 304);
pub const V4L2_CID_MPEG_VIDEO_H264_I_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 350);
pub const V4L2_CID_MPEG_VIDEO_H264_P_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 351);
pub const V4L2_CID_MPEG_VIDEO_H264_B_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 352);
pub const V4L2_CID_MPEG_VIDEO_H264_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 353);
pub const V4L2_CID_MPEG_VIDEO_H264_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 354);
pub const V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM = V4L2_CID_CODEC_BASE + @as(c_int, 355);
pub const V4L2_CID_MPEG_VIDEO_H264_CPB_SIZE = V4L2_CID_CODEC_BASE + @as(c_int, 356);
pub const V4L2_CID_MPEG_VIDEO_H264_ENTROPY_MODE = V4L2_CID_CODEC_BASE + @as(c_int, 357);
pub const V4L2_CID_MPEG_VIDEO_H264_I_PERIOD = V4L2_CID_CODEC_BASE + @as(c_int, 358);
pub const V4L2_CID_MPEG_VIDEO_H264_LEVEL = V4L2_CID_CODEC_BASE + @as(c_int, 359);
pub const V4L2_CID_MPEG_VIDEO_H264_LOOP_FILTER_ALPHA = V4L2_CID_CODEC_BASE + @as(c_int, 360);
pub const V4L2_CID_MPEG_VIDEO_H264_LOOP_FILTER_BETA = V4L2_CID_CODEC_BASE + @as(c_int, 361);
pub const V4L2_CID_MPEG_VIDEO_H264_LOOP_FILTER_MODE = V4L2_CID_CODEC_BASE + @as(c_int, 362);
pub const V4L2_CID_MPEG_VIDEO_H264_PROFILE = V4L2_CID_CODEC_BASE + @as(c_int, 363);
pub const V4L2_CID_MPEG_VIDEO_H264_VUI_EXT_SAR_HEIGHT = V4L2_CID_CODEC_BASE + @as(c_int, 364);
pub const V4L2_CID_MPEG_VIDEO_H264_VUI_EXT_SAR_WIDTH = V4L2_CID_CODEC_BASE + @as(c_int, 365);
pub const V4L2_CID_MPEG_VIDEO_H264_VUI_SAR_ENABLE = V4L2_CID_CODEC_BASE + @as(c_int, 366);
pub const V4L2_CID_MPEG_VIDEO_H264_VUI_SAR_IDC = V4L2_CID_CODEC_BASE + @as(c_int, 367);
pub const V4L2_CID_MPEG_VIDEO_H264_SEI_FRAME_PACKING = V4L2_CID_CODEC_BASE + @as(c_int, 368);
pub const V4L2_CID_MPEG_VIDEO_H264_SEI_FP_CURRENT_FRAME_0 = V4L2_CID_CODEC_BASE + @as(c_int, 369);
pub const V4L2_CID_MPEG_VIDEO_H264_SEI_FP_ARRANGEMENT_TYPE = V4L2_CID_CODEC_BASE + @as(c_int, 370);
pub const V4L2_CID_MPEG_VIDEO_H264_FMO = V4L2_CID_CODEC_BASE + @as(c_int, 371);
pub const V4L2_CID_MPEG_VIDEO_H264_FMO_MAP_TYPE = V4L2_CID_CODEC_BASE + @as(c_int, 372);
pub const V4L2_CID_MPEG_VIDEO_H264_FMO_SLICE_GROUP = V4L2_CID_CODEC_BASE + @as(c_int, 373);
pub const V4L2_CID_MPEG_VIDEO_H264_FMO_CHANGE_DIRECTION = V4L2_CID_CODEC_BASE + @as(c_int, 374);
pub const V4L2_CID_MPEG_VIDEO_H264_FMO_CHANGE_RATE = V4L2_CID_CODEC_BASE + @as(c_int, 375);
pub const V4L2_CID_MPEG_VIDEO_H264_FMO_RUN_LENGTH = V4L2_CID_CODEC_BASE + @as(c_int, 376);
pub const V4L2_CID_MPEG_VIDEO_H264_ASO = V4L2_CID_CODEC_BASE + @as(c_int, 377);
pub const V4L2_CID_MPEG_VIDEO_H264_ASO_SLICE_ORDER = V4L2_CID_CODEC_BASE + @as(c_int, 378);
pub const V4L2_CID_MPEG_VIDEO_H264_HIERARCHICAL_CODING = V4L2_CID_CODEC_BASE + @as(c_int, 379);
pub const V4L2_CID_MPEG_VIDEO_H264_HIERARCHICAL_CODING_TYPE = V4L2_CID_CODEC_BASE + @as(c_int, 380);
pub const V4L2_CID_MPEG_VIDEO_H264_HIERARCHICAL_CODING_LAYER = V4L2_CID_CODEC_BASE + @as(c_int, 381);
pub const V4L2_CID_MPEG_VIDEO_H264_HIERARCHICAL_CODING_LAYER_QP = V4L2_CID_CODEC_BASE + @as(c_int, 382);
pub const V4L2_CID_MPEG_VIDEO_H264_CONSTRAINED_INTRA_PREDICTION = V4L2_CID_CODEC_BASE + @as(c_int, 383);
pub const V4L2_CID_MPEG_VIDEO_H264_CHROMA_QP_INDEX_OFFSET = V4L2_CID_CODEC_BASE + @as(c_int, 384);
pub const V4L2_CID_MPEG_VIDEO_H264_I_FRAME_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 385);
pub const V4L2_CID_MPEG_VIDEO_H264_I_FRAME_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 386);
pub const V4L2_CID_MPEG_VIDEO_H264_P_FRAME_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 387);
pub const V4L2_CID_MPEG_VIDEO_H264_P_FRAME_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 388);
pub const V4L2_CID_MPEG_VIDEO_H264_B_FRAME_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 389);
pub const V4L2_CID_MPEG_VIDEO_H264_B_FRAME_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 390);
pub const V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L0_BR = V4L2_CID_CODEC_BASE + @as(c_int, 391);
pub const V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L1_BR = V4L2_CID_CODEC_BASE + @as(c_int, 392);
pub const V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L2_BR = V4L2_CID_CODEC_BASE + @as(c_int, 393);
pub const V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L3_BR = V4L2_CID_CODEC_BASE + @as(c_int, 394);
pub const V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L4_BR = V4L2_CID_CODEC_BASE + @as(c_int, 395);
pub const V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L5_BR = V4L2_CID_CODEC_BASE + @as(c_int, 396);
pub const V4L2_CID_MPEG_VIDEO_H264_HIER_CODING_L6_BR = V4L2_CID_CODEC_BASE + @as(c_int, 397);
pub const V4L2_CID_MPEG_VIDEO_MPEG4_I_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 400);
pub const V4L2_CID_MPEG_VIDEO_MPEG4_P_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 401);
pub const V4L2_CID_MPEG_VIDEO_MPEG4_B_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 402);
pub const V4L2_CID_MPEG_VIDEO_MPEG4_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 403);
pub const V4L2_CID_MPEG_VIDEO_MPEG4_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 404);
pub const V4L2_CID_MPEG_VIDEO_MPEG4_LEVEL = V4L2_CID_CODEC_BASE + @as(c_int, 405);
pub const V4L2_CID_MPEG_VIDEO_MPEG4_PROFILE = V4L2_CID_CODEC_BASE + @as(c_int, 406);
pub const V4L2_CID_MPEG_VIDEO_MPEG4_QPEL = V4L2_CID_CODEC_BASE + @as(c_int, 407);
pub const V4L2_CID_MPEG_VIDEO_VPX_NUM_PARTITIONS = V4L2_CID_CODEC_BASE + @as(c_int, 500);
pub const V4L2_CID_MPEG_VIDEO_VPX_IMD_DISABLE_4X4 = V4L2_CID_CODEC_BASE + @as(c_int, 501);
pub const V4L2_CID_MPEG_VIDEO_VPX_NUM_REF_FRAMES = V4L2_CID_CODEC_BASE + @as(c_int, 502);
pub const V4L2_CID_MPEG_VIDEO_VPX_FILTER_LEVEL = V4L2_CID_CODEC_BASE + @as(c_int, 503);
pub const V4L2_CID_MPEG_VIDEO_VPX_FILTER_SHARPNESS = V4L2_CID_CODEC_BASE + @as(c_int, 504);
pub const V4L2_CID_MPEG_VIDEO_VPX_GOLDEN_FRAME_REF_PERIOD = V4L2_CID_CODEC_BASE + @as(c_int, 505);
pub const V4L2_CID_MPEG_VIDEO_VPX_GOLDEN_FRAME_SEL = V4L2_CID_CODEC_BASE + @as(c_int, 506);
pub const V4L2_CID_MPEG_VIDEO_VPX_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 507);
pub const V4L2_CID_MPEG_VIDEO_VPX_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 508);
pub const V4L2_CID_MPEG_VIDEO_VPX_I_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 509);
pub const V4L2_CID_MPEG_VIDEO_VPX_P_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 510);
pub const V4L2_CID_MPEG_VIDEO_VP8_PROFILE = V4L2_CID_CODEC_BASE + @as(c_int, 511);
pub const V4L2_CID_MPEG_VIDEO_VPX_PROFILE = V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
pub const V4L2_CID_MPEG_VIDEO_VP9_PROFILE = V4L2_CID_CODEC_BASE + @as(c_int, 512);
pub const V4L2_CID_MPEG_VIDEO_VP9_LEVEL = V4L2_CID_CODEC_BASE + @as(c_int, 513);
pub const V4L2_CID_MPEG_VIDEO_HEVC_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 600);
pub const V4L2_CID_MPEG_VIDEO_HEVC_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 601);
pub const V4L2_CID_MPEG_VIDEO_HEVC_I_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 602);
pub const V4L2_CID_MPEG_VIDEO_HEVC_P_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 603);
pub const V4L2_CID_MPEG_VIDEO_HEVC_B_FRAME_QP = V4L2_CID_CODEC_BASE + @as(c_int, 604);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_QP = V4L2_CID_CODEC_BASE + @as(c_int, 605);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_TYPE = V4L2_CID_CODEC_BASE + @as(c_int, 606);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_LAYER = V4L2_CID_CODEC_BASE + @as(c_int, 607);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L0_QP = V4L2_CID_CODEC_BASE + @as(c_int, 608);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L1_QP = V4L2_CID_CODEC_BASE + @as(c_int, 609);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L2_QP = V4L2_CID_CODEC_BASE + @as(c_int, 610);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L3_QP = V4L2_CID_CODEC_BASE + @as(c_int, 611);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L4_QP = V4L2_CID_CODEC_BASE + @as(c_int, 612);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L5_QP = V4L2_CID_CODEC_BASE + @as(c_int, 613);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L6_QP = V4L2_CID_CODEC_BASE + @as(c_int, 614);
pub const V4L2_CID_MPEG_VIDEO_HEVC_PROFILE = V4L2_CID_CODEC_BASE + @as(c_int, 615);
pub const V4L2_CID_MPEG_VIDEO_HEVC_LEVEL = V4L2_CID_CODEC_BASE + @as(c_int, 616);
pub const V4L2_CID_MPEG_VIDEO_HEVC_FRAME_RATE_RESOLUTION = V4L2_CID_CODEC_BASE + @as(c_int, 617);
pub const V4L2_CID_MPEG_VIDEO_HEVC_TIER = V4L2_CID_CODEC_BASE + @as(c_int, 618);
pub const V4L2_CID_MPEG_VIDEO_HEVC_MAX_PARTITION_DEPTH = V4L2_CID_CODEC_BASE + @as(c_int, 619);
pub const V4L2_CID_MPEG_VIDEO_HEVC_LOOP_FILTER_MODE = V4L2_CID_CODEC_BASE + @as(c_int, 620);
pub const V4L2_CID_MPEG_VIDEO_HEVC_LF_BETA_OFFSET_DIV2 = V4L2_CID_CODEC_BASE + @as(c_int, 621);
pub const V4L2_CID_MPEG_VIDEO_HEVC_LF_TC_OFFSET_DIV2 = V4L2_CID_CODEC_BASE + @as(c_int, 622);
pub const V4L2_CID_MPEG_VIDEO_HEVC_REFRESH_TYPE = V4L2_CID_CODEC_BASE + @as(c_int, 623);
pub const V4L2_CID_MPEG_VIDEO_HEVC_REFRESH_PERIOD = V4L2_CID_CODEC_BASE + @as(c_int, 624);
pub const V4L2_CID_MPEG_VIDEO_HEVC_LOSSLESS_CU = V4L2_CID_CODEC_BASE + @as(c_int, 625);
pub const V4L2_CID_MPEG_VIDEO_HEVC_CONST_INTRA_PRED = V4L2_CID_CODEC_BASE + @as(c_int, 626);
pub const V4L2_CID_MPEG_VIDEO_HEVC_WAVEFRONT = V4L2_CID_CODEC_BASE + @as(c_int, 627);
pub const V4L2_CID_MPEG_VIDEO_HEVC_GENERAL_PB = V4L2_CID_CODEC_BASE + @as(c_int, 628);
pub const V4L2_CID_MPEG_VIDEO_HEVC_TEMPORAL_ID = V4L2_CID_CODEC_BASE + @as(c_int, 629);
pub const V4L2_CID_MPEG_VIDEO_HEVC_STRONG_SMOOTHING = V4L2_CID_CODEC_BASE + @as(c_int, 630);
pub const V4L2_CID_MPEG_VIDEO_HEVC_MAX_NUM_MERGE_MV_MINUS1 = V4L2_CID_CODEC_BASE + @as(c_int, 631);
pub const V4L2_CID_MPEG_VIDEO_HEVC_INTRA_PU_SPLIT = V4L2_CID_CODEC_BASE + @as(c_int, 632);
pub const V4L2_CID_MPEG_VIDEO_HEVC_TMV_PREDICTION = V4L2_CID_CODEC_BASE + @as(c_int, 633);
pub const V4L2_CID_MPEG_VIDEO_HEVC_WITHOUT_STARTCODE = V4L2_CID_CODEC_BASE + @as(c_int, 634);
pub const V4L2_CID_MPEG_VIDEO_HEVC_SIZE_OF_LENGTH_FIELD = V4L2_CID_CODEC_BASE + @as(c_int, 635);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L0_BR = V4L2_CID_CODEC_BASE + @as(c_int, 636);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L1_BR = V4L2_CID_CODEC_BASE + @as(c_int, 637);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L2_BR = V4L2_CID_CODEC_BASE + @as(c_int, 638);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L3_BR = V4L2_CID_CODEC_BASE + @as(c_int, 639);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L4_BR = V4L2_CID_CODEC_BASE + @as(c_int, 640);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L5_BR = V4L2_CID_CODEC_BASE + @as(c_int, 641);
pub const V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L6_BR = V4L2_CID_CODEC_BASE + @as(c_int, 642);
pub const V4L2_CID_MPEG_VIDEO_REF_NUMBER_FOR_PFRAMES = V4L2_CID_CODEC_BASE + @as(c_int, 643);
pub const V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR = V4L2_CID_CODEC_BASE + @as(c_int, 644);
pub const V4L2_CID_MPEG_VIDEO_CONSTANT_QUALITY = V4L2_CID_CODEC_BASE + @as(c_int, 645);
pub const V4L2_CID_MPEG_VIDEO_FRAME_SKIP_MODE = V4L2_CID_CODEC_BASE + @as(c_int, 646);
pub const V4L2_CID_MPEG_VIDEO_HEVC_I_FRAME_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 647);
pub const V4L2_CID_MPEG_VIDEO_HEVC_I_FRAME_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 648);
pub const V4L2_CID_MPEG_VIDEO_HEVC_P_FRAME_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 649);
pub const V4L2_CID_MPEG_VIDEO_HEVC_P_FRAME_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 650);
pub const V4L2_CID_MPEG_VIDEO_HEVC_B_FRAME_MIN_QP = V4L2_CID_CODEC_BASE + @as(c_int, 651);
pub const V4L2_CID_MPEG_VIDEO_HEVC_B_FRAME_MAX_QP = V4L2_CID_CODEC_BASE + @as(c_int, 652);
pub const V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY = V4L2_CID_CODEC_BASE + @as(c_int, 653);
pub const V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY_ENABLE = V4L2_CID_CODEC_BASE + @as(c_int, 654);
pub const V4L2_CID_MPEG_VIDEO_AV1_PROFILE = V4L2_CID_CODEC_BASE + @as(c_int, 655);
pub const V4L2_CID_MPEG_VIDEO_AV1_LEVEL = V4L2_CID_CODEC_BASE + @as(c_int, 656);
pub const V4L2_CID_MPEG_VIDEO_AVERAGE_QP = V4L2_CID_CODEC_BASE + @as(c_int, 657);
pub const V4L2_CID_CODEC_CX2341X_BASE = V4L2_CTRL_CLASS_CODEC | @as(c_int, 0x1000);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_SPATIAL_FILTER_MODE = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 0);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_SPATIAL_FILTER = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 1);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_LUMA_SPATIAL_FILTER_TYPE = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 2);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_CHROMA_SPATIAL_FILTER_TYPE = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 3);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_TEMPORAL_FILTER_MODE = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 4);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_TEMPORAL_FILTER = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 5);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_MEDIAN_FILTER_TYPE = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 6);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_LUMA_MEDIAN_FILTER_BOTTOM = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 7);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_LUMA_MEDIAN_FILTER_TOP = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 8);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_CHROMA_MEDIAN_FILTER_BOTTOM = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 9);
pub const V4L2_CID_MPEG_CX2341X_VIDEO_CHROMA_MEDIAN_FILTER_TOP = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 10);
pub const V4L2_CID_MPEG_CX2341X_STREAM_INSERT_NAV_PACKETS = V4L2_CID_CODEC_CX2341X_BASE + @as(c_int, 11);
pub const V4L2_CID_CODEC_MFC51_BASE = V4L2_CTRL_CLASS_CODEC | @as(c_int, 0x1100);
pub const V4L2_CID_MPEG_MFC51_VIDEO_DECODER_H264_DISPLAY_DELAY = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 0);
pub const V4L2_CID_MPEG_MFC51_VIDEO_DECODER_H264_DISPLAY_DELAY_ENABLE = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 1);
pub const V4L2_CID_MPEG_MFC51_VIDEO_FRAME_SKIP_MODE = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 2);
pub const V4L2_CID_MPEG_MFC51_VIDEO_FORCE_FRAME_TYPE = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 3);
pub const V4L2_CID_MPEG_MFC51_VIDEO_PADDING = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 4);
pub const V4L2_CID_MPEG_MFC51_VIDEO_PADDING_YUV = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 5);
pub const V4L2_CID_MPEG_MFC51_VIDEO_RC_FIXED_TARGET_BIT = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 6);
pub const V4L2_CID_MPEG_MFC51_VIDEO_RC_REACTION_COEFF = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 7);
pub const V4L2_CID_MPEG_MFC51_VIDEO_H264_ADAPTIVE_RC_ACTIVITY = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 50);
pub const V4L2_CID_MPEG_MFC51_VIDEO_H264_ADAPTIVE_RC_DARK = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 51);
pub const V4L2_CID_MPEG_MFC51_VIDEO_H264_ADAPTIVE_RC_SMOOTH = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 52);
pub const V4L2_CID_MPEG_MFC51_VIDEO_H264_ADAPTIVE_RC_STATIC = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 53);
pub const V4L2_CID_MPEG_MFC51_VIDEO_H264_NUM_REF_PIC_FOR_P = V4L2_CID_CODEC_MFC51_BASE + @as(c_int, 54);
pub const V4L2_CID_CAMERA_CLASS_BASE = V4L2_CTRL_CLASS_CAMERA | @as(c_int, 0x900);
pub const V4L2_CID_CAMERA_CLASS = V4L2_CTRL_CLASS_CAMERA | @as(c_int, 1);
pub const V4L2_CID_EXPOSURE_AUTO = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 1);
pub const V4L2_CID_EXPOSURE_ABSOLUTE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 2);
pub const V4L2_CID_EXPOSURE_AUTO_PRIORITY = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 3);
pub const V4L2_CID_PAN_RELATIVE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 4);
pub const V4L2_CID_TILT_RELATIVE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 5);
pub const V4L2_CID_PAN_RESET = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 6);
pub const V4L2_CID_TILT_RESET = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 7);
pub const V4L2_CID_PAN_ABSOLUTE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 8);
pub const V4L2_CID_TILT_ABSOLUTE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 9);
pub const V4L2_CID_FOCUS_ABSOLUTE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 10);
pub const V4L2_CID_FOCUS_RELATIVE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 11);
pub const V4L2_CID_FOCUS_AUTO = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 12);
pub const V4L2_CID_ZOOM_ABSOLUTE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 13);
pub const V4L2_CID_ZOOM_RELATIVE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 14);
pub const V4L2_CID_ZOOM_CONTINUOUS = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 15);
pub const V4L2_CID_PRIVACY = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 16);
pub const V4L2_CID_IRIS_ABSOLUTE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 17);
pub const V4L2_CID_IRIS_RELATIVE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 18);
pub const V4L2_CID_AUTO_EXPOSURE_BIAS = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 19);
pub const V4L2_CID_AUTO_N_PRESET_WHITE_BALANCE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 20);
pub const V4L2_CID_WIDE_DYNAMIC_RANGE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 21);
pub const V4L2_CID_IMAGE_STABILIZATION = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 22);
pub const V4L2_CID_ISO_SENSITIVITY = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 23);
pub const V4L2_CID_ISO_SENSITIVITY_AUTO = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 24);
pub const V4L2_CID_EXPOSURE_METERING = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 25);
pub const V4L2_CID_SCENE_MODE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 26);
pub const V4L2_CID_3A_LOCK = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 27);
pub const V4L2_LOCK_EXPOSURE = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_LOCK_WHITE_BALANCE = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_LOCK_FOCUS = @as(c_int, 1) << @as(c_int, 2);
pub const V4L2_CID_AUTO_FOCUS_START = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 28);
pub const V4L2_CID_AUTO_FOCUS_STOP = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 29);
pub const V4L2_CID_AUTO_FOCUS_STATUS = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 30);
pub const V4L2_AUTO_FOCUS_STATUS_IDLE = @as(c_int, 0) << @as(c_int, 0);
pub const V4L2_AUTO_FOCUS_STATUS_BUSY = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_AUTO_FOCUS_STATUS_REACHED = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_AUTO_FOCUS_STATUS_FAILED = @as(c_int, 1) << @as(c_int, 2);
pub const V4L2_CID_AUTO_FOCUS_RANGE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 31);
pub const V4L2_CID_PAN_SPEED = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 32);
pub const V4L2_CID_TILT_SPEED = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 33);
pub const V4L2_CID_CAMERA_ORIENTATION = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 34);
pub const V4L2_CAMERA_ORIENTATION_FRONT = @as(c_int, 0);
pub const V4L2_CAMERA_ORIENTATION_BACK = @as(c_int, 1);
pub const V4L2_CAMERA_ORIENTATION_EXTERNAL = @as(c_int, 2);
pub const V4L2_CID_CAMERA_SENSOR_ROTATION = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 35);
pub const V4L2_CID_HDR_SENSOR_MODE = V4L2_CID_CAMERA_CLASS_BASE + @as(c_int, 36);
pub const V4L2_CID_FM_TX_CLASS_BASE = V4L2_CTRL_CLASS_FM_TX | @as(c_int, 0x900);
pub const V4L2_CID_FM_TX_CLASS = V4L2_CTRL_CLASS_FM_TX | @as(c_int, 1);
pub const V4L2_CID_RDS_TX_DEVIATION = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 1);
pub const V4L2_CID_RDS_TX_PI = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 2);
pub const V4L2_CID_RDS_TX_PTY = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 3);
pub const V4L2_CID_RDS_TX_PS_NAME = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 5);
pub const V4L2_CID_RDS_TX_RADIO_TEXT = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 6);
pub const V4L2_CID_RDS_TX_MONO_STEREO = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 7);
pub const V4L2_CID_RDS_TX_ARTIFICIAL_HEAD = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 8);
pub const V4L2_CID_RDS_TX_COMPRESSED = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 9);
pub const V4L2_CID_RDS_TX_DYNAMIC_PTY = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 10);
pub const V4L2_CID_RDS_TX_TRAFFIC_ANNOUNCEMENT = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 11);
pub const V4L2_CID_RDS_TX_TRAFFIC_PROGRAM = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 12);
pub const V4L2_CID_RDS_TX_MUSIC_SPEECH = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 13);
pub const V4L2_CID_RDS_TX_ALT_FREQS_ENABLE = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 14);
pub const V4L2_CID_RDS_TX_ALT_FREQS = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 15);
pub const V4L2_CID_AUDIO_LIMITER_ENABLED = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 64);
pub const V4L2_CID_AUDIO_LIMITER_RELEASE_TIME = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 65);
pub const V4L2_CID_AUDIO_LIMITER_DEVIATION = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 66);
pub const V4L2_CID_AUDIO_COMPRESSION_ENABLED = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 80);
pub const V4L2_CID_AUDIO_COMPRESSION_GAIN = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 81);
pub const V4L2_CID_AUDIO_COMPRESSION_THRESHOLD = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 82);
pub const V4L2_CID_AUDIO_COMPRESSION_ATTACK_TIME = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 83);
pub const V4L2_CID_AUDIO_COMPRESSION_RELEASE_TIME = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 84);
pub const V4L2_CID_PILOT_TONE_ENABLED = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 96);
pub const V4L2_CID_PILOT_TONE_DEVIATION = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 97);
pub const V4L2_CID_PILOT_TONE_FREQUENCY = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 98);
pub const V4L2_CID_TUNE_PREEMPHASIS = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 112);
pub const V4L2_CID_TUNE_POWER_LEVEL = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 113);
pub const V4L2_CID_TUNE_ANTENNA_CAPACITOR = V4L2_CID_FM_TX_CLASS_BASE + @as(c_int, 114);
pub const V4L2_CID_FLASH_CLASS_BASE = V4L2_CTRL_CLASS_FLASH | @as(c_int, 0x900);
pub const V4L2_CID_FLASH_CLASS = V4L2_CTRL_CLASS_FLASH | @as(c_int, 1);
pub const V4L2_CID_FLASH_LED_MODE = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 1);
pub const V4L2_CID_FLASH_STROBE_SOURCE = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 2);
pub const V4L2_CID_FLASH_STROBE = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 3);
pub const V4L2_CID_FLASH_STROBE_STOP = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 4);
pub const V4L2_CID_FLASH_STROBE_STATUS = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 5);
pub const V4L2_CID_FLASH_TIMEOUT = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 6);
pub const V4L2_CID_FLASH_INTENSITY = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 7);
pub const V4L2_CID_FLASH_TORCH_INTENSITY = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 8);
pub const V4L2_CID_FLASH_INDICATOR_INTENSITY = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 9);
pub const V4L2_CID_FLASH_FAULT = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 10);
pub const V4L2_FLASH_FAULT_OVER_VOLTAGE = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_FLASH_FAULT_TIMEOUT = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_FLASH_FAULT_OVER_TEMPERATURE = @as(c_int, 1) << @as(c_int, 2);
pub const V4L2_FLASH_FAULT_SHORT_CIRCUIT = @as(c_int, 1) << @as(c_int, 3);
pub const V4L2_FLASH_FAULT_OVER_CURRENT = @as(c_int, 1) << @as(c_int, 4);
pub const V4L2_FLASH_FAULT_INDICATOR = @as(c_int, 1) << @as(c_int, 5);
pub const V4L2_FLASH_FAULT_UNDER_VOLTAGE = @as(c_int, 1) << @as(c_int, 6);
pub const V4L2_FLASH_FAULT_INPUT_VOLTAGE = @as(c_int, 1) << @as(c_int, 7);
pub const V4L2_FLASH_FAULT_LED_OVER_TEMPERATURE = @as(c_int, 1) << @as(c_int, 8);
pub const V4L2_CID_FLASH_CHARGE = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 11);
pub const V4L2_CID_FLASH_READY = V4L2_CID_FLASH_CLASS_BASE + @as(c_int, 12);
pub const V4L2_CID_JPEG_CLASS_BASE = V4L2_CTRL_CLASS_JPEG | @as(c_int, 0x900);
pub const V4L2_CID_JPEG_CLASS = V4L2_CTRL_CLASS_JPEG | @as(c_int, 1);
pub const V4L2_CID_JPEG_CHROMA_SUBSAMPLING = V4L2_CID_JPEG_CLASS_BASE + @as(c_int, 1);
pub const V4L2_CID_JPEG_RESTART_INTERVAL = V4L2_CID_JPEG_CLASS_BASE + @as(c_int, 2);
pub const V4L2_CID_JPEG_COMPRESSION_QUALITY = V4L2_CID_JPEG_CLASS_BASE + @as(c_int, 3);
pub const V4L2_CID_JPEG_ACTIVE_MARKER = V4L2_CID_JPEG_CLASS_BASE + @as(c_int, 4);
pub const V4L2_JPEG_ACTIVE_MARKER_APP0 = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_JPEG_ACTIVE_MARKER_APP1 = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_JPEG_ACTIVE_MARKER_COM = @as(c_int, 1) << @as(c_int, 16);
pub const V4L2_JPEG_ACTIVE_MARKER_DQT = @as(c_int, 1) << @as(c_int, 17);
pub const V4L2_JPEG_ACTIVE_MARKER_DHT = @as(c_int, 1) << @as(c_int, 18);
pub const V4L2_CID_IMAGE_SOURCE_CLASS_BASE = V4L2_CTRL_CLASS_IMAGE_SOURCE | @as(c_int, 0x900);
pub const V4L2_CID_IMAGE_SOURCE_CLASS = V4L2_CTRL_CLASS_IMAGE_SOURCE | @as(c_int, 1);
pub const V4L2_CID_VBLANK = V4L2_CID_IMAGE_SOURCE_CLASS_BASE + @as(c_int, 1);
pub const V4L2_CID_HBLANK = V4L2_CID_IMAGE_SOURCE_CLASS_BASE + @as(c_int, 2);
pub const V4L2_CID_ANALOGUE_GAIN = V4L2_CID_IMAGE_SOURCE_CLASS_BASE + @as(c_int, 3);
pub const V4L2_CID_TEST_PATTERN_RED = V4L2_CID_IMAGE_SOURCE_CLASS_BASE + @as(c_int, 4);
pub const V4L2_CID_TEST_PATTERN_GREENR = V4L2_CID_IMAGE_SOURCE_CLASS_BASE + @as(c_int, 5);
pub const V4L2_CID_TEST_PATTERN_BLUE = V4L2_CID_IMAGE_SOURCE_CLASS_BASE + @as(c_int, 6);
pub const V4L2_CID_TEST_PATTERN_GREENB = V4L2_CID_IMAGE_SOURCE_CLASS_BASE + @as(c_int, 7);
pub const V4L2_CID_UNIT_CELL_SIZE = V4L2_CID_IMAGE_SOURCE_CLASS_BASE + @as(c_int, 8);
pub const V4L2_CID_NOTIFY_GAINS = V4L2_CID_IMAGE_SOURCE_CLASS_BASE + @as(c_int, 9);
pub const V4L2_CID_IMAGE_PROC_CLASS_BASE = V4L2_CTRL_CLASS_IMAGE_PROC | @as(c_int, 0x900);
pub const V4L2_CID_IMAGE_PROC_CLASS = V4L2_CTRL_CLASS_IMAGE_PROC | @as(c_int, 1);
pub const V4L2_CID_LINK_FREQ = V4L2_CID_IMAGE_PROC_CLASS_BASE + @as(c_int, 1);
pub const V4L2_CID_PIXEL_RATE = V4L2_CID_IMAGE_PROC_CLASS_BASE + @as(c_int, 2);
pub const V4L2_CID_TEST_PATTERN = V4L2_CID_IMAGE_PROC_CLASS_BASE + @as(c_int, 3);
pub const V4L2_CID_DEINTERLACING_MODE = V4L2_CID_IMAGE_PROC_CLASS_BASE + @as(c_int, 4);
pub const V4L2_CID_DIGITAL_GAIN = V4L2_CID_IMAGE_PROC_CLASS_BASE + @as(c_int, 5);
pub const V4L2_CID_DV_CLASS_BASE = V4L2_CTRL_CLASS_DV | @as(c_int, 0x900);
pub const V4L2_CID_DV_CLASS = V4L2_CTRL_CLASS_DV | @as(c_int, 1);
pub const V4L2_CID_DV_TX_HOTPLUG = V4L2_CID_DV_CLASS_BASE + @as(c_int, 1);
pub const V4L2_CID_DV_TX_RXSENSE = V4L2_CID_DV_CLASS_BASE + @as(c_int, 2);
pub const V4L2_CID_DV_TX_EDID_PRESENT = V4L2_CID_DV_CLASS_BASE + @as(c_int, 3);
pub const V4L2_CID_DV_TX_MODE = V4L2_CID_DV_CLASS_BASE + @as(c_int, 4);
pub const V4L2_CID_DV_TX_RGB_RANGE = V4L2_CID_DV_CLASS_BASE + @as(c_int, 5);
pub const V4L2_CID_DV_TX_IT_CONTENT_TYPE = V4L2_CID_DV_CLASS_BASE + @as(c_int, 6);
pub const V4L2_CID_DV_RX_POWER_PRESENT = V4L2_CID_DV_CLASS_BASE + @as(c_int, 100);
pub const V4L2_CID_DV_RX_RGB_RANGE = V4L2_CID_DV_CLASS_BASE + @as(c_int, 101);
pub const V4L2_CID_DV_RX_IT_CONTENT_TYPE = V4L2_CID_DV_CLASS_BASE + @as(c_int, 102);
pub const V4L2_CID_FM_RX_CLASS_BASE = V4L2_CTRL_CLASS_FM_RX | @as(c_int, 0x900);
pub const V4L2_CID_FM_RX_CLASS = V4L2_CTRL_CLASS_FM_RX | @as(c_int, 1);
pub const V4L2_CID_TUNE_DEEMPHASIS = V4L2_CID_FM_RX_CLASS_BASE + @as(c_int, 1);
pub const V4L2_CID_RDS_RECEPTION = V4L2_CID_FM_RX_CLASS_BASE + @as(c_int, 2);
pub const V4L2_CID_RDS_RX_PTY = V4L2_CID_FM_RX_CLASS_BASE + @as(c_int, 3);
pub const V4L2_CID_RDS_RX_PS_NAME = V4L2_CID_FM_RX_CLASS_BASE + @as(c_int, 4);
pub const V4L2_CID_RDS_RX_RADIO_TEXT = V4L2_CID_FM_RX_CLASS_BASE + @as(c_int, 5);
pub const V4L2_CID_RDS_RX_TRAFFIC_ANNOUNCEMENT = V4L2_CID_FM_RX_CLASS_BASE + @as(c_int, 6);
pub const V4L2_CID_RDS_RX_TRAFFIC_PROGRAM = V4L2_CID_FM_RX_CLASS_BASE + @as(c_int, 7);
pub const V4L2_CID_RDS_RX_MUSIC_SPEECH = V4L2_CID_FM_RX_CLASS_BASE + @as(c_int, 8);
pub const V4L2_CID_RF_TUNER_CLASS_BASE = V4L2_CTRL_CLASS_RF_TUNER | @as(c_int, 0x900);
pub const V4L2_CID_RF_TUNER_CLASS = V4L2_CTRL_CLASS_RF_TUNER | @as(c_int, 1);
pub const V4L2_CID_RF_TUNER_BANDWIDTH_AUTO = V4L2_CID_RF_TUNER_CLASS_BASE + @as(c_int, 11);
pub const V4L2_CID_RF_TUNER_BANDWIDTH = V4L2_CID_RF_TUNER_CLASS_BASE + @as(c_int, 12);
pub const V4L2_CID_RF_TUNER_RF_GAIN = V4L2_CID_RF_TUNER_CLASS_BASE + @as(c_int, 32);
pub const V4L2_CID_RF_TUNER_LNA_GAIN_AUTO = V4L2_CID_RF_TUNER_CLASS_BASE + @as(c_int, 41);
pub const V4L2_CID_RF_TUNER_LNA_GAIN = V4L2_CID_RF_TUNER_CLASS_BASE + @as(c_int, 42);
pub const V4L2_CID_RF_TUNER_MIXER_GAIN_AUTO = V4L2_CID_RF_TUNER_CLASS_BASE + @as(c_int, 51);
pub const V4L2_CID_RF_TUNER_MIXER_GAIN = V4L2_CID_RF_TUNER_CLASS_BASE + @as(c_int, 52);
pub const V4L2_CID_RF_TUNER_IF_GAIN_AUTO = V4L2_CID_RF_TUNER_CLASS_BASE + @as(c_int, 61);
pub const V4L2_CID_RF_TUNER_IF_GAIN = V4L2_CID_RF_TUNER_CLASS_BASE + @as(c_int, 62);
pub const V4L2_CID_RF_TUNER_PLL_LOCK = V4L2_CID_RF_TUNER_CLASS_BASE + @as(c_int, 91);
pub const V4L2_CID_DETECT_CLASS_BASE = V4L2_CTRL_CLASS_DETECT | @as(c_int, 0x900);
pub const V4L2_CID_DETECT_CLASS = V4L2_CTRL_CLASS_DETECT | @as(c_int, 1);
pub const V4L2_CID_DETECT_MD_MODE = V4L2_CID_DETECT_CLASS_BASE + @as(c_int, 1);
pub const V4L2_CID_DETECT_MD_GLOBAL_THRESHOLD = V4L2_CID_DETECT_CLASS_BASE + @as(c_int, 2);
pub const V4L2_CID_DETECT_MD_THRESHOLD_GRID = V4L2_CID_DETECT_CLASS_BASE + @as(c_int, 3);
pub const V4L2_CID_DETECT_MD_REGION_GRID = V4L2_CID_DETECT_CLASS_BASE + @as(c_int, 4);
pub const V4L2_CID_CODEC_STATELESS_BASE = V4L2_CTRL_CLASS_CODEC_STATELESS | @as(c_int, 0x900);
pub const V4L2_CID_CODEC_STATELESS_CLASS = V4L2_CTRL_CLASS_CODEC_STATELESS | @as(c_int, 1);
pub const V4L2_CID_STATELESS_H264_DECODE_MODE = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 0);
pub const V4L2_CID_STATELESS_H264_START_CODE = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 1);
pub const V4L2_H264_SPS_CONSTRAINT_SET0_FLAG = @as(c_int, 0x01);
pub const V4L2_H264_SPS_CONSTRAINT_SET1_FLAG = @as(c_int, 0x02);
pub const V4L2_H264_SPS_CONSTRAINT_SET2_FLAG = @as(c_int, 0x04);
pub const V4L2_H264_SPS_CONSTRAINT_SET3_FLAG = @as(c_int, 0x08);
pub const V4L2_H264_SPS_CONSTRAINT_SET4_FLAG = @as(c_int, 0x10);
pub const V4L2_H264_SPS_CONSTRAINT_SET5_FLAG = @as(c_int, 0x20);
pub const V4L2_H264_SPS_FLAG_SEPARATE_COLOUR_PLANE = @as(c_int, 0x01);
pub const V4L2_H264_SPS_FLAG_QPPRIME_Y_ZERO_TRANSFORM_BYPASS = @as(c_int, 0x02);
pub const V4L2_H264_SPS_FLAG_DELTA_PIC_ORDER_ALWAYS_ZERO = @as(c_int, 0x04);
pub const V4L2_H264_SPS_FLAG_GAPS_IN_FRAME_NUM_VALUE_ALLOWED = @as(c_int, 0x08);
pub const V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY = @as(c_int, 0x10);
pub const V4L2_H264_SPS_FLAG_MB_ADAPTIVE_FRAME_FIELD = @as(c_int, 0x20);
pub const V4L2_H264_SPS_FLAG_DIRECT_8X8_INFERENCE = @as(c_int, 0x40);
pub inline fn V4L2_H264_SPS_HAS_CHROMA_FORMAT(sps: anytype) @TypeOf(((((((((((((sps.*.profile_idc == @as(c_int, 100)) or (sps.*.profile_idc == @as(c_int, 110))) or (sps.*.profile_idc == @as(c_int, 122))) or (sps.*.profile_idc == @as(c_int, 244))) or (sps.*.profile_idc == @as(c_int, 44))) or (sps.*.profile_idc == @as(c_int, 83))) or (sps.*.profile_idc == @as(c_int, 86))) or (sps.*.profile_idc == @as(c_int, 118))) or (sps.*.profile_idc == @as(c_int, 128))) or (sps.*.profile_idc == @as(c_int, 138))) or (sps.*.profile_idc == @as(c_int, 139))) or (sps.*.profile_idc == @as(c_int, 134))) or (sps.*.profile_idc == @as(c_int, 135))) {
    _ = &sps;
    return ((((((((((((sps.*.profile_idc == @as(c_int, 100)) or (sps.*.profile_idc == @as(c_int, 110))) or (sps.*.profile_idc == @as(c_int, 122))) or (sps.*.profile_idc == @as(c_int, 244))) or (sps.*.profile_idc == @as(c_int, 44))) or (sps.*.profile_idc == @as(c_int, 83))) or (sps.*.profile_idc == @as(c_int, 86))) or (sps.*.profile_idc == @as(c_int, 118))) or (sps.*.profile_idc == @as(c_int, 128))) or (sps.*.profile_idc == @as(c_int, 138))) or (sps.*.profile_idc == @as(c_int, 139))) or (sps.*.profile_idc == @as(c_int, 134))) or (sps.*.profile_idc == @as(c_int, 135));
}
pub const V4L2_CID_STATELESS_H264_SPS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 2);
pub const V4L2_H264_PPS_FLAG_ENTROPY_CODING_MODE = @as(c_int, 0x0001);
pub const V4L2_H264_PPS_FLAG_BOTTOM_FIELD_PIC_ORDER_IN_FRAME_PRESENT = @as(c_int, 0x0002);
pub const V4L2_H264_PPS_FLAG_WEIGHTED_PRED = @as(c_int, 0x0004);
pub const V4L2_H264_PPS_FLAG_DEBLOCKING_FILTER_CONTROL_PRESENT = @as(c_int, 0x0008);
pub const V4L2_H264_PPS_FLAG_CONSTRAINED_INTRA_PRED = @as(c_int, 0x0010);
pub const V4L2_H264_PPS_FLAG_REDUNDANT_PIC_CNT_PRESENT = @as(c_int, 0x0020);
pub const V4L2_H264_PPS_FLAG_TRANSFORM_8X8_MODE = @as(c_int, 0x0040);
pub const V4L2_H264_PPS_FLAG_SCALING_MATRIX_PRESENT = @as(c_int, 0x0080);
pub const V4L2_CID_STATELESS_H264_PPS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 3);
pub const V4L2_CID_STATELESS_H264_SCALING_MATRIX = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 4);
pub inline fn V4L2_H264_CTRL_PRED_WEIGHTS_REQUIRED(pps: anytype, slice: anytype) @TypeOf((((pps.*.flags & V4L2_H264_PPS_FLAG_WEIGHTED_PRED) != 0) and ((slice.*.slice_type == V4L2_H264_SLICE_TYPE_P) or (slice.*.slice_type == V4L2_H264_SLICE_TYPE_SP))) or ((pps.*.weighted_bipred_idc == @as(c_int, 1)) and (slice.*.slice_type == V4L2_H264_SLICE_TYPE_B))) {
    _ = &pps;
    _ = &slice;
    return (((pps.*.flags & V4L2_H264_PPS_FLAG_WEIGHTED_PRED) != 0) and ((slice.*.slice_type == V4L2_H264_SLICE_TYPE_P) or (slice.*.slice_type == V4L2_H264_SLICE_TYPE_SP))) or ((pps.*.weighted_bipred_idc == @as(c_int, 1)) and (slice.*.slice_type == V4L2_H264_SLICE_TYPE_B));
}
pub const V4L2_CID_STATELESS_H264_PRED_WEIGHTS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 5);
pub const V4L2_H264_SLICE_TYPE_P = @as(c_int, 0);
pub const V4L2_H264_SLICE_TYPE_B = @as(c_int, 1);
pub const V4L2_H264_SLICE_TYPE_I = @as(c_int, 2);
pub const V4L2_H264_SLICE_TYPE_SP = @as(c_int, 3);
pub const V4L2_H264_SLICE_TYPE_SI = @as(c_int, 4);
pub const V4L2_H264_SLICE_FLAG_DIRECT_SPATIAL_MV_PRED = @as(c_int, 0x01);
pub const V4L2_H264_SLICE_FLAG_SP_FOR_SWITCH = @as(c_int, 0x02);
pub const V4L2_H264_TOP_FIELD_REF = @as(c_int, 0x1);
pub const V4L2_H264_BOTTOM_FIELD_REF = @as(c_int, 0x2);
pub const V4L2_H264_FRAME_REF = @as(c_int, 0x3);
pub const V4L2_H264_NUM_DPB_ENTRIES = @as(c_int, 16);
pub const V4L2_H264_REF_LIST_LEN = @as(c_int, 2) * V4L2_H264_NUM_DPB_ENTRIES;
pub const V4L2_CID_STATELESS_H264_SLICE_PARAMS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 6);
pub const V4L2_H264_DPB_ENTRY_FLAG_VALID = @as(c_int, 0x01);
pub const V4L2_H264_DPB_ENTRY_FLAG_ACTIVE = @as(c_int, 0x02);
pub const V4L2_H264_DPB_ENTRY_FLAG_LONG_TERM = @as(c_int, 0x04);
pub const V4L2_H264_DPB_ENTRY_FLAG_FIELD = @as(c_int, 0x08);
pub const V4L2_H264_DECODE_PARAM_FLAG_IDR_PIC = @as(c_int, 0x01);
pub const V4L2_H264_DECODE_PARAM_FLAG_FIELD_PIC = @as(c_int, 0x02);
pub const V4L2_H264_DECODE_PARAM_FLAG_BOTTOM_FIELD = @as(c_int, 0x04);
pub const V4L2_H264_DECODE_PARAM_FLAG_PFRAME = @as(c_int, 0x08);
pub const V4L2_H264_DECODE_PARAM_FLAG_BFRAME = @as(c_int, 0x10);
pub const V4L2_CID_STATELESS_H264_DECODE_PARAMS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 7);
pub const V4L2_FWHT_VERSION = @as(c_int, 3);
pub const V4L2_FWHT_FL_IS_INTERLACED = _BITUL(@as(c_int, 0));
pub const V4L2_FWHT_FL_IS_BOTTOM_FIRST = _BITUL(@as(c_int, 1));
pub const V4L2_FWHT_FL_IS_ALTERNATE = _BITUL(@as(c_int, 2));
pub const V4L2_FWHT_FL_IS_BOTTOM_FIELD = _BITUL(@as(c_int, 3));
pub const V4L2_FWHT_FL_LUMA_IS_UNCOMPRESSED = _BITUL(@as(c_int, 4));
pub const V4L2_FWHT_FL_CB_IS_UNCOMPRESSED = _BITUL(@as(c_int, 5));
pub const V4L2_FWHT_FL_CR_IS_UNCOMPRESSED = _BITUL(@as(c_int, 6));
pub const V4L2_FWHT_FL_CHROMA_FULL_HEIGHT = _BITUL(@as(c_int, 7));
pub const V4L2_FWHT_FL_CHROMA_FULL_WIDTH = _BITUL(@as(c_int, 8));
pub const V4L2_FWHT_FL_ALPHA_IS_UNCOMPRESSED = _BITUL(@as(c_int, 9));
pub const V4L2_FWHT_FL_I_FRAME = _BITUL(@as(c_int, 10));
pub const V4L2_FWHT_FL_COMPONENTS_NUM_MSK = @compileError("unable to translate macro: undefined identifier `GENMASK`"); // /home/vrtx/.cache/zig/p/N-V-__8AAGj1kADNKR3kIMkI-RvE6UkaNrKlurT7G_Zf9vDi/include/linux/v4l2-controls.h:1737:9
pub const V4L2_FWHT_FL_COMPONENTS_NUM_OFFSET = @as(c_int, 16);
pub const V4L2_FWHT_FL_PIXENC_MSK = @compileError("unable to translate macro: undefined identifier `GENMASK`"); // /home/vrtx/.cache/zig/p/N-V-__8AAGj1kADNKR3kIMkI-RvE6UkaNrKlurT7G_Zf9vDi/include/linux/v4l2-controls.h:1741:9
pub const V4L2_FWHT_FL_PIXENC_OFFSET = @as(c_int, 19);
pub const V4L2_FWHT_FL_PIXENC_YUV = @as(c_int, 1) << V4L2_FWHT_FL_PIXENC_OFFSET;
pub const V4L2_FWHT_FL_PIXENC_RGB = @as(c_int, 2) << V4L2_FWHT_FL_PIXENC_OFFSET;
pub const V4L2_FWHT_FL_PIXENC_HSV = @as(c_int, 3) << V4L2_FWHT_FL_PIXENC_OFFSET;
pub const V4L2_CID_STATELESS_FWHT_PARAMS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 100);
pub const V4L2_VP8_SEGMENT_FLAG_ENABLED = @as(c_int, 0x01);
pub const V4L2_VP8_SEGMENT_FLAG_UPDATE_MAP = @as(c_int, 0x02);
pub const V4L2_VP8_SEGMENT_FLAG_UPDATE_FEATURE_DATA = @as(c_int, 0x04);
pub const V4L2_VP8_SEGMENT_FLAG_DELTA_VALUE_MODE = @as(c_int, 0x08);
pub const V4L2_VP8_LF_ADJ_ENABLE = @as(c_int, 0x01);
pub const V4L2_VP8_LF_DELTA_UPDATE = @as(c_int, 0x02);
pub const V4L2_VP8_LF_FILTER_TYPE_SIMPLE = @as(c_int, 0x04);
pub const V4L2_VP8_COEFF_PROB_CNT = @as(c_int, 11);
pub const V4L2_VP8_MV_PROB_CNT = @as(c_int, 19);
pub const V4L2_VP8_FRAME_FLAG_KEY_FRAME = @as(c_int, 0x01);
pub const V4L2_VP8_FRAME_FLAG_EXPERIMENTAL = @as(c_int, 0x02);
pub const V4L2_VP8_FRAME_FLAG_SHOW_FRAME = @as(c_int, 0x04);
pub const V4L2_VP8_FRAME_FLAG_MB_NO_SKIP_COEFF = @as(c_int, 0x08);
pub const V4L2_VP8_FRAME_FLAG_SIGN_BIAS_GOLDEN = @as(c_int, 0x10);
pub const V4L2_VP8_FRAME_FLAG_SIGN_BIAS_ALT = @as(c_int, 0x20);
pub inline fn V4L2_VP8_FRAME_IS_KEY_FRAME(hdr: anytype) @TypeOf(!!((hdr.*.flags & V4L2_VP8_FRAME_FLAG_KEY_FRAME) != 0)) {
    _ = &hdr;
    return !!((hdr.*.flags & V4L2_VP8_FRAME_FLAG_KEY_FRAME) != 0);
}
pub const V4L2_CID_STATELESS_VP8_FRAME = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 200);
pub const V4L2_MPEG2_SEQ_FLAG_PROGRESSIVE = @as(c_int, 0x01);
pub const V4L2_CID_STATELESS_MPEG2_SEQUENCE = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 220);
pub const V4L2_MPEG2_PIC_CODING_TYPE_I = @as(c_int, 1);
pub const V4L2_MPEG2_PIC_CODING_TYPE_P = @as(c_int, 2);
pub const V4L2_MPEG2_PIC_CODING_TYPE_B = @as(c_int, 3);
pub const V4L2_MPEG2_PIC_CODING_TYPE_D = @as(c_int, 4);
pub const V4L2_MPEG2_PIC_TOP_FIELD = @as(c_int, 0x1);
pub const V4L2_MPEG2_PIC_BOTTOM_FIELD = @as(c_int, 0x2);
pub const V4L2_MPEG2_PIC_FRAME = @as(c_int, 0x3);
pub const V4L2_MPEG2_PIC_FLAG_TOP_FIELD_FIRST = @as(c_int, 0x0001);
pub const V4L2_MPEG2_PIC_FLAG_FRAME_PRED_DCT = @as(c_int, 0x0002);
pub const V4L2_MPEG2_PIC_FLAG_CONCEALMENT_MV = @as(c_int, 0x0004);
pub const V4L2_MPEG2_PIC_FLAG_Q_SCALE_TYPE = @as(c_int, 0x0008);
pub const V4L2_MPEG2_PIC_FLAG_INTRA_VLC = @as(c_int, 0x0010);
pub const V4L2_MPEG2_PIC_FLAG_ALT_SCAN = @as(c_int, 0x0020);
pub const V4L2_MPEG2_PIC_FLAG_REPEAT_FIRST = @as(c_int, 0x0040);
pub const V4L2_MPEG2_PIC_FLAG_PROGRESSIVE = @as(c_int, 0x0080);
pub const V4L2_CID_STATELESS_MPEG2_PICTURE = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 221);
pub const V4L2_CID_STATELESS_MPEG2_QUANTISATION = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 222);
pub const V4L2_CID_STATELESS_HEVC_SPS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 400);
pub const V4L2_CID_STATELESS_HEVC_PPS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 401);
pub const V4L2_CID_STATELESS_HEVC_SLICE_PARAMS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 402);
pub const V4L2_CID_STATELESS_HEVC_SCALING_MATRIX = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 403);
pub const V4L2_CID_STATELESS_HEVC_DECODE_PARAMS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 404);
pub const V4L2_CID_STATELESS_HEVC_DECODE_MODE = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 405);
pub const V4L2_CID_STATELESS_HEVC_START_CODE = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 406);
pub const V4L2_CID_STATELESS_HEVC_ENTRY_POINT_OFFSETS = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 407);
pub const V4L2_HEVC_SLICE_TYPE_B = @as(c_int, 0);
pub const V4L2_HEVC_SLICE_TYPE_P = @as(c_int, 1);
pub const V4L2_HEVC_SLICE_TYPE_I = @as(c_int, 2);
pub const V4L2_HEVC_SPS_FLAG_SEPARATE_COLOUR_PLANE = @as(c_ulonglong, 1) << @as(c_int, 0);
pub const V4L2_HEVC_SPS_FLAG_SCALING_LIST_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 1);
pub const V4L2_HEVC_SPS_FLAG_AMP_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 2);
pub const V4L2_HEVC_SPS_FLAG_SAMPLE_ADAPTIVE_OFFSET = @as(c_ulonglong, 1) << @as(c_int, 3);
pub const V4L2_HEVC_SPS_FLAG_PCM_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 4);
pub const V4L2_HEVC_SPS_FLAG_PCM_LOOP_FILTER_DISABLED = @as(c_ulonglong, 1) << @as(c_int, 5);
pub const V4L2_HEVC_SPS_FLAG_LONG_TERM_REF_PICS_PRESENT = @as(c_ulonglong, 1) << @as(c_int, 6);
pub const V4L2_HEVC_SPS_FLAG_SPS_TEMPORAL_MVP_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 7);
pub const V4L2_HEVC_SPS_FLAG_STRONG_INTRA_SMOOTHING_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 8);
pub const V4L2_HEVC_PPS_FLAG_DEPENDENT_SLICE_SEGMENT_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 0);
pub const V4L2_HEVC_PPS_FLAG_OUTPUT_FLAG_PRESENT = @as(c_ulonglong, 1) << @as(c_int, 1);
pub const V4L2_HEVC_PPS_FLAG_SIGN_DATA_HIDING_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 2);
pub const V4L2_HEVC_PPS_FLAG_CABAC_INIT_PRESENT = @as(c_ulonglong, 1) << @as(c_int, 3);
pub const V4L2_HEVC_PPS_FLAG_CONSTRAINED_INTRA_PRED = @as(c_ulonglong, 1) << @as(c_int, 4);
pub const V4L2_HEVC_PPS_FLAG_TRANSFORM_SKIP_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 5);
pub const V4L2_HEVC_PPS_FLAG_CU_QP_DELTA_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 6);
pub const V4L2_HEVC_PPS_FLAG_PPS_SLICE_CHROMA_QP_OFFSETS_PRESENT = @as(c_ulonglong, 1) << @as(c_int, 7);
pub const V4L2_HEVC_PPS_FLAG_WEIGHTED_PRED = @as(c_ulonglong, 1) << @as(c_int, 8);
pub const V4L2_HEVC_PPS_FLAG_WEIGHTED_BIPRED = @as(c_ulonglong, 1) << @as(c_int, 9);
pub const V4L2_HEVC_PPS_FLAG_TRANSQUANT_BYPASS_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 10);
pub const V4L2_HEVC_PPS_FLAG_TILES_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 11);
pub const V4L2_HEVC_PPS_FLAG_ENTROPY_CODING_SYNC_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 12);
pub const V4L2_HEVC_PPS_FLAG_LOOP_FILTER_ACROSS_TILES_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 13);
pub const V4L2_HEVC_PPS_FLAG_PPS_LOOP_FILTER_ACROSS_SLICES_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 14);
pub const V4L2_HEVC_PPS_FLAG_DEBLOCKING_FILTER_OVERRIDE_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 15);
pub const V4L2_HEVC_PPS_FLAG_PPS_DISABLE_DEBLOCKING_FILTER = @as(c_ulonglong, 1) << @as(c_int, 16);
pub const V4L2_HEVC_PPS_FLAG_LISTS_MODIFICATION_PRESENT = @as(c_ulonglong, 1) << @as(c_int, 17);
pub const V4L2_HEVC_PPS_FLAG_SLICE_SEGMENT_HEADER_EXTENSION_PRESENT = @as(c_ulonglong, 1) << @as(c_int, 18);
pub const V4L2_HEVC_PPS_FLAG_DEBLOCKING_FILTER_CONTROL_PRESENT = @as(c_ulonglong, 1) << @as(c_int, 19);
pub const V4L2_HEVC_PPS_FLAG_UNIFORM_SPACING = @as(c_ulonglong, 1) << @as(c_int, 20);
pub const V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE = @as(c_int, 0x01);
pub const V4L2_HEVC_SEI_PIC_STRUCT_FRAME = @as(c_int, 0);
pub const V4L2_HEVC_SEI_PIC_STRUCT_TOP_FIELD = @as(c_int, 1);
pub const V4L2_HEVC_SEI_PIC_STRUCT_BOTTOM_FIELD = @as(c_int, 2);
pub const V4L2_HEVC_SEI_PIC_STRUCT_TOP_BOTTOM = @as(c_int, 3);
pub const V4L2_HEVC_SEI_PIC_STRUCT_BOTTOM_TOP = @as(c_int, 4);
pub const V4L2_HEVC_SEI_PIC_STRUCT_TOP_BOTTOM_TOP = @as(c_int, 5);
pub const V4L2_HEVC_SEI_PIC_STRUCT_BOTTOM_TOP_BOTTOM = @as(c_int, 6);
pub const V4L2_HEVC_SEI_PIC_STRUCT_FRAME_DOUBLING = @as(c_int, 7);
pub const V4L2_HEVC_SEI_PIC_STRUCT_FRAME_TRIPLING = @as(c_int, 8);
pub const V4L2_HEVC_SEI_PIC_STRUCT_TOP_PAIRED_PREVIOUS_BOTTOM = @as(c_int, 9);
pub const V4L2_HEVC_SEI_PIC_STRUCT_BOTTOM_PAIRED_PREVIOUS_TOP = @as(c_int, 10);
pub const V4L2_HEVC_SEI_PIC_STRUCT_TOP_PAIRED_NEXT_BOTTOM = @as(c_int, 11);
pub const V4L2_HEVC_SEI_PIC_STRUCT_BOTTOM_PAIRED_NEXT_TOP = @as(c_int, 12);
pub const V4L2_HEVC_DPB_ENTRIES_NUM_MAX = @as(c_int, 16);
pub const V4L2_HEVC_SLICE_PARAMS_FLAG_SLICE_SAO_LUMA = @as(c_ulonglong, 1) << @as(c_int, 0);
pub const V4L2_HEVC_SLICE_PARAMS_FLAG_SLICE_SAO_CHROMA = @as(c_ulonglong, 1) << @as(c_int, 1);
pub const V4L2_HEVC_SLICE_PARAMS_FLAG_SLICE_TEMPORAL_MVP_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 2);
pub const V4L2_HEVC_SLICE_PARAMS_FLAG_MVD_L1_ZERO = @as(c_ulonglong, 1) << @as(c_int, 3);
pub const V4L2_HEVC_SLICE_PARAMS_FLAG_CABAC_INIT = @as(c_ulonglong, 1) << @as(c_int, 4);
pub const V4L2_HEVC_SLICE_PARAMS_FLAG_COLLOCATED_FROM_L0 = @as(c_ulonglong, 1) << @as(c_int, 5);
pub const V4L2_HEVC_SLICE_PARAMS_FLAG_USE_INTEGER_MV = @as(c_ulonglong, 1) << @as(c_int, 6);
pub const V4L2_HEVC_SLICE_PARAMS_FLAG_SLICE_DEBLOCKING_FILTER_DISABLED = @as(c_ulonglong, 1) << @as(c_int, 7);
pub const V4L2_HEVC_SLICE_PARAMS_FLAG_SLICE_LOOP_FILTER_ACROSS_SLICES_ENABLED = @as(c_ulonglong, 1) << @as(c_int, 8);
pub const V4L2_HEVC_SLICE_PARAMS_FLAG_DEPENDENT_SLICE_SEGMENT = @as(c_ulonglong, 1) << @as(c_int, 9);
pub const V4L2_HEVC_DECODE_PARAM_FLAG_IRAP_PIC = @as(c_int, 0x1);
pub const V4L2_HEVC_DECODE_PARAM_FLAG_IDR_PIC = @as(c_int, 0x2);
pub const V4L2_HEVC_DECODE_PARAM_FLAG_NO_OUTPUT_OF_PRIOR = @as(c_int, 0x4);
pub const V4L2_CID_COLORIMETRY_CLASS_BASE = V4L2_CTRL_CLASS_COLORIMETRY | @as(c_int, 0x900);
pub const V4L2_CID_COLORIMETRY_CLASS = V4L2_CTRL_CLASS_COLORIMETRY | @as(c_int, 1);
pub const V4L2_CID_COLORIMETRY_HDR10_CLL_INFO = V4L2_CID_COLORIMETRY_CLASS_BASE + @as(c_int, 0);
pub const V4L2_CID_COLORIMETRY_HDR10_MASTERING_DISPLAY = V4L2_CID_COLORIMETRY_CLASS_BASE + @as(c_int, 1);
pub const V4L2_HDR10_MASTERING_PRIMARIES_X_LOW = @as(c_int, 5);
pub const V4L2_HDR10_MASTERING_PRIMARIES_X_HIGH = __helpers.promoteIntLiteral(c_int, 37000, .decimal);
pub const V4L2_HDR10_MASTERING_PRIMARIES_Y_LOW = @as(c_int, 5);
pub const V4L2_HDR10_MASTERING_PRIMARIES_Y_HIGH = __helpers.promoteIntLiteral(c_int, 42000, .decimal);
pub const V4L2_HDR10_MASTERING_WHITE_POINT_X_LOW = @as(c_int, 5);
pub const V4L2_HDR10_MASTERING_WHITE_POINT_X_HIGH = __helpers.promoteIntLiteral(c_int, 37000, .decimal);
pub const V4L2_HDR10_MASTERING_WHITE_POINT_Y_LOW = @as(c_int, 5);
pub const V4L2_HDR10_MASTERING_WHITE_POINT_Y_HIGH = __helpers.promoteIntLiteral(c_int, 42000, .decimal);
pub const V4L2_HDR10_MASTERING_MAX_LUMA_LOW = __helpers.promoteIntLiteral(c_int, 50000, .decimal);
pub const V4L2_HDR10_MASTERING_MAX_LUMA_HIGH = __helpers.promoteIntLiteral(c_int, 100000000, .decimal);
pub const V4L2_HDR10_MASTERING_MIN_LUMA_LOW = @as(c_int, 1);
pub const V4L2_HDR10_MASTERING_MIN_LUMA_HIGH = __helpers.promoteIntLiteral(c_int, 50000, .decimal);
pub const V4L2_VP9_LOOP_FILTER_FLAG_DELTA_ENABLED = @as(c_int, 0x1);
pub const V4L2_VP9_LOOP_FILTER_FLAG_DELTA_UPDATE = @as(c_int, 0x2);
pub const V4L2_VP9_SEGMENTATION_FLAG_ENABLED = @as(c_int, 0x01);
pub const V4L2_VP9_SEGMENTATION_FLAG_UPDATE_MAP = @as(c_int, 0x02);
pub const V4L2_VP9_SEGMENTATION_FLAG_TEMPORAL_UPDATE = @as(c_int, 0x04);
pub const V4L2_VP9_SEGMENTATION_FLAG_UPDATE_DATA = @as(c_int, 0x08);
pub const V4L2_VP9_SEGMENTATION_FLAG_ABS_OR_DELTA_UPDATE = @as(c_int, 0x10);
pub const V4L2_VP9_SEG_LVL_ALT_Q = @as(c_int, 0);
pub const V4L2_VP9_SEG_LVL_ALT_L = @as(c_int, 1);
pub const V4L2_VP9_SEG_LVL_REF_FRAME = @as(c_int, 2);
pub const V4L2_VP9_SEG_LVL_SKIP = @as(c_int, 3);
pub const V4L2_VP9_SEG_LVL_MAX = @as(c_int, 4);
pub inline fn V4L2_VP9_SEGMENT_FEATURE_ENABLED(id: anytype) @TypeOf(@as(c_int, 1) << id) {
    _ = &id;
    return @as(c_int, 1) << id;
}
pub const V4L2_VP9_SEGMENT_FEATURE_ENABLED_MASK = @as(c_int, 0xf);
pub const V4L2_VP9_FRAME_FLAG_KEY_FRAME = @as(c_int, 0x001);
pub const V4L2_VP9_FRAME_FLAG_SHOW_FRAME = @as(c_int, 0x002);
pub const V4L2_VP9_FRAME_FLAG_ERROR_RESILIENT = @as(c_int, 0x004);
pub const V4L2_VP9_FRAME_FLAG_INTRA_ONLY = @as(c_int, 0x008);
pub const V4L2_VP9_FRAME_FLAG_ALLOW_HIGH_PREC_MV = @as(c_int, 0x010);
pub const V4L2_VP9_FRAME_FLAG_REFRESH_FRAME_CTX = @as(c_int, 0x020);
pub const V4L2_VP9_FRAME_FLAG_PARALLEL_DEC_MODE = @as(c_int, 0x040);
pub const V4L2_VP9_FRAME_FLAG_X_SUBSAMPLING = @as(c_int, 0x080);
pub const V4L2_VP9_FRAME_FLAG_Y_SUBSAMPLING = @as(c_int, 0x100);
pub const V4L2_VP9_FRAME_FLAG_COLOR_RANGE_FULL_SWING = @as(c_int, 0x200);
pub const V4L2_VP9_SIGN_BIAS_LAST = @as(c_int, 0x1);
pub const V4L2_VP9_SIGN_BIAS_GOLDEN = @as(c_int, 0x2);
pub const V4L2_VP9_SIGN_BIAS_ALT = @as(c_int, 0x4);
pub const V4L2_VP9_RESET_FRAME_CTX_NONE = @as(c_int, 0);
pub const V4L2_VP9_RESET_FRAME_CTX_SPEC = @as(c_int, 1);
pub const V4L2_VP9_RESET_FRAME_CTX_ALL = @as(c_int, 2);
pub const V4L2_VP9_INTERP_FILTER_EIGHTTAP = @as(c_int, 0);
pub const V4L2_VP9_INTERP_FILTER_EIGHTTAP_SMOOTH = @as(c_int, 1);
pub const V4L2_VP9_INTERP_FILTER_EIGHTTAP_SHARP = @as(c_int, 2);
pub const V4L2_VP9_INTERP_FILTER_BILINEAR = @as(c_int, 3);
pub const V4L2_VP9_INTERP_FILTER_SWITCHABLE = @as(c_int, 4);
pub const V4L2_VP9_REFERENCE_MODE_SINGLE_REFERENCE = @as(c_int, 0);
pub const V4L2_VP9_REFERENCE_MODE_COMPOUND_REFERENCE = @as(c_int, 1);
pub const V4L2_VP9_REFERENCE_MODE_SELECT = @as(c_int, 2);
pub const V4L2_VP9_PROFILE_MAX = @as(c_int, 3);
pub const V4L2_CID_STATELESS_VP9_FRAME = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 300);
pub const V4L2_VP9_NUM_FRAME_CTX = @as(c_int, 4);
pub const V4L2_CID_STATELESS_VP9_COMPRESSED_HDR = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 301);
pub const V4L2_VP9_TX_MODE_ONLY_4X4 = @as(c_int, 0);
pub const V4L2_VP9_TX_MODE_ALLOW_8X8 = @as(c_int, 1);
pub const V4L2_VP9_TX_MODE_ALLOW_16X16 = @as(c_int, 2);
pub const V4L2_VP9_TX_MODE_ALLOW_32X32 = @as(c_int, 3);
pub const V4L2_VP9_TX_MODE_SELECT = @as(c_int, 4);
pub const V4L2_AV1_TOTAL_REFS_PER_FRAME = @as(c_int, 8);
pub const V4L2_AV1_CDEF_MAX = @as(c_int, 8);
pub const V4L2_AV1_NUM_PLANES_MAX = @as(c_int, 3);
pub const V4L2_AV1_MAX_SEGMENTS = @as(c_int, 8);
pub const V4L2_AV1_MAX_OPERATING_POINTS = @as(c_int, 1) << @as(c_int, 5);
pub const V4L2_AV1_REFS_PER_FRAME = @as(c_int, 7);
pub const V4L2_AV1_MAX_NUM_Y_POINTS = @as(c_int, 1) << @as(c_int, 4);
pub const V4L2_AV1_MAX_NUM_CB_POINTS = @as(c_int, 1) << @as(c_int, 4);
pub const V4L2_AV1_MAX_NUM_CR_POINTS = @as(c_int, 1) << @as(c_int, 4);
pub const V4L2_AV1_AR_COEFFS_SIZE = @as(c_int, 25);
pub const V4L2_AV1_MAX_NUM_PLANES = @as(c_int, 3);
pub const V4L2_AV1_MAX_TILE_COLS = @as(c_int, 64);
pub const V4L2_AV1_MAX_TILE_ROWS = @as(c_int, 64);
pub const V4L2_AV1_MAX_TILE_COUNT = @as(c_int, 512);
pub const V4L2_AV1_SEQUENCE_FLAG_STILL_PICTURE = @as(c_int, 0x00000001);
pub const V4L2_AV1_SEQUENCE_FLAG_USE_128X128_SUPERBLOCK = @as(c_int, 0x00000002);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_FILTER_INTRA = @as(c_int, 0x00000004);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_INTRA_EDGE_FILTER = @as(c_int, 0x00000008);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_INTERINTRA_COMPOUND = @as(c_int, 0x00000010);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_MASKED_COMPOUND = @as(c_int, 0x00000020);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_WARPED_MOTION = @as(c_int, 0x00000040);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_DUAL_FILTER = @as(c_int, 0x00000080);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_ORDER_HINT = @as(c_int, 0x00000100);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_JNT_COMP = @as(c_int, 0x00000200);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_REF_FRAME_MVS = @as(c_int, 0x00000400);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_SUPERRES = @as(c_int, 0x00000800);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_CDEF = @as(c_int, 0x00001000);
pub const V4L2_AV1_SEQUENCE_FLAG_ENABLE_RESTORATION = @as(c_int, 0x00002000);
pub const V4L2_AV1_SEQUENCE_FLAG_MONO_CHROME = @as(c_int, 0x00004000);
pub const V4L2_AV1_SEQUENCE_FLAG_COLOR_RANGE = __helpers.promoteIntLiteral(c_int, 0x00008000, .hex);
pub const V4L2_AV1_SEQUENCE_FLAG_SUBSAMPLING_X = __helpers.promoteIntLiteral(c_int, 0x00010000, .hex);
pub const V4L2_AV1_SEQUENCE_FLAG_SUBSAMPLING_Y = __helpers.promoteIntLiteral(c_int, 0x00020000, .hex);
pub const V4L2_AV1_SEQUENCE_FLAG_FILM_GRAIN_PARAMS_PRESENT = __helpers.promoteIntLiteral(c_int, 0x00040000, .hex);
pub const V4L2_AV1_SEQUENCE_FLAG_SEPARATE_UV_DELTA_Q = __helpers.promoteIntLiteral(c_int, 0x00080000, .hex);
pub const V4L2_CID_STATELESS_AV1_SEQUENCE = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 500);
pub const V4L2_CID_STATELESS_AV1_TILE_GROUP_ENTRY = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 501);
pub inline fn V4L2_AV1_GLOBAL_MOTION_IS_INVALID(ref: anytype) @TypeOf(@as(c_int, 1) << ref) {
    _ = &ref;
    return @as(c_int, 1) << ref;
}
pub const V4L2_AV1_GLOBAL_MOTION_FLAG_IS_GLOBAL = @as(c_int, 0x1);
pub const V4L2_AV1_GLOBAL_MOTION_FLAG_IS_ROT_ZOOM = @as(c_int, 0x2);
pub const V4L2_AV1_GLOBAL_MOTION_FLAG_IS_TRANSLATION = @as(c_int, 0x4);
pub const V4L2_AV1_LOOP_RESTORATION_FLAG_USES_LR = @as(c_int, 0x1);
pub const V4L2_AV1_LOOP_RESTORATION_FLAG_USES_CHROMA_LR = @as(c_int, 0x2);
pub const V4L2_AV1_SEGMENTATION_FLAG_ENABLED = @as(c_int, 0x1);
pub const V4L2_AV1_SEGMENTATION_FLAG_UPDATE_MAP = @as(c_int, 0x2);
pub const V4L2_AV1_SEGMENTATION_FLAG_TEMPORAL_UPDATE = @as(c_int, 0x4);
pub const V4L2_AV1_SEGMENTATION_FLAG_UPDATE_DATA = @as(c_int, 0x8);
pub const V4L2_AV1_SEGMENTATION_FLAG_SEG_ID_PRE_SKIP = @as(c_int, 0x10);
pub inline fn V4L2_AV1_SEGMENT_FEATURE_ENABLED(id: anytype) @TypeOf(@as(c_int, 1) << id) {
    _ = &id;
    return @as(c_int, 1) << id;
}
pub const V4L2_AV1_LOOP_FILTER_FLAG_DELTA_ENABLED = @as(c_int, 0x1);
pub const V4L2_AV1_LOOP_FILTER_FLAG_DELTA_UPDATE = @as(c_int, 0x2);
pub const V4L2_AV1_LOOP_FILTER_FLAG_DELTA_LF_PRESENT = @as(c_int, 0x4);
pub const V4L2_AV1_LOOP_FILTER_FLAG_DELTA_LF_MULTI = @as(c_int, 0x8);
pub const V4L2_AV1_QUANTIZATION_FLAG_DIFF_UV_DELTA = @as(c_int, 0x1);
pub const V4L2_AV1_QUANTIZATION_FLAG_USING_QMATRIX = @as(c_int, 0x2);
pub const V4L2_AV1_QUANTIZATION_FLAG_DELTA_Q_PRESENT = @as(c_int, 0x4);
pub const V4L2_AV1_TILE_INFO_FLAG_UNIFORM_TILE_SPACING = @as(c_int, 0x1);
pub const V4L2_AV1_FRAME_FLAG_SHOW_FRAME = @as(c_int, 0x00000001);
pub const V4L2_AV1_FRAME_FLAG_SHOWABLE_FRAME = @as(c_int, 0x00000002);
pub const V4L2_AV1_FRAME_FLAG_ERROR_RESILIENT_MODE = @as(c_int, 0x00000004);
pub const V4L2_AV1_FRAME_FLAG_DISABLE_CDF_UPDATE = @as(c_int, 0x00000008);
pub const V4L2_AV1_FRAME_FLAG_ALLOW_SCREEN_CONTENT_TOOLS = @as(c_int, 0x00000010);
pub const V4L2_AV1_FRAME_FLAG_FORCE_INTEGER_MV = @as(c_int, 0x00000020);
pub const V4L2_AV1_FRAME_FLAG_ALLOW_INTRABC = @as(c_int, 0x00000040);
pub const V4L2_AV1_FRAME_FLAG_USE_SUPERRES = @as(c_int, 0x00000080);
pub const V4L2_AV1_FRAME_FLAG_ALLOW_HIGH_PRECISION_MV = @as(c_int, 0x00000100);
pub const V4L2_AV1_FRAME_FLAG_IS_MOTION_MODE_SWITCHABLE = @as(c_int, 0x00000200);
pub const V4L2_AV1_FRAME_FLAG_USE_REF_FRAME_MVS = @as(c_int, 0x00000400);
pub const V4L2_AV1_FRAME_FLAG_DISABLE_FRAME_END_UPDATE_CDF = @as(c_int, 0x00000800);
pub const V4L2_AV1_FRAME_FLAG_ALLOW_WARPED_MOTION = @as(c_int, 0x00001000);
pub const V4L2_AV1_FRAME_FLAG_REFERENCE_SELECT = @as(c_int, 0x00002000);
pub const V4L2_AV1_FRAME_FLAG_REDUCED_TX_SET = @as(c_int, 0x00004000);
pub const V4L2_AV1_FRAME_FLAG_SKIP_MODE_ALLOWED = __helpers.promoteIntLiteral(c_int, 0x00008000, .hex);
pub const V4L2_AV1_FRAME_FLAG_SKIP_MODE_PRESENT = __helpers.promoteIntLiteral(c_int, 0x00010000, .hex);
pub const V4L2_AV1_FRAME_FLAG_FRAME_SIZE_OVERRIDE = __helpers.promoteIntLiteral(c_int, 0x00020000, .hex);
pub const V4L2_AV1_FRAME_FLAG_BUFFER_REMOVAL_TIME_PRESENT = __helpers.promoteIntLiteral(c_int, 0x00040000, .hex);
pub const V4L2_AV1_FRAME_FLAG_FRAME_REFS_SHORT_SIGNALING = __helpers.promoteIntLiteral(c_int, 0x00080000, .hex);
pub const V4L2_CID_STATELESS_AV1_FRAME = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 502);
pub const V4L2_AV1_FILM_GRAIN_FLAG_APPLY_GRAIN = @as(c_int, 0x1);
pub const V4L2_AV1_FILM_GRAIN_FLAG_UPDATE_GRAIN = @as(c_int, 0x2);
pub const V4L2_AV1_FILM_GRAIN_FLAG_CHROMA_SCALING_FROM_LUMA = @as(c_int, 0x4);
pub const V4L2_AV1_FILM_GRAIN_FLAG_OVERLAP = @as(c_int, 0x8);
pub const V4L2_AV1_FILM_GRAIN_FLAG_CLIP_TO_RESTRICTED_RANGE = @as(c_int, 0x10);
pub const V4L2_CID_STATELESS_AV1_FILM_GRAIN = V4L2_CID_CODEC_STATELESS_BASE + @as(c_int, 505);
pub const V4L2_CTRL_CLASS_MPEG = V4L2_CTRL_CLASS_CODEC;
pub const V4L2_CID_MPEG_CLASS = V4L2_CID_CODEC_CLASS;
pub const V4L2_CID_MPEG_BASE = V4L2_CID_CODEC_BASE;
pub const V4L2_CID_MPEG_CX2341X_BASE = V4L2_CID_CODEC_CX2341X_BASE;
pub const V4L2_CID_MPEG_MFC51_BASE = V4L2_CID_CODEC_MFC51_BASE;
pub const VIDEO_MAX_FRAME = @as(c_int, 32);
pub const VIDEO_MAX_PLANES = @as(c_int, 8);
pub inline fn v4l2_fourcc(a: anytype, b: anytype, c: anytype, d: anytype) @TypeOf(((__helpers.cast(__u32, a) | (__helpers.cast(__u32, b) << @as(c_int, 8))) | (__helpers.cast(__u32, c) << @as(c_int, 16))) | (__helpers.cast(__u32, d) << @as(c_int, 24))) {
    _ = &a;
    _ = &b;
    _ = &c;
    _ = &d;
    return ((__helpers.cast(__u32, a) | (__helpers.cast(__u32, b) << @as(c_int, 8))) | (__helpers.cast(__u32, c) << @as(c_int, 16))) | (__helpers.cast(__u32, d) << @as(c_int, 24));
}
pub inline fn v4l2_fourcc_be(a: anytype, b: anytype, c: anytype, d: anytype) @TypeOf(v4l2_fourcc(a, b, c, d) | (@as(c_uint, 1) << @as(c_int, 31))) {
    _ = &a;
    _ = &b;
    _ = &c;
    _ = &d;
    return v4l2_fourcc(a, b, c, d) | (@as(c_uint, 1) << @as(c_int, 31));
}
pub inline fn V4L2_FIELD_HAS_TOP(field: anytype) @TypeOf((((((field == V4L2_FIELD_TOP) or (field == V4L2_FIELD_INTERLACED)) or (field == V4L2_FIELD_INTERLACED_TB)) or (field == V4L2_FIELD_INTERLACED_BT)) or (field == V4L2_FIELD_SEQ_TB)) or (field == V4L2_FIELD_SEQ_BT)) {
    _ = &field;
    return (((((field == V4L2_FIELD_TOP) or (field == V4L2_FIELD_INTERLACED)) or (field == V4L2_FIELD_INTERLACED_TB)) or (field == V4L2_FIELD_INTERLACED_BT)) or (field == V4L2_FIELD_SEQ_TB)) or (field == V4L2_FIELD_SEQ_BT);
}
pub inline fn V4L2_FIELD_HAS_BOTTOM(field: anytype) @TypeOf((((((field == V4L2_FIELD_BOTTOM) or (field == V4L2_FIELD_INTERLACED)) or (field == V4L2_FIELD_INTERLACED_TB)) or (field == V4L2_FIELD_INTERLACED_BT)) or (field == V4L2_FIELD_SEQ_TB)) or (field == V4L2_FIELD_SEQ_BT)) {
    _ = &field;
    return (((((field == V4L2_FIELD_BOTTOM) or (field == V4L2_FIELD_INTERLACED)) or (field == V4L2_FIELD_INTERLACED_TB)) or (field == V4L2_FIELD_INTERLACED_BT)) or (field == V4L2_FIELD_SEQ_TB)) or (field == V4L2_FIELD_SEQ_BT);
}
pub inline fn V4L2_FIELD_HAS_BOTH(field: anytype) @TypeOf(((((field == V4L2_FIELD_INTERLACED) or (field == V4L2_FIELD_INTERLACED_TB)) or (field == V4L2_FIELD_INTERLACED_BT)) or (field == V4L2_FIELD_SEQ_TB)) or (field == V4L2_FIELD_SEQ_BT)) {
    _ = &field;
    return ((((field == V4L2_FIELD_INTERLACED) or (field == V4L2_FIELD_INTERLACED_TB)) or (field == V4L2_FIELD_INTERLACED_BT)) or (field == V4L2_FIELD_SEQ_TB)) or (field == V4L2_FIELD_SEQ_BT);
}
pub inline fn V4L2_FIELD_HAS_T_OR_B(field: anytype) @TypeOf(((field == V4L2_FIELD_BOTTOM) or (field == V4L2_FIELD_TOP)) or (field == V4L2_FIELD_ALTERNATE)) {
    _ = &field;
    return ((field == V4L2_FIELD_BOTTOM) or (field == V4L2_FIELD_TOP)) or (field == V4L2_FIELD_ALTERNATE);
}
pub inline fn V4L2_FIELD_IS_INTERLACED(field: anytype) @TypeOf(((field == V4L2_FIELD_INTERLACED) or (field == V4L2_FIELD_INTERLACED_TB)) or (field == V4L2_FIELD_INTERLACED_BT)) {
    _ = &field;
    return ((field == V4L2_FIELD_INTERLACED) or (field == V4L2_FIELD_INTERLACED_TB)) or (field == V4L2_FIELD_INTERLACED_BT);
}
pub inline fn V4L2_FIELD_IS_SEQUENTIAL(field: anytype) @TypeOf((field == V4L2_FIELD_SEQ_TB) or (field == V4L2_FIELD_SEQ_BT)) {
    _ = &field;
    return (field == V4L2_FIELD_SEQ_TB) or (field == V4L2_FIELD_SEQ_BT);
}
pub inline fn V4L2_TYPE_IS_MULTIPLANAR(@"type": anytype) @TypeOf((@"type" == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE) or (@"type" == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)) {
    _ = &@"type";
    return (@"type" == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE) or (@"type" == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
}
pub inline fn V4L2_TYPE_IS_OUTPUT(@"type": anytype) @TypeOf((((((((@"type" == V4L2_BUF_TYPE_VIDEO_OUTPUT) or (@"type" == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)) or (@"type" == V4L2_BUF_TYPE_VIDEO_OVERLAY)) or (@"type" == V4L2_BUF_TYPE_VIDEO_OUTPUT_OVERLAY)) or (@"type" == V4L2_BUF_TYPE_VBI_OUTPUT)) or (@"type" == V4L2_BUF_TYPE_SLICED_VBI_OUTPUT)) or (@"type" == V4L2_BUF_TYPE_SDR_OUTPUT)) or (@"type" == V4L2_BUF_TYPE_META_OUTPUT)) {
    _ = &@"type";
    return (((((((@"type" == V4L2_BUF_TYPE_VIDEO_OUTPUT) or (@"type" == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE)) or (@"type" == V4L2_BUF_TYPE_VIDEO_OVERLAY)) or (@"type" == V4L2_BUF_TYPE_VIDEO_OUTPUT_OVERLAY)) or (@"type" == V4L2_BUF_TYPE_VBI_OUTPUT)) or (@"type" == V4L2_BUF_TYPE_SLICED_VBI_OUTPUT)) or (@"type" == V4L2_BUF_TYPE_SDR_OUTPUT)) or (@"type" == V4L2_BUF_TYPE_META_OUTPUT);
}
pub inline fn V4L2_TYPE_IS_CAPTURE(@"type": anytype) @TypeOf(!(V4L2_TYPE_IS_OUTPUT(@"type") != 0)) {
    _ = &@"type";
    return !(V4L2_TYPE_IS_OUTPUT(@"type") != 0);
}
pub const V4L2_TUNER_ADC = V4L2_TUNER_SDR;
pub inline fn V4L2_MAP_COLORSPACE_DEFAULT(is_sdtv: anytype, is_hdtv: anytype) @TypeOf(if (is_sdtv) V4L2_COLORSPACE_SMPTE170M else if (is_hdtv) V4L2_COLORSPACE_REC709 else V4L2_COLORSPACE_SRGB) {
    _ = &is_sdtv;
    _ = &is_hdtv;
    return if (is_sdtv) V4L2_COLORSPACE_SMPTE170M else if (is_hdtv) V4L2_COLORSPACE_REC709 else V4L2_COLORSPACE_SRGB;
}
pub inline fn V4L2_MAP_XFER_FUNC_DEFAULT(colsp: anytype) @TypeOf(if (colsp == V4L2_COLORSPACE_OPRGB) V4L2_XFER_FUNC_OPRGB else if (colsp == V4L2_COLORSPACE_SMPTE240M) V4L2_XFER_FUNC_SMPTE240M else if (colsp == V4L2_COLORSPACE_DCI_P3) V4L2_XFER_FUNC_DCI_P3 else if (colsp == V4L2_COLORSPACE_RAW) V4L2_XFER_FUNC_NONE else if ((colsp == V4L2_COLORSPACE_SRGB) or (colsp == V4L2_COLORSPACE_JPEG)) V4L2_XFER_FUNC_SRGB else V4L2_XFER_FUNC_709) {
    _ = &colsp;
    return if (colsp == V4L2_COLORSPACE_OPRGB) V4L2_XFER_FUNC_OPRGB else if (colsp == V4L2_COLORSPACE_SMPTE240M) V4L2_XFER_FUNC_SMPTE240M else if (colsp == V4L2_COLORSPACE_DCI_P3) V4L2_XFER_FUNC_DCI_P3 else if (colsp == V4L2_COLORSPACE_RAW) V4L2_XFER_FUNC_NONE else if ((colsp == V4L2_COLORSPACE_SRGB) or (colsp == V4L2_COLORSPACE_JPEG)) V4L2_XFER_FUNC_SRGB else V4L2_XFER_FUNC_709;
}
pub inline fn V4L2_MAP_YCBCR_ENC_DEFAULT(colsp: anytype) @TypeOf(if ((colsp == V4L2_COLORSPACE_REC709) or (colsp == V4L2_COLORSPACE_DCI_P3)) V4L2_YCBCR_ENC_709 else if (colsp == V4L2_COLORSPACE_BT2020) V4L2_YCBCR_ENC_BT2020 else if (colsp == V4L2_COLORSPACE_SMPTE240M) V4L2_YCBCR_ENC_SMPTE240M else V4L2_YCBCR_ENC_601) {
    _ = &colsp;
    return if ((colsp == V4L2_COLORSPACE_REC709) or (colsp == V4L2_COLORSPACE_DCI_P3)) V4L2_YCBCR_ENC_709 else if (colsp == V4L2_COLORSPACE_BT2020) V4L2_YCBCR_ENC_BT2020 else if (colsp == V4L2_COLORSPACE_SMPTE240M) V4L2_YCBCR_ENC_SMPTE240M else V4L2_YCBCR_ENC_601;
}
pub inline fn V4L2_MAP_QUANTIZATION_DEFAULT(is_rgb_or_hsv: anytype, colsp: anytype, ycbcr_enc: anytype) @TypeOf(if ((is_rgb_or_hsv != 0) or (colsp == V4L2_COLORSPACE_JPEG)) V4L2_QUANTIZATION_FULL_RANGE else V4L2_QUANTIZATION_LIM_RANGE) {
    _ = &is_rgb_or_hsv;
    _ = &colsp;
    _ = &ycbcr_enc;
    return if ((is_rgb_or_hsv != 0) or (colsp == V4L2_COLORSPACE_JPEG)) V4L2_QUANTIZATION_FULL_RANGE else V4L2_QUANTIZATION_LIM_RANGE;
}
pub const V4L2_COLORSPACE_ADOBERGB = V4L2_COLORSPACE_OPRGB;
pub const V4L2_XFER_FUNC_ADOBERGB = V4L2_XFER_FUNC_OPRGB;
pub const V4L2_CAP_VIDEO_CAPTURE = @as(c_int, 0x00000001);
pub const V4L2_CAP_VIDEO_OUTPUT = @as(c_int, 0x00000002);
pub const V4L2_CAP_VIDEO_OVERLAY = @as(c_int, 0x00000004);
pub const V4L2_CAP_VBI_CAPTURE = @as(c_int, 0x00000010);
pub const V4L2_CAP_VBI_OUTPUT = @as(c_int, 0x00000020);
pub const V4L2_CAP_SLICED_VBI_CAPTURE = @as(c_int, 0x00000040);
pub const V4L2_CAP_SLICED_VBI_OUTPUT = @as(c_int, 0x00000080);
pub const V4L2_CAP_RDS_CAPTURE = @as(c_int, 0x00000100);
pub const V4L2_CAP_VIDEO_OUTPUT_OVERLAY = @as(c_int, 0x00000200);
pub const V4L2_CAP_HW_FREQ_SEEK = @as(c_int, 0x00000400);
pub const V4L2_CAP_RDS_OUTPUT = @as(c_int, 0x00000800);
pub const V4L2_CAP_VIDEO_CAPTURE_MPLANE = @as(c_int, 0x00001000);
pub const V4L2_CAP_VIDEO_OUTPUT_MPLANE = @as(c_int, 0x00002000);
pub const V4L2_CAP_VIDEO_M2M_MPLANE = @as(c_int, 0x00004000);
pub const V4L2_CAP_VIDEO_M2M = __helpers.promoteIntLiteral(c_int, 0x00008000, .hex);
pub const V4L2_CAP_TUNER = __helpers.promoteIntLiteral(c_int, 0x00010000, .hex);
pub const V4L2_CAP_AUDIO = __helpers.promoteIntLiteral(c_int, 0x00020000, .hex);
pub const V4L2_CAP_RADIO = __helpers.promoteIntLiteral(c_int, 0x00040000, .hex);
pub const V4L2_CAP_MODULATOR = __helpers.promoteIntLiteral(c_int, 0x00080000, .hex);
pub const V4L2_CAP_SDR_CAPTURE = __helpers.promoteIntLiteral(c_int, 0x00100000, .hex);
pub const V4L2_CAP_EXT_PIX_FORMAT = __helpers.promoteIntLiteral(c_int, 0x00200000, .hex);
pub const V4L2_CAP_SDR_OUTPUT = __helpers.promoteIntLiteral(c_int, 0x00400000, .hex);
pub const V4L2_CAP_META_CAPTURE = __helpers.promoteIntLiteral(c_int, 0x00800000, .hex);
pub const V4L2_CAP_READWRITE = __helpers.promoteIntLiteral(c_int, 0x01000000, .hex);
pub const V4L2_CAP_EDID = __helpers.promoteIntLiteral(c_int, 0x02000000, .hex);
pub const V4L2_CAP_STREAMING = __helpers.promoteIntLiteral(c_int, 0x04000000, .hex);
pub const V4L2_CAP_META_OUTPUT = __helpers.promoteIntLiteral(c_int, 0x08000000, .hex);
pub const V4L2_CAP_TOUCH = __helpers.promoteIntLiteral(c_int, 0x10000000, .hex);
pub const V4L2_CAP_IO_MC = __helpers.promoteIntLiteral(c_int, 0x20000000, .hex);
pub const V4L2_CAP_DEVICE_CAPS = __helpers.promoteIntLiteral(c_int, 0x80000000, .hex);
pub const V4L2_PIX_FMT_RGB332 = v4l2_fourcc('R', 'G', 'B', '1');
pub const V4L2_PIX_FMT_RGB444 = v4l2_fourcc('R', '4', '4', '4');
pub const V4L2_PIX_FMT_ARGB444 = v4l2_fourcc('A', 'R', '1', '2');
pub const V4L2_PIX_FMT_XRGB444 = v4l2_fourcc('X', 'R', '1', '2');
pub const V4L2_PIX_FMT_RGBA444 = v4l2_fourcc('R', 'A', '1', '2');
pub const V4L2_PIX_FMT_RGBX444 = v4l2_fourcc('R', 'X', '1', '2');
pub const V4L2_PIX_FMT_ABGR444 = v4l2_fourcc('A', 'B', '1', '2');
pub const V4L2_PIX_FMT_XBGR444 = v4l2_fourcc('X', 'B', '1', '2');
pub const V4L2_PIX_FMT_BGRA444 = v4l2_fourcc('G', 'A', '1', '2');
pub const V4L2_PIX_FMT_BGRX444 = v4l2_fourcc('B', 'X', '1', '2');
pub const V4L2_PIX_FMT_RGB555 = v4l2_fourcc('R', 'G', 'B', 'O');
pub const V4L2_PIX_FMT_ARGB555 = v4l2_fourcc('A', 'R', '1', '5');
pub const V4L2_PIX_FMT_XRGB555 = v4l2_fourcc('X', 'R', '1', '5');
pub const V4L2_PIX_FMT_RGBA555 = v4l2_fourcc('R', 'A', '1', '5');
pub const V4L2_PIX_FMT_RGBX555 = v4l2_fourcc('R', 'X', '1', '5');
pub const V4L2_PIX_FMT_ABGR555 = v4l2_fourcc('A', 'B', '1', '5');
pub const V4L2_PIX_FMT_XBGR555 = v4l2_fourcc('X', 'B', '1', '5');
pub const V4L2_PIX_FMT_BGRA555 = v4l2_fourcc('B', 'A', '1', '5');
pub const V4L2_PIX_FMT_BGRX555 = v4l2_fourcc('B', 'X', '1', '5');
pub const V4L2_PIX_FMT_RGB565 = v4l2_fourcc('R', 'G', 'B', 'P');
pub const V4L2_PIX_FMT_RGB555X = v4l2_fourcc('R', 'G', 'B', 'Q');
pub const V4L2_PIX_FMT_ARGB555X = v4l2_fourcc_be('A', 'R', '1', '5');
pub const V4L2_PIX_FMT_XRGB555X = v4l2_fourcc_be('X', 'R', '1', '5');
pub const V4L2_PIX_FMT_RGB565X = v4l2_fourcc('R', 'G', 'B', 'R');
pub const V4L2_PIX_FMT_BGR666 = v4l2_fourcc('B', 'G', 'R', 'H');
pub const V4L2_PIX_FMT_BGR24 = v4l2_fourcc('B', 'G', 'R', '3');
pub const V4L2_PIX_FMT_RGB24 = v4l2_fourcc('R', 'G', 'B', '3');
pub const V4L2_PIX_FMT_BGR32 = v4l2_fourcc('B', 'G', 'R', '4');
pub const V4L2_PIX_FMT_ABGR32 = v4l2_fourcc('A', 'R', '2', '4');
pub const V4L2_PIX_FMT_XBGR32 = v4l2_fourcc('X', 'R', '2', '4');
pub const V4L2_PIX_FMT_BGRA32 = v4l2_fourcc('R', 'A', '2', '4');
pub const V4L2_PIX_FMT_BGRX32 = v4l2_fourcc('R', 'X', '2', '4');
pub const V4L2_PIX_FMT_RGB32 = v4l2_fourcc('R', 'G', 'B', '4');
pub const V4L2_PIX_FMT_RGBA32 = v4l2_fourcc('A', 'B', '2', '4');
pub const V4L2_PIX_FMT_RGBX32 = v4l2_fourcc('X', 'B', '2', '4');
pub const V4L2_PIX_FMT_ARGB32 = v4l2_fourcc('B', 'A', '2', '4');
pub const V4L2_PIX_FMT_XRGB32 = v4l2_fourcc('B', 'X', '2', '4');
pub const V4L2_PIX_FMT_RGBX1010102 = v4l2_fourcc('R', 'X', '3', '0');
pub const V4L2_PIX_FMT_RGBA1010102 = v4l2_fourcc('R', 'A', '3', '0');
pub const V4L2_PIX_FMT_ARGB2101010 = v4l2_fourcc('A', 'R', '3', '0');
pub const V4L2_PIX_FMT_BGR48_12 = v4l2_fourcc('B', '3', '1', '2');
pub const V4L2_PIX_FMT_BGR48 = v4l2_fourcc('B', 'G', 'R', '6');
pub const V4L2_PIX_FMT_RGB48 = v4l2_fourcc('R', 'G', 'B', '6');
pub const V4L2_PIX_FMT_ABGR64_12 = v4l2_fourcc('B', '4', '1', '2');
pub const V4L2_PIX_FMT_GREY = v4l2_fourcc('G', 'R', 'E', 'Y');
pub const V4L2_PIX_FMT_Y4 = v4l2_fourcc('Y', '0', '4', ' ');
pub const V4L2_PIX_FMT_Y6 = v4l2_fourcc('Y', '0', '6', ' ');
pub const V4L2_PIX_FMT_Y10 = v4l2_fourcc('Y', '1', '0', ' ');
pub const V4L2_PIX_FMT_Y12 = v4l2_fourcc('Y', '1', '2', ' ');
pub const V4L2_PIX_FMT_Y012 = v4l2_fourcc('Y', '0', '1', '2');
pub const V4L2_PIX_FMT_Y14 = v4l2_fourcc('Y', '1', '4', ' ');
pub const V4L2_PIX_FMT_Y16 = v4l2_fourcc('Y', '1', '6', ' ');
pub const V4L2_PIX_FMT_Y16_BE = v4l2_fourcc_be('Y', '1', '6', ' ');
pub const V4L2_PIX_FMT_Y10BPACK = v4l2_fourcc('Y', '1', '0', 'B');
pub const V4L2_PIX_FMT_Y10P = v4l2_fourcc('Y', '1', '0', 'P');
pub const V4L2_PIX_FMT_IPU3_Y10 = v4l2_fourcc('i', 'p', '3', 'y');
pub const V4L2_PIX_FMT_Y12P = v4l2_fourcc('Y', '1', '2', 'P');
pub const V4L2_PIX_FMT_Y14P = v4l2_fourcc('Y', '1', '4', 'P');
pub const V4L2_PIX_FMT_PAL8 = v4l2_fourcc('P', 'A', 'L', '8');
pub const V4L2_PIX_FMT_UV8 = v4l2_fourcc('U', 'V', '8', ' ');
pub const V4L2_PIX_FMT_YUYV = v4l2_fourcc('Y', 'U', 'Y', 'V');
pub const V4L2_PIX_FMT_YYUV = v4l2_fourcc('Y', 'Y', 'U', 'V');
pub const V4L2_PIX_FMT_YVYU = v4l2_fourcc('Y', 'V', 'Y', 'U');
pub const V4L2_PIX_FMT_UYVY = v4l2_fourcc('U', 'Y', 'V', 'Y');
pub const V4L2_PIX_FMT_VYUY = v4l2_fourcc('V', 'Y', 'U', 'Y');
pub const V4L2_PIX_FMT_Y41P = v4l2_fourcc('Y', '4', '1', 'P');
pub const V4L2_PIX_FMT_YUV444 = v4l2_fourcc('Y', '4', '4', '4');
pub const V4L2_PIX_FMT_YUV555 = v4l2_fourcc('Y', 'U', 'V', 'O');
pub const V4L2_PIX_FMT_YUV565 = v4l2_fourcc('Y', 'U', 'V', 'P');
pub const V4L2_PIX_FMT_YUV24 = v4l2_fourcc('Y', 'U', 'V', '3');
pub const V4L2_PIX_FMT_YUV32 = v4l2_fourcc('Y', 'U', 'V', '4');
pub const V4L2_PIX_FMT_AYUV32 = v4l2_fourcc('A', 'Y', 'U', 'V');
pub const V4L2_PIX_FMT_XYUV32 = v4l2_fourcc('X', 'Y', 'U', 'V');
pub const V4L2_PIX_FMT_VUYA32 = v4l2_fourcc('V', 'U', 'Y', 'A');
pub const V4L2_PIX_FMT_VUYX32 = v4l2_fourcc('V', 'U', 'Y', 'X');
pub const V4L2_PIX_FMT_YUVA32 = v4l2_fourcc('Y', 'U', 'V', 'A');
pub const V4L2_PIX_FMT_YUVX32 = v4l2_fourcc('Y', 'U', 'V', 'X');
pub const V4L2_PIX_FMT_M420 = v4l2_fourcc('M', '4', '2', '0');
pub const V4L2_PIX_FMT_YUV48_12 = v4l2_fourcc('Y', '3', '1', '2');
pub const V4L2_PIX_FMT_Y210 = v4l2_fourcc('Y', '2', '1', '0');
pub const V4L2_PIX_FMT_Y212 = v4l2_fourcc('Y', '2', '1', '2');
pub const V4L2_PIX_FMT_Y216 = v4l2_fourcc('Y', '2', '1', '6');
pub const V4L2_PIX_FMT_NV12 = v4l2_fourcc('N', 'V', '1', '2');
pub const V4L2_PIX_FMT_NV21 = v4l2_fourcc('N', 'V', '2', '1');
pub const V4L2_PIX_FMT_NV16 = v4l2_fourcc('N', 'V', '1', '6');
pub const V4L2_PIX_FMT_NV61 = v4l2_fourcc('N', 'V', '6', '1');
pub const V4L2_PIX_FMT_NV24 = v4l2_fourcc('N', 'V', '2', '4');
pub const V4L2_PIX_FMT_NV42 = v4l2_fourcc('N', 'V', '4', '2');
pub const V4L2_PIX_FMT_P010 = v4l2_fourcc('P', '0', '1', '0');
pub const V4L2_PIX_FMT_P012 = v4l2_fourcc('P', '0', '1', '2');
pub const V4L2_PIX_FMT_NV12M = v4l2_fourcc('N', 'M', '1', '2');
pub const V4L2_PIX_FMT_NV21M = v4l2_fourcc('N', 'M', '2', '1');
pub const V4L2_PIX_FMT_NV16M = v4l2_fourcc('N', 'M', '1', '6');
pub const V4L2_PIX_FMT_NV61M = v4l2_fourcc('N', 'M', '6', '1');
pub const V4L2_PIX_FMT_P012M = v4l2_fourcc('P', 'M', '1', '2');
pub const V4L2_PIX_FMT_YUV410 = v4l2_fourcc('Y', 'U', 'V', '9');
pub const V4L2_PIX_FMT_YVU410 = v4l2_fourcc('Y', 'V', 'U', '9');
pub const V4L2_PIX_FMT_YUV411P = v4l2_fourcc('4', '1', '1', 'P');
pub const V4L2_PIX_FMT_YUV420 = v4l2_fourcc('Y', 'U', '1', '2');
pub const V4L2_PIX_FMT_YVU420 = v4l2_fourcc('Y', 'V', '1', '2');
pub const V4L2_PIX_FMT_YUV422P = v4l2_fourcc('4', '2', '2', 'P');
pub const V4L2_PIX_FMT_YUV420M = v4l2_fourcc('Y', 'M', '1', '2');
pub const V4L2_PIX_FMT_YVU420M = v4l2_fourcc('Y', 'M', '2', '1');
pub const V4L2_PIX_FMT_YUV422M = v4l2_fourcc('Y', 'M', '1', '6');
pub const V4L2_PIX_FMT_YVU422M = v4l2_fourcc('Y', 'M', '6', '1');
pub const V4L2_PIX_FMT_YUV444M = v4l2_fourcc('Y', 'M', '2', '4');
pub const V4L2_PIX_FMT_YVU444M = v4l2_fourcc('Y', 'M', '4', '2');
pub const V4L2_PIX_FMT_NV12_4L4 = v4l2_fourcc('V', 'T', '1', '2');
pub const V4L2_PIX_FMT_NV12_16L16 = v4l2_fourcc('H', 'M', '1', '2');
pub const V4L2_PIX_FMT_NV12_32L32 = v4l2_fourcc('S', 'T', '1', '2');
pub const V4L2_PIX_FMT_NV15_4L4 = v4l2_fourcc('V', 'T', '1', '5');
pub const V4L2_PIX_FMT_P010_4L4 = v4l2_fourcc('T', '0', '1', '0');
pub const V4L2_PIX_FMT_NV12_8L128 = v4l2_fourcc('A', 'T', '1', '2');
pub const V4L2_PIX_FMT_NV12_10BE_8L128 = v4l2_fourcc_be('A', 'X', '1', '2');
pub const V4L2_PIX_FMT_NV12MT = v4l2_fourcc('T', 'M', '1', '2');
pub const V4L2_PIX_FMT_NV12MT_16X16 = v4l2_fourcc('V', 'M', '1', '2');
pub const V4L2_PIX_FMT_NV12M_8L128 = v4l2_fourcc('N', 'A', '1', '2');
pub const V4L2_PIX_FMT_NV12M_10BE_8L128 = v4l2_fourcc_be('N', 'T', '1', '2');
pub const V4L2_PIX_FMT_SBGGR8 = v4l2_fourcc('B', 'A', '8', '1');
pub const V4L2_PIX_FMT_SGBRG8 = v4l2_fourcc('G', 'B', 'R', 'G');
pub const V4L2_PIX_FMT_SGRBG8 = v4l2_fourcc('G', 'R', 'B', 'G');
pub const V4L2_PIX_FMT_SRGGB8 = v4l2_fourcc('R', 'G', 'G', 'B');
pub const V4L2_PIX_FMT_SBGGR10 = v4l2_fourcc('B', 'G', '1', '0');
pub const V4L2_PIX_FMT_SGBRG10 = v4l2_fourcc('G', 'B', '1', '0');
pub const V4L2_PIX_FMT_SGRBG10 = v4l2_fourcc('B', 'A', '1', '0');
pub const V4L2_PIX_FMT_SRGGB10 = v4l2_fourcc('R', 'G', '1', '0');
pub const V4L2_PIX_FMT_SBGGR10P = v4l2_fourcc('p', 'B', 'A', 'A');
pub const V4L2_PIX_FMT_SGBRG10P = v4l2_fourcc('p', 'G', 'A', 'A');
pub const V4L2_PIX_FMT_SGRBG10P = v4l2_fourcc('p', 'g', 'A', 'A');
pub const V4L2_PIX_FMT_SRGGB10P = v4l2_fourcc('p', 'R', 'A', 'A');
pub const V4L2_PIX_FMT_SBGGR10ALAW8 = v4l2_fourcc('a', 'B', 'A', '8');
pub const V4L2_PIX_FMT_SGBRG10ALAW8 = v4l2_fourcc('a', 'G', 'A', '8');
pub const V4L2_PIX_FMT_SGRBG10ALAW8 = v4l2_fourcc('a', 'g', 'A', '8');
pub const V4L2_PIX_FMT_SRGGB10ALAW8 = v4l2_fourcc('a', 'R', 'A', '8');
pub const V4L2_PIX_FMT_SBGGR10DPCM8 = v4l2_fourcc('b', 'B', 'A', '8');
pub const V4L2_PIX_FMT_SGBRG10DPCM8 = v4l2_fourcc('b', 'G', 'A', '8');
pub const V4L2_PIX_FMT_SGRBG10DPCM8 = v4l2_fourcc('B', 'D', '1', '0');
pub const V4L2_PIX_FMT_SRGGB10DPCM8 = v4l2_fourcc('b', 'R', 'A', '8');
pub const V4L2_PIX_FMT_SBGGR12 = v4l2_fourcc('B', 'G', '1', '2');
pub const V4L2_PIX_FMT_SGBRG12 = v4l2_fourcc('G', 'B', '1', '2');
pub const V4L2_PIX_FMT_SGRBG12 = v4l2_fourcc('B', 'A', '1', '2');
pub const V4L2_PIX_FMT_SRGGB12 = v4l2_fourcc('R', 'G', '1', '2');
pub const V4L2_PIX_FMT_SBGGR12P = v4l2_fourcc('p', 'B', 'C', 'C');
pub const V4L2_PIX_FMT_SGBRG12P = v4l2_fourcc('p', 'G', 'C', 'C');
pub const V4L2_PIX_FMT_SGRBG12P = v4l2_fourcc('p', 'g', 'C', 'C');
pub const V4L2_PIX_FMT_SRGGB12P = v4l2_fourcc('p', 'R', 'C', 'C');
pub const V4L2_PIX_FMT_SBGGR14 = v4l2_fourcc('B', 'G', '1', '4');
pub const V4L2_PIX_FMT_SGBRG14 = v4l2_fourcc('G', 'B', '1', '4');
pub const V4L2_PIX_FMT_SGRBG14 = v4l2_fourcc('G', 'R', '1', '4');
pub const V4L2_PIX_FMT_SRGGB14 = v4l2_fourcc('R', 'G', '1', '4');
pub const V4L2_PIX_FMT_SBGGR14P = v4l2_fourcc('p', 'B', 'E', 'E');
pub const V4L2_PIX_FMT_SGBRG14P = v4l2_fourcc('p', 'G', 'E', 'E');
pub const V4L2_PIX_FMT_SGRBG14P = v4l2_fourcc('p', 'g', 'E', 'E');
pub const V4L2_PIX_FMT_SRGGB14P = v4l2_fourcc('p', 'R', 'E', 'E');
pub const V4L2_PIX_FMT_SBGGR16 = v4l2_fourcc('B', 'Y', 'R', '2');
pub const V4L2_PIX_FMT_SGBRG16 = v4l2_fourcc('G', 'B', '1', '6');
pub const V4L2_PIX_FMT_SGRBG16 = v4l2_fourcc('G', 'R', '1', '6');
pub const V4L2_PIX_FMT_SRGGB16 = v4l2_fourcc('R', 'G', '1', '6');
pub const V4L2_PIX_FMT_HSV24 = v4l2_fourcc('H', 'S', 'V', '3');
pub const V4L2_PIX_FMT_HSV32 = v4l2_fourcc('H', 'S', 'V', '4');
pub const V4L2_PIX_FMT_MJPEG = v4l2_fourcc('M', 'J', 'P', 'G');
pub const V4L2_PIX_FMT_JPEG = v4l2_fourcc('J', 'P', 'E', 'G');
pub const V4L2_PIX_FMT_DV = v4l2_fourcc('d', 'v', 's', 'd');
pub const V4L2_PIX_FMT_MPEG = v4l2_fourcc('M', 'P', 'E', 'G');
pub const V4L2_PIX_FMT_H264 = v4l2_fourcc('H', '2', '6', '4');
pub const V4L2_PIX_FMT_H264_NO_SC = v4l2_fourcc('A', 'V', 'C', '1');
pub const V4L2_PIX_FMT_H264_MVC = v4l2_fourcc('M', '2', '6', '4');
pub const V4L2_PIX_FMT_H263 = v4l2_fourcc('H', '2', '6', '3');
pub const V4L2_PIX_FMT_MPEG1 = v4l2_fourcc('M', 'P', 'G', '1');
pub const V4L2_PIX_FMT_MPEG2 = v4l2_fourcc('M', 'P', 'G', '2');
pub const V4L2_PIX_FMT_MPEG2_SLICE = v4l2_fourcc('M', 'G', '2', 'S');
pub const V4L2_PIX_FMT_MPEG4 = v4l2_fourcc('M', 'P', 'G', '4');
pub const V4L2_PIX_FMT_XVID = v4l2_fourcc('X', 'V', 'I', 'D');
pub const V4L2_PIX_FMT_VC1_ANNEX_G = v4l2_fourcc('V', 'C', '1', 'G');
pub const V4L2_PIX_FMT_VC1_ANNEX_L = v4l2_fourcc('V', 'C', '1', 'L');
pub const V4L2_PIX_FMT_VP8 = v4l2_fourcc('V', 'P', '8', '0');
pub const V4L2_PIX_FMT_VP8_FRAME = v4l2_fourcc('V', 'P', '8', 'F');
pub const V4L2_PIX_FMT_VP9 = v4l2_fourcc('V', 'P', '9', '0');
pub const V4L2_PIX_FMT_VP9_FRAME = v4l2_fourcc('V', 'P', '9', 'F');
pub const V4L2_PIX_FMT_HEVC = v4l2_fourcc('H', 'E', 'V', 'C');
pub const V4L2_PIX_FMT_FWHT = v4l2_fourcc('F', 'W', 'H', 'T');
pub const V4L2_PIX_FMT_FWHT_STATELESS = v4l2_fourcc('S', 'F', 'W', 'H');
pub const V4L2_PIX_FMT_H264_SLICE = v4l2_fourcc('S', '2', '6', '4');
pub const V4L2_PIX_FMT_HEVC_SLICE = v4l2_fourcc('S', '2', '6', '5');
pub const V4L2_PIX_FMT_AV1_FRAME = v4l2_fourcc('A', 'V', '1', 'F');
pub const V4L2_PIX_FMT_SPK = v4l2_fourcc('S', 'P', 'K', '0');
pub const V4L2_PIX_FMT_RV30 = v4l2_fourcc('R', 'V', '3', '0');
pub const V4L2_PIX_FMT_RV40 = v4l2_fourcc('R', 'V', '4', '0');
pub const V4L2_PIX_FMT_CPIA1 = v4l2_fourcc('C', 'P', 'I', 'A');
pub const V4L2_PIX_FMT_WNVA = v4l2_fourcc('W', 'N', 'V', 'A');
pub const V4L2_PIX_FMT_SN9C10X = v4l2_fourcc('S', '9', '1', '0');
pub const V4L2_PIX_FMT_SN9C20X_I420 = v4l2_fourcc('S', '9', '2', '0');
pub const V4L2_PIX_FMT_PWC1 = v4l2_fourcc('P', 'W', 'C', '1');
pub const V4L2_PIX_FMT_PWC2 = v4l2_fourcc('P', 'W', 'C', '2');
pub const V4L2_PIX_FMT_ET61X251 = v4l2_fourcc('E', '6', '2', '5');
pub const V4L2_PIX_FMT_SPCA501 = v4l2_fourcc('S', '5', '0', '1');
pub const V4L2_PIX_FMT_SPCA505 = v4l2_fourcc('S', '5', '0', '5');
pub const V4L2_PIX_FMT_SPCA508 = v4l2_fourcc('S', '5', '0', '8');
pub const V4L2_PIX_FMT_SPCA561 = v4l2_fourcc('S', '5', '6', '1');
pub const V4L2_PIX_FMT_PAC207 = v4l2_fourcc('P', '2', '0', '7');
pub const V4L2_PIX_FMT_MR97310A = v4l2_fourcc('M', '3', '1', '0');
pub const V4L2_PIX_FMT_JL2005BCD = v4l2_fourcc('J', 'L', '2', '0');
pub const V4L2_PIX_FMT_SN9C2028 = v4l2_fourcc('S', 'O', 'N', 'X');
pub const V4L2_PIX_FMT_SQ905C = v4l2_fourcc('9', '0', '5', 'C');
pub const V4L2_PIX_FMT_PJPG = v4l2_fourcc('P', 'J', 'P', 'G');
pub const V4L2_PIX_FMT_OV511 = v4l2_fourcc('O', '5', '1', '1');
pub const V4L2_PIX_FMT_OV518 = v4l2_fourcc('O', '5', '1', '8');
pub const V4L2_PIX_FMT_STV0680 = v4l2_fourcc('S', '6', '8', '0');
pub const V4L2_PIX_FMT_TM6000 = v4l2_fourcc('T', 'M', '6', '0');
pub const V4L2_PIX_FMT_CIT_YYVYUY = v4l2_fourcc('C', 'I', 'T', 'V');
pub const V4L2_PIX_FMT_KONICA420 = v4l2_fourcc('K', 'O', 'N', 'I');
pub const V4L2_PIX_FMT_JPGL = v4l2_fourcc('J', 'P', 'G', 'L');
pub const V4L2_PIX_FMT_SE401 = v4l2_fourcc('S', '4', '0', '1');
pub const V4L2_PIX_FMT_S5C_UYVY_JPG = v4l2_fourcc('S', '5', 'C', 'I');
pub const V4L2_PIX_FMT_Y8I = v4l2_fourcc('Y', '8', 'I', ' ');
pub const V4L2_PIX_FMT_Y12I = v4l2_fourcc('Y', '1', '2', 'I');
pub const V4L2_PIX_FMT_Y16I = v4l2_fourcc('Y', '1', '6', 'I');
pub const V4L2_PIX_FMT_Z16 = v4l2_fourcc('Z', '1', '6', ' ');
pub const V4L2_PIX_FMT_MT21C = v4l2_fourcc('M', 'T', '2', '1');
pub const V4L2_PIX_FMT_MM21 = v4l2_fourcc('M', 'M', '2', '1');
pub const V4L2_PIX_FMT_MT2110T = v4l2_fourcc('M', 'T', '2', 'T');
pub const V4L2_PIX_FMT_MT2110R = v4l2_fourcc('M', 'T', '2', 'R');
pub const V4L2_PIX_FMT_INZI = v4l2_fourcc('I', 'N', 'Z', 'I');
pub const V4L2_PIX_FMT_CNF4 = v4l2_fourcc('C', 'N', 'F', '4');
pub const V4L2_PIX_FMT_HI240 = v4l2_fourcc('H', 'I', '2', '4');
pub const V4L2_PIX_FMT_QC08C = v4l2_fourcc('Q', '0', '8', 'C');
pub const V4L2_PIX_FMT_QC10C = v4l2_fourcc('Q', '1', '0', 'C');
pub const V4L2_PIX_FMT_AJPG = v4l2_fourcc('A', 'J', 'P', 'G');
pub const V4L2_PIX_FMT_HEXTILE = v4l2_fourcc('H', 'X', 'T', 'L');
pub const V4L2_PIX_FMT_IPU3_SBGGR10 = v4l2_fourcc('i', 'p', '3', 'b');
pub const V4L2_PIX_FMT_IPU3_SGBRG10 = v4l2_fourcc('i', 'p', '3', 'g');
pub const V4L2_PIX_FMT_IPU3_SGRBG10 = v4l2_fourcc('i', 'p', '3', 'G');
pub const V4L2_PIX_FMT_IPU3_SRGGB10 = v4l2_fourcc('i', 'p', '3', 'r');
pub const V4L2_PIX_FMT_PISP_COMP1_RGGB = v4l2_fourcc('P', 'C', '1', 'R');
pub const V4L2_PIX_FMT_PISP_COMP1_GRBG = v4l2_fourcc('P', 'C', '1', 'G');
pub const V4L2_PIX_FMT_PISP_COMP1_GBRG = v4l2_fourcc('P', 'C', '1', 'g');
pub const V4L2_PIX_FMT_PISP_COMP1_BGGR = v4l2_fourcc('P', 'C', '1', 'B');
pub const V4L2_PIX_FMT_PISP_COMP1_MONO = v4l2_fourcc('P', 'C', '1', 'M');
pub const V4L2_PIX_FMT_PISP_COMP2_RGGB = v4l2_fourcc('P', 'C', '2', 'R');
pub const V4L2_PIX_FMT_PISP_COMP2_GRBG = v4l2_fourcc('P', 'C', '2', 'G');
pub const V4L2_PIX_FMT_PISP_COMP2_GBRG = v4l2_fourcc('P', 'C', '2', 'g');
pub const V4L2_PIX_FMT_PISP_COMP2_BGGR = v4l2_fourcc('P', 'C', '2', 'B');
pub const V4L2_PIX_FMT_PISP_COMP2_MONO = v4l2_fourcc('P', 'C', '2', 'M');
pub const V4L2_SDR_FMT_CU8 = v4l2_fourcc('C', 'U', '0', '8');
pub const V4L2_SDR_FMT_CU16LE = v4l2_fourcc('C', 'U', '1', '6');
pub const V4L2_SDR_FMT_CS8 = v4l2_fourcc('C', 'S', '0', '8');
pub const V4L2_SDR_FMT_CS14LE = v4l2_fourcc('C', 'S', '1', '4');
pub const V4L2_SDR_FMT_RU12LE = v4l2_fourcc('R', 'U', '1', '2');
pub const V4L2_SDR_FMT_PCU16BE = v4l2_fourcc('P', 'C', '1', '6');
pub const V4L2_SDR_FMT_PCU18BE = v4l2_fourcc('P', 'C', '1', '8');
pub const V4L2_SDR_FMT_PCU20BE = v4l2_fourcc('P', 'C', '2', '0');
pub const V4L2_TCH_FMT_DELTA_TD16 = v4l2_fourcc('T', 'D', '1', '6');
pub const V4L2_TCH_FMT_DELTA_TD08 = v4l2_fourcc('T', 'D', '0', '8');
pub const V4L2_TCH_FMT_TU16 = v4l2_fourcc('T', 'U', '1', '6');
pub const V4L2_TCH_FMT_TU08 = v4l2_fourcc('T', 'U', '0', '8');
pub const V4L2_META_FMT_VSP1_HGO = v4l2_fourcc('V', 'S', 'P', 'H');
pub const V4L2_META_FMT_VSP1_HGT = v4l2_fourcc('V', 'S', 'P', 'T');
pub const V4L2_META_FMT_UVC = v4l2_fourcc('U', 'V', 'C', 'H');
pub const V4L2_META_FMT_D4XX = v4l2_fourcc('D', '4', 'X', 'X');
pub const V4L2_META_FMT_VIVID = v4l2_fourcc('V', 'I', 'V', 'D');
pub const V4L2_META_FMT_RK_ISP1_PARAMS = v4l2_fourcc('R', 'K', '1', 'P');
pub const V4L2_META_FMT_RK_ISP1_STAT_3A = v4l2_fourcc('R', 'K', '1', 'S');
pub const V4L2_META_FMT_RK_ISP1_EXT_PARAMS = v4l2_fourcc('R', 'K', '1', 'E');
pub const V4L2_META_FMT_RPI_BE_CFG = v4l2_fourcc('R', 'P', 'B', 'C');
pub const V4L2_META_FMT_RPI_FE_CFG = v4l2_fourcc('R', 'P', 'F', 'C');
pub const V4L2_META_FMT_RPI_FE_STATS = v4l2_fourcc('R', 'P', 'F', 'S');
pub const V4L2_PIX_FMT_PRIV_MAGIC = __helpers.promoteIntLiteral(c_int, 0xfeedcafe, .hex);
pub const V4L2_PIX_FMT_FLAG_PREMUL_ALPHA = @as(c_int, 0x00000001);
pub const V4L2_PIX_FMT_FLAG_SET_CSC = @as(c_int, 0x00000002);
pub const V4L2_FMT_FLAG_COMPRESSED = @as(c_int, 0x0001);
pub const V4L2_FMT_FLAG_EMULATED = @as(c_int, 0x0002);
pub const V4L2_FMT_FLAG_CONTINUOUS_BYTESTREAM = @as(c_int, 0x0004);
pub const V4L2_FMT_FLAG_DYN_RESOLUTION = @as(c_int, 0x0008);
pub const V4L2_FMT_FLAG_ENC_CAP_FRAME_INTERVAL = @as(c_int, 0x0010);
pub const V4L2_FMT_FLAG_CSC_COLORSPACE = @as(c_int, 0x0020);
pub const V4L2_FMT_FLAG_CSC_XFER_FUNC = @as(c_int, 0x0040);
pub const V4L2_FMT_FLAG_CSC_YCBCR_ENC = @as(c_int, 0x0080);
pub const V4L2_FMT_FLAG_CSC_HSV_ENC = V4L2_FMT_FLAG_CSC_YCBCR_ENC;
pub const V4L2_FMT_FLAG_CSC_QUANTIZATION = @as(c_int, 0x0100);
pub const V4L2_FMT_FLAG_META_LINE_BASED = @as(c_int, 0x0200);
pub const V4L2_FMTDESC_FLAG_ENUM_ALL = __helpers.promoteIntLiteral(c_int, 0x80000000, .hex);
pub const V4L2_TC_TYPE_24FPS = @as(c_int, 1);
pub const V4L2_TC_TYPE_25FPS = @as(c_int, 2);
pub const V4L2_TC_TYPE_30FPS = @as(c_int, 3);
pub const V4L2_TC_TYPE_50FPS = @as(c_int, 4);
pub const V4L2_TC_TYPE_60FPS = @as(c_int, 5);
pub const V4L2_TC_FLAG_DROPFRAME = @as(c_int, 0x0001);
pub const V4L2_TC_FLAG_COLORFRAME = @as(c_int, 0x0002);
pub const V4L2_TC_USERBITS_field = @as(c_int, 0x000C);
pub const V4L2_TC_USERBITS_USERDEFINED = @as(c_int, 0x0000);
pub const V4L2_TC_USERBITS_8BITCHARS = @as(c_int, 0x0008);
pub const V4L2_JPEG_MARKER_DHT = @as(c_int, 1) << @as(c_int, 3);
pub const V4L2_JPEG_MARKER_DQT = @as(c_int, 1) << @as(c_int, 4);
pub const V4L2_JPEG_MARKER_DRI = @as(c_int, 1) << @as(c_int, 5);
pub const V4L2_JPEG_MARKER_COM = @as(c_int, 1) << @as(c_int, 6);
pub const V4L2_JPEG_MARKER_APP = @as(c_int, 1) << @as(c_int, 7);
pub const V4L2_MEMORY_FLAG_NON_COHERENT = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_BUF_CAP_SUPPORTS_MMAP = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_BUF_CAP_SUPPORTS_USERPTR = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_BUF_CAP_SUPPORTS_DMABUF = @as(c_int, 1) << @as(c_int, 2);
pub const V4L2_BUF_CAP_SUPPORTS_REQUESTS = @as(c_int, 1) << @as(c_int, 3);
pub const V4L2_BUF_CAP_SUPPORTS_ORPHANED_BUFS = @as(c_int, 1) << @as(c_int, 4);
pub const V4L2_BUF_CAP_SUPPORTS_M2M_HOLD_CAPTURE_BUF = @as(c_int, 1) << @as(c_int, 5);
pub const V4L2_BUF_CAP_SUPPORTS_MMAP_CACHE_HINTS = @as(c_int, 1) << @as(c_int, 6);
pub const V4L2_BUF_CAP_SUPPORTS_MAX_NUM_BUFFERS = @as(c_int, 1) << @as(c_int, 7);
pub const V4L2_BUF_CAP_SUPPORTS_REMOVE_BUFS = @as(c_int, 1) << @as(c_int, 8);
pub const V4L2_BUF_FLAG_MAPPED = @as(c_int, 0x00000001);
pub const V4L2_BUF_FLAG_QUEUED = @as(c_int, 0x00000002);
pub const V4L2_BUF_FLAG_DONE = @as(c_int, 0x00000004);
pub const V4L2_BUF_FLAG_KEYFRAME = @as(c_int, 0x00000008);
pub const V4L2_BUF_FLAG_PFRAME = @as(c_int, 0x00000010);
pub const V4L2_BUF_FLAG_BFRAME = @as(c_int, 0x00000020);
pub const V4L2_BUF_FLAG_ERROR = @as(c_int, 0x00000040);
pub const V4L2_BUF_FLAG_IN_REQUEST = @as(c_int, 0x00000080);
pub const V4L2_BUF_FLAG_TIMECODE = @as(c_int, 0x00000100);
pub const V4L2_BUF_FLAG_M2M_HOLD_CAPTURE_BUF = @as(c_int, 0x00000200);
pub const V4L2_BUF_FLAG_PREPARED = @as(c_int, 0x00000400);
pub const V4L2_BUF_FLAG_NO_CACHE_INVALIDATE = @as(c_int, 0x00000800);
pub const V4L2_BUF_FLAG_NO_CACHE_CLEAN = @as(c_int, 0x00001000);
pub const V4L2_BUF_FLAG_TIMESTAMP_MASK = __helpers.promoteIntLiteral(c_int, 0x0000e000, .hex);
pub const V4L2_BUF_FLAG_TIMESTAMP_UNKNOWN = @as(c_int, 0x00000000);
pub const V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC = @as(c_int, 0x00002000);
pub const V4L2_BUF_FLAG_TIMESTAMP_COPY = @as(c_int, 0x00004000);
pub const V4L2_BUF_FLAG_TSTAMP_SRC_MASK = __helpers.promoteIntLiteral(c_int, 0x00070000, .hex);
pub const V4L2_BUF_FLAG_TSTAMP_SRC_EOF = @as(c_int, 0x00000000);
pub const V4L2_BUF_FLAG_TSTAMP_SRC_SOE = __helpers.promoteIntLiteral(c_int, 0x00010000, .hex);
pub const V4L2_BUF_FLAG_LAST = __helpers.promoteIntLiteral(c_int, 0x00100000, .hex);
pub const V4L2_BUF_FLAG_REQUEST_FD = __helpers.promoteIntLiteral(c_int, 0x00800000, .hex);
pub const V4L2_FBUF_CAP_EXTERNOVERLAY = @as(c_int, 0x0001);
pub const V4L2_FBUF_CAP_CHROMAKEY = @as(c_int, 0x0002);
pub const V4L2_FBUF_CAP_LIST_CLIPPING = @as(c_int, 0x0004);
pub const V4L2_FBUF_CAP_BITMAP_CLIPPING = @as(c_int, 0x0008);
pub const V4L2_FBUF_CAP_LOCAL_ALPHA = @as(c_int, 0x0010);
pub const V4L2_FBUF_CAP_GLOBAL_ALPHA = @as(c_int, 0x0020);
pub const V4L2_FBUF_CAP_LOCAL_INV_ALPHA = @as(c_int, 0x0040);
pub const V4L2_FBUF_CAP_SRC_CHROMAKEY = @as(c_int, 0x0080);
pub const V4L2_FBUF_FLAG_PRIMARY = @as(c_int, 0x0001);
pub const V4L2_FBUF_FLAG_OVERLAY = @as(c_int, 0x0002);
pub const V4L2_FBUF_FLAG_CHROMAKEY = @as(c_int, 0x0004);
pub const V4L2_FBUF_FLAG_LOCAL_ALPHA = @as(c_int, 0x0008);
pub const V4L2_FBUF_FLAG_GLOBAL_ALPHA = @as(c_int, 0x0010);
pub const V4L2_FBUF_FLAG_LOCAL_INV_ALPHA = @as(c_int, 0x0020);
pub const V4L2_FBUF_FLAG_SRC_CHROMAKEY = @as(c_int, 0x0040);
pub const V4L2_MODE_HIGHQUALITY = @as(c_int, 0x0001);
pub const V4L2_CAP_TIMEPERFRAME = @as(c_int, 0x1000);
pub const V4L2_STD_PAL_B = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000001));
pub const V4L2_STD_PAL_B1 = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000002));
pub const V4L2_STD_PAL_G = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000004));
pub const V4L2_STD_PAL_H = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000008));
pub const V4L2_STD_PAL_I = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000010));
pub const V4L2_STD_PAL_D = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000020));
pub const V4L2_STD_PAL_D1 = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000040));
pub const V4L2_STD_PAL_K = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000080));
pub const V4L2_STD_PAL_M = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000100));
pub const V4L2_STD_PAL_N = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000200));
pub const V4L2_STD_PAL_Nc = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000400));
pub const V4L2_STD_PAL_60 = __helpers.cast(v4l2_std_id, @as(c_int, 0x00000800));
pub const V4L2_STD_NTSC_M = __helpers.cast(v4l2_std_id, @as(c_int, 0x00001000));
pub const V4L2_STD_NTSC_M_JP = __helpers.cast(v4l2_std_id, @as(c_int, 0x00002000));
pub const V4L2_STD_NTSC_443 = __helpers.cast(v4l2_std_id, @as(c_int, 0x00004000));
pub const V4L2_STD_NTSC_M_KR = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x00008000, .hex));
pub const V4L2_STD_SECAM_B = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x00010000, .hex));
pub const V4L2_STD_SECAM_D = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x00020000, .hex));
pub const V4L2_STD_SECAM_G = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x00040000, .hex));
pub const V4L2_STD_SECAM_H = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x00080000, .hex));
pub const V4L2_STD_SECAM_K = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x00100000, .hex));
pub const V4L2_STD_SECAM_K1 = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x00200000, .hex));
pub const V4L2_STD_SECAM_L = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x00400000, .hex));
pub const V4L2_STD_SECAM_LC = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x00800000, .hex));
pub const V4L2_STD_ATSC_8_VSB = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x01000000, .hex));
pub const V4L2_STD_ATSC_16_VSB = __helpers.cast(v4l2_std_id, __helpers.promoteIntLiteral(c_int, 0x02000000, .hex));
pub const V4L2_STD_NTSC = (V4L2_STD_NTSC_M | V4L2_STD_NTSC_M_JP) | V4L2_STD_NTSC_M_KR;
pub const V4L2_STD_SECAM_DK = (V4L2_STD_SECAM_D | V4L2_STD_SECAM_K) | V4L2_STD_SECAM_K1;
pub const V4L2_STD_SECAM = ((((V4L2_STD_SECAM_B | V4L2_STD_SECAM_G) | V4L2_STD_SECAM_H) | V4L2_STD_SECAM_DK) | V4L2_STD_SECAM_L) | V4L2_STD_SECAM_LC;
pub const V4L2_STD_PAL_BG = (V4L2_STD_PAL_B | V4L2_STD_PAL_B1) | V4L2_STD_PAL_G;
pub const V4L2_STD_PAL_DK = (V4L2_STD_PAL_D | V4L2_STD_PAL_D1) | V4L2_STD_PAL_K;
pub const V4L2_STD_PAL = ((V4L2_STD_PAL_BG | V4L2_STD_PAL_DK) | V4L2_STD_PAL_H) | V4L2_STD_PAL_I;
pub const V4L2_STD_B = (V4L2_STD_PAL_B | V4L2_STD_PAL_B1) | V4L2_STD_SECAM_B;
pub const V4L2_STD_G = V4L2_STD_PAL_G | V4L2_STD_SECAM_G;
pub const V4L2_STD_H = V4L2_STD_PAL_H | V4L2_STD_SECAM_H;
pub const V4L2_STD_L = V4L2_STD_SECAM_L | V4L2_STD_SECAM_LC;
pub const V4L2_STD_GH = V4L2_STD_G | V4L2_STD_H;
pub const V4L2_STD_DK = V4L2_STD_PAL_DK | V4L2_STD_SECAM_DK;
pub const V4L2_STD_BG = V4L2_STD_B | V4L2_STD_G;
pub const V4L2_STD_MN = ((V4L2_STD_PAL_M | V4L2_STD_PAL_N) | V4L2_STD_PAL_Nc) | V4L2_STD_NTSC;
pub const V4L2_STD_MTS = ((V4L2_STD_NTSC_M | V4L2_STD_PAL_M) | V4L2_STD_PAL_N) | V4L2_STD_PAL_Nc;
pub const V4L2_STD_525_60 = ((V4L2_STD_PAL_M | V4L2_STD_PAL_60) | V4L2_STD_NTSC) | V4L2_STD_NTSC_443;
pub const V4L2_STD_625_50 = ((V4L2_STD_PAL | V4L2_STD_PAL_N) | V4L2_STD_PAL_Nc) | V4L2_STD_SECAM;
pub const V4L2_STD_ATSC = V4L2_STD_ATSC_8_VSB | V4L2_STD_ATSC_16_VSB;
pub const V4L2_STD_UNKNOWN = @as(c_int, 0);
pub const V4L2_STD_ALL = V4L2_STD_525_60 | V4L2_STD_625_50;
pub const V4L2_DV_PROGRESSIVE = @as(c_int, 0);
pub const V4L2_DV_INTERLACED = @as(c_int, 1);
pub const V4L2_DV_VSYNC_POS_POL = @as(c_int, 0x00000001);
pub const V4L2_DV_HSYNC_POS_POL = @as(c_int, 0x00000002);
pub const V4L2_DV_BT_STD_CEA861 = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_DV_BT_STD_DMT = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_DV_BT_STD_CVT = @as(c_int, 1) << @as(c_int, 2);
pub const V4L2_DV_BT_STD_GTF = @as(c_int, 1) << @as(c_int, 3);
pub const V4L2_DV_BT_STD_SDI = @as(c_int, 1) << @as(c_int, 4);
pub const V4L2_DV_FL_REDUCED_BLANKING = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_DV_FL_CAN_REDUCE_FPS = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_DV_FL_REDUCED_FPS = @as(c_int, 1) << @as(c_int, 2);
pub const V4L2_DV_FL_HALF_LINE = @as(c_int, 1) << @as(c_int, 3);
pub const V4L2_DV_FL_IS_CE_VIDEO = @as(c_int, 1) << @as(c_int, 4);
pub const V4L2_DV_FL_FIRST_FIELD_EXTRA_LINE = @as(c_int, 1) << @as(c_int, 5);
pub const V4L2_DV_FL_HAS_PICTURE_ASPECT = @as(c_int, 1) << @as(c_int, 6);
pub const V4L2_DV_FL_HAS_CEA861_VIC = @as(c_int, 1) << @as(c_int, 7);
pub const V4L2_DV_FL_HAS_HDMI_VIC = @as(c_int, 1) << @as(c_int, 8);
pub const V4L2_DV_FL_CAN_DETECT_REDUCED_FPS = @as(c_int, 1) << @as(c_int, 9);
pub inline fn V4L2_DV_BT_BLANKING_WIDTH(bt: anytype) @TypeOf((bt.*.hfrontporch + bt.*.hsync) + bt.*.hbackporch) {
    _ = &bt;
    return (bt.*.hfrontporch + bt.*.hsync) + bt.*.hbackporch;
}
pub inline fn V4L2_DV_BT_FRAME_WIDTH(bt: anytype) @TypeOf(bt.*.width + V4L2_DV_BT_BLANKING_WIDTH(bt)) {
    _ = &bt;
    return bt.*.width + V4L2_DV_BT_BLANKING_WIDTH(bt);
}
pub inline fn V4L2_DV_BT_BLANKING_HEIGHT(bt: anytype) @TypeOf(((bt.*.vfrontporch + bt.*.vsync) + bt.*.vbackporch) + (if (bt.*.interlaced) (bt.*.il_vfrontporch + bt.*.il_vsync) + bt.*.il_vbackporch else @as(c_int, 0))) {
    _ = &bt;
    return ((bt.*.vfrontporch + bt.*.vsync) + bt.*.vbackporch) + (if (bt.*.interlaced) (bt.*.il_vfrontporch + bt.*.il_vsync) + bt.*.il_vbackporch else @as(c_int, 0));
}
pub inline fn V4L2_DV_BT_FRAME_HEIGHT(bt: anytype) @TypeOf(bt.*.height + V4L2_DV_BT_BLANKING_HEIGHT(bt)) {
    _ = &bt;
    return bt.*.height + V4L2_DV_BT_BLANKING_HEIGHT(bt);
}
pub const V4L2_DV_BT_656_1120 = @as(c_int, 0);
pub const V4L2_DV_BT_CAP_INTERLACED = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_DV_BT_CAP_PROGRESSIVE = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_DV_BT_CAP_REDUCED_BLANKING = @as(c_int, 1) << @as(c_int, 2);
pub const V4L2_DV_BT_CAP_CUSTOM = @as(c_int, 1) << @as(c_int, 3);
pub const V4L2_INPUT_TYPE_TUNER = @as(c_int, 1);
pub const V4L2_INPUT_TYPE_CAMERA = @as(c_int, 2);
pub const V4L2_INPUT_TYPE_TOUCH = @as(c_int, 3);
pub const V4L2_IN_ST_NO_POWER = @as(c_int, 0x00000001);
pub const V4L2_IN_ST_NO_SIGNAL = @as(c_int, 0x00000002);
pub const V4L2_IN_ST_NO_COLOR = @as(c_int, 0x00000004);
pub const V4L2_IN_ST_HFLIP = @as(c_int, 0x00000010);
pub const V4L2_IN_ST_VFLIP = @as(c_int, 0x00000020);
pub const V4L2_IN_ST_NO_H_LOCK = @as(c_int, 0x00000100);
pub const V4L2_IN_ST_COLOR_KILL = @as(c_int, 0x00000200);
pub const V4L2_IN_ST_NO_V_LOCK = @as(c_int, 0x00000400);
pub const V4L2_IN_ST_NO_STD_LOCK = @as(c_int, 0x00000800);
pub const V4L2_IN_ST_NO_SYNC = __helpers.promoteIntLiteral(c_int, 0x00010000, .hex);
pub const V4L2_IN_ST_NO_EQU = __helpers.promoteIntLiteral(c_int, 0x00020000, .hex);
pub const V4L2_IN_ST_NO_CARRIER = __helpers.promoteIntLiteral(c_int, 0x00040000, .hex);
pub const V4L2_IN_ST_MACROVISION = __helpers.promoteIntLiteral(c_int, 0x01000000, .hex);
pub const V4L2_IN_ST_NO_ACCESS = __helpers.promoteIntLiteral(c_int, 0x02000000, .hex);
pub const V4L2_IN_ST_VTR = __helpers.promoteIntLiteral(c_int, 0x04000000, .hex);
pub const V4L2_IN_CAP_DV_TIMINGS = @as(c_int, 0x00000002);
pub const V4L2_IN_CAP_CUSTOM_TIMINGS = V4L2_IN_CAP_DV_TIMINGS;
pub const V4L2_IN_CAP_STD = @as(c_int, 0x00000004);
pub const V4L2_IN_CAP_NATIVE_SIZE = @as(c_int, 0x00000008);
pub const V4L2_OUTPUT_TYPE_MODULATOR = @as(c_int, 1);
pub const V4L2_OUTPUT_TYPE_ANALOG = @as(c_int, 2);
pub const V4L2_OUTPUT_TYPE_ANALOGVGAOVERLAY = @as(c_int, 3);
pub const V4L2_OUT_CAP_DV_TIMINGS = @as(c_int, 0x00000002);
pub const V4L2_OUT_CAP_CUSTOM_TIMINGS = V4L2_OUT_CAP_DV_TIMINGS;
pub const V4L2_OUT_CAP_STD = @as(c_int, 0x00000004);
pub const V4L2_OUT_CAP_NATIVE_SIZE = @as(c_int, 0x00000008);
pub const V4L2_CTRL_ID_MASK = __helpers.promoteIntLiteral(c_int, 0x0fffffff, .hex);
pub inline fn V4L2_CTRL_ID2CLASS(id: anytype) @TypeOf(id & @as(c_ulong, 0x0fff0000)) {
    _ = &id;
    return id & @as(c_ulong, 0x0fff0000);
}
pub inline fn V4L2_CTRL_ID2WHICH(id: anytype) @TypeOf(id & @as(c_ulong, 0x0fff0000)) {
    _ = &id;
    return id & @as(c_ulong, 0x0fff0000);
}
pub inline fn V4L2_CTRL_DRIVER_PRIV(id: anytype) @TypeOf((id & __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) >= @as(c_int, 0x1000)) {
    _ = &id;
    return (id & __helpers.promoteIntLiteral(c_int, 0xffff, .hex)) >= @as(c_int, 0x1000);
}
pub const V4L2_CTRL_MAX_DIMS = @as(c_int, 4);
pub const V4L2_CTRL_WHICH_CUR_VAL = @as(c_int, 0);
pub const V4L2_CTRL_WHICH_DEF_VAL = __helpers.promoteIntLiteral(c_int, 0x0f000000, .hex);
pub const V4L2_CTRL_WHICH_REQUEST_VAL = __helpers.promoteIntLiteral(c_int, 0x0f010000, .hex);
pub const V4L2_CTRL_WHICH_MIN_VAL = __helpers.promoteIntLiteral(c_int, 0x0f020000, .hex);
pub const V4L2_CTRL_WHICH_MAX_VAL = __helpers.promoteIntLiteral(c_int, 0x0f030000, .hex);
pub const V4L2_CTRL_FLAG_DISABLED = @as(c_int, 0x0001);
pub const V4L2_CTRL_FLAG_GRABBED = @as(c_int, 0x0002);
pub const V4L2_CTRL_FLAG_READ_ONLY = @as(c_int, 0x0004);
pub const V4L2_CTRL_FLAG_UPDATE = @as(c_int, 0x0008);
pub const V4L2_CTRL_FLAG_INACTIVE = @as(c_int, 0x0010);
pub const V4L2_CTRL_FLAG_SLIDER = @as(c_int, 0x0020);
pub const V4L2_CTRL_FLAG_WRITE_ONLY = @as(c_int, 0x0040);
pub const V4L2_CTRL_FLAG_VOLATILE = @as(c_int, 0x0080);
pub const V4L2_CTRL_FLAG_HAS_PAYLOAD = @as(c_int, 0x0100);
pub const V4L2_CTRL_FLAG_EXECUTE_ON_WRITE = @as(c_int, 0x0200);
pub const V4L2_CTRL_FLAG_MODIFY_LAYOUT = @as(c_int, 0x0400);
pub const V4L2_CTRL_FLAG_DYNAMIC_ARRAY = @as(c_int, 0x0800);
pub const V4L2_CTRL_FLAG_HAS_WHICH_MIN_MAX = @as(c_int, 0x1000);
pub const V4L2_CTRL_FLAG_NEXT_CTRL = __helpers.promoteIntLiteral(c_int, 0x80000000, .hex);
pub const V4L2_CTRL_FLAG_NEXT_COMPOUND = __helpers.promoteIntLiteral(c_int, 0x40000000, .hex);
pub const V4L2_CID_MAX_CTRLS = @as(c_int, 1024);
pub const V4L2_CID_PRIVATE_BASE = __helpers.promoteIntLiteral(c_int, 0x08000000, .hex);
pub const V4L2_TUNER_CAP_LOW = @as(c_int, 0x0001);
pub const V4L2_TUNER_CAP_NORM = @as(c_int, 0x0002);
pub const V4L2_TUNER_CAP_HWSEEK_BOUNDED = @as(c_int, 0x0004);
pub const V4L2_TUNER_CAP_HWSEEK_WRAP = @as(c_int, 0x0008);
pub const V4L2_TUNER_CAP_STEREO = @as(c_int, 0x0010);
pub const V4L2_TUNER_CAP_LANG2 = @as(c_int, 0x0020);
pub const V4L2_TUNER_CAP_SAP = @as(c_int, 0x0020);
pub const V4L2_TUNER_CAP_LANG1 = @as(c_int, 0x0040);
pub const V4L2_TUNER_CAP_RDS = @as(c_int, 0x0080);
pub const V4L2_TUNER_CAP_RDS_BLOCK_IO = @as(c_int, 0x0100);
pub const V4L2_TUNER_CAP_RDS_CONTROLS = @as(c_int, 0x0200);
pub const V4L2_TUNER_CAP_FREQ_BANDS = @as(c_int, 0x0400);
pub const V4L2_TUNER_CAP_HWSEEK_PROG_LIM = @as(c_int, 0x0800);
pub const V4L2_TUNER_CAP_1HZ = @as(c_int, 0x1000);
pub const V4L2_TUNER_SUB_MONO = @as(c_int, 0x0001);
pub const V4L2_TUNER_SUB_STEREO = @as(c_int, 0x0002);
pub const V4L2_TUNER_SUB_LANG2 = @as(c_int, 0x0004);
pub const V4L2_TUNER_SUB_SAP = @as(c_int, 0x0004);
pub const V4L2_TUNER_SUB_LANG1 = @as(c_int, 0x0008);
pub const V4L2_TUNER_SUB_RDS = @as(c_int, 0x0010);
pub const V4L2_TUNER_MODE_MONO = @as(c_int, 0x0000);
pub const V4L2_TUNER_MODE_STEREO = @as(c_int, 0x0001);
pub const V4L2_TUNER_MODE_LANG2 = @as(c_int, 0x0002);
pub const V4L2_TUNER_MODE_SAP = @as(c_int, 0x0002);
pub const V4L2_TUNER_MODE_LANG1 = @as(c_int, 0x0003);
pub const V4L2_TUNER_MODE_LANG1_LANG2 = @as(c_int, 0x0004);
pub const V4L2_BAND_MODULATION_VSB = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_BAND_MODULATION_FM = @as(c_int, 1) << @as(c_int, 2);
pub const V4L2_BAND_MODULATION_AM = @as(c_int, 1) << @as(c_int, 3);
pub const V4L2_RDS_BLOCK_MSK = @as(c_int, 0x7);
pub const V4L2_RDS_BLOCK_A = @as(c_int, 0);
pub const V4L2_RDS_BLOCK_B = @as(c_int, 1);
pub const V4L2_RDS_BLOCK_C = @as(c_int, 2);
pub const V4L2_RDS_BLOCK_D = @as(c_int, 3);
pub const V4L2_RDS_BLOCK_C_ALT = @as(c_int, 4);
pub const V4L2_RDS_BLOCK_INVALID = @as(c_int, 7);
pub const V4L2_RDS_BLOCK_CORRECTED = @as(c_int, 0x40);
pub const V4L2_RDS_BLOCK_ERROR = @as(c_int, 0x80);
pub const V4L2_AUDCAP_STEREO = @as(c_int, 0x00001);
pub const V4L2_AUDCAP_AVL = @as(c_int, 0x00002);
pub const V4L2_AUDMODE_AVL = @as(c_int, 0x00001);
pub const V4L2_ENC_IDX_FRAME_I = @as(c_int, 0);
pub const V4L2_ENC_IDX_FRAME_P = @as(c_int, 1);
pub const V4L2_ENC_IDX_FRAME_B = @as(c_int, 2);
pub const V4L2_ENC_IDX_FRAME_MASK = @as(c_int, 0xf);
pub const V4L2_ENC_IDX_ENTRIES = @as(c_int, 64);
pub const V4L2_ENC_CMD_START = @as(c_int, 0);
pub const V4L2_ENC_CMD_STOP = @as(c_int, 1);
pub const V4L2_ENC_CMD_PAUSE = @as(c_int, 2);
pub const V4L2_ENC_CMD_RESUME = @as(c_int, 3);
pub const V4L2_ENC_CMD_STOP_AT_GOP_END = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_DEC_CMD_START = @as(c_int, 0);
pub const V4L2_DEC_CMD_STOP = @as(c_int, 1);
pub const V4L2_DEC_CMD_PAUSE = @as(c_int, 2);
pub const V4L2_DEC_CMD_RESUME = @as(c_int, 3);
pub const V4L2_DEC_CMD_FLUSH = @as(c_int, 4);
pub const V4L2_DEC_CMD_START_MUTE_AUDIO = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_DEC_CMD_PAUSE_TO_BLACK = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_DEC_CMD_STOP_TO_BLACK = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_DEC_CMD_STOP_IMMEDIATELY = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_DEC_START_FMT_NONE = @as(c_int, 0);
pub const V4L2_DEC_START_FMT_GOP = @as(c_int, 1);
pub const V4L2_VBI_UNSYNC = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_VBI_INTERLACED = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_VBI_ITU_525_F1_START = @as(c_int, 1);
pub const V4L2_VBI_ITU_525_F2_START = @as(c_int, 264);
pub const V4L2_VBI_ITU_625_F1_START = @as(c_int, 1);
pub const V4L2_VBI_ITU_625_F2_START = @as(c_int, 314);
pub const V4L2_SLICED_TELETEXT_B = @as(c_int, 0x0001);
pub const V4L2_SLICED_VPS = @as(c_int, 0x0400);
pub const V4L2_SLICED_CAPTION_525 = @as(c_int, 0x1000);
pub const V4L2_SLICED_WSS_625 = @as(c_int, 0x4000);
pub const V4L2_SLICED_VBI_525 = V4L2_SLICED_CAPTION_525;
pub const V4L2_SLICED_VBI_625 = (V4L2_SLICED_TELETEXT_B | V4L2_SLICED_VPS) | V4L2_SLICED_WSS_625;
pub const V4L2_MPEG_VBI_IVTV_TELETEXT_B = @as(c_int, 1);
pub const V4L2_MPEG_VBI_IVTV_CAPTION_525 = @as(c_int, 4);
pub const V4L2_MPEG_VBI_IVTV_WSS_625 = @as(c_int, 5);
pub const V4L2_MPEG_VBI_IVTV_VPS = @as(c_int, 7);
pub const V4L2_MPEG_VBI_IVTV_MAGIC0 = "itv0";
pub const V4L2_MPEG_VBI_IVTV_MAGIC1 = "ITV0";
pub const V4L2_EVENT_ALL = @as(c_int, 0);
pub const V4L2_EVENT_VSYNC = @as(c_int, 1);
pub const V4L2_EVENT_EOS = @as(c_int, 2);
pub const V4L2_EVENT_CTRL = @as(c_int, 3);
pub const V4L2_EVENT_FRAME_SYNC = @as(c_int, 4);
pub const V4L2_EVENT_SOURCE_CHANGE = @as(c_int, 5);
pub const V4L2_EVENT_MOTION_DET = @as(c_int, 6);
pub const V4L2_EVENT_PRIVATE_START = __helpers.promoteIntLiteral(c_int, 0x08000000, .hex);
pub const V4L2_EVENT_CTRL_CH_VALUE = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_EVENT_CTRL_CH_FLAGS = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_EVENT_CTRL_CH_RANGE = @as(c_int, 1) << @as(c_int, 2);
pub const V4L2_EVENT_CTRL_CH_DIMENSIONS = @as(c_int, 1) << @as(c_int, 3);
pub const V4L2_EVENT_SRC_CH_RESOLUTION = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_EVENT_MD_FL_HAVE_FRAME_SEQ = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_EVENT_SUB_FL_SEND_INITIAL = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_EVENT_SUB_FL_ALLOW_FEEDBACK = @as(c_int, 1) << @as(c_int, 1);
pub const V4L2_CHIP_MATCH_BRIDGE = @as(c_int, 0);
pub const V4L2_CHIP_MATCH_SUBDEV = @as(c_int, 4);
pub const V4L2_CHIP_MATCH_HOST = V4L2_CHIP_MATCH_BRIDGE;
pub const V4L2_CHIP_MATCH_I2C_DRIVER = @as(c_int, 1);
pub const V4L2_CHIP_MATCH_I2C_ADDR = @as(c_int, 2);
pub const V4L2_CHIP_MATCH_AC97 = @as(c_int, 3);
pub const V4L2_CHIP_FL_READABLE = @as(c_int, 1) << @as(c_int, 0);
pub const V4L2_CHIP_FL_WRITABLE = @as(c_int, 1) << @as(c_int, 1);
pub const VIDIOC_QUERYCAP = _IOR('V', @as(c_int, 0), struct_v4l2_capability);
pub const VIDIOC_ENUM_FMT = _IOWR('V', @as(c_int, 2), struct_v4l2_fmtdesc);
pub const VIDIOC_G_FMT = _IOWR('V', @as(c_int, 4), struct_v4l2_format);
pub const VIDIOC_S_FMT = _IOWR('V', @as(c_int, 5), struct_v4l2_format);
pub const VIDIOC_REQBUFS = _IOWR('V', @as(c_int, 8), struct_v4l2_requestbuffers);
pub const VIDIOC_QUERYBUF = _IOWR('V', @as(c_int, 9), struct_v4l2_buffer);
pub const VIDIOC_G_FBUF = _IOR('V', @as(c_int, 10), struct_v4l2_framebuffer);
pub const VIDIOC_S_FBUF = _IOW('V', @as(c_int, 11), struct_v4l2_framebuffer);
pub const VIDIOC_OVERLAY = _IOW('V', @as(c_int, 14), c_int);
pub const VIDIOC_QBUF = _IOWR('V', @as(c_int, 15), struct_v4l2_buffer);
pub const VIDIOC_EXPBUF = _IOWR('V', @as(c_int, 16), struct_v4l2_exportbuffer);
pub const VIDIOC_DQBUF = _IOWR('V', @as(c_int, 17), struct_v4l2_buffer);
pub const VIDIOC_STREAMON = _IOW('V', @as(c_int, 18), c_int);
pub const VIDIOC_STREAMOFF = _IOW('V', @as(c_int, 19), c_int);
pub const VIDIOC_G_PARM = _IOWR('V', @as(c_int, 21), struct_v4l2_streamparm);
pub const VIDIOC_S_PARM = _IOWR('V', @as(c_int, 22), struct_v4l2_streamparm);
pub const VIDIOC_G_STD = _IOR('V', @as(c_int, 23), v4l2_std_id);
pub const VIDIOC_S_STD = _IOW('V', @as(c_int, 24), v4l2_std_id);
pub const VIDIOC_ENUMSTD = _IOWR('V', @as(c_int, 25), struct_v4l2_standard);
pub const VIDIOC_ENUMINPUT = _IOWR('V', @as(c_int, 26), struct_v4l2_input);
pub const VIDIOC_G_CTRL = _IOWR('V', @as(c_int, 27), struct_v4l2_control);
pub const VIDIOC_S_CTRL = _IOWR('V', @as(c_int, 28), struct_v4l2_control);
pub const VIDIOC_G_TUNER = _IOWR('V', @as(c_int, 29), struct_v4l2_tuner);
pub const VIDIOC_S_TUNER = _IOW('V', @as(c_int, 30), struct_v4l2_tuner);
pub const VIDIOC_G_AUDIO = _IOR('V', @as(c_int, 33), struct_v4l2_audio);
pub const VIDIOC_S_AUDIO = _IOW('V', @as(c_int, 34), struct_v4l2_audio);
pub const VIDIOC_QUERYCTRL = _IOWR('V', @as(c_int, 36), struct_v4l2_queryctrl);
pub const VIDIOC_QUERYMENU = _IOWR('V', @as(c_int, 37), struct_v4l2_querymenu);
pub const VIDIOC_G_INPUT = _IOR('V', @as(c_int, 38), c_int);
pub const VIDIOC_S_INPUT = _IOWR('V', @as(c_int, 39), c_int);
pub const VIDIOC_G_EDID = _IOWR('V', @as(c_int, 40), struct_v4l2_edid);
pub const VIDIOC_S_EDID = _IOWR('V', @as(c_int, 41), struct_v4l2_edid);
pub const VIDIOC_G_OUTPUT = _IOR('V', @as(c_int, 46), c_int);
pub const VIDIOC_S_OUTPUT = _IOWR('V', @as(c_int, 47), c_int);
pub const VIDIOC_ENUMOUTPUT = _IOWR('V', @as(c_int, 48), struct_v4l2_output);
pub const VIDIOC_G_AUDOUT = _IOR('V', @as(c_int, 49), struct_v4l2_audioout);
pub const VIDIOC_S_AUDOUT = _IOW('V', @as(c_int, 50), struct_v4l2_audioout);
pub const VIDIOC_G_MODULATOR = _IOWR('V', @as(c_int, 54), struct_v4l2_modulator);
pub const VIDIOC_S_MODULATOR = _IOW('V', @as(c_int, 55), struct_v4l2_modulator);
pub const VIDIOC_G_FREQUENCY = _IOWR('V', @as(c_int, 56), struct_v4l2_frequency);
pub const VIDIOC_S_FREQUENCY = _IOW('V', @as(c_int, 57), struct_v4l2_frequency);
pub const VIDIOC_CROPCAP = _IOWR('V', @as(c_int, 58), struct_v4l2_cropcap);
pub const VIDIOC_G_CROP = _IOWR('V', @as(c_int, 59), struct_v4l2_crop);
pub const VIDIOC_S_CROP = _IOW('V', @as(c_int, 60), struct_v4l2_crop);
pub const VIDIOC_G_JPEGCOMP = _IOR('V', @as(c_int, 61), struct_v4l2_jpegcompression);
pub const VIDIOC_S_JPEGCOMP = _IOW('V', @as(c_int, 62), struct_v4l2_jpegcompression);
pub const VIDIOC_QUERYSTD = _IOR('V', @as(c_int, 63), v4l2_std_id);
pub const VIDIOC_TRY_FMT = _IOWR('V', @as(c_int, 64), struct_v4l2_format);
pub const VIDIOC_ENUMAUDIO = _IOWR('V', @as(c_int, 65), struct_v4l2_audio);
pub const VIDIOC_ENUMAUDOUT = _IOWR('V', @as(c_int, 66), struct_v4l2_audioout);
pub const VIDIOC_G_PRIORITY = _IOR('V', @as(c_int, 67), __u32);
pub const VIDIOC_S_PRIORITY = _IOW('V', @as(c_int, 68), __u32);
pub const VIDIOC_G_SLICED_VBI_CAP = _IOWR('V', @as(c_int, 69), struct_v4l2_sliced_vbi_cap);
pub const VIDIOC_LOG_STATUS = _IO('V', @as(c_int, 70));
pub const VIDIOC_G_EXT_CTRLS = _IOWR('V', @as(c_int, 71), struct_v4l2_ext_controls);
pub const VIDIOC_S_EXT_CTRLS = _IOWR('V', @as(c_int, 72), struct_v4l2_ext_controls);
pub const VIDIOC_TRY_EXT_CTRLS = _IOWR('V', @as(c_int, 73), struct_v4l2_ext_controls);
pub const VIDIOC_ENUM_FRAMESIZES = _IOWR('V', @as(c_int, 74), struct_v4l2_frmsizeenum);
pub const VIDIOC_ENUM_FRAMEINTERVALS = _IOWR('V', @as(c_int, 75), struct_v4l2_frmivalenum);
pub const VIDIOC_G_ENC_INDEX = _IOR('V', @as(c_int, 76), struct_v4l2_enc_idx);
pub const VIDIOC_ENCODER_CMD = _IOWR('V', @as(c_int, 77), struct_v4l2_encoder_cmd);
pub const VIDIOC_TRY_ENCODER_CMD = _IOWR('V', @as(c_int, 78), struct_v4l2_encoder_cmd);
pub const VIDIOC_DBG_S_REGISTER = _IOW('V', @as(c_int, 79), struct_v4l2_dbg_register);
pub const VIDIOC_DBG_G_REGISTER = _IOWR('V', @as(c_int, 80), struct_v4l2_dbg_register);
pub const VIDIOC_S_HW_FREQ_SEEK = _IOW('V', @as(c_int, 82), struct_v4l2_hw_freq_seek);
pub const VIDIOC_S_DV_TIMINGS = _IOWR('V', @as(c_int, 87), struct_v4l2_dv_timings);
pub const VIDIOC_G_DV_TIMINGS = _IOWR('V', @as(c_int, 88), struct_v4l2_dv_timings);
pub const VIDIOC_DQEVENT = _IOR('V', @as(c_int, 89), struct_v4l2_event);
pub const VIDIOC_SUBSCRIBE_EVENT = _IOW('V', @as(c_int, 90), struct_v4l2_event_subscription);
pub const VIDIOC_UNSUBSCRIBE_EVENT = _IOW('V', @as(c_int, 91), struct_v4l2_event_subscription);
pub const VIDIOC_CREATE_BUFS = _IOWR('V', @as(c_int, 92), struct_v4l2_create_buffers);
pub const VIDIOC_PREPARE_BUF = _IOWR('V', @as(c_int, 93), struct_v4l2_buffer);
pub const VIDIOC_G_SELECTION = _IOWR('V', @as(c_int, 94), struct_v4l2_selection);
pub const VIDIOC_S_SELECTION = _IOWR('V', @as(c_int, 95), struct_v4l2_selection);
pub const VIDIOC_DECODER_CMD = _IOWR('V', @as(c_int, 96), struct_v4l2_decoder_cmd);
pub const VIDIOC_TRY_DECODER_CMD = _IOWR('V', @as(c_int, 97), struct_v4l2_decoder_cmd);
pub const VIDIOC_ENUM_DV_TIMINGS = _IOWR('V', @as(c_int, 98), struct_v4l2_enum_dv_timings);
pub const VIDIOC_QUERY_DV_TIMINGS = _IOR('V', @as(c_int, 99), struct_v4l2_dv_timings);
pub const VIDIOC_DV_TIMINGS_CAP = _IOWR('V', @as(c_int, 100), struct_v4l2_dv_timings_cap);
pub const VIDIOC_ENUM_FREQ_BANDS = _IOWR('V', @as(c_int, 101), struct_v4l2_frequency_band);
pub const VIDIOC_DBG_G_CHIP_INFO = _IOWR('V', @as(c_int, 102), struct_v4l2_dbg_chip_info);
pub const VIDIOC_QUERY_EXT_CTRL = _IOWR('V', @as(c_int, 103), struct_v4l2_query_ext_ctrl);
pub const VIDIOC_REMOVE_BUFS = _IOWR('V', @as(c_int, 104), struct_v4l2_remove_buffers);
pub const BASE_VIDIOC_PRIVATE = @as(c_int, 192);
pub const V4L2_PIX_FMT_HM12 = V4L2_PIX_FMT_NV12_16L16;
pub const V4L2_PIX_FMT_SUNXI_TILED_NV12 = V4L2_PIX_FMT_NV12_32L32;
pub const V4L2_CAP_ASYNCIO = __helpers.promoteIntLiteral(c_int, 0x02000000, .hex);
pub const _SYS_EPOLL_H = "";
pub const _SYS_TYPES_H = "";
pub const __NEED_ino_t = "";
pub const __NEED_dev_t = "";
pub const __NEED_uid_t = "";
pub const __NEED_gid_t = "";
pub const __NEED_mode_t = "";
pub const __NEED_nlink_t = "";
pub const __NEED_pid_t = "";
pub const __NEED_timer_t = "";
pub const __NEED_clockid_t = "";
pub const __NEED_blkcnt_t = "";
pub const __NEED_fsblkcnt_t = "";
pub const __NEED_fsfilcnt_t = "";
pub const __NEED_id_t = "";
pub const __NEED_key_t = "";
pub const __NEED_clock_t = "";
pub const __NEED_blksize_t = "";
pub const __NEED_pthread_t = "";
pub const __NEED_pthread_attr_t = "";
pub const __NEED_pthread_mutexattr_t = "";
pub const __NEED_pthread_condattr_t = "";
pub const __NEED_pthread_rwlockattr_t = "";
pub const __NEED_pthread_barrierattr_t = "";
pub const __NEED_pthread_mutex_t = "";
pub const __NEED_pthread_cond_t = "";
pub const __NEED_pthread_rwlock_t = "";
pub const __NEED_pthread_barrier_t = "";
pub const __NEED_pthread_spinlock_t = "";
pub const __NEED_pthread_key_t = "";
pub const __NEED_pthread_once_t = "";
pub const __NEED_useconds_t = "";
pub const __NEED_u_int64_t = "";
pub const __NEED_register_t = "";
pub const __DEFINED_register_t = "";
pub const __DEFINED_u_int64_t = "";
pub const __DEFINED_mode_t = "";
pub const __DEFINED_nlink_t = "";
pub const __DEFINED_ino_t = "";
pub const __DEFINED_dev_t = "";
pub const __DEFINED_blksize_t = "";
pub const __DEFINED_blkcnt_t = "";
pub const __DEFINED_fsblkcnt_t = "";
pub const __DEFINED_fsfilcnt_t = "";
pub const __DEFINED_timer_t = "";
pub const __DEFINED_clockid_t = "";
pub const __DEFINED_clock_t = "";
pub const __DEFINED_pid_t = "";
pub const __DEFINED_id_t = "";
pub const __DEFINED_uid_t = "";
pub const __DEFINED_gid_t = "";
pub const __DEFINED_key_t = "";
pub const __DEFINED_useconds_t = "";
pub const __DEFINED_pthread_t = "";
pub const __DEFINED_pthread_once_t = "";
pub const __DEFINED_pthread_key_t = "";
pub const __DEFINED_pthread_spinlock_t = "";
pub const __DEFINED_pthread_mutexattr_t = "";
pub const __DEFINED_pthread_condattr_t = "";
pub const __DEFINED_pthread_barrierattr_t = "";
pub const __DEFINED_pthread_rwlockattr_t = "";
pub const __DEFINED_pthread_attr_t = "";
pub const __DEFINED_pthread_mutex_t = "";
pub const __DEFINED_pthread_cond_t = "";
pub const __DEFINED_pthread_rwlock_t = "";
pub const __DEFINED_pthread_barrier_t = "";
pub const _ENDIAN_H = "";
pub const __PDP_ENDIAN = @as(c_int, 3412);
pub const BIG_ENDIAN = __BIG_ENDIAN;
pub const LITTLE_ENDIAN = __LITTLE_ENDIAN;
pub const PDP_ENDIAN = __PDP_ENDIAN;
pub const BYTE_ORDER = __BYTE_ORDER;
pub inline fn htobe16(x: anytype) @TypeOf(__bswap16(x)) {
    _ = &x;
    return __bswap16(x);
}
pub inline fn be16toh(x: anytype) @TypeOf(__bswap16(x)) {
    _ = &x;
    return __bswap16(x);
}
pub inline fn htobe32(x: anytype) @TypeOf(__bswap32(x)) {
    _ = &x;
    return __bswap32(x);
}
pub inline fn be32toh(x: anytype) @TypeOf(__bswap32(x)) {
    _ = &x;
    return __bswap32(x);
}
pub inline fn htobe64(x: anytype) @TypeOf(__bswap64(x)) {
    _ = &x;
    return __bswap64(x);
}
pub inline fn be64toh(x: anytype) @TypeOf(__bswap64(x)) {
    _ = &x;
    return __bswap64(x);
}
pub inline fn htole16(x: anytype) u16 {
    _ = &x;
    return __helpers.cast(u16, x);
}
pub inline fn le16toh(x: anytype) u16 {
    _ = &x;
    return __helpers.cast(u16, x);
}
pub inline fn htole32(x: anytype) u32 {
    _ = &x;
    return __helpers.cast(u32, x);
}
pub inline fn le32toh(x: anytype) u32 {
    _ = &x;
    return __helpers.cast(u32, x);
}
pub inline fn htole64(x: anytype) u64 {
    _ = &x;
    return __helpers.cast(u64, x);
}
pub inline fn le64toh(x: anytype) u64 {
    _ = &x;
    return __helpers.cast(u64, x);
}
pub inline fn betoh16(x: anytype) @TypeOf(__bswap16(x)) {
    _ = &x;
    return __bswap16(x);
}
pub inline fn betoh32(x: anytype) @TypeOf(__bswap32(x)) {
    _ = &x;
    return __bswap32(x);
}
pub inline fn betoh64(x: anytype) @TypeOf(__bswap64(x)) {
    _ = &x;
    return __bswap64(x);
}
pub inline fn letoh16(x: anytype) u16 {
    _ = &x;
    return __helpers.cast(u16, x);
}
pub inline fn letoh32(x: anytype) u32 {
    _ = &x;
    return __helpers.cast(u32, x);
}
pub inline fn letoh64(x: anytype) u64 {
    _ = &x;
    return __helpers.cast(u64, x);
}
pub const _FCNTL_H = "";
pub const O_CREAT = @as(c_int, 0o100);
pub const O_EXCL = @as(c_int, 0o200);
pub const O_NOCTTY = @as(c_int, 0o400);
pub const O_TRUNC = @as(c_int, 0o1000);
pub const O_APPEND = @as(c_int, 0o2000);
pub const O_NONBLOCK = @as(c_int, 0o4000);
pub const O_DSYNC = @as(c_int, 0o10000);
pub const O_SYNC = __helpers.promoteIntLiteral(c_int, 0o4010000, .octal);
pub const O_RSYNC = __helpers.promoteIntLiteral(c_int, 0o4010000, .octal);
pub const O_DIRECTORY = __helpers.promoteIntLiteral(c_int, 0o200000, .octal);
pub const O_NOFOLLOW = __helpers.promoteIntLiteral(c_int, 0o400000, .octal);
pub const O_CLOEXEC = __helpers.promoteIntLiteral(c_int, 0o2000000, .octal);
pub const O_ASYNC = @as(c_int, 0o20000);
pub const O_DIRECT = @as(c_int, 0o40000);
pub const O_LARGEFILE = __helpers.promoteIntLiteral(c_int, 0o100000, .octal);
pub const O_NOATIME = __helpers.promoteIntLiteral(c_int, 0o1000000, .octal);
pub const O_PATH = __helpers.promoteIntLiteral(c_int, 0o10000000, .octal);
pub const O_TMPFILE = __helpers.promoteIntLiteral(c_int, 0o20200000, .octal);
pub const O_NDELAY = O_NONBLOCK;
pub const F_DUPFD = @as(c_int, 0);
pub const F_GETFD = @as(c_int, 1);
pub const F_SETFD = @as(c_int, 2);
pub const F_GETFL = @as(c_int, 3);
pub const F_SETFL = @as(c_int, 4);
pub const F_SETOWN = @as(c_int, 8);
pub const F_GETOWN = @as(c_int, 9);
pub const F_SETSIG = @as(c_int, 10);
pub const F_GETSIG = @as(c_int, 11);
pub const F_GETLK = @as(c_int, 5);
pub const F_SETLK = @as(c_int, 6);
pub const F_SETLKW = @as(c_int, 7);
pub const F_SETOWN_EX = @as(c_int, 15);
pub const F_GETOWN_EX = @as(c_int, 16);
pub const F_GETOWNER_UIDS = @as(c_int, 17);
pub const O_SEARCH = O_PATH;
pub const O_EXEC = O_PATH;
pub const O_TTY_INIT = @as(c_int, 0);
pub const O_ACCMODE = @as(c_int, 0o3) | O_SEARCH;
pub const O_RDONLY = @as(c_int, 0o0);
pub const O_WRONLY = @as(c_int, 0o1);
pub const O_RDWR = @as(c_int, 0o2);
pub const F_OFD_GETLK = @as(c_int, 36);
pub const F_OFD_SETLK = @as(c_int, 37);
pub const F_OFD_SETLKW = @as(c_int, 38);
pub const F_DUPFD_CLOEXEC = @as(c_int, 1030);
pub const F_RDLCK = @as(c_int, 0);
pub const F_WRLCK = @as(c_int, 1);
pub const F_UNLCK = @as(c_int, 2);
pub const FD_CLOEXEC = @as(c_int, 1);
pub const AT_FDCWD = -@as(c_int, 100);
pub const AT_SYMLINK_NOFOLLOW = @as(c_int, 0x100);
pub const AT_REMOVEDIR = @as(c_int, 0x200);
pub const AT_SYMLINK_FOLLOW = @as(c_int, 0x400);
pub const AT_EACCESS = @as(c_int, 0x200);
pub const POSIX_FADV_NORMAL = @as(c_int, 0);
pub const POSIX_FADV_RANDOM = @as(c_int, 1);
pub const POSIX_FADV_SEQUENTIAL = @as(c_int, 2);
pub const POSIX_FADV_WILLNEED = @as(c_int, 3);
pub const POSIX_FADV_DONTNEED = @as(c_int, 4);
pub const POSIX_FADV_NOREUSE = @as(c_int, 5);
pub const SEEK_SET = @as(c_int, 0);
pub const SEEK_CUR = @as(c_int, 1);
pub const SEEK_END = @as(c_int, 2);
pub const S_ISUID = @as(c_int, 0o4000);
pub const S_ISGID = @as(c_int, 0o2000);
pub const S_ISVTX = @as(c_int, 0o1000);
pub const S_IRUSR = @as(c_int, 0o400);
pub const S_IWUSR = @as(c_int, 0o200);
pub const S_IXUSR = @as(c_int, 0o100);
pub const S_IRWXU = @as(c_int, 0o700);
pub const S_IRGRP = @as(c_int, 0o040);
pub const S_IWGRP = @as(c_int, 0o020);
pub const S_IXGRP = @as(c_int, 0o010);
pub const S_IRWXG = @as(c_int, 0o070);
pub const S_IROTH = @as(c_int, 0o004);
pub const S_IWOTH = @as(c_int, 0o002);
pub const S_IXOTH = @as(c_int, 0o001);
pub const S_IRWXO = @as(c_int, 0o007);
pub const AT_NO_AUTOMOUNT = @as(c_int, 0x800);
pub const AT_EMPTY_PATH = @as(c_int, 0x1000);
pub const AT_STATX_SYNC_TYPE = @as(c_int, 0x6000);
pub const AT_STATX_SYNC_AS_STAT = @as(c_int, 0x0000);
pub const AT_STATX_FORCE_SYNC = @as(c_int, 0x2000);
pub const AT_STATX_DONT_SYNC = @as(c_int, 0x4000);
pub const AT_RECURSIVE = __helpers.promoteIntLiteral(c_int, 0x8000, .hex);
pub const FAPPEND = O_APPEND;
pub const FFSYNC = O_SYNC;
pub const FASYNC = O_ASYNC;
pub const FNONBLOCK = O_NONBLOCK;
pub const FNDELAY = O_NDELAY;
pub const F_OK = @as(c_int, 0);
pub const R_OK = @as(c_int, 4);
pub const W_OK = @as(c_int, 2);
pub const X_OK = @as(c_int, 1);
pub const F_ULOCK = @as(c_int, 0);
pub const F_LOCK = @as(c_int, 1);
pub const F_TLOCK = @as(c_int, 2);
pub const F_TEST = @as(c_int, 3);
pub const F_SETLEASE = @as(c_int, 1024);
pub const F_GETLEASE = @as(c_int, 1025);
pub const F_NOTIFY = @as(c_int, 1026);
pub const F_CANCELLK = @as(c_int, 1029);
pub const F_SETPIPE_SZ = @as(c_int, 1031);
pub const F_GETPIPE_SZ = @as(c_int, 1032);
pub const F_ADD_SEALS = @as(c_int, 1033);
pub const F_GET_SEALS = @as(c_int, 1034);
pub const F_SEAL_SEAL = @as(c_int, 0x0001);
pub const F_SEAL_SHRINK = @as(c_int, 0x0002);
pub const F_SEAL_GROW = @as(c_int, 0x0004);
pub const F_SEAL_WRITE = @as(c_int, 0x0008);
pub const F_SEAL_FUTURE_WRITE = @as(c_int, 0x0010);
pub const F_GET_RW_HINT = @as(c_int, 1035);
pub const F_SET_RW_HINT = @as(c_int, 1036);
pub const F_GET_FILE_RW_HINT = @as(c_int, 1037);
pub const F_SET_FILE_RW_HINT = @as(c_int, 1038);
pub const RWF_WRITE_LIFE_NOT_SET = @as(c_int, 0);
pub const RWH_WRITE_LIFE_NONE = @as(c_int, 1);
pub const RWH_WRITE_LIFE_SHORT = @as(c_int, 2);
pub const RWH_WRITE_LIFE_MEDIUM = @as(c_int, 3);
pub const RWH_WRITE_LIFE_LONG = @as(c_int, 4);
pub const RWH_WRITE_LIFE_EXTREME = @as(c_int, 5);
pub const DN_ACCESS = @as(c_int, 0x00000001);
pub const DN_MODIFY = @as(c_int, 0x00000002);
pub const DN_CREATE = @as(c_int, 0x00000004);
pub const DN_DELETE = @as(c_int, 0x00000008);
pub const DN_RENAME = @as(c_int, 0x00000010);
pub const DN_ATTRIB = @as(c_int, 0x00000020);
pub const DN_MULTISHOT = __helpers.promoteIntLiteral(c_int, 0x80000000, .hex);
pub const EPOLL_CLOEXEC = O_CLOEXEC;
pub const EPOLL_NONBLOCK = O_NONBLOCK;
pub const EPOLLIN = @as(c_int, 0x001);
pub const EPOLLPRI = @as(c_int, 0x002);
pub const EPOLLOUT = @as(c_int, 0x004);
pub const EPOLLRDNORM = @as(c_int, 0x040);
pub const EPOLLNVAL = @as(c_int, 0x020);
pub const EPOLLRDBAND = @as(c_int, 0x080);
pub const EPOLLWRNORM = @as(c_int, 0x100);
pub const EPOLLWRBAND = @as(c_int, 0x200);
pub const EPOLLMSG = @as(c_int, 0x400);
pub const EPOLLERR = @as(c_int, 0x008);
pub const EPOLLHUP = @as(c_int, 0x010);
pub const EPOLLRDHUP = @as(c_int, 0x2000);
pub const EPOLLEXCLUSIVE = @as(c_uint, 1) << @as(c_int, 28);
pub const EPOLLWAKEUP = @as(c_uint, 1) << @as(c_int, 29);
pub const EPOLLONESHOT = @as(c_uint, 1) << @as(c_int, 30);
pub const EPOLLET = @as(c_uint, 1) << @as(c_int, 31);
pub const EPOLL_CTL_ADD = @as(c_int, 1);
pub const EPOLL_CTL_DEL = @as(c_int, 2);
pub const EPOLL_CTL_MOD = @as(c_int, 3);
pub const _SETJMP_H = "";
pub const _IO_FILE = struct__IO_FILE;
pub const _G_fpos64_t = union__G_fpos64_t;
pub const jpeg_marker_struct = struct_jpeg_marker_struct;
pub const jpeg_error_mgr = struct_jpeg_error_mgr;
pub const jvirt_sarray_control = struct_jvirt_sarray_control;
pub const jvirt_barray_control = struct_jvirt_barray_control;
pub const jpeg_memory_mgr = struct_jpeg_memory_mgr;
pub const jpeg_progress_mgr = struct_jpeg_progress_mgr;
pub const jpeg_common_struct = struct_jpeg_common_struct;
pub const jpeg_destination_mgr = struct_jpeg_destination_mgr;
pub const jpeg_compress_struct = struct_jpeg_compress_struct;
pub const jpeg_source_mgr = struct_jpeg_source_mgr;
pub const jpeg_decompress_struct = struct_jpeg_decompress_struct;
pub const TJINIT = enum_TJINIT;
pub const TJSAMP = enum_TJSAMP;
pub const TJPF = enum_TJPF;
pub const TJCS = enum_TJCS;
pub const TJPARAM = enum_TJPARAM;
pub const TJERR = enum_TJERR;
pub const TJXOP = enum_TJXOP;
pub const L_WallTimer = struct_L_WallTimer;
pub const Numa = struct_Numa;
pub const Numaa = struct_Numaa;
pub const L_Dna = struct_L_Dna;
pub const L_Dnaa = struct_L_Dnaa;
pub const L_DnaHash = struct_L_DnaHash;
pub const Sarray = struct_Sarray;
pub const L_Bytea = struct_L_Bytea;
pub const L_ByteBuffer = struct_L_ByteBuffer;
pub const L_Hashitem = struct_L_Hashitem;
pub const L_Hashmap = struct_L_Hashmap;
pub const L_Heap = struct_L_Heap;
pub const DoubleLinkedList = struct_DoubleLinkedList;
pub const L_Ptra = struct_L_Ptra;
pub const L_Ptraa = struct_L_Ptraa;
pub const L_Stack = struct_L_Stack;
pub const L_Queue = struct_L_Queue;
pub const Rb_Type = union_Rb_Type;
pub const L_Rbtree_Node = struct_L_Rbtree_Node;
pub const L_Rbtree = struct_L_Rbtree;
pub const L_Bmf = struct_L_Bmf;
pub const CCBord = struct_CCBord;
pub const CCBorda = struct_CCBorda;
pub const L_Colorfill = struct_L_Colorfill;
pub const L_Dewarp = struct_L_Dewarp;
pub const L_Dewarpa = struct_L_Dewarpa;
pub const GPLOT_STYLE = enum_GPLOT_STYLE;
pub const GPLOT_OUTPUT = enum_GPLOT_OUTPUT;
pub const GPLOT_SCALING = enum_GPLOT_SCALING;
pub const GPlot = struct_GPlot;
pub const L_Compressed_Data = struct_L_Compressed_Data;
pub const L_Pdf_Data = struct_L_Pdf_Data;
pub const JbClasser = struct_JbClasser;
pub const JbData = struct_JbData;
pub const Sel = struct_Sel;
pub const Sela = struct_Sela;
pub const L_Kernel = struct_L_Kernel;
pub const PixColormap = struct_PixColormap;
pub const RGBA_Quad = struct_RGBA_Quad;
pub const Boxaa = struct_Boxaa;
pub const Ptaa = struct_Ptaa;
pub const Pixacc = struct_Pixacc;
pub const PixTiling = struct_PixTiling;
pub const FPixa = struct_FPixa;
pub const DPix = struct_DPix;
pub const PixComp = struct_PixComp;
pub const PixaComp = struct_PixaComp;
pub const L_Rdid = struct_L_Rdid;
pub const L_Rch = struct_L_Rch;
pub const L_Rcha = struct_L_Rcha;
pub const L_Recog = struct_L_Recog;
pub const L_RegParams = struct_L_RegParams;
pub const L_StrCode = struct_L_StrCode;
pub const L_Sudoku = struct_L_Sudoku;
pub const L_WShed = struct_L_WShed;
pub const timeval = struct_timeval;
pub const timespec = struct_timespec;
pub const __sigset_t = struct___sigset_t;
pub const itimerval = struct_itimerval;
pub const timezone = struct_timezone;
pub const v4l2_edid = struct_v4l2_edid;
pub const v4l2_power_line_frequency = enum_v4l2_power_line_frequency;
pub const v4l2_colorfx = enum_v4l2_colorfx;
pub const v4l2_mpeg_stream_type = enum_v4l2_mpeg_stream_type;
pub const v4l2_mpeg_stream_vbi_fmt = enum_v4l2_mpeg_stream_vbi_fmt;
pub const v4l2_mpeg_audio_sampling_freq = enum_v4l2_mpeg_audio_sampling_freq;
pub const v4l2_mpeg_audio_encoding = enum_v4l2_mpeg_audio_encoding;
pub const v4l2_mpeg_audio_l1_bitrate = enum_v4l2_mpeg_audio_l1_bitrate;
pub const v4l2_mpeg_audio_l2_bitrate = enum_v4l2_mpeg_audio_l2_bitrate;
pub const v4l2_mpeg_audio_l3_bitrate = enum_v4l2_mpeg_audio_l3_bitrate;
pub const v4l2_mpeg_audio_mode = enum_v4l2_mpeg_audio_mode;
pub const v4l2_mpeg_audio_mode_extension = enum_v4l2_mpeg_audio_mode_extension;
pub const v4l2_mpeg_audio_emphasis = enum_v4l2_mpeg_audio_emphasis;
pub const v4l2_mpeg_audio_crc = enum_v4l2_mpeg_audio_crc;
pub const v4l2_mpeg_audio_ac3_bitrate = enum_v4l2_mpeg_audio_ac3_bitrate;
pub const v4l2_mpeg_audio_dec_playback = enum_v4l2_mpeg_audio_dec_playback;
pub const v4l2_mpeg_video_encoding = enum_v4l2_mpeg_video_encoding;
pub const v4l2_mpeg_video_aspect = enum_v4l2_mpeg_video_aspect;
pub const v4l2_mpeg_video_bitrate_mode = enum_v4l2_mpeg_video_bitrate_mode;
pub const v4l2_mpeg_video_header_mode = enum_v4l2_mpeg_video_header_mode;
pub const v4l2_mpeg_video_multi_slice_mode = enum_v4l2_mpeg_video_multi_slice_mode;
pub const v4l2_mpeg_video_intra_refresh_period_type = enum_v4l2_mpeg_video_intra_refresh_period_type;
pub const v4l2_mpeg_video_mpeg2_level = enum_v4l2_mpeg_video_mpeg2_level;
pub const v4l2_mpeg_video_mpeg2_profile = enum_v4l2_mpeg_video_mpeg2_profile;
pub const v4l2_mpeg_video_h264_entropy_mode = enum_v4l2_mpeg_video_h264_entropy_mode;
pub const v4l2_mpeg_video_h264_level = enum_v4l2_mpeg_video_h264_level;
pub const v4l2_mpeg_video_h264_loop_filter_mode = enum_v4l2_mpeg_video_h264_loop_filter_mode;
pub const v4l2_mpeg_video_h264_profile = enum_v4l2_mpeg_video_h264_profile;
pub const v4l2_mpeg_video_h264_vui_sar_idc = enum_v4l2_mpeg_video_h264_vui_sar_idc;
pub const v4l2_mpeg_video_h264_sei_fp_arrangement_type = enum_v4l2_mpeg_video_h264_sei_fp_arrangement_type;
pub const v4l2_mpeg_video_h264_fmo_map_type = enum_v4l2_mpeg_video_h264_fmo_map_type;
pub const v4l2_mpeg_video_h264_fmo_change_dir = enum_v4l2_mpeg_video_h264_fmo_change_dir;
pub const v4l2_mpeg_video_h264_hierarchical_coding_type = enum_v4l2_mpeg_video_h264_hierarchical_coding_type;
pub const v4l2_mpeg_video_mpeg4_level = enum_v4l2_mpeg_video_mpeg4_level;
pub const v4l2_mpeg_video_mpeg4_profile = enum_v4l2_mpeg_video_mpeg4_profile;
pub const v4l2_vp8_num_partitions = enum_v4l2_vp8_num_partitions;
pub const v4l2_vp8_num_ref_frames = enum_v4l2_vp8_num_ref_frames;
pub const v4l2_vp8_golden_frame_sel = enum_v4l2_vp8_golden_frame_sel;
pub const v4l2_mpeg_video_vp8_profile = enum_v4l2_mpeg_video_vp8_profile;
pub const v4l2_mpeg_video_vp9_profile = enum_v4l2_mpeg_video_vp9_profile;
pub const v4l2_mpeg_video_vp9_level = enum_v4l2_mpeg_video_vp9_level;
pub const v4l2_mpeg_video_hevc_hier_coding_type = enum_v4l2_mpeg_video_hevc_hier_coding_type;
pub const v4l2_mpeg_video_hevc_profile = enum_v4l2_mpeg_video_hevc_profile;
pub const v4l2_mpeg_video_hevc_level = enum_v4l2_mpeg_video_hevc_level;
pub const v4l2_mpeg_video_hevc_tier = enum_v4l2_mpeg_video_hevc_tier;
pub const v4l2_cid_mpeg_video_hevc_loop_filter_mode = enum_v4l2_cid_mpeg_video_hevc_loop_filter_mode;
pub const v4l2_cid_mpeg_video_hevc_refresh_type = enum_v4l2_cid_mpeg_video_hevc_refresh_type;
pub const v4l2_cid_mpeg_video_hevc_size_of_length_field = enum_v4l2_cid_mpeg_video_hevc_size_of_length_field;
pub const v4l2_mpeg_video_frame_skip_mode = enum_v4l2_mpeg_video_frame_skip_mode;
pub const v4l2_mpeg_video_av1_profile = enum_v4l2_mpeg_video_av1_profile;
pub const v4l2_mpeg_video_av1_level = enum_v4l2_mpeg_video_av1_level;
pub const v4l2_mpeg_cx2341x_video_spatial_filter_mode = enum_v4l2_mpeg_cx2341x_video_spatial_filter_mode;
pub const v4l2_mpeg_cx2341x_video_luma_spatial_filter_type = enum_v4l2_mpeg_cx2341x_video_luma_spatial_filter_type;
pub const v4l2_mpeg_cx2341x_video_chroma_spatial_filter_type = enum_v4l2_mpeg_cx2341x_video_chroma_spatial_filter_type;
pub const v4l2_mpeg_cx2341x_video_temporal_filter_mode = enum_v4l2_mpeg_cx2341x_video_temporal_filter_mode;
pub const v4l2_mpeg_cx2341x_video_median_filter_type = enum_v4l2_mpeg_cx2341x_video_median_filter_type;
pub const v4l2_mpeg_mfc51_video_frame_skip_mode = enum_v4l2_mpeg_mfc51_video_frame_skip_mode;
pub const v4l2_mpeg_mfc51_video_force_frame_type = enum_v4l2_mpeg_mfc51_video_force_frame_type;
pub const v4l2_exposure_auto_type = enum_v4l2_exposure_auto_type;
pub const v4l2_auto_n_preset_white_balance = enum_v4l2_auto_n_preset_white_balance;
pub const v4l2_iso_sensitivity_auto_type = enum_v4l2_iso_sensitivity_auto_type;
pub const v4l2_exposure_metering = enum_v4l2_exposure_metering;
pub const v4l2_scene_mode = enum_v4l2_scene_mode;
pub const v4l2_auto_focus_range = enum_v4l2_auto_focus_range;
pub const v4l2_preemphasis = enum_v4l2_preemphasis;
pub const v4l2_flash_led_mode = enum_v4l2_flash_led_mode;
pub const v4l2_flash_strobe_source = enum_v4l2_flash_strobe_source;
pub const v4l2_jpeg_chroma_subsampling = enum_v4l2_jpeg_chroma_subsampling;
pub const v4l2_dv_tx_mode = enum_v4l2_dv_tx_mode;
pub const v4l2_dv_rgb_range = enum_v4l2_dv_rgb_range;
pub const v4l2_dv_it_content_type = enum_v4l2_dv_it_content_type;
pub const v4l2_deemphasis = enum_v4l2_deemphasis;
pub const v4l2_detect_md_mode = enum_v4l2_detect_md_mode;
pub const v4l2_stateless_h264_decode_mode = enum_v4l2_stateless_h264_decode_mode;
pub const v4l2_stateless_h264_start_code = enum_v4l2_stateless_h264_start_code;
pub const v4l2_ctrl_h264_sps = struct_v4l2_ctrl_h264_sps;
pub const v4l2_ctrl_h264_pps = struct_v4l2_ctrl_h264_pps;
pub const v4l2_ctrl_h264_scaling_matrix = struct_v4l2_ctrl_h264_scaling_matrix;
pub const v4l2_h264_weight_factors = struct_v4l2_h264_weight_factors;
pub const v4l2_ctrl_h264_pred_weights = struct_v4l2_ctrl_h264_pred_weights;
pub const v4l2_h264_reference = struct_v4l2_h264_reference;
pub const v4l2_ctrl_h264_slice_params = struct_v4l2_ctrl_h264_slice_params;
pub const v4l2_h264_dpb_entry = struct_v4l2_h264_dpb_entry;
pub const v4l2_ctrl_h264_decode_params = struct_v4l2_ctrl_h264_decode_params;
pub const v4l2_ctrl_fwht_params = struct_v4l2_ctrl_fwht_params;
pub const v4l2_vp8_segment = struct_v4l2_vp8_segment;
pub const v4l2_vp8_loop_filter = struct_v4l2_vp8_loop_filter;
pub const v4l2_vp8_quantization = struct_v4l2_vp8_quantization;
pub const v4l2_vp8_entropy = struct_v4l2_vp8_entropy;
pub const v4l2_vp8_entropy_coder_state = struct_v4l2_vp8_entropy_coder_state;
pub const v4l2_ctrl_vp8_frame = struct_v4l2_ctrl_vp8_frame;
pub const v4l2_ctrl_mpeg2_sequence = struct_v4l2_ctrl_mpeg2_sequence;
pub const v4l2_ctrl_mpeg2_picture = struct_v4l2_ctrl_mpeg2_picture;
pub const v4l2_ctrl_mpeg2_quantisation = struct_v4l2_ctrl_mpeg2_quantisation;
pub const v4l2_stateless_hevc_decode_mode = enum_v4l2_stateless_hevc_decode_mode;
pub const v4l2_stateless_hevc_start_code = enum_v4l2_stateless_hevc_start_code;
pub const v4l2_ctrl_hevc_sps = struct_v4l2_ctrl_hevc_sps;
pub const v4l2_ctrl_hevc_pps = struct_v4l2_ctrl_hevc_pps;
pub const v4l2_hevc_dpb_entry = struct_v4l2_hevc_dpb_entry;
pub const v4l2_hevc_pred_weight_table = struct_v4l2_hevc_pred_weight_table;
pub const v4l2_ctrl_hevc_slice_params = struct_v4l2_ctrl_hevc_slice_params;
pub const v4l2_ctrl_hevc_decode_params = struct_v4l2_ctrl_hevc_decode_params;
pub const v4l2_ctrl_hevc_scaling_matrix = struct_v4l2_ctrl_hevc_scaling_matrix;
pub const v4l2_ctrl_hdr10_cll_info = struct_v4l2_ctrl_hdr10_cll_info;
pub const v4l2_ctrl_hdr10_mastering_display = struct_v4l2_ctrl_hdr10_mastering_display;
pub const v4l2_vp9_loop_filter = struct_v4l2_vp9_loop_filter;
pub const v4l2_vp9_quantization = struct_v4l2_vp9_quantization;
pub const v4l2_vp9_segmentation = struct_v4l2_vp9_segmentation;
pub const v4l2_ctrl_vp9_frame = struct_v4l2_ctrl_vp9_frame;
pub const v4l2_vp9_mv_probs = struct_v4l2_vp9_mv_probs;
pub const v4l2_ctrl_vp9_compressed_hdr = struct_v4l2_ctrl_vp9_compressed_hdr;
pub const v4l2_ctrl_av1_sequence = struct_v4l2_ctrl_av1_sequence;
pub const v4l2_ctrl_av1_tile_group_entry = struct_v4l2_ctrl_av1_tile_group_entry;
pub const v4l2_av1_warp_model = enum_v4l2_av1_warp_model;
pub const v4l2_av1_reference_frame = enum_v4l2_av1_reference_frame;
pub const v4l2_av1_global_motion = struct_v4l2_av1_global_motion;
pub const v4l2_av1_frame_restoration_type = enum_v4l2_av1_frame_restoration_type;
pub const v4l2_av1_loop_restoration = struct_v4l2_av1_loop_restoration;
pub const v4l2_av1_cdef = struct_v4l2_av1_cdef;
pub const v4l2_av1_segment_feature = enum_v4l2_av1_segment_feature;
pub const v4l2_av1_segmentation = struct_v4l2_av1_segmentation;
pub const v4l2_av1_loop_filter = struct_v4l2_av1_loop_filter;
pub const v4l2_av1_quantization = struct_v4l2_av1_quantization;
pub const v4l2_av1_tile_info = struct_v4l2_av1_tile_info;
pub const v4l2_av1_frame_type = enum_v4l2_av1_frame_type;
pub const v4l2_av1_interpolation_filter = enum_v4l2_av1_interpolation_filter;
pub const v4l2_av1_tx_mode = enum_v4l2_av1_tx_mode;
pub const v4l2_ctrl_av1_frame = struct_v4l2_ctrl_av1_frame;
pub const v4l2_ctrl_av1_film_grain = struct_v4l2_ctrl_av1_film_grain;
pub const v4l2_field = enum_v4l2_field;
pub const v4l2_buf_type = enum_v4l2_buf_type;
pub const v4l2_tuner_type = enum_v4l2_tuner_type;
pub const v4l2_memory = enum_v4l2_memory;
pub const v4l2_colorspace = enum_v4l2_colorspace;
pub const v4l2_xfer_func = enum_v4l2_xfer_func;
pub const v4l2_ycbcr_encoding = enum_v4l2_ycbcr_encoding;
pub const v4l2_hsv_encoding = enum_v4l2_hsv_encoding;
pub const v4l2_quantization = enum_v4l2_quantization;
pub const v4l2_priority = enum_v4l2_priority;
pub const v4l2_rect = struct_v4l2_rect;
pub const v4l2_fract = struct_v4l2_fract;
pub const v4l2_area = struct_v4l2_area;
pub const v4l2_capability = struct_v4l2_capability;
pub const v4l2_pix_format = struct_v4l2_pix_format;
pub const v4l2_fmtdesc = struct_v4l2_fmtdesc;
pub const v4l2_frmsizetypes = enum_v4l2_frmsizetypes;
pub const v4l2_frmsize_discrete = struct_v4l2_frmsize_discrete;
pub const v4l2_frmsize_stepwise = struct_v4l2_frmsize_stepwise;
pub const v4l2_frmsizeenum = struct_v4l2_frmsizeenum;
pub const v4l2_frmivaltypes = enum_v4l2_frmivaltypes;
pub const v4l2_frmival_stepwise = struct_v4l2_frmival_stepwise;
pub const v4l2_frmivalenum = struct_v4l2_frmivalenum;
pub const v4l2_timecode = struct_v4l2_timecode;
pub const v4l2_jpegcompression = struct_v4l2_jpegcompression;
pub const v4l2_requestbuffers = struct_v4l2_requestbuffers;
pub const v4l2_plane = struct_v4l2_plane;
pub const v4l2_buffer = struct_v4l2_buffer;
pub const v4l2_exportbuffer = struct_v4l2_exportbuffer;
pub const v4l2_framebuffer = struct_v4l2_framebuffer;
pub const v4l2_clip = struct_v4l2_clip;
pub const v4l2_window = struct_v4l2_window;
pub const v4l2_captureparm = struct_v4l2_captureparm;
pub const v4l2_outputparm = struct_v4l2_outputparm;
pub const v4l2_cropcap = struct_v4l2_cropcap;
pub const v4l2_crop = struct_v4l2_crop;
pub const v4l2_selection = struct_v4l2_selection;
pub const v4l2_standard = struct_v4l2_standard;
pub const v4l2_bt_timings = struct_v4l2_bt_timings;
pub const v4l2_dv_timings = struct_v4l2_dv_timings;
pub const v4l2_enum_dv_timings = struct_v4l2_enum_dv_timings;
pub const v4l2_bt_timings_cap = struct_v4l2_bt_timings_cap;
pub const v4l2_dv_timings_cap = struct_v4l2_dv_timings_cap;
pub const v4l2_input = struct_v4l2_input;
pub const v4l2_output = struct_v4l2_output;
pub const v4l2_control = struct_v4l2_control;
pub const v4l2_ext_control = struct_v4l2_ext_control;
pub const v4l2_ext_controls = struct_v4l2_ext_controls;
pub const v4l2_ctrl_type = enum_v4l2_ctrl_type;
pub const v4l2_queryctrl = struct_v4l2_queryctrl;
pub const v4l2_query_ext_ctrl = struct_v4l2_query_ext_ctrl;
pub const v4l2_querymenu = struct_v4l2_querymenu;
pub const v4l2_tuner = struct_v4l2_tuner;
pub const v4l2_modulator = struct_v4l2_modulator;
pub const v4l2_frequency = struct_v4l2_frequency;
pub const v4l2_frequency_band = struct_v4l2_frequency_band;
pub const v4l2_hw_freq_seek = struct_v4l2_hw_freq_seek;
pub const v4l2_rds_data = struct_v4l2_rds_data;
pub const v4l2_audio = struct_v4l2_audio;
pub const v4l2_audioout = struct_v4l2_audioout;
pub const v4l2_enc_idx_entry = struct_v4l2_enc_idx_entry;
pub const v4l2_enc_idx = struct_v4l2_enc_idx;
pub const v4l2_encoder_cmd = struct_v4l2_encoder_cmd;
pub const v4l2_decoder_cmd = struct_v4l2_decoder_cmd;
pub const v4l2_vbi_format = struct_v4l2_vbi_format;
pub const v4l2_sliced_vbi_format = struct_v4l2_sliced_vbi_format;
pub const v4l2_sliced_vbi_cap = struct_v4l2_sliced_vbi_cap;
pub const v4l2_sliced_vbi_data = struct_v4l2_sliced_vbi_data;
pub const v4l2_mpeg_vbi_itv0_line = struct_v4l2_mpeg_vbi_itv0_line;
pub const v4l2_mpeg_vbi_itv0 = struct_v4l2_mpeg_vbi_itv0;
pub const v4l2_mpeg_vbi_ITV0 = struct_v4l2_mpeg_vbi_ITV0;
pub const v4l2_mpeg_vbi_fmt_ivtv = struct_v4l2_mpeg_vbi_fmt_ivtv;
pub const v4l2_plane_pix_format = struct_v4l2_plane_pix_format;
pub const v4l2_pix_format_mplane = struct_v4l2_pix_format_mplane;
pub const v4l2_sdr_format = struct_v4l2_sdr_format;
pub const v4l2_meta_format = struct_v4l2_meta_format;
pub const v4l2_format = struct_v4l2_format;
pub const v4l2_streamparm = struct_v4l2_streamparm;
pub const v4l2_event_vsync = struct_v4l2_event_vsync;
pub const v4l2_event_ctrl = struct_v4l2_event_ctrl;
pub const v4l2_event_frame_sync = struct_v4l2_event_frame_sync;
pub const v4l2_event_src_change = struct_v4l2_event_src_change;
pub const v4l2_event_motion_det = struct_v4l2_event_motion_det;
pub const v4l2_event = struct_v4l2_event;
pub const v4l2_event_subscription = struct_v4l2_event_subscription;
pub const v4l2_dbg_match = struct_v4l2_dbg_match;
pub const v4l2_dbg_register = struct_v4l2_dbg_register;
pub const v4l2_dbg_chip_info = struct_v4l2_dbg_chip_info;
pub const v4l2_create_buffers = struct_v4l2_create_buffers;
pub const v4l2_remove_buffers = struct_v4l2_remove_buffers;
pub const __pthread = struct___pthread;
pub const flock = struct_flock;
pub const EPOLL_EVENTS = enum_EPOLL_EVENTS;
pub const epoll_data = union_epoll_data;
pub const epoll_event = struct_epoll_event;
pub const __jmp_buf_tag = struct___jmp_buf_tag;
