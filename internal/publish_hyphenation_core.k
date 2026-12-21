namespace publish_hyphenation_core;

import std;

inline fn is_alpha(c: u8) -> bool {
    return (c >= 65 && c <= 90) || (c >= 97 && c <= 122);
}

inline fn is_vowel(c: u8) -> bool {
    var x = c;
    if x >= 65 && x <= 90 { x = x + 32; }
    return x == 97 || x == 101 || x == 105 || x == 111 || x == 117 || x == 121;
}
