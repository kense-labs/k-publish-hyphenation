import std;
import publish_hyphenation from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let words: const u8[:][8] = ["cat", "apricot", "computer", "rhythm", "banana", "hi1", "", "book"];
    let lmins: const i64[2]   = [1, 2];
    var idx: i64 = 0;
    for wi in 0..8 {
        for li in 0..2 {
            let alpha_ok = wi != 5 && wi != 6;
            let exp = alpha_ok && lmins[li] >= 2;
            let r = publish_hyphenation::hyphenate(words[wi], lmins[li], 2);
            var post = false;
            if exp {
                let rhy_ok = if wi == 3 { r.break_count == 1 } else if wi == 0 { r.break_count == 0 } else if wi == 7 { r.break_count == 0 } else { r.break_count >= 1 };
                post = r.rc == 0 && rhy_ok;
            } else {
                post = r.rc > 0;
            }
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
