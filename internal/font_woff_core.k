namespace font_woff_core;

inline fn detect_woff_version(hdr: const u8[:]) -> i64 {
    if hdr.len < 4 { return 0; }
    if hdr[0] == 119 && hdr[1] == 79 && hdr[2] == 70 && hdr[3] == 70 { return 1; } // wOFF
    if hdr[0] == 119 && hdr[1] == 79 && hdr[2] == 70 && hdr[3] == 50 { return 2; } // wOF2
    return 0;
}
