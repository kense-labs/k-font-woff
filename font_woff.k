namespace font_woff;

import std;
import .internal.font_woff_core;

struct WoffHeader {
    ok:         bool = false,
    rc:         i64  = 0,
    version:    i64  = 0,
    tables:     i64  = 0,
    total_size: i64  = 0,
}

inline fn woff_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_woff_signature"; }
    if rc == 2 { return "invalid_table_count_or_size"; }
    return "unknown_error";
}

inline fn decode_font(magic: const u8[:], num_tables: i64, compressed_size: i64, orig_size: i64) -> WoffHeader {
    let version = font_woff_core::detect_woff_version(magic);
    if version == 0 {
        return WoffHeader { ok: false, rc: 1, .. };
    }
    if num_tables <= 0 || num_tables > 64 || compressed_size <= 0 || orig_size < compressed_size {
        return WoffHeader { ok: false, rc: 2, .. };
    }
    return WoffHeader { ok: true, rc: 0, version: version, tables: num_tables, total_size: orig_size };
}
