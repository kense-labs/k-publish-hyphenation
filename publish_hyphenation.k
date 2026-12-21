namespace publish_hyphenation;

import std;
import .internal.publish_hyphenation_core;

struct HyphenResult {
    ok:          bool = false,
    rc:          i64  = 0,
    break_count: i64  = 0,
    first_break: i64  = -1,
}

inline fn hyphenation_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_or_non_alpha_word"; }
    return "invalid_hyphen_margins";
}

inline fn hyphenate(word: const u8[:], left_min: i64, right_min: i64) -> HyphenResult {
    if word.len == 0 {
        return HyphenResult { ok: false, rc: 1, .. };
    }
    for i in 0..word.len {
        if !publish_hyphenation_core::is_alpha(word[i]) {
            return HyphenResult { ok: false, rc: 1, .. };
        }
    }
    if left_min < 2 || right_min < 2 {
        return HyphenResult { ok: false, rc: 2, .. };
    }
    var cnt:     i64 = 0;
    var first_b: i64 = -1;
    var i = left_min;
    while i <= word.len - right_min {
        if publish_hyphenation_core::is_vowel(word[i - 1]) && !publish_hyphenation_core::is_vowel(word[i]) {
            if first_b < 0 { first_b = i; }
            cnt += 1;
            i += 2;
        } else {
            i += 1;
        }
    }
    return HyphenResult { ok: true, rc: 0, break_count: cnt, first_break: first_b };
}
