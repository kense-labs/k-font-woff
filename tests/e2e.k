import std;
import font_woff from "..";

fn main() {
    let r = font_woff::decode_font("wOF2", 12, 4096, 8192);
    assert(r.ok && r.version == 2 && r.tables == 12 && r.total_size == 8192);

    let bad = font_woff::decode_font("OTTO", 12, 100, 200);
    assert(!bad.ok && bad.rc == 1);
    assert(font_woff::woff_diagnostic(bad.rc) == "invalid_woff_signature");

    let w1 = font_woff::decode_font("wOFF", 8, 500, 500);
    assert(w1.ok && w1.version == 1);
    assert(font_woff::woff_diagnostic(0) == "ok");
    assert(font_woff::woff_diagnostic(1) == "invalid_woff_signature");
    assert(font_woff::woff_diagnostic(2) == "invalid_table_count_or_size");
    assert(font_woff::woff_diagnostic(99) == "unknown_error");
    let cov_r_1 = font_woff::decode_font("wOF2", 0, 4096, 8192);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    print("E2E OK");
}
