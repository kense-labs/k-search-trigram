import std;
import search_trigram from "..";

fn main() {
    let r = search_trigram::extract_grams("abcdef", "bcde");
    assert(r.ok && r.doc_grams == 4 && r.query_grams == 2 && r.overlap == 2);

    let r3 = search_trigram::extract_grams("abc", "abc");
    assert(r3.ok && r3.doc_grams == 1 && r3.overlap == 1);

    let bad = search_trigram::extract_grams("ab", "abc");
    assert(!bad.ok && bad.rc == 1);
    assert(search_trigram::trigram_diagnostic(bad.rc) == "input shorter than 3 bytes for trigram index");
    print("E2E OK");
}
