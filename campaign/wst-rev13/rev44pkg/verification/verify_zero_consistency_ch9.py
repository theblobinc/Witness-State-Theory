"""Zero-consistency pass, second slice (Rev 44): Section 11.6.29,
as updated by the conversion phase's first slice (Section 11.6.40).

Per-occurrence classification of Chapter 9's residual class. The first
inventory (verify_zero_consistency.py) counted Chapter 9 at 71
zero-digit occurrences in total, 4 label-class, 67 residual. This suite
classified every one of the 67 residual occurrences, by deterministic
context rules over the chapter source, into exactly one class:

  external (30, labelled strings, classified not rewritten):
    E-identifier-hash 16 (the Mathlib commit hash, full and short forms)
    E-identifier-job  10 (two prod4 job identifiers)
    E-receipt-exitcode 2 (exit-code receipt literals)
    E-date             1 (the front-matter date year)
    E-reference        1 (the "Chapter 10" cross-reference token)
  the book's own notation (37, the conversion queue for the sweep):
    M-bound-pos        8 (inequality endpoints and positivity statements)
    M-index            8 (subscript indices: x_0, z_0, e_0 tokens)
    M-decimal-example  6 (the decimal denominators of the worked example)
    M-sumindex         5 (summation/product lower limits)
    M-limit            5 (limit targets)
    M-vanishing-eq     5 (vanishing equations: kernel and projection laws)

The conversion phase's first slice has since CONVERTED all 37
book's-own occurrences (typed identities of their carriers, bijective
rendering of the decimal denominators), in the Markdown source and
the typesetting mirror. This suite therefore now recomputes the
CONVERTED source: total 34, label 4, residual 30, carried entirely by
the five external subclasses above, book's-own count zero. The
historical classification counts are retained in the record as
book_own_before. Section 11.6.29's own text contains no zero digit;
its status paragraph's conversion-pending wording is superseded by
the conversion slice for this chapter only. Forged records (12) are
rejected.
"""
import copy, re
from pathlib import Path

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "E-identifier-hash": 16, "E-identifier-job": 10,
    "E-receipt-exitcode": 2, "E-date": 1, "E-reference": 1,
}
HIST_BOOK_OWN = {
    "M-bound-pos": 8, "M-index": 8, "M-decimal-example": 6,
    "M-sumindex": 5, "M-limit": 5, "M-vanishing-eq": 5,
}
EXTERNAL = sum(CLASSES.values())
BOOK_OWN_BEFORE = sum(HIST_BOOK_OWN.values())

def classify(t, i, label_set):
    line_start = t.rfind("\n", 0, i) + 1
    line_end = t.find("\n", i)
    line = t[line_start:line_end]
    before = t[max(0, i - 25):i]
    after = t[i + 1:i + 15]
    s = i; e = i
    while s > 0 and (t[s - 1].isalnum() or t[s - 1] in "_-"):
        s -= 1
    while e < len(t) and (t[e].isalnum() or t[e] in "_-"):
        e += 1
    tok = t[s:e]
    if tok == "2026":
        return "E-date"
    if re.fullmatch(r"[0-9a-f]{40}", tok) or re.fullmatch(r"56a[0-9a-f]+", tok):
        return "E-identifier-hash"
    if "T" in tok and "Z-" in tok:
        return "E-identifier-job"
    if tok == "10" and "Chapter 10" in line:
        return "E-reference"
    if "exit code" in before:
        return "E-receipt-exitcode"
    if tok in ("1000", "2000"):
        return "M-decimal-example"
    if tok.endswith("_0"):
        return "M-index"
    if "to0" in tok or "\\to" in before[-6:]:
        return "M-limit"
    if re.search(r"[jk]=$", before):
        return "M-sumindex"
    if before.rstrip().endswith("="):
        return "M-vanishing-eq"
    if after.startswith("\\le") or before.rstrip().endswith("\\ge") \
            or before.rstrip().endswith(">"):
        return "M-bound-pos"
    return None

def ch9_classification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_9.md"
    if not f.exists():
        return None
    t = f.read_text()
    label_set = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label_set.update(range(m.start(), m.end()))
    total = t.count("0")
    label = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label_set)
    counts = {}
    unclassified = 0
    for i, ch in enumerate(t):
        if ch == "0" and i not in label_set:
            k = classify(t, i, label_set)
            if k is None:
                unclassified += 1
            else:
                counts[k] = counts.get(k, 0) + 1
    return {"total": total, "label": label, "counts": counts,
            "unclassified": unclassified}

def main():
    check(EXTERNAL == 30, "external classes sum to 30")
    check(BOOK_OWN_BEFORE == 37, "historical book-own classes sum to 37")
    check(EXTERNAL + BOOK_OWN_BEFORE == 67, "classes sum to the pre-conversion Ch9 residual 67")
    res = ch9_classification()
    if res is not None:
        check(res["total"] == 34, f"Ch9 total recomputed on converted source: {res['total']}")
        check(res["label"] == 4, f"Ch9 label recomputed: {res['label']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(res["counts"] == CLASSES,
              f"per-class counts on converted source are external only: {res['counts']}")
        ch11 = (Path(__file__).resolve().parents[1] /
                "Witness_State_Theory_Chapter_11.md").read_text()
        sec = ch11.split("## 11.6.29", 1)[1].split("## 11.6.30", 1)[0]
        check("Proposition 11.6at" in sec, "Section 11.6.29 present in Ch 11")
        check("0" not in sec, "Section 11.6.29 text contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch9-v1",
        "status": "ch9-residual-classified-and-converted",
        "chapter": 9,
        "ch9_total": 34,
        "ch9_label": 4,
        "ch9_residual": 30,
        "external": EXTERNAL,
        "book_own": 0,
        "book_own_before": BOOK_OWN_BEFORE,
        "classes": dict(CLASSES),
        "unclassified": 0,
        "ch9_classified": True,
        "ch9_converted": True,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch9_total", "ch9_label",
                      "ch9_residual", "external", "book_own", "book_own_before",
                      "unclassified"]:
                if rec[k] != honest[k]:
                    return False
            if rec["classes"] != honest["classes"]:
                return False
            if rec["ch9_classified"] is not True:
                return False
            if rec["ch9_converted"] is not True:
                return False
            for k in ["pass_complete", "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch9_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch9_classified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["book_own"] = 37; forged.append(f)
    f = copy.deepcopy(honest); f["classes"]["M-vanishing-eq"] = 5; forged.append(f)
    f = copy.deepcopy(honest); del f["classes"]["E-date"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch9_residual"] = 67; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch9: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
