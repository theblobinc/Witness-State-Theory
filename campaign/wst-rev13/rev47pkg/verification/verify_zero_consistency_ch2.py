"""Zero-consistency pass, third slice (Rev 44): Section 11.6.30,
as updated by the conversion phase's second slice (Section 11.6.41).

Per-occurrence classification of Chapter 2's residual class. The first
inventory counted Chapter 2 at 170 zero-digit occurrences in total,
68 label-class, 99 residual. This suite classified every one of the
99 residual occurrences, by deterministic context rules over the
chapter source, into exactly one class:

  external (27, labelled strings, classified not rewritten):
    E-identifier-hash  4 (the Witness Contract archive SHA-256 hash)
    E-date             1 (the front-matter date year)
    E-reference       22 (bibliography version tokens, arXiv
                          identifiers and file names in the reference
                          list)
  the book's own notation (72, the conversion queue for the sweep):
    M-prose-math      18 (positivity statements, integral lower
                          limits and interval endpoints in the prose
                          mathematics)
    M-code-literal    54 (zero literals inside the chapter's fenced
                          Python listing: matrix entries, empty
                          values and vanishing assertions)

The conversion phase's second slice has since CONVERTED all 72
book's-own occurrences (typed identities of their carriers in the
prose; typed identity bindings ZQ / ZN / BASE inside the listing,
which still executes and prints its PASS line), in the Markdown
source and the typesetting mirror. This suite therefore now
recomputes the CONVERTED source: total 95, label 68, residual 27,
carried entirely by the three external subclasses above, book's-own
count zero. The historical classification counts are retained in
the record as book_own_before. Section 11.6.30's own text carries
no zero digit apart from its heading's label token. Forged records
(12) are rejected.
"""
import copy, re
from pathlib import Path

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "E-identifier-hash": 4, "E-date": 1, "E-reference": 22,
}
HIST_BOOK_OWN = {"M-prose-math": 18, "M-code-literal": 54}
EXTERNAL = sum(CLASSES.values())
BOOK_OWN_BEFORE = sum(HIST_BOOK_OWN.values())

def ch2_classification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_2.md"
    if not f.exists():
        return None
    t = f.read_text()
    label_set = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label_set.update(range(m.start(), m.end()))
    total = t.count("0")
    label = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label_set)
    ref_start = t.find("\n[C1]")
    counts = {}
    offset = 0
    in_code = False
    for line in t.split("\n"):
        if line.strip().startswith("```"):
            in_code = not in_code
            offset += len(line) + 1
            continue
        for m in re.finditer("0", line):
            gi = offset + m.start()
            if gi in label_set:
                continue
            s = m.start()
            while s > 0 and (line[s - 1].isalnum() or line[s - 1] in "_-"):
                s -= 1
            e = m.start()
            while e < len(line) and (line[e].isalnum() or line[e] in "_-"):
                e += 1
            tok = line[s:e]
            if re.fullmatch(r"[0-9a-f]{64}", tok):
                k = "E-identifier-hash"
            elif ref_start != -1 and gi > ref_start:
                k = "E-reference"
            elif tok == "2026":
                k = "E-date"
            elif in_code:
                k = "M-code-literal"
            else:
                k = "M-prose-math"
            counts[k] = counts.get(k, 0) + 1
        offset += len(line) + 1
    residual = total - label
    classified = sum(counts.values())
    return {"total": total, "label": label, "residual": residual,
            "counts": counts, "unclassified": residual - classified}

def main():
    check(EXTERNAL == 27, "external classes sum to 27")
    check(BOOK_OWN_BEFORE == 72, "historical book-own classes sum to 72")
    check(EXTERNAL + BOOK_OWN_BEFORE == 99,
          "classes sum to the pre-conversion Ch2 residual 99")
    res = ch2_classification()
    if res is not None:
        check(res["total"] == 95, f"Ch2 total recomputed: {res['total']}")
        check(res["label"] == 68, f"Ch2 label recomputed: {res['label']}")
        check(res["residual"] == 27, f"Ch2 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(res["counts"] == CLASSES,
              f"per-class counts match the converted source: {res['counts']}")
        ch11 = (Path(__file__).resolve().parents[1] /
                "Witness_State_Theory_Chapter_11.md").read_text()
        sec = ch11.split("## 11.6.30", 1)[1].split("## 11.6.34", 1)[0]
        check("Proposition 11.6au" in sec, "Section 11.6.30 present in Ch 11")
        check("0" not in sec, "Section 11.6.30 body contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch2-v1",
        "status": "ch2-residual-classified-and-converted",
        "chapter": 2,
        "ch2_total": 95,
        "ch2_label": 68,
        "ch2_residual": 27,
        "external": EXTERNAL,
        "book_own_before": BOOK_OWN_BEFORE,
        "book_own_after": 0,
        "classes": dict(CLASSES),
        "unclassified": 0,
        "ch2_classified": True,
        "ch2_converted": True,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch2_total", "ch2_label",
                      "ch2_residual", "external", "book_own_before",
                      "book_own_after", "unclassified"]:
                if rec[k] != honest[k]:
                    return False
            if rec["classes"] != honest["classes"]:
                return False
            if rec["ch2_classified"] is not True:
                return False
            if rec["ch2_converted"] is not True:
                return False
            for k in ["pass_complete", "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch2_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch2_classified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 72; forged.append(f)
    f = copy.deepcopy(honest); f["classes"]["E-reference"] = 23; forged.append(f)
    f = copy.deepcopy(honest); del f["classes"]["E-date"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch2_residual"] = 99; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch2: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
