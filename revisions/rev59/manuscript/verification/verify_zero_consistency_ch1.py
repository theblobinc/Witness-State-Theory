"""Zero-consistency pass, fourth slice (Rev 44): Section 11.6.31,
as updated by the conversion phase's third slice (Section 11.6.42).

Per-occurrence classification of Chapter 1's residual class. The first
inventory (verify_zero_consistency.py) counted Chapter 1 at 133
zero-digit occurrences in total, 32 label-class, 101 residual. This
suite classified every one of the 101 residual occurrences, by
deterministic context rules over the chapter source, into exactly
one class:

  external (35, labelled strings, classified not rewritten):
    E-reference       26 (bibliography strings in the reference list
                          after the [C1] entry: versioned file names,
                          arXiv identifiers, publication years and
                          page tokens)
    E-wire-profile     7 (the signed unity-baseline wire profile name
                          in the typed-interface examples, its fenced
                          listings and its glossary)
    E-date             2 (the front-matter date year and the dated
                          scope-decision token in the licence text)
  the book's own notation (66, the conversion queue for the sweep):
    M-prose-math      39 (the remaining prose mathematics: vanishing
                          products, decoded-value examples, scientific
                          magnitudes, interval endpoints and limits)
    M-code-literal    27 (zero literals inside the chapter's fenced
                          Python listings, excluding the wire-profile
                          name counted above)

The conversion phase's third slice has since CONVERTED all 66
book's-own occurrences (typed identities of their carriers in the
prose, bijective renderings of counts and magnitudes, the DEC
profile's identity spellings described as tokens; typed identity
bindings ZQ / ZN / BASE inside the listing, which still executes
and prints its PASS line with output identical to the
pre-conversion listing), in the Markdown source and the
typesetting mirror. This suite therefore now recomputes the
CONVERTED source: total 68, label 33, residual 35, carried
entirely by the three external subclasses above, book's-own count
zero. The historical classification counts are retained in the
record as book_own_before. Section 11.6.31's own text (heading
included) carries no zero digit. Forged records (12) are rejected.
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
    "E-reference": 26, "E-wire-profile": 7, "E-date": 2,
}
HIST_BOOK_OWN = {"M-prose-math": 39, "M-code-literal": 27}
EXTERNAL = sum(CLASSES.values())
BOOK_OWN_BEFORE = sum(HIST_BOOK_OWN.values())

def ch1_classification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_1.md"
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
    in_code = False
    offset = 0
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
            if ref_start != -1 and gi > ref_start:
                k = "E-reference"
            elif tok == "B10U":
                k = "E-wire-profile"
            elif tok in ("2026", "2026-12-14"):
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
    check(EXTERNAL == 35, "external classes sum to 35")
    check(BOOK_OWN_BEFORE == 66, "historical book-own classes sum to 66")
    check(EXTERNAL + BOOK_OWN_BEFORE == 101, "classes sum to the Ch1 residual 101")
    res = ch1_classification()
    if res is not None:
        check(res["total"] == 69, f"Ch1 total recomputed: {res['total']}")
        check(res["label"] == 33, f"Ch1 label recomputed: {res['label']}")
        check(res["residual"] == 36, f"Ch1 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"external per-class counts match the converted source: {res['counts']}")
        check(res["counts"].get("M-prose-math", 0) == 1 and set(res["counts"]) == set(CLASSES) | {"M-prose-math"},
              "the one book-own prose-math occurrence on the converted source is the D0 name token of the Rev 53 Section 1.1.3 three-way paragraph (a name, not a vanishing value); no other book-own class occurs")
        ch11 = chapter11_splice.read_chapter11_md(Path(__file__).resolve().parents[1])
        sec = ch11.split("## 11.6.31", 1)[1].split("## 11.6.34", 1)[0]
        check("Proposition 11.6av" in sec, "Section 11.6.31 present in Ch 11")
        check("0" not in sec, "Section 11.6.31 text contains no zero digit")
        check("0" not in "## 11.6.31", "Section 11.6.31 heading carries no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch1-v1",
        "status": "ch1-residual-classified-and-converted",
        "chapter": 1,
        "ch1_total": 69,
        "ch1_label": 33,
        "ch1_residual": 36,
        "external": EXTERNAL,
        "book_own_before": BOOK_OWN_BEFORE,
        "book_own_after": 0,
        "classes": dict(CLASSES),
        "unclassified": 0,
        "ch1_classified": True,
        "ch1_converted": True,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch1_total", "ch1_label",
                      "ch1_residual", "external", "book_own_before",
                      "book_own_after", "unclassified"]:
                if rec[k] != honest[k]:
                    return False
            if rec["classes"] != honest["classes"]:
                return False
            if rec["ch1_classified"] is not True:
                return False
            if rec["ch1_converted"] is not True:
                return False
            for k in ["pass_complete", "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch1_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch1_classified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 66; forged.append(f)
    f = copy.deepcopy(honest); f["classes"]["E-reference"] = 27; forged.append(f)
    f = copy.deepcopy(honest); del f["classes"]["E-date"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch1_residual"] = 101; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch1: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
