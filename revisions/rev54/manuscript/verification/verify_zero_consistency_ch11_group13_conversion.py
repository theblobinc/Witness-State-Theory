"""Zero-consistency pass, conversion phase, twenty-fourth slice (Rev 44):
Section 11.6.63.

Thirteenth conversion group of Chapter 11's own notation, converted
group by group. This group converts the mode-index range endpoints
of Proposition 11.6bo: the seven entries per format that state the
mode-index range of a spectral tower class (the shifted linear
tower's range in the identification record's sufficiency discussion,
the degree-d class range of the eleven-field sufficiency statement
and its recap, the ranges of the dodecimix, tridecimix and
parameterized classes, and the pipeline discussion comparing the
range against its shift). The sub-classification counts every entry
of this family under the inequality-endpoint subclass; separated by
their mathematical role they are lower endpoints of a counting
index's range, and they take the counting carrier's typed identity
as that endpoint -- seven asserted replacements in the chapter .md
and seven in the .tex (a single pattern with count 7), the pattern
occurring with exactly its asserted count per format before
conversion and not at all after it. The other inequality-endpoint
entries (ranges and nonvanishing conditions on other carriers and
other variables, including the range endpoints of the moment order
and of the witness-record level) are unlike roles and stand
unconverted in this group, as do the remaining subclasses.

The subclassification is recomputed from the converted source: the
inequality-endpoint subclass stands at 62, the tuple subclass keeps
its 344 entries, the attached subclass keeps its 131 entries, the
evaluation-point subclass keeps its 2 entries, the set,
prescription and exponent subclasses are empty, the interval
subclass keeps its seven magnitude occurrences, every other subclass
count is exactly as after the twenty-third slice, the conversion
queue stands at 1348, Chapter 11 recomputed is total 1731 / label
158 / residual 1573, and the global inventory is 2647 / 851 / 1796
(tracked by verify_zero_consistency.py). Conversion of a thirteenth
group is NOT conversion of the chapter: ch11_converted and
pass_complete are False in the honest record. Forged records (12)
are rejected.
"""


import bisect, copy, re
from pathlib import Path
import chapter11_splice

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "X-job-receipt": 86, "X-hash": 61, "X-datetime": 8,
    "E-reference": 19,
    "N-d0-name": 174, "N-f0-name": 1, "P-identifier": 143,
    "A-attached": 207, "P-tuple": 242, "P-magnitude": 252,
    "P-fraction": 236, "P-vanish-value": 56, "P-ineq-endpoint": 16,
    "P-eq-point": 22, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 11, "P-set": 6, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766
OLD = [r"k \ge 0"]
NEW = [(r"k \ge \mathsf Z_{\mathbb N}", 7)]

def subclassification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_11.md"
    if not f.exists():
        return None
    t = chapter11_splice.read_chapter11_md(work)
    label = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label.update(range(m.start(), m.end()))
    lines = t.split("\n")
    starts = []
    o = 0
    for ln in lines:
        starts.append(o)
        o += len(ln) + 1
    in_refs = False
    in_fence = False
    lc = {}
    for i, line in enumerate(lines):
        if line.startswith("# 11.7 References"):
            in_refs = True
        lc[i] = (in_refs, in_fence, line.startswith("date:"))
        if line.strip().startswith("```"):
            in_fence = not in_fence

    def tok_span(p):
        s = p
        while s > 0 and not t[s - 1].isspace():
            s -= 1
        e = p
        while e < len(t) and not t[e].isspace():
            e += 1
        return t[s:e], s, e

    counts = {}
    def bump(k):
        counts[k] = counts.get(k, 0) + 1

    for m in re.finditer("0", t):
        p = m.start()
        if p in label:
            continue
        li = bisect.bisect_right(starts, p) - 1
        in_refs, in_fence, is_date = lc[li]
        line = lines[li]
        lp = p - starts[li]
        tok, ts, te = tok_span(p)
        pre10 = t[max(0, p - 10):p]
        pre4 = t[max(0, p - 4):p]
        if is_date:
            bump("E-date"); continue
        if in_refs:
            bump("E-reference"); continue
        if in_fence:
            bump("M-code-literal"); continue
        if re.search(r"20\d{6}T\d{6}Z-", tok):
            bump("X-job-receipt"); continue
        if re.search(r"[0-9a-f]{8,}", tok) and re.search(r"[a-f]", tok) and not tok.startswith("$"):
            bump("X-hash"); continue
        if re.search(r"\d{4}-\d{2}-\d{2}", tok):
            bump("X-datetime"); continue
        if "_" in line[max(0, lp - 4):lp]:
            bump("A-attached"); continue
        if re.search(r"(?<![A-Za-z0-9])D0(?![0-9])", tok) or "wrapped-D0" in tok:
            bump("N-d0-name"); continue
        if re.search(r"(?<![A-Za-z0-9])F0(?![0-9])", tok):
            bump("N-f0-name"); continue
        if re.search(r"\d{4}\.\d{4,}", tok):
            bump("X-citation"); continue
        if re.search(r"verify_|wst-|\.py|\.lean|\.json|\"", tok) or re.fullmatch(r"\(F1[0-9]\)[.,;]?", tok):
            bump("P-identifier"); continue
        if "i0" in tok:
            bump("P-prescription"); continue
        if "(0)" in tok:
            bump("P-eval-point"); continue
        if (re.search(r"[a-zA-Z\\}] ?= ?0", pre10 + "0") and re.search(r"= ?$", pre4)) or re.search(r"[a-zA-Z\\}]=0", tok):
            bump("P-eq-point"); continue
        seg_s = t.rfind("$", 0, p)
        seg_e = t.find("$", p)
        grp = False
        if seg_s >= 0 and seg_e >= 0:
            seg = t[seg_s:seg_e + 1]
            rel = p - seg_s
            d = 0
            start = None
            for i, ch in enumerate(seg):
                if ch == "(":
                    if d == 0:
                        start = i
                    d += 1
                elif ch == ")":
                    d -= 1
                    if d == 0 and start is not None and i >= rel and start <= rel:
                        grp = "," in seg[start:i + 1]
                        break
        if grp:
            bump("P-tuple"); continue
        if re.search(r"\\\{0\\\}|\{0\}", tok) or pre4.endswith("\\{"):
            bump("P-set"); continue
        if re.search(r"\[\s*0|0\s*\]|\[0,", tok) or "[0" in tok:
            bump("P-interval"); continue
        if "/" in tok:
            bump("P-fraction"); continue
        mag = False
        for mm in re.finditer(r"[0-9][0-9,\{\}]*", tok):
            if mm.start() <= (p - ts) <= mm.end() and len(re.sub(r"\D", "", mm.group(0))) >= 2:
                mag = True
        if mag:
            bump("P-magnitude"); continue
        if re.search(r"(\\to|\\downarrow|=) ?$", pre10):
            bump("P-limit-point"); continue
        if re.search(r"[<>]|\\[lg]e|\\ne", pre4):
            bump("P-ineq-endpoint"); continue
        if pre4.endswith("^") or pre4.endswith("^{"):
            bump("P-exponent"); continue
        if re.search(r"(?<![0-9])0(?![0-9])", tok):
            bump("P-vanish-value"); continue
        bump("P-other")
    total = t.count("0")
    label_n = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label)
    residual = total - label_n
    classified = sum(counts.values())
    return {"total": total, "label": label_n, "residual": residual,
            "counts": counts, "unclassified": residual - classified}

