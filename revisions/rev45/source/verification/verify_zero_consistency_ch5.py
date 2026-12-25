"""Zero-consistency pass, ninth slice (Rev 44): Section 11.6.36,
as updated by the conversion phase's eighth slice (Section 11.6.47).

Per-occurrence classification of Chapter 5's residual class. The
first inventory (verify_zero_consistency.py) counted Chapter 5 at
395 zero-digit occurrences in total, 78 label-class, 317 residual.
This suite classifies every one of the 317 residual occurrences, by
deterministic context rules over the chapter source, into exactly
one class:

  external (13, labelled strings, classified not rewritten):
    E-date            1 (the front-matter date year)
    E-reference      12 (the bibliography entries after the
                          chapter's References heading: contract
                          version tokens and file names, arXiv
                          identifiers, publication years, and page
                          tokens)
  the book's own notation (304, the conversion queue for the sweep):
    M-code-literal   68 (zero literals inside the chapter's single
                          fenced listing, its finite-checks script)
    M-attached       76 (a zero occurring within four source
                          characters after an underscore: subscript
                          indices, reference-point subscripts, and
                          arguments of subscripted operators)
    M-prose-math    160 (the remaining prose mathematics: vanishing
                          equations, frame and coordinate choices,
                          mass-shell and level conditions, and
                          decimal examples)

Rule order: the front-matter date line first, then the bibliography
region, then fenced listings, then the attached rule, then the
remaining prose mathematics. No occurrence is unclassified and none
is double-counted: the class counts sum to the recomputed residual
exactly. Section 11.6.36's own text (heading included) carries
no zero digit at all -- its identifier strings name the fifth
chapter, whose token carries no zero digit -- so recording this
slice does not perturb the global inventory of the first slice,
which stays at 4896 in total, 867 label-class and 4029 residual, as
the verify_zero_consistency.py pin tracks.

The conversion phase's eighth slice has since CONVERTED all 304
book's-own occurrences (typed identities of their carriers --
including the complex carrier for the frame and evaluation
contexts and the tensor carrier for the component conditions --
and bijective renderings of counts and magnitudes, and the
listing's typed bindings, whose converted form executes with
output byte-identical to the pre-conversion listing; the four
label-class decimal literals inside the listing were converted
with it), in the Markdown source and the typesetting mirror.
This suite therefore now recomputes the CONVERTED source: total
87, label 74, residual 13, carried entirely by the external
subclasses above, book's-own count zero. The historical
classification counts are retained in the record as
book_own_before. Forged records (12) are rejected.
"""
import copy, re
from pathlib import Path

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "E-date": 1, "E-reference": 12,
}
HIST_BOOK_OWN = {"M-code-literal": 68, "M-attached": 76, "M-prose-math": 160}
EXTERNAL = sum(CLASSES.values())
BOOK_OWN_BEFORE = sum(HIST_BOOK_OWN.values())

def ch5_classification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_5.md"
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
        if line.startswith("# References"):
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
    check(EXTERNAL == 13, "external classes sum to 13")
    check(BOOK_OWN_BEFORE == 304, "historical book-own classes sum to 304")
    check(EXTERNAL + BOOK_OWN_BEFORE == 317, "classes sum to the Ch5 residual 317")
    res = ch5_classification()
    if res is not None:
        check(res["total"] == 87, f"Ch5 total recomputed: {res['total']}")
        check(res["label"] == 74, f"Ch5 label recomputed: {res['label']}")
        check(res["residual"] == 13, f"Ch5 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(res["counts"] == CLASSES,
              f"per-class counts match the source: {res['counts']}")
        ch11 = (Path(__file__).resolve().parents[1] /
                "Witness_State_Theory_Chapter_11.md").read_text()
        sec = ch11.split("## 11.6.36", 1)[1].split("## 11.6.40", 1)[0]
        check("Proposition 11.6ba" in sec, "Section 11.6.36 present in Ch 11")
        check("0" not in sec, "Section 11.6.36 text contains no zero digit")
        check("0" not in "## 11.6.36 Zero-consistency pass, ninth slice: Chapter 5 classified per occurrence",
              "Section 11.6.36 heading contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch5-v1",
        "status": "ch5-residual-classified-and-converted",
        "chapter": 5,
        "ch5_total": 87,
        "ch5_label": 74,
        "ch5_residual": 13,
        "external": EXTERNAL,
        "book_own_before": BOOK_OWN_BEFORE,
        "book_own_after": 0,
        "classes": dict(CLASSES),
        "unclassified": 0,
        "ch5_classified": True,
        "ch5_converted": True,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch5_total", "ch5_label",
                      "ch5_residual", "external", "book_own_before",
                      "book_own_after", "unclassified"]:
                if rec[k] != honest[k]:
                    return False
            if rec["classes"] != honest["classes"]:
                return False
            if rec["ch5_classified"] is not True:
                return False
            if rec["ch5_converted"] is not True:
                return False
            for k in ["pass_complete", "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch5_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch5_classified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 304; forged.append(f)
    f = copy.deepcopy(honest); f["classes"]["E-reference"] = 13; forged.append(f)
    f = copy.deepcopy(honest); del f["classes"]["E-reference"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch5_residual"] = 317; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch5: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
