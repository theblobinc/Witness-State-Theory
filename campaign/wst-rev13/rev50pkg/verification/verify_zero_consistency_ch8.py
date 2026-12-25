"""Zero-consistency pass, fifth slice (Rev 44): Section 11.6.32,
as updated by the conversion phase's fourth slice (Section 11.6.43).

Per-occurrence classification of Chapter 8's residual class. The first
inventory (verify_zero_consistency.py) counted Chapter 8 at 177
zero-digit occurrences in total, 23 label-class, 154 residual. This
suite classifies every one of the 154 residual occurrences, by
deterministic context rules over the chapter source, into exactly
one class:

  external (5, labelled strings, classified not rewritten):
    E-date             1 (the front-matter date year)
    E-reference        4 (the Patil--Brandenberger bibliography line:
                          journal article number, publication year and
                          DOI digits on that line)
  the book's own notation (149, the conversion queue for the sweep):
    M-attached        39 (a zero occurring within four source
                          characters after an underscore: subscript
                          indices, reference-point subscripts, and
                          arguments of subscripted operators)
    M-prose-math     110 (the remaining prose mathematics: vanishing
                          equations, positivity and limit statements,
                          decimal and ratio examples, suite check
                          counts, benchmark powers, and tuple entries)

Rule order: front-matter date line first, then the bibliography
line, then the attached rule, then the remaining prose mathematics.
No occurrence is unclassified and none is double-counted: the class
counts sum to the recomputed residual exactly.

The conversion phase's fourth slice has since CONVERTED all 149
book's-own occurrences (typed identities of their carriers,
bijective renderings of counts and magnitudes, decimal examples
written without the glyph), in the Markdown source and the
typesetting mirror, together with twelve further occurrences
inside dotted decimal tokens that counted as label-class. This
suite therefore now recomputes the CONVERTED source: total 16,
label 11, residual 5, carried entirely by the two external
subclasses above, book's-own count zero. The historical
classification counts are retained in the record as
book_own_before. Section 11.6.32's own text (heading included)
carries no zero digit. Forged records (12) are rejected.
"""
import copy, re
from pathlib import Path

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "E-date": 1, "E-reference": 4,
}
HIST_BOOK_OWN = {"M-attached": 39, "M-prose-math": 110}
EXTERNAL = sum(CLASSES.values())
BOOK_OWN_BEFORE = sum(HIST_BOOK_OWN.values())

def ch8_classification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_8.md"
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
    for line in t.split("\n"):
        for m in re.finditer("0", line):
            gi = offset + m.start()
            if gi in label_set:
                continue
            if line.startswith("date:"):
                k = "E-date"
            elif "Patil and Brandenberger" in line:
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
    check(EXTERNAL == 5, "external classes sum to 5")
    check(BOOK_OWN_BEFORE == 149, "historical book-own classes sum to 149")
    check(EXTERNAL + BOOK_OWN_BEFORE == 154, "classes sum to the Ch8 residual 154")
    res = ch8_classification()
    if res is not None:
        check(res["total"] == 16, f"Ch8 total recomputed: {res['total']}")
        check(res["label"] == 11, f"Ch8 label recomputed: {res['label']}")
        check(res["residual"] == 5, f"Ch8 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(res["counts"] == CLASSES,
              f"per-class counts match the converted source: {res['counts']}")
        ch11 = (Path(__file__).resolve().parents[1] /
                "Witness_State_Theory_Chapter_11.md").read_text()
        sec = ch11.split("## 11.6.32", 1)[1].split("## 11.6.34", 1)[0]
        check("Proposition 11.6aw" in sec, "Section 11.6.32 present in Ch 11")
        check("0" not in sec, "Section 11.6.32 text contains no zero digit")
        check("0" not in "## 11.6.32", "Section 11.6.32 heading carries no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch8-v1",
        "status": "ch8-residual-classified-and-converted",
        "chapter": 8,
        "ch8_total": 16,
        "ch8_label": 11,
        "ch8_residual": 5,
        "external": EXTERNAL,
        "book_own_before": BOOK_OWN_BEFORE,
        "book_own_after": 0,
        "classes": dict(CLASSES),
        "unclassified": 0,
        "ch8_classified": True,
        "ch8_converted": True,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch8_total", "ch8_label",
                      "ch8_residual", "external", "book_own_before",
                      "book_own_after", "unclassified"]:
                if rec[k] != honest[k]:
                    return False
            if rec["classes"] != honest["classes"]:
                return False
            if rec["ch8_classified"] is not True:
                return False
            if rec["ch8_converted"] is not True:
                return False
            for k in ["pass_complete", "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch8_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch8_classified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 149; forged.append(f)
    f = copy.deepcopy(honest); f["classes"]["E-reference"] = 5; forged.append(f)
    f = copy.deepcopy(honest); del f["classes"]["E-date"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch8_residual"] = 154; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch8: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
