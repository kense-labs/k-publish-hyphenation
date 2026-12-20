import std;
import publish_hyphenation from "..";

fn main() {
    let r = publish_hyphenation::hyphenate("computer", 2, 2);
    assert(r.ok && r.break_count >= 1 && r.first_break == 2);

    let short_w = publish_hyphenation::hyphenate("cat", 2, 2);
    assert(short_w.ok && short_w.break_count == 0);

    let bad = publish_hyphenation::hyphenate("hi123", 2, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(publish_hyphenation::hyphenation_diagnostic(bad.rc) == "empty_or_non_alpha_word");

    let e1 = publish_hyphenation::hyphenate("", 2, 2);
    assert(!e1.ok && e1.rc == 1);
    let e2 = publish_hyphenation::hyphenate("computer", 1, 2);
    assert(!e2.ok && e2.rc == 2);
    assert(publish_hyphenation::hyphenation_diagnostic(0) == "ok");
    assert(publish_hyphenation::hyphenation_diagnostic(2) == "invalid_hyphen_margins");
    print("E2E OK");
}
