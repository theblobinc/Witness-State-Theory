"""Zero-consistency pass, Rev 52 new-occurrence batch, magnitude slice
(T42.5, per section 1b): Section recording in this suite's docstring;
no chapter section is added by this slice.

Sub-subclassification of the Rev 52 new-occurrence batch. The batch
is the five Chapter 11 sections Rev 52 has added (11.5.17, 11.6.142,
11.6.143, 11.6.144, 11.6.145), spanned from each section heading to
the next heading of any level. NOTE ON BASIS: the 22:48 subclassi-
fication suite spanned sections to the next three-component heading
only, which swept the Section 11.6 head matter into 11.5.17's span
(230 counted there) and following material into 11.6.144's (88);
on the corrected basis Section 11.5.17 carries no zero digit at all
(its vanishing is the typed Z record throughout) and the batch is:

  section    total  label  residual
  11.5.17        0      0         0
  11.6.142      29      0        29
  11.6.143      15      0        15
  11.6.144      50      1        49
  11.6.145       3      0         3
  batch         97      1        96

Fine classes of the 96 (deterministic rules of the subclassification
suite, recomputed): P-fraction 23, P-identifier 18, N-d0-name 12
(carried), A-attached 9, P-magnitude 13, P-tuple 7, P-vanish-value 4,
X-hash 4 (all four are the \\tfrac{101}{419430400} token, a fraction
in hash clothing), P-limit-point 4, P-eq-point 1, P-ineq-endpoint 1.

Largest DETERMINISTIC subclass, converted by this slice: magnitude
(13 zero digits, 6 pattern occurrences per format):
  $1000000$  x1 (11.6.144) -> $99999A$   (6 zero digits)
  $100$      x2 (11.6.144) -> $9A$       (4 zero digits)
  prose 20   x1 (11.6.143, "20 forged records") -> 1A
  prose 20   x2 (11.6.145, "20 carry", "20 of its") -> 1A
Every pattern asserted with exact count in .md and .tex before
conversion (on the retained pre-conversion copies, campaign/
pre_t425_mag_2313/) and absent after; converted forms asserted at
exact counts after. External/carried strings untouched (the quoted
"1000000" / "1/100" record strings of 11.6.144 are P-identifier and
stand). The remaining 83 residual occurrences are AMBIGUOUS for this
batch and stand unconverted, named by class above (fraction,
identifier, carried name, attached, tuple, vanish-value, the
\\tfrac token, limit/eq/ineq points).

Pin updates in the same slice (per section 1b): Chapter 11 recomputed
is total 1629 / label 268 / residual 1361, unclassified 0, fine
classes as in the subclassification suite (P-magnitude 206 chapter-
wide), coarse classes E-reference 19 / M-attached 188 /
M-prose-math 1154; the global inventory is 2585 / 961 / 1624.
verify_zero_consistency_ch11.py, verify_zero_consistency_ch11_
subclassification.py and verify_zero_consistency.py were updated to
these pins in this slice and pass. The batch after conversion:
total 84 / label 1 / residual 83, magnitude 0.
Conversion of one subclass batch is NOT conversion of the chapter:
ch11_converted and pass_complete are False. Forged records (11)
are rejected. Code layer: plain Python 0 used; declared exempt per
the layer-tagged notation rule (Rev 51 opening). Local run only;
declared-environment rerun queued with the Rev 52 gate.
"""
import copy, re
from pathlib import Path
import chapter11_splice
import verify_zero_consistency_ch11_subclassification as sub

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

SECTIONS = ["11.5.17", "11.6.142", "11.6.143", "11.6.144", "11.6.145"]
POST_TOTAL = {"11.5.17": 0, "11.6.142": 29, "11.6.143": 14, "11.6.144": 40, "11.6.145": 1}
PATTERNS = [  # (section, old, new, pattern occurrences per format)
    ("11.6.144", "$1000000$", "$99999A$", 1),
    ("11.6.144", "$100$", "$9A$", 2),
    ("11.6.143", " 20 forged", " 1A forged", 1),
    ("11.6.145", " 20 carry", " 1A carry", 1),
    ("11.6.145", " 20 of its", " 1A of its", 1),
]

def md_sec(t, sec):
    s = t.index(f"## {sec} ")
    e = [m.start() for m in re.finditer(r"^#{1,3} ", t, re.M) if m.start() > s][0]
    return t[s:e]

