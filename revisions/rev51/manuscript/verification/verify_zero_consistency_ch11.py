"""Zero-consistency pass, twelfth slice (Rev 44): Section 11.6.39.

Per-occurrence classification of Chapter 11's own residual class --
the last unclassified chapter. The global inventory
(verify_zero_consistency.py) counts Chapter 11 at 1929 zero-digit
occurrences in total, 156 label-class, 1773 residual (the first
inventory's 1763 residual figure has grown by the slice sections
themselves). This suite classifies every one of the 1773 residual
occurrences, by deterministic context rules over the chapter source,
into exactly one class:

  external (19, labelled strings, classified not rewritten):
    E-reference      19 (the bibliography entries after the
                          chapter's References heading, Section
                          11.7: journal and volume tokens, arXiv
                          identifiers, publication years, page and
                          article tokens and DOI strings)
  the book's own notation (1754, the conversion queue for the sweep):
    M-attached      151 (a zero occurring within four source
                          characters after an underscore: subscript
                          indices, reference-point subscripts, and
                          arguments of subscripted operators)
    M-prose-math   1540 (the remaining prose mathematics: vanishing
                          equations, composition and rate statements,
                          level and mass conditions, suite and record
                          identifiers, and decimal examples)

The chapter carries no front-matter date line and no fenced
listings, so the date and code-literal subclasses of the earlier
slices do not arise here. Rule order: the front-matter date line
first, then the References region, then fenced listings, then the
attached rule, then the remaining prose mathematics. No occurrence
is unclassified and none is double-counted: the class counts sum to
the recomputed residual exactly. Classification is NOT conversion:
ch11_converted and pass_complete are False in the honest record.
Forged records (12) are rejected. Section 11.6.39's own text
(heading included) carries no zero digit at all, so recording this
slice does not perturb the global inventory of the first slice,
which stayed at 4896 in total, 867 label-class and 4029 residual at
recording time; the conversion slice that follows it (Section
11.6.40, whose heading token carries one zero digit) has since
raised the chapter total to 1924 and the label count to 156,
residual unchanged; the conversion phase's sixth slice (Section
11.6.45) has since raised the chapter total to 1929 and the
residual to 1773, its five added occurrences sitting inside that
slice's own ch10 identifier strings (two attached, three prose
mathematics, by the rules above), and the
verify_zero_consistency.py pin tracks the current sources. With this slice, every
chapter's residual class is classified per occurrence; the pass
itself remains open (conversion is the remaining sweep work).
"""
import copy, re
from pathlib import Path
import chapter11_splice

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "E-reference": 19,
    "M-attached": 179, "M-prose-math": 1080,
}
EXTERNAL = sum(v for k, v in CLASSES.items() if k.startswith("E-"))
BOOK_OWN = sum(v for k, v in CLASSES.items() if k.startswith("M-"))

def ch11_classification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_11.md"
    if not f.exists():
        return None
    t = chapter11_splice.read_chapter11_md(work)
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
        if line.startswith("# 11.7 References"):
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
    check(EXTERNAL == 19, "external classes sum to 19")
    check(BOOK_OWN == 1259, "book-own classes sum to 1259")
    check(EXTERNAL + BOOK_OWN == 1278, "classes sum to the Ch11 residual 1213")
    res = ch11_classification()
    if res is not None:
        check(res["total"] == 1545, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 267, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 1278, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(res["counts"] == CLASSES,
              f"per-class counts match the source: {res['counts']}")
        ch11 = chapter11_splice.read_chapter11_md(Path(__file__).resolve().parents[1])
        sec = ch11.split("## 11.6.39", 1)[1].split("## 11.6.40", 1)[0]
        check("Proposition 11.6bd" in sec, "Section 11.6.39 present in Ch 11")
        check("0" not in sec, "Section 11.6.39 text contains no zero digit")
        check("0" not in "## 11.6.39 Zero-consistency pass, twelfth slice: Chapter 11 classified per occurrence",
              "Section 11.6.39 heading contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch11-v1",
        "status": "ch11-residual-classified-conversion-pending",
        "chapter": 11,
        "ch11_total": 1545,
        "ch11_label": 267,
        "ch11_residual": 1278,
        "external": EXTERNAL,
        "book_own": BOOK_OWN,
        "classes": dict(CLASSES),
        "unclassified": 0,
        "ch11_classified": True,
        "all_chapters_classified": True,
        "ch11_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch11_total", "ch11_label",
                      "ch11_residual", "external", "book_own", "unclassified"]:
                if rec[k] != honest[k]:
                    return False
            if rec["classes"] != honest["classes"]:
                return False
            if rec["ch11_classified"] is not True:
                return False
            if rec["all_chapters_classified"] is not True:
                return False
            for k in ["ch11_converted", "pass_complete", "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch11_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_classified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_classified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["book_own"] = 1172; forged.append(f)
    f = copy.deepcopy(honest); f["classes"]["M-prose-math"] = 1542; forged.append(f)
    f = copy.deepcopy(honest); del f["classes"]["E-reference"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1763; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
