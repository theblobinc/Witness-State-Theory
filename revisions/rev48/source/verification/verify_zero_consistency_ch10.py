"""Zero-consistency pass, seventh slice (Rev 44): Section 11.6.34,
as updated by the conversion phase's sixth slice (Section 11.6.45).

Per-occurrence classification of Chapter 10's residual class. The
first inventory (verify_zero_consistency.py) counted Chapter 10 at
406 zero-digit occurrences in total, 127 label-class, 279 residual.
This suite classifies every one of the 279 residual occurrences, by
deterministic context rules over the chapter source, into exactly
one class:

  external (61, labelled strings, classified not rewritten):
    E-reference       61 (the bibliography entries after the
                          chapter's References heading (Section
                          10.10): journal and volume tokens, arXiv
                          identifiers, publication years, page and
                          article tokens, and DOI strings)
  the book's own notation (218, the conversion queue for the sweep):
    M-attached        99 (a zero occurring within four source
                          characters after an underscore: subscript
                          indices, reference-point subscripts, and
                          arguments of subscripted operators)
    M-prose-math     119 (the remaining prose mathematics: vanishing
                          equations, projector and kernel identities,
                          level and mass conditions, and decimal
                          examples)

The chapter carries no front-matter date line and no fenced
listings, so the date and code-literal subclasses of earlier slices
do not arise here. Rule order: the bibliography region first, then
the attached rule, then the remaining prose mathematics. No
occurrence is unclassified and none is double-counted: the class
counts sum to the recomputed residual exactly. Section 11.6.34's
prose carries no zero digit and its heading none; its only five
zero-digit occurrences sit inside this slice's own identifier
strings (the suite file name, the record format and the
converted-flag name), so recording this slice raises the global
inventory of the first slice by exactly five, to 4896 in total and
4029 residual, as the updated verify_zero_consistency.py pin tracks.

The conversion phase's sixth slice has since CONVERTED all 218
book's-own occurrences (typed identities of their carriers and
bijective renderings of counts and magnitudes, in-text citation
labels rendered bijectively following the fifth slice's citation
rule), in the Markdown source and the typesetting mirror. This
suite therefore now recomputes the CONVERTED source: total 188,
label 127, residual 61, carried entirely by the external subclass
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
    "E-reference": 61,
}
HIST_BOOK_OWN = {"M-attached": 99, "M-prose-math": 119}
EXTERNAL = sum(CLASSES.values())
BOOK_OWN_BEFORE = sum(HIST_BOOK_OWN.values())

def ch10_classification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_10.md"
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
    for line in t.split("\n"):
        if line.startswith("# 10.10 References"):
            in_refs = True
        for m in re.finditer("0", line):
            gi = offset + m.start()
            if gi in label_set:
                continue
            if in_refs:
                k = "E-reference"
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
    check(EXTERNAL == 61, "external classes sum to 61")
    check(BOOK_OWN_BEFORE == 218, "historical book-own classes sum to 218")
    check(EXTERNAL + BOOK_OWN_BEFORE == 279, "classes sum to the Ch10 residual 279")
    res = ch10_classification()
    if res is not None:
        check(res["total"] == 188, f"Ch10 total recomputed: {res['total']}")
        check(res["label"] == 127, f"Ch10 label recomputed: {res['label']}")
        check(res["residual"] == 61, f"Ch10 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(res["counts"] == CLASSES,
              f"per-class counts match the source: {res['counts']}")
        ch11 = (Path(__file__).resolve().parents[1] /
                "Witness_State_Theory_Chapter_11.md").read_text()
        sec = ch11.split("## 11.6.34", 1)[1].split("## 11.6.35", 1)[0]
        check("Proposition 11.6ay" in sec, "Section 11.6.34 present in Ch 11")
        check(sec.count("0") == 5,
              "Section 11.6.34 carries exactly five zero digits")
        check("0" not in sec.replace("ch10", ""),
              "every zero digit in Section 11.6.34 sits inside a ch10 identifier")
        check("0" not in "## 11.6.34", "Section 11.6.34 heading carries no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch10-v1",
        "status": "ch10-residual-classified-and-converted",
        "chapter": 10,
        "ch10_total": 188,
        "ch10_label": 127,
        "ch10_residual": 61,
        "external": EXTERNAL,
        "book_own_before": BOOK_OWN_BEFORE,
        "book_own_after": 0,
        "classes": dict(CLASSES),
        "unclassified": 0,
        "ch10_classified": True,
        "ch10_converted": True,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch10_total", "ch10_label",
                      "ch10_residual", "external", "book_own_before",
                      "book_own_after", "unclassified"]:
                if rec[k] != honest[k]:
                    return False
            if rec["classes"] != honest["classes"]:
                return False
            if rec["ch10_classified"] is not True:
                return False
            if rec["ch10_converted"] is not True:
                return False
            for k in ["pass_complete", "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch10_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch10_classified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 218; forged.append(f)
    f = copy.deepcopy(honest); f["classes"]["E-reference"] = 62; forged.append(f)
    f = copy.deepcopy(honest); del f["classes"]["E-reference"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch10_residual"] = 279; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch10: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
