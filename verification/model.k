import std;
import search_trigram from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for di in 0..4 {
        let d = if di == 0 { "ab" } else if di == 1 { "abc" } else if di == 2 { "abcd" } else { "xyz" };
        for qi in 0..4 {
            let q = if qi == 0 { "a" } else if qi == 1 { "abc" } else if qi == 2 { "bcd" } else { "zzz" };
            let exp = di > 0 && qi > 0;
            var wov: i64 = 0;
            if di == 1 && qi == 1 { wov = 1; }
            else if di == 2 && (qi == 1 || qi == 2) { wov = 1; }
            let r = search_trigram::extract_grams(d, q);
            let post = if exp {
                r.rc == 0 && r.doc_grams == (d.len - 2) && r.query_grams == (q.len - 2) && r.overlap == wov
            } else {
                r.rc > 0 && r.overlap == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