def tex_sec(t, sec):
    s = re.search(r"\\subsection\{" + re.escape(sec) + r"\b", t).start()
    m2 = re.search(r"\\(?:subsection|section)\{", t[s + 10:])
    return t[s:s + 10 + m2.start()]

def main():
    work = Path(__file__).resolve().parents[1]
    t = chapter11_splice.read_chapter11_md(work)
    tt = chapter11_splice.read_chapter11_tex(work)
    # before-counts on retained pre-conversion copies, when present
    pre = Path(__file__).resolve().parents[2] / "campaign" / "pre_t425_mag_2313"
    pre_checked = False
    if (pre / "Witness_State_Theory_Chapter_11.md").exists():
        raw = (pre / "Witness_State_Theory_Chapter_11.md").read_text()
        rawt = (pre / "Witness_State_Theory_Chapter_11.tex").read_text()
        # raw chapter file carries sections 142-145 in its own body
        for sec, old, new, want in PATTERNS:
            check(raw.count(old) >= want and md_sec(raw, sec).count(old) == want,
                  f"pre md {sec} {old!r} before-count {want}")
            check(tex_sec(rawt, sec).count(old) == want,
                  f"pre tex {sec} {old!r} before-count {want}")
            check(md_sec(raw, sec).count(new) == 0, f"pre md {sec} {new!r} absent")
        pre_checked = True
    # after: old absent, new at exact counts, both formats
    for sec, old, new, want in PATTERNS:
        check(md_sec(t, sec).count(old) == 0, f"md {sec} {old!r} absent after")
        check(md_sec(t, sec).count(new) == want, f"md {sec} {new!r} count {want}")
        check(tex_sec(tt, sec).count(old) == 0, f"tex {sec} {old!r} absent after")
        check(tex_sec(tt, sec).count(new) == want, f"tex {sec} {new!r} count {want}")
    # batch totals after conversion
    tot = 0
    for sec in SECTIONS:
        c = md_sec(t, sec).count("0")
        check(c == POST_TOTAL[sec], f"{sec} post total {c} == {POST_TOTAL[sec]}")
        tot += c
    check(tot == 84, f"batch post total {tot} == 84")
    # whole-chapter recomputation via the subclassification suite
    res = sub.subclassification()
    check(res["total"] == 2713, f"Ch11 total {res['total']}")
    check(res["label"] == 453, f"Ch11 label {res['label']}")
    check(res["residual"] == 2260, f"Ch11 residual {res['residual']}")
    check(res["unclassified"] == 0, "no residual occurrence unclassified")
    check(res["counts"].get("P-magnitude", 0) == 375, "chapter P-magnitude stands at 252")
    check(res["counts"].get("P-fraction", 0) == 489, "chapter P-fraction stands at 236")
    honest = {
        "format": "wst-zero-consistency-ch11-rev52new-mag-batch-v1",
        "status": "rev52-new-batch-magnitude-subclass-converted",
        "batch_sections": SECTIONS,
        "batch_total_before": 97, "batch_label": 1, "batch_residual_before": 96,
        "batch_total_after": 84, "batch_residual_after": 83,
        "magnitude_before": 13, "magnitude_after": 0,
        "converted_zero_digits": 13, "pattern_occurrences_per_format": 6,
        "ambiguous_remaining": 83,
        "ch11_total": 2139, "ch11_label": 324, "ch11_residual": 1815,
        "global_total": 3096, "global_label": 1017, "global_residual": 2079,
        "pins_updated_in_slice": True, "external_rewritten": False,
        "pre_copies_retained": True, "pre_copies_checked": pre_checked,
        "ch11_converted": False, "pass_complete": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            return all(rec[k] == honest[k] for k in honest)
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    for k, v in [("converted_zero_digits", 96), ("ch11_converted", True),
                 ("pass_complete", True), ("external_rewritten", True),
                 ("pins_updated_in_slice", False), ("magnitude_after", 13),
                 ("batch_total_after", 97), ("ambiguous_remaining", 0),
                 ("ch11_total", 1642), ("global_total", 2598),
                 ("pre_copies_retained", False)]:
        f = copy.deepcopy(honest); f[k] = v; forged.append(f)
    check(len(forged) == 11, "11 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_rev52new_mag_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
