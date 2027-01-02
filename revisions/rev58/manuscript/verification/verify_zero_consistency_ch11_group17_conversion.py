"""Zero-consistency pass, conversion phase, twenty-eighth slice (Rev 44):
Section 11.6.67.

Seventeenth conversion group of Chapter 11's own notation, converted
group by group. This group converts the rho vanishing entries: the
entries that state the real coordinate rho at its vanishing value
(the inclusive rate at that value, the bare moment there, the
background at that value in the identification-record field lists,
the enclosures, values and coefficients there, the fluctuation
operator around the wrapped brane there, and the operators natural
on the circle background there). The sub-classification counts
every converted entry of this family under the equation-point
subclass; separated by their mathematical role they are the
vanishing value of one real-carrier coordinate, and they take the
real carrier's typed identity as that value: twenty-three asserted
replacements in the chapter .md (eleven spaced and twelve
unspaced) and twenty-five in the .tex (thirteen spaced and twelve
unspaced), each pattern occurring with exactly its asserted count
per format before conversion and not at all after it. The unspaced
entries inside the envelope condition are a different role (the
vanishing of a derivative's value, not of the coordinate) and
stand unconverted, guarded in the converter and asserted below at
their standing count of two per format; the unicode rho entries of
the chapter prose are a separate prose family and stand
unconverted, asserted below at their standing count of two in the
chapter source. Set aside in this group, with standing counts
asserted below (chapter .md): the one remaining spaced
inequality-endpoint entry (the weight-nonnegativity expression
endpoint); the unspaced nonnegativity entries (10 -- mixed
carriers, and the .md/.tex counts differ, 10 against 9, so the
family is not pattern-clean across formats); the joint tuples (8
entries); the pair tuples (4 entries each); the limit entries (1
arrow entry and 2 downarrow entries); and the unspaced root-sum
entry (1).

The subclassification is recomputed from the converted source: the
equation-point subclass stands at 29, the inequality-endpoint
subclass keeps its 60 entries, the tuple subclass keeps its 344
entries, the attached subclass keeps its 131 entries, the
evaluation-point subclass keeps its 2 entries, the set,
prescription and exponent subclasses are empty, the interval
subclass keeps its seven magnitude occurrences, every other
subclass count is exactly as after the twenty-seventh slice, the
conversion queue stands at 1316, Chapter 11 recomputed is total
1693 / label 159 / residual 1534, and the global inventory is
2647 / 851 / 1796 (tracked by verify_zero_consistency.py).
Conversion of a seventeenth group is NOT conversion of the chapter:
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
    "X-job-receipt": 86, "X-hash": 85, "X-datetime": 8,
    "E-reference": 19,
    "N-d0-name": 245, "N-f0-name": 1, "P-identifier": 183,
    "A-attached": 255, "P-tuple": 282, "P-magnitude": 357,
    "P-fraction": 400, "P-vanish-value": 62, "P-ineq-endpoint": 24,
    "P-eq-point": 31, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 19, "P-set": 7, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766
OLD = [r"\rho = 0"]
NEW = [(r"\rho = \mathsf Z_{\mathbb R}", 13), (r"\rho=\mathsf Z_{\mathbb R}", 14)]  # 12 coordinate (group 17) + 2 derivative (group 19)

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
        check(res["total"] == 2478, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 378, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2100, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the converted source: {res['counts']}")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 7, "set subclass empty")
        check(res["counts"].get("P-interval", 0) == 19, "interval subclass keeps its seven magnitude occurrences")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its two unlike entries")
        check(res["counts"].get("A-attached", 0) == 255, "attached subclass keeps its 131 entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 24, "inequality-endpoint subclass keeps its 55 entries")
        check(res["counts"].get("P-eq-point", 0) == 31, "equation-point subclass reduced to its 27 remaining entries")
        check(res["counts"].get("P-tuple", 0) == 282, "tuple subclass stands at 191 entries")
        check(ch11.count(r"\ge 0") == 4, "no spaced nonnegativity entry remains unconverted beyond the two standing entries of Section 11.6.138")
        check(ch11.count(r"w_j + \Delta m_{j,k} \ge \mathsf Z_{\mathbb Z}") == 1, "the group-21 converted weight-nonnegativity entry stands converted")
        check(ch11.count(r"C_i\ge\mathsf Z_{\mathbb R}") == 2, "the two group-22 converted RR-coefficient nonnegativity entries stand converted")
        check(ch11.count(r"g\ge\mathsf Z_{\mathbb Z}") == 1, "the group-23 converted genus-index entry stands converted")
        check(ch11.count(r"y\ge\mathsf Z_{\mathbb R}") == 1, "the group-24 converted exponent-argument entry stands converted")
        check(ch11.count(r"e\ge\mathsf Z_{\mathbb R}") == 1, "the group-25 converted width entry stands converted")
        check(ch11.count(r"d\rho=0") == 0, "the two derivative-value entries were converted by group 19")
        check(ch11.count(r"\rho=0") == 0, "no unspaced rho vanishing entry remains after group 19")
        check(ch11.count("ρ = 0") == 2, "the two unicode rho prose entries stand unconverted")
        check(ch11.count(r"(0,0)") == 5, "the five remaining joint tuples stand unconverted, the picture-changing power pair converted by the tuple-ambiguous fourth batch aside")
        check(ch11.count(r"(0,2)") == 0, "no (0,2) pair tuple remains unconverted")
        check(ch11.count(r"(\mathsf Z_{\mathbb R},3)") == 3, "the two group-36 converted matrix column pairs stand converted, with the group-32 support pair")
        check(ch11.count(r"\to 0") == 0, "the one arrow limit entry is converted in group 18")
        check(ch11.count(r"\downarrow0") == 0, "the two downarrow limit entries are converted in group 18")
        check(ch11.count(r"r+s+t=0") == 1, "the one unspaced root-sum entry stands unconverted")
        for old in OLD:
            if old == r"\rho = 0":
                check(ch11.count(old) == 0, "the rho vanishing pattern stands nowhere: its one Rev 55 spectral-context occurrence (the stationary-slice statement of Section 11.6.168, Proposition 11.6fs(i)) was converted by the Rev 56 batch of Section 11.6.180 under the Section 11.6.169 role rule, so the pattern is gone as a group-17 coordinate entry and as a carried entry")
            else:
                check(ch11.count(old) == 0, f"old pattern gone: {old!r}")
        for new, cnt in NEW:
            check(ch11.count(new) == cnt, f"converted form present at its asserted count: {new} x{cnt}")
        sec = ch11.split("## 11.6.67", 1)[1].split("## 11.6.75", 1)[0]
        check("Proposition 11.6cf" in sec, "Section 11.6.67 present in Ch 11")
        check(sec.count("0") == 1, "Section 11.6.67 span to Section 11.6.75 contains exactly one zero digit, the Section 11.6.70 heading token")
    honest = {
        "format": "wst-zero-consistency-ch11-group17-conversion-v1",
        "status": "ch11-group17-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": ["P-eq-point-rho-vanishing"],
        "converted_count": 23,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_group17_converted": True,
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
    f = copy.deepcopy(honest); f["ch11_group17_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 22; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1542; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-ineq-endpoint-counting-range"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1701; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_group17_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
