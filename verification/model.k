import std;
import font_woff from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for m_i in 0..4 {
        for tb_i in 0..3 {
            for sz_i in 0..3 {
                let mg: const u8[:] = if m_i == 0 { "wOFF" } else if m_i == 1 { "wOF2" } else if m_i == 2 { "OTTO" } else { "wO" };
                let tb = if tb_i == 0 { 0 } else if tb_i == 1 { 10 } else { 100 };
                let comp = 200;
                let orig = if sz_i == 0 { 100 } else if sz_i == 1 { 200 } else { 500 };
                let exp = (m_i == 0 || m_i == 1) && tb >= 1 && tb <= 64 && orig >= comp;
                let r = font_woff::decode_font(mg, tb, comp, orig);
                let post = if exp {
                    r.rc == 0 && r.version == m_i + 1 && r.tables == tb && r.total_size == orig
                } else {
                    r.rc > 0 && r.version == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
