namespace search_trigram;

import std;
import .internal.search_trigram_core;

struct TrigramMatch {
    ok:          bool = false,
    rc:          i64  = 0,
    doc_grams:   i64  = 0,
    query_grams: i64  = 0,
    overlap:     i64  = 0,
}

inline fn trigram_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "input shorter than 3 bytes for trigram index";
}

inline fn extract_grams(doc: const u8[:], query: const u8[:]) -> TrigramMatch {
    if doc.len < 3 || query.len < 3 {
        return TrigramMatch { ok: false, rc: 1, doc_grams: 0, query_grams: 0, overlap: 0 };
    }
    let dg = doc.len - 2;
    let qg = query.len - 2;
    var ov: i64 = 0;
    for i in 0..qg {
        let qc = search_trigram_core::trigram_code(query[i], query[i + 1], query[i + 2]);
        var hit = false;
        for j in 0..dg {
            if search_trigram_core::trigram_code(doc[j], doc[j + 1], doc[j + 2]) == qc {
                hit = true;
                break;
            }
        }
        if hit { ov += 1; }
    }
    return TrigramMatch { ok: true, rc: 0, doc_grams: dg, query_grams: qg, overlap: ov };
}
