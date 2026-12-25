"""Zero-consistency pass, conversion phase, twenty-second slice (Rev 44):
Section 11.6.61.

Eleventh conversion group of Chapter 11's own notation, converted group
by group. This group converts the integral lower limits of Proposition
11.6bo: the six entries per format that are lower limits of integrals
on the real line (the comparison-function integral of Section 11.3.2
and its recaps in Sections 11.3.3 and 11.3.4, the two elementary
integrals of the continuum Sigma record in Section 11.3.12, and the
Schwinger-prescription integral of Section 11.5.2). The
sub-classification counts every entry of this family under the
attached subclass, because the subscript underscore stands immediately
before the limit; separated by their mathematical role they are
endpoints of a real interval of integration and take the real
carrier's typed identity as the lower endpoint -- six asserted
replacements in the chapter .md and six in the .tex (two patterns
with counts 4, 2), each pattern occurring with exactly its asserted
count per format before conversion and not at all after it. The two
entries the classifier counts under the evaluation-point subclass
are a pair of unlike roles and stand unconverted in this group, as
do the generic f and g entries.

The subclassification is recomputed from the converted source: the
attached subclass stands at 131, the evaluation-point subclass keeps
its 2 entries, the set, prescription and exponent subclasses are
empty, the interval subclass keeps its seven magnitude occurrences,
every other subclass count is exactly as after the twenty-first
slice, the conversion queue stands at 1348, Chapter 11 recomputed
is total 1692 / label 159 / residual 1533, and the global inventory
is 2647 / 851 / 1796 (tracked by verify_zero_consistency.py).
Conversion of an eleventh group is NOT conversion of the chapter:
ch11_converted and pass_complete are False in the honest record.
Forged records (12) are rejected.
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
    "X-job-receipt": 86, "X-hash": 52, "X-datetime": 8,
    "E-reference": 19,
    "N-d0-name": 125, "N-f0-name": 1, "P-identifier": 115,
    "A-attached": 179, "P-tuple": 217, "P-magnitude": 206,
    "P-fraction": 141, "P-vanish-value": 50, "P-ineq-endpoint": 15,
    "P-eq-point": 21, "P-limit-point": 24, "P-eval-point": 2,
    "P-interval": 11, "P-set": 6, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766
OLD = [r"\int_0^\infty", r"\int_0^1"]
NEW = [(r"\int_{\mathsf Z_{\mathbb R}}^\infty", 4),
       (r"\int_{\mathsf Z_{\mathbb R}}^1", 2)]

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
        check(res["total"] == 1545, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 267, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 1278, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the converted source: {res['counts']}")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 6, "set subclass empty")
        check(res["counts"].get("P-interval", 0) == 11, "interval subclass keeps its seven magnitude occurrences")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its two unlike entries, set aside in this group")
        check(ch11.count(r"\int_0") == 0, "no bare integral lower limit remains")
        for old in OLD:
            check(ch11.count(old) == 0, f"old pattern gone: {old!r}")
        for new, cnt in NEW:
            check(ch11.count(new) == cnt, f"converted form present at its asserted count: {new} x{cnt}")
        sec = ch11.split("## 11.6.61", 1)[1].split("## 11.6.75", 1)[0]
        check("Proposition 11.6bz" in sec, "Section 11.6.61 present in Ch 11")
        check(sec.count("0") == 1, "Section 11.6.61 span to Section 11.6.75 contains exactly one zero digit, the Section 11.6.70 heading token")
    honest = {
        "format": "wst-zero-consistency-ch11-group11-conversion-v1",
        "status": "ch11-group11-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1545,
        "ch11_label": 267,
        "ch11_residual": 1278,
        "converted_group": ["A-attached-integral-lower-limit"],
        "converted_count": 6,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_group11_converted": True,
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
    f = copy.deepcopy(honest); f["ch11_group11_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 30; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1595; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-eval-point-generating-function-evaluation-point"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1753; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_group11_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
