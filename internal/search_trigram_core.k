namespace search_trigram_core;

import std;

inline fn trigram_code(a: u8, b: u8, c: u8) -> i64 {
    return ((a as! i64) * 65536) + ((b as! i64) * 256) + (c as! i64);
}
