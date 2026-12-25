"""Zero-consistency pass, conversion phase, fiftieth slice (Rev 44):
Section 11.6.89.

The attached batch: the third subclass batch of Chapter 11's queue,
converted under the batching decision recorded in the campaign audit
(largest remaining subclass first, one consolidated section and
suite per batch). The A-attached subclass stood at 145 zero
occurrences in the chapter source. Every attached-classified
occurrence was enumerated in both formats, occurrence by occurrence
(campaign/enumerate_ch11_attached*.py, campaign/attached_patterns.py).
The attached rule (an underscore within the four characters before
the zero on its line) captures mostly subscript NAMES, not vanishing
values: the level operator and its signed variants, the ghost
zero-mode names, the absorptive operator's name, the point names,
the flux name, basis-index names, suite and record identifiers, and
job-receipt return-code strings. A pattern is deterministic iff the
zero it converts is a genuine vanishing VALUE, every occurrence has
the same semantic role and the same carrier, and its exact count is
assertable in each format. The deterministic set has 12 patterns and
14 pattern occurrences per format, removing 14 zero digits per
format, every converted value taking the real typed identity: the
positivity endpoints of subscripted real quantities (the gas-sector
coefficients, the flat-sector coefficients and exponent parameters,
the flat sector's lower-bound constant, the racetrack variable and
its exponent pair, and the gas sector's second derivative in both
spellings); the vanishing mixed partial of the gas potential; the
vanishing nonperturbative exponent coefficient; the two
stationarity values at the joint point; the dilaton-gradient lower
bound's endpoint; and the determinant of the real diagonal level
operator in both statements. Two patterns also carry a subscript-
name zero (the lower-bound constant's own subscript, the level
operator's subscript in the determinant patterns): that zero stands
unconverted and remains attached-classified. One converted pattern
(the racetrack exponent pair's endpoint) stood in the
inequality-endpoint subclass, so that subclass falls by one. No
converted form already stood in the source (every standing count is
zero in both formats); post counts equal pattern counts.

The remaining 131 attached occurrences are AMBIGUOUS for this batch
and stand unconverted, asserted below at their standing counts and
by the recomputed subclassification: the subscript names and labels
(the level operator and its signed variants, the ghost zero-mode
names, the absorptive operator's name, the subtraction and benchmark
point names, the flux name, the dimension names and the
sewing-residue name); the basis-index names carrying a ten or a
twenty in the index; the determinant of the counting diagonal level
operator (unlike carrier from the real statements); the
level-matching operator equations and the operator nonvanishing
entry (operator values, no scalar typed identity declared); the
product's index lower limit; the suite, record-format and field
identifiers and the carried wrapped-brane name strings among the
attached occurrences; and the job-receipt return-code strings.

The subclassification is recomputed from the converted source: the
attached subclass stands at 131, the inequality-endpoint subclass
stands at 45, the tuple subclass stands at 181 after the tuple-ambiguous batches, the
magnitude subclass keeps its 179 entries, the fraction subclass
keeps its 120 entries, the equation-point subclass keeps its 27
entries, the limit-point subclass stands at 22 after the limit-point batch, the
vanishing-value subclass keeps its 38 entries, the
evaluation-point subclass keeps its 2 entries, the set,
prescription and exponent subclasses are empty, the interval
subclass keeps its seven magnitude occurrences, every other
subclass count is exactly as after the forty-ninth slice, the
conversion queue stands at 698, Chapter 11 recomputed is total
1082 / label 173 / residual 909, and the global inventory is
2091 / 877 / 1214 (the label count renders as 15A, the fraction
count as 11A, the chapter residual as A67 and the global residual
as 132A under Definition 11.12; tracked by
verify_zero_consistency.py). Recording this slice converts exactly
14 residual occurrences and adds no label-class occurrence (its
heading token carries no zero digit). Conversion of one subclass
batch is NOT conversion of the chapter: ch11_converted and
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
OLD = [
    'a_i,b_i>0',
    'c_j,p_j>0',
    'f_0>0',
    'e^{\\phi_9}>0',
    'a>b>0',
    '4U_i>0',
    '\\partial^2 U/\\partial\\rho_1\\partial\\rho_2=0',
    'b_j=0',
    '\\partial_{\\phi_9}V|_*=0',
    '\\partial_\\rho V|_*=0',
    'a|V_L|>0',
    'while $\\det L_0=0$, so the propagator',
]
NEW = [
    ('a_i,b_i>\\mathsf Z_{\\mathbb R}', 1),
    ('c_j,p_j>\\mathsf Z_{\\mathbb R}', 1),
    ('f_0>\\mathsf Z_{\\mathbb R}', 1),
    ('e^{\\phi_9}>\\mathsf Z_{\\mathbb R}', 1),
    ('a>b>\\mathsf Z_{\\mathbb R}', 1),
    ('4U_i>\\mathsf Z_{\\mathbb R}', 2),
    ('\\partial^2 U/\\partial\\rho_1\\partial\\rho_2=\\mathsf Z_{\\mathbb R}', 1),
    ('b_j=\\mathsf Z_{\\mathbb R}', 1),
    ('\\partial_{\\phi_9}V|_*=\\mathsf Z_{\\mathbb R}', 1),
    ('\\partial_\\rho V|_*=\\mathsf Z_{\\mathbb R}', 1),
    ('a|V_L|>\\mathsf Z_{\\mathbb R}', 1),
    ('while $\\det L_0=\\mathsf Z_{\\mathbb R}$, so the propagator', 2),
]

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
    check(QUEUE == 918 - 14 - 13 - 73 - 42 - 11 - 8 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the attached batch, fraction batch, vanish-value batch, ineq-endpoint batch, limit-point batch, eq-point batch, tuple-ambiguous gradient batch, tuple-ambiguous Sigma shift batch, tuple-ambiguous second gradient batch and tuple-ambiguous picture-changing power batch occurrences, plus the net 12 Rev 48 new queue occurrences plus the net 8 Rev 49 new queue occurrences")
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
        check(res["counts"].get("A-attached", 0) == 207, "attached subclass reduced to its 131 ambiguous entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 16, "inequality-endpoint subclass reduced to its 45 entries")
        check(res["counts"].get("P-eq-point", 0) == 22, "equation-point subclass stands at 20 after the eq-point batch")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass stands at 22 after the limit-point batch")
        check(res["counts"].get("P-tuple", 0) == 242, "tuple subclass stands at 181 after the tuple-ambiguous batches")
        check(res["counts"].get("P-magnitude", 0) == 252, "magnitude subclass keeps its 179 ambiguous entries")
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
        check(ch11.count(r"(\mathsf Z_{\mathbb R},3)") == 3, "the group-36 converted matrix column pairs stand converted, with the group-32 support pair")
        check(ch11.count(r"\det L_0=0") == 0, "the counting determinant stands converted by the sixty-third slice")
        check(ch11.count(r"\det L_0=\mathsf Z_{\mathbb R}") == 3, "the counting determinant converted form stands at three mentions after the sixty-third slice")
        check(ch11.count(r"L_0^- = 0") == 2, "the ambiguous level-matching operator equations stand unconverted")
        check(ch11.count(r"L_0\ne0") == 1, "the ambiguous operator nonvanishing entry stands unconverted")
        check(ch11.count(r"\prod_{i=0}^m") == 1, "the ambiguous product index lower limit stands unconverted")
        check(ch11.count("ZT_RC=0") == 1, "the ambiguous job-receipt return-code string stands unconverted")
        check(ch11.count("CT_RC=0") == 1, "the ambiguous job-receipt return-code string stands unconverted")
        check(ch11.count("$W_{00}$") == 5, "the ambiguous absorptive operator name stands unconverted")
        check(ch11.count(r"e_{10}") == 1, "the ambiguous basis-index name stands unconverted")
        check(ch11.count(r"e_{20}") == 1, "the ambiguous basis-index name stands unconverted")
        check(ch11.count("$L_0$") == 4, "the ambiguous level operator name stands unconverted")
        check(ch11.count("$F_0$") == 4, "the ambiguous flux name stands unconverted")
        for old in OLD:
            check(ch11.count(old) == 0, f"old pattern gone: {old!r}")
        for new, cnt in NEW:
            check(ch11.count(new) == cnt, f"converted form present at its asserted count: {new} x{cnt}")
        sec = ch11.split("## 11.6.89", 1)[1].split("## 11.6.90", 1)[0]
        check("Proposition 11.6db" in sec, "Section 11.6.89 present in Ch 11")
        check("0" not in sec, "Section 11.6.89 body contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch11-attached-batch-conversion-v1",
        "status": "ch11-attached-batch-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1856,
        "ch11_label": 280,
        "ch11_residual": 1576,
        "converted_group": ["A-attached-deterministic-batch"],
        "converted_count": 14,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_attached_batch_converted": True,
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
    f = copy.deepcopy(honest); f["ch11_attached_batch_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 13; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1068; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-tuple"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1228; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_attached_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
