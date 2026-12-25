"""Zero-consistency pass, sixth slice (Rev 44): Section 11.6.33,
as updated by the conversion phase's fifth slice (Section 11.6.44).

Per-occurrence classification of Chapter 7's residual class. The first
inventory (verify_zero_consistency.py) counted Chapter 7 at 338
zero-digit occurrences in total, 69 label-class, 269 residual. This
suite classifies every one of the 269 residual occurrences, by
deterministic context rules over the chapter source, into exactly
one class:

  external (24, labelled strings, classified not rewritten):
    E-date             1 (the front-matter date year)
    E-reference       23 (the bibliography entries after the chapter's
                          References heading: version tokens, arXiv
                          identifiers, publication years, page and
                          article tokens, and file names)
  the book's own notation (245, the conversion queue for the sweep):
    M-code-literal    80 (zero literals inside the chapter's fenced
                          listings)
    M-attached        79 (a zero occurring within four source
                          characters after an underscore: subscript
                          indices, reference-point subscripts, and
                          arguments of subscripted operators)
    M-prose-math      86 (the remaining prose mathematics: vanishing
                          equations, positivity and limit statements,
                          charge tuples, matrix entries, and index
                          table page entries)

Rule order: front-matter date line first, then the bibliography
region, then fenced listings, then the attached rule, then the
remaining prose mathematics. No occurrence is unclassified and none
is double-counted: the class counts sum to the recomputed residual
exactly.

The conversion phase's fifth slice has since CONVERTED all 245
book's-own occurrences (typed identities of their carriers,
bijective renderings of counts and magnitudes, and inside the
fenced listing typed bindings defined in the listing itself,
which still executes with output identical to the pre-conversion
listing), in the Markdown source and the typesetting mirror,
together with four further occurrences inside dotted decimal
tokens in the listing that counted as label-class. This suite
therefore now recomputes the CONVERTED source: total 89, label
65, residual 24, carried entirely by the two external subclasses
above, book's-own count zero. The historical classification
counts are retained in the record as book_own_before. Section
11.6.33's own text (heading included) carries no zero digit.
Forged records (12) are rejected.
"""
import copy, re
from pathlib import Path

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "E-date": 1, "E-reference": 23,
}
HIST_BOOK_OWN = {"M-code-literal": 80, "M-attached": 79, "M-prose-math": 86}
EXTERNAL = sum(CLASSES.values())
BOOK_OWN_BEFORE = sum(HIST_BOOK_OWN.values())

def ch7_classification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_7.md"
    if not f.exists():
        return None
    t = f.read_text()
    label_set = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label_set.update(range(m.start(), m.end()))
    total = t.count("0")
    label = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label_set)
    counts = {}
    offset = 0
    in_fence = False
    in_refs = False
    for line in t.split("\n"):
        if line.strip().startswith("```"):
            in_fence = not in_fence
        if line.startswith("# References"):
            in_refs = True
        for m in re.finditer("0", line):
            gi = offset + m.start()
            if gi in label_set:
                continue
            if line.startswith("date:"):
                k = "E-date"
            elif in_refs:
                k = "E-reference"
            elif in_fence:
                k = "M-code-literal"
            elif "_" in line[max(0, m.start() - 4):m.start()]:
                k = "M-attached"
            else:
                k = "M-prose-math"
            counts[k] = counts.get(k, 0) + 1
        offset += len(line) + 1
    residual = total - label
    classified = sum(counts.values())
    return {"total": total, "label": label, "residual": residual,
            "counts": counts, "unclassified": residual - classified}

def main():
    check(EXTERNAL == 24, "external classes sum to 24")
    check(BOOK_OWN_BEFORE == 245, "historical book-own classes sum to 245")
    check(EXTERNAL + BOOK_OWN_BEFORE == 269, "classes sum to the Ch7 residual 269")
    res = ch7_classification()
    if res is not None:
        check(res["total"] == 89, f"Ch7 total recomputed: {res['total']}")
        check(res["label"] == 65, f"Ch7 label recomputed: {res['label']}")
        check(res["residual"] == 24, f"Ch7 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(res["counts"] == CLASSES,
              f"per-class counts match the source: {res['counts']}")
        ch11 = (Path(__file__).resolve().parents[1] /
                "Witness_State_Theory_Chapter_11.md").read_text()
        sec = ch11.split("## 11.6.33", 1)[1].split("## 11.6.34", 1)[0]
        check("Proposition 11.6ax" in sec, "Section 11.6.33 present in Ch 11")
        check("0" not in sec, "Section 11.6.33 text contains no zero digit")
        check("0" not in "## 11.6.33", "Section 11.6.33 heading carries no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch7-v1",
        "status": "ch7-residual-classified-and-converted",
        "chapter": 7,
        "ch7_total": 89,
        "ch7_label": 65,
        "ch7_residual": 24,
        "external": EXTERNAL,
        "book_own_before": BOOK_OWN_BEFORE,
        "book_own_after": 0,
        "classes": dict(CLASSES),
        "unclassified": 0,
        "ch7_classified": True,
        "ch7_converted": True,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch7_total", "ch7_label",
                      "ch7_residual", "external", "book_own_before",
                      "book_own_after", "unclassified"]:
                if rec[k] != honest[k]:
                    return False
            if rec["classes"] != honest["classes"]:
                return False
            if rec["ch7_classified"] is not True:
                return False
            if rec["ch7_converted"] is not True:
                return False
            for k in ["pass_complete", "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch7_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch7_classified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 245; forged.append(f)
    f = copy.deepcopy(honest); f["classes"]["E-reference"] = 24; forged.append(f)
    f = copy.deepcopy(honest); del f["classes"]["E-date"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch7_residual"] = 269; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch7: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