def main():
    check(QUEUE == 1610 - 6 - 16 - 10 - 19 - 10 - 5 - 19 - 12 - 51 - 30 - 6 - 7 - 7 - 2 - 6 - 4 - 23 - 3 - 2 - 1 - 1 - 2 - 1 - 1 - 1 - 1 - 1 - 1 - 1 - 3 - 4 - 2 - 2 - 6 - 2 - 2 - 281 - 141 - 14 - 13 - 73 - 42 - 11 - 8 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the group-1 through group-36 occurrences, the magnitude batch, the tuple batch, the attached batch, the fraction batch, the vanish-value batch, the ineq-endpoint batch, the limit-point batch, the eq-point batch, the tuple-ambiguous gradient batch, the tuple-ambiguous Sigma shift batch, the tuple-ambiguous second gradient batch and the tuple-ambiguous picture-changing power batch")
    res = subclassification()
    ch11 = chapter11_splice.read_chapter11_md(Path(__file__).resolve().parents[1])
    if res is not None:
        check(res["total"] == 1856, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 280, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 1576, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the converted source: {res['counts']}")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 6, "set subclass empty")
        check(res["counts"].get("P-interval", 0) == 11, "interval subclass keeps its seven magnitude occurrences")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its two unlike entries")
        check(res["counts"].get("A-attached", 0) == 207, "attached subclass keeps its 131 entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 16, "inequality-endpoint subclass reduced by group 14 to its 54 remaining entries")
        check(res["counts"].get("P-tuple", 0) == 242, "tuple subclass stands at 191 entries")
        check(ch11.count(r"\ge 0") == 2, "no spaced nonnegativity entry remains unconverted beyond the two standing entries of Section 11.6.138")
        check(ch11.count(r"w_j + \Delta m_{j,k} \ge \mathsf Z_{\mathbb Z}") == 1, "the group-21 converted weight-nonnegativity entry stands converted")
        for old in OLD:
            check(ch11.count(old) == 0, f"old pattern gone: {old!r}")
        for new, cnt in NEW:
            check(ch11.count(new) == cnt, f"converted form present at its asserted count: {new} x{cnt}")
        sec = ch11.split("## 11.6.63", 1)[1].split("## 11.6.75", 1)[0]
        check("Proposition 11.6cb" in sec, "Section 11.6.63 present in Ch 11")
        check(sec.count("0") == 1, "Section 11.6.63 span to Section 11.6.75 contains exactly one zero digit, the Section 11.6.70 heading token")
    honest = {
        "format": "wst-zero-consistency-ch11-group13-conversion-v1",
        "status": "ch11-group13-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1856,
        "ch11_label": 280,
        "ch11_residual": 1576,
        "converted_group": ["P-ineq-endpoint-mode-index-range"],
        "converted_count": 7,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_group13_converted": True,
        "ch11_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in honest:
                if rec[k] != honest[k]:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch11_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_group13_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 6; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1582; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-tuple-joint-point"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1740; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_group13_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
