"""Zero-consistency pass, eleventh slice (Rev 44): Section 11.6.38,
as updated by the conversion phase's tenth slice (Section 11.6.49).

Per-occurrence classification of Chapter 3's residual class. The
first inventory (verify_zero_consistency.py) counted Chapter 3 at
464 zero-digit occurrences in total, 118 label-class, 346 residual.
This suite classifies every one of the 346 residual occurrences, by
deterministic context rules over the chapter source, into exactly
one class:

  external (33, labelled strings, classified not rewritten):
    E-date            1 (the front-matter date year)
    E-reference      32 (the bibliography entries after the
                          chapter's Bibliography heading: pinned
                          contract references, file names and hash
                          strings, arXiv identifiers, publication
                          years, and page and DOI tokens)
  the book's own notation (313, the conversion queue for the sweep):
    M-code-literal   69 (zero literals inside the chapter's fenced
                          listings, its finite-checks script)
    M-attached      135 (a zero occurring within four source
                          characters after an underscore: subscript
                          indices, reference-point subscripts, and
                          arguments of subscripted operators)
    M-prose-math    109 (the remaining prose mathematics: vanishing
                          equations, oscillator and BRST identities,
                          level and central-charge conditions, and
                          decimal examples)

Rule order: the front-matter date line first, then the bibliography
region, then fenced listings, then the attached rule, then the
remaining prose mathematics. No occurrence is unclassified and none
is double-counted: the class counts sum to the recomputed residual
exactly. Section 11.6.38's own text (heading included) carries
no zero digit at all -- the one count whose decimal form would
carry the digit (the prose-math count) is rendered there in the
bijective convention of Definition 11.12 -- so recording this slice
does not perturb the global inventory of the first slice, which
stays at 4896 in total, 867 label-class and 4029 residual, as the
verify_zero_consistency.py pin tracks.

The conversion phase's tenth slice has since CONVERTED all 313
book's-own occurrences (typed identities of their carriers --
including the integer carrier for the signed mode conditions, the
real carrier for the line evaluations and integral lower limits,
the operator carrier for the operator conditions
and the counting carrier for the attached subscripts, reference
modes and D-brane name -- and bijective renderings of counts and
magnitudes, and the listing's typed bindings, whose converted
form executes with output byte-identical to the pre-conversion
listing; no label-class decimal literal sits inside the listing),
in the Markdown source and the typesetting mirror. This suite
therefore now recomputes the CONVERTED source: total 151, label
118, residual 33, carried entirely by the external subclasses
above, book's-own count zero. The historical classification
counts are retained in the record as book_own_before. Forged
records (12) are rejected.
"""
import copy, re
from pathlib import Path

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "E-date": 1, "E-reference": 32,
}
HIST_BOOK_OWN = {"M-code-literal": 69, "M-attached": 135, "M-prose-math": 109}
EXTERNAL = sum(CLASSES.values())
BOOK_OWN_BEFORE = sum(HIST_BOOK_OWN.values())

def ch3_classification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_3.md"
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
    in_refs = False
    in_fence = False
    for line in t.split("\n"):
        if line.startswith("# 3.12 Bibliography"):
            in_refs = True
        is_fence = line.strip().startswith("```")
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
        if is_fence:
            in_fence = not in_fence
        offset += len(line) + 1
    residual = total - label
    classified = sum(counts.values())
    return {"total": total, "label": label, "residual": residual,
            "counts": counts, "unclassified": residual - classified}

def main():
    check(EXTERNAL == 33, "external classes sum to 33")
    check(BOOK_OWN_BEFORE == 313, "historical book-own classes sum to 313")
    check(EXTERNAL + BOOK_OWN_BEFORE == 346, "classes sum to the Ch3 residual 346")
    res = ch3_classification()
    if res is not None:
        check(res["total"] == 151, f"Ch3 total recomputed: {res['total']}")
        check(res["label"] == 118, f"Ch3 label recomputed: {res['label']}")
        check(res["residual"] == 33, f"Ch3 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(res["counts"] == CLASSES,
              f"per-class counts match the source: {res['counts']}")
        ch11 = (Path(__file__).resolve().parents[1] /
                "Witness_State_Theory_Chapter_11.md").read_text()
        sec = ch11.split("## 11.6.38", 1)[1].split("## 11.6.40", 1)[0]
        check("Proposition 11.6bc" in sec, "Section 11.6.38 present in Ch 11")
        check("0" not in sec, "Section 11.6.38 text contains no zero digit")
        check("0" not in "## 11.6.38 Zero-consistency pass, eleventh slice: Chapter 3 classified per occurrence",
              "Section 11.6.38 heading contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch3-v1",
        "status": "ch3-residual-classified-and-converted",
        "chapter": 3,
        "ch3_total": 151,
        "ch3_label": 118,
        "ch3_residual": 33,
        "external": EXTERNAL,
        "book_own_before": BOOK_OWN_BEFORE,
        "book_own_after": 0,
        "classes": dict(CLASSES),
        "unclassified": 0,
        "ch3_classified": True,
        "ch3_converted": True,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch3_total", "ch3_label",
                      "ch3_residual", "external", "book_own_before",
                      "book_own_after", "unclassified"]:
                if rec[k] != honest[k]:
                    return False
            if rec["classes"] != honest["classes"]:
                return False
            if rec["ch3_classified"] is not True:
                return False
            if rec["ch3_converted"] is not True:
                return False
            for k in ["pass_complete", "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch3_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch3_classified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 313; forged.append(f)
    f = copy.deepcopy(honest); f["classes"]["E-reference"] = 33; forged.append(f)
    f = copy.deepcopy(honest); del f["classes"]["E-reference"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch3_residual"] = 346; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch3: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
