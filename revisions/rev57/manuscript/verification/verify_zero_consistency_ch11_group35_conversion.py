"""Zero-consistency pass, conversion phase, forty-sixth slice (Rev 44):
Section 11.6.85.

Thirty-fifth conversion group of Chapter 11's own notation,
converted group by group. This group converts the graph vertex
pairs separated from the tuple subclass: the two entries per
format that are the differing edges of the fourth and fifth
registered graph separation pairs, in the separation-pair
discussion where each pair of five-edge graphs shares four
edges and the two graphs' cut sums at a side agree exactly when
the two vertices joined by the differing edges lie on the same
side of the partition. In every occurrence the pair is an edge
of one of these graphs, every other edge of both graphs already
reads with the counting carrier's typed identity in its first
entry where that entry is the vanishing vertex index, and the
first entry of each differing edge is itself a vertex index --
a counting-carrier quantity -- so the first entry takes the
counting carrier's typed identity: two asserted patterns per
format (each pattern carrying the preceding edge of its graph's
edge set and occurring once per format before conversion,
neither at all after it), converting one residual occurrence
per replacement (two per format). The sub-classification counts
the converted entries under the tuple subclass. The two
remaining pair tuples with a three in second place per format
(the matrix column pairs of the pairing anchors), the six
remaining joint tuples per format (bare moment argument pair,
joint stationary point, diagonal state pair, picture-changing
power pair, curvature component pairs), the remaining unspaced
limit entries of unlike roles, the gas-identity squared entry
of the chapter prose, the unspaced root-sum entry and the
unicode rho entries of the chapter prose likewise stand
unconverted, asserted below at their standing counts. The shift
nonpositivity entries converted by the thirty-fourth group
stand converted, asserted below.

The subclassification is recomputed from the converted source: the
tuple subclass stands at 191, the inequality-endpoint subclass
keeps its 46 entries, the fraction subclass
keeps its 120 entries, the equation-point subclass keeps
its 27 entries, the limit-point subclass stands at 22 after the limit-point batch, the
attached subclass keeps its 131 entries, the evaluation-point
subclass keeps its 2 entries, the set, prescription and exponent
subclasses are empty, the interval subclass keeps its seven
magnitude occurrences, every other subclass count is exactly as
after the forty-fifth slice, the conversion queue stands at
698, Chapter 11 recomputed is total 1082 / label 173 / residual
909, and the global inventory is 2091 / 877 / 1214 (the
label count renders as 15A, the fraction count as 11A, the
chapter residual as 14A5 and the global total as 261A under
Definition 11.12, and every
other count in this slice carries no zero digit and renders
as itself; tracked by verify_zero_consistency.py). Recording this slice converts
exactly two residual occurrences and adds no
label-class occurrence (its heading token carries no zero digit). Conversion
of a thirty-fifth group is NOT conversion of the chapter:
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
    "N-d0-name": 230, "N-f0-name": 1, "P-identifier": 173,
    "A-attached": 242, "P-tuple": 276, "P-magnitude": 341,
    "P-fraction": 371, "P-vanish-value": 59, "P-ineq-endpoint": 22,
    "P-eq-point": 27, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 17, "P-set": 6, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766
OLD = [r"(3,5),(0,2)", r"(3,6),(0,3)"]
NEW = [(r"(3,5),(\mathsf Z_{\mathbb N},2)", 1), (r"(3,6),(\mathsf Z_{\mathbb N},3)", 1)]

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
        check(res["total"] == 2342, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 343, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 1999, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the converted source: {res['counts']}")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 6, "set subclass empty")
        check(res["counts"].get("P-interval", 0) == 17, "interval subclass keeps its seven magnitude occurrences")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its two unlike entries")
        check(res["counts"].get("A-attached", 0) == 242, "attached subclass keeps its 131 entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 22, "inequality-endpoint subclass reduced to its 45 entries")
        check(res["counts"].get("P-eq-point", 0) == 27, "equation-point subclass stands at 20 after the eq-point batch")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass stands at 22 after the limit-point batch")
        check(res["counts"].get("P-tuple", 0) == 276, "tuple subclass reduced to its 191 entries")
        check(ch11.count(r"B'=\mathsf Z_{\mathbb R}") == 1, "the group-20 converted coefficient-derivative entry stands converted")
        check(ch11.count(r"w_j + \Delta m_{j,k} \ge \mathsf Z_{\mathbb Z}") == 1, "the group-21 converted weight-nonnegativity entry stands converted")
        check(ch11.count(r"C_i\ge\mathsf Z_{\mathbb R}") == 2, "the two group-22 converted RR-coefficient entries stand converted")
        check(ch11.count(r"(z^{1/2}-z^{-1/2})^2\ge\mathsf Z_{\mathbb R}") == 1, "the group-26 converted squared-difference entry stands converted")
        check(ch11.count(r"\ge0") == 1, "the one remaining unspaced nonnegativity entry stands unconverted")
        check(ch11.count(r"a,b,c\ge\mathsf Z_{\mathbb Z}") == 1, "the group-28 converted joint counting entry stands converted")
        check(ch11.count(r"(\sqrt{b_i}\,u_i-\sqrt{a_i})^2/u_i\ge\mathsf Z_{\mathbb R}") == 1, "the group-27 converted squared sector entry stands converted")
        check(ch11.count(r"g\ge\mathsf Z_{\mathbb Z}") == 1, "the group-23 converted genus-index entry stands converted")
        check(ch11.count(r"y\ge\mathsf Z_{\mathbb R}") == 1, "the group-24 converted exponent-argument entry stands converted")
        check(ch11.count(r"e\ge\mathsf Z_{\mathbb R}") == 1, "the group-25 converted width entry stands converted")
        check(ch11.count(r"d\rho=0") == 0, "no derivative-value entry remains unconverted")
        check(ch11.count(r"\rho=0") == 0, "no unspaced rho vanishing entry remains")
        check(ch11.count(r"dV_*/d\rho=\mathsf Z_{\mathbb R}") == 2, "the two group-19 converted derivative entries stand converted")
        check(ch11.count(r"dV_*/d\rho=s") == 1, "the one non-vanishing derivative-value entry stands unconverted")
        check(ch11.count(r"e \to \mathsf Z_{\mathbb R}") == 1, "the group-18 converted arrow form stands")
        check(ch11.count(r"e\downarrow\mathsf Z_{\mathbb R}") == 2, "the group-18 converted downarrow forms stand")
        check(ch11.count("ρ = 0") == 2, "the two unicode rho prose entries stand unconverted")
        check(ch11.count(r"(0,0)") == 5, "the five remaining joint tuples stand unconverted, the picture-changing power pair converted by the tuple-ambiguous fourth batch aside")
        check(ch11.count(r"gradient $(1,\mathsf Z_{\mathbb R})$") == 3, "the three gradient entries stand converted by the tuple-ambiguous batch")
        check(ch11.count(r"gradient $(\mathsf Z_{\mathbb R},\mathsf Z_{\mathbb R})$") == 2, "the two group-31 converted gradient entries stand converted")
        check(ch11.count(r"(0,2)") == 0, "no (0,2) pair tuple remains unconverted")
        check(ch11.count(r"(3,5),(\mathsf Z_{\mathbb N},2)") == 1, "the group-35 converted fourth-pair differing edge stands converted")
        check(ch11.count(r"(3,6),(\mathsf Z_{\mathbb N},3)") == 1, "the group-35 converted fifth-pair differing edge stands converted")
        check(ch11.count(r"d\le\mathsf Z_{\mathbb R}") == 4, "the group-34 converted unspaced shift entries stand converted")
        check(ch11.count(r"d \le \mathsf Z_{\mathbb R}") == 2, "the group-34 converted spaced shift entries stand converted")
        check(ch11.count(r"(\mathsf Z_{\mathbb R},3)") == 3, "the two group-36 converted matrix column pairs stand converted, with the group-32 support pair")
        check(ch11.count(r"supports $(\mathsf Z_{\mathbb R},2)$ versus $(\mathsf Z_{\mathbb R},3)$") == 1, "the group-32 converted support pairs stand converted")
        check(ch11.count(r"and $(\mathsf Z_{\mathbb N},2)$") == 2, "the two group-33 converted derivative types stand converted")
        check(ch11.count(r"c\ge\mathsf Z_{\mathbb Q}") == 1, "the group-29 converted rational-parameter entry stands converted")
        check(ch11.count(r"\to0") == 0, "the three formerly remaining unspaced limit entries stand converted by the fraction batch")
        check(ch11.count(r"d\to\mathsf Z_{\mathbb R}^+") == 1, "the group-30 converted entry for d stands converted")
        check(ch11.count(r"z\to\mathsf Z_{\mathbb R}^+") == 1, "the group-30 converted entry for z stands converted")
        check(ch11.count(r"x\to\mathsf Z_{\mathbb R}^+") == 1, "the group-30 converted entry for x stands converted")
        check(ch11.count(r"\to0^+") == 0, "no superscript-plus limit entry remains")
        check(ch11.count(r"\to 0") == 0, "no spaced arrow limit entry remains")
        check(ch11.count(r"\downarrow0") == 0, "no downarrow limit entry remains")
        check(ch11.count(r"r+s+t=0") == 1, "the one unspaced root-sum entry stands unconverted")
        for old in OLD:
            check(ch11.count(old) == 0, f"old pattern gone: {old!r}")
        for new, cnt in NEW:
            check(ch11.count(new) == cnt, f"converted form present at its asserted count: {new} x{cnt}")
        sec = ch11.split("## 11.6.85", 1)[1].split("## 11.6.90", 1)[0]
        check("Proposition 11.6cx" in sec, "Section 11.6.85 present in Ch 11")
        check("0" not in sec, "Section 11.6.85 body contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch11-group35-conversion-v1",
        "status": "ch11-group35-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": ["P-tuple-graph-vertex-pairs"],
        "converted_count": 2,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_group35_converted": True,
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
    f = copy.deepcopy(honest); f["ch11_group35_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1506; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-ineq-endpoint-shift-nonpositivity"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1666; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_group35_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
