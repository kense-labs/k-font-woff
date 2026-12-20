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
    print("E2E OK");
}
