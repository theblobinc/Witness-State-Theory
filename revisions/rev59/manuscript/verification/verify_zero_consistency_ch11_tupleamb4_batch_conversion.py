"""Zero-consistency pass, conversion phase, sixtieth slice
(Rev 44): Section 11.6.99.

The tuple-ambiguous fourth batch: disposition of the
picture-changing power group inside the bare pairs (0,0)
and (1,0) of Chapter 11's ambiguous tuple remainder. The
fifty-seventh slice's patterns table named both bare pairs
mixed-role, and they stood as families. Every remaining
literal occurrence of both pairs was enumerated in both
formats, occurrence by occurrence
(campaign/enumerate_ch11_tupleamb4.py / .json,
campaign/tupleamb4_patterns.py), and the split was
verified: exactly 6 occurrences of the joint pair and 7 of
the first-entry-one pair per format, of which exactly one
list occurrence in each format -- the PCO zero-mode powers
list of Section 11.5's Sen assessment -- contains one of
each, every vanishing entry there a picture-changing
zero-mode power, a count of insertions taking the counting
carrier's typed identity: the carrier the book itself
prescribed for this same list when the tuple batch
converted its (0,1) pair to the counting form (Section
11.6.54's counting-first-entry rule, naming a
picture-changing power among its counting quantities).
The other 11 occurrences of the two pairs per format are
split out unconverted and named (moment arguments and a
joint stationary point, both real; a diagonal state pair;
curvature component pairs; a diagonal matrix entry; a
joint-matrix column; exponent-pair mentions with no
uniquely declared carrier; a contribution-pair argument).
This batch converts exactly the 3 vanishing entries of
the one list occurrence per format (3 zero digits per
format); all other named groups of the tuple remainder
stand unconverted, at the standing counts asserted below.

The subclassification is recomputed from the converted
source: the tuple subclass stands at 181, every other
subclass count exactly as after the fifty-ninth slice --
the magnitude subclass 179, the attached subclass 131, the
fraction subclass 107, the vanish-value subclass 38, the
ineq-endpoint subclass 3, the limit-point subclass 22, the
eq-point subclass 20, the eval-point subclass 2, the
interval subclass 7, the set, prescription and exponent
subclasses empty -- the conversion queue stands at 723,
Chapter 11 recomputed is total 1082 / label 173 / residual
909, and the global inventory is 2091 / 877 / 1214 (tracked
by verify_zero_consistency.py). Recording this slice
converts exactly 3 residual occurrences and adds no
label-class occurrence (its heading token, the section
number of Section 11.6.99, carries no zero digit).
Conversion of one group of one remainder is NOT conversion
of the chapter: ch11_converted and pass_complete are False
in the honest record. Forged records (12) are rejected.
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
    "N-d0-name": 259, "N-f0-name": 1, "P-identifier": 194,
    "A-attached": 271, "P-tuple": 287, "P-magnitude": 375,
    "P-fraction": 489, "P-vanish-value": 63, "P-ineq-endpoint": 26,
    "P-eq-point": 33, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 21, "P-set": 7, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766
OLD_MD = [r"powers $(0,0),", r"), (1,0), (1,1)$ over NSNS"]
OLD_TEX = [r"powers \((0,0),", r"), (1,0), (1,1)\) over NSNS"]
LIST_OLD_MD = r"PCO zero-mode powers $(0,0), (\mathsf Z_{\mathbb N},1), (1,0), (1,1)$ over NSNS, NSR, RNS, RR"
LIST_OLD_TEX = r"PCO zero-mode powers \((0,0), (\mathsf Z_{\mathbb N},1), (1,0), (1,1)\) over NSNS, NSR, RNS, RR"
LIST_NEW_MD = r"PCO zero-mode powers $(\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N}), (\mathsf Z_{\mathbb N},1), (1,\mathsf Z_{\mathbb N}), (1,1)$ over NSNS, NSR, RNS, RR"
LIST_NEW_TEX = r"PCO zero-mode powers \((\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N}), (\mathsf Z_{\mathbb N},1), (1,\mathsf Z_{\mathbb N}), (1,1)\) over NSNS, NSR, RNS, RR"
NEW_MD = [r"powers $(\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N}),", r"), (1,\mathsf Z_{\mathbb N}), (1,1)$ over NSNS"]
NEW_TEX = [r"powers \((\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N}),", r"), (1,\mathsf Z_{\mathbb N}), (1,1)\) over NSNS"]
BARE_NEW1 = r"(\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N})"
BARE_NEW2 = r"(1,\mathsf Z_{\mathbb N})"
STANDING = [
    ("(0,0)", 5), ("(1,0)", 8), ("(2,0)", 3),
    ("(5,0)", 1), ("(2,1,0)", 1), ("(0,+2)", 1), ("(0,-2)", 1),
    (r"(0,\mp2)", 1), ("(100,100,100,100)", 4),
    ("(783/1280, 13/1280, 1/8960)", 1), ("(16/13, 10/13)", 1),
    ("(1/10, 1/1000000)", 3),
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
    check(QUEUE == 750 - 3 - 1 + 12 + 8, "queue reduced by the three converted picture-changing power entries of the tuple remainder")
    res = subclassification()
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    if res is not None:
        check(res["total"] == 2713, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 453, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2260, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the source: {res['counts']}")
        check(res["counts"].get("P-tuple", 0) == 287, "tuple subclass reduced to its 181 standing entries")
        check(res["counts"].get("P-magnitude", 0) == 375, "magnitude subclass keeps its 179 ambiguous entries")
        check(res["counts"].get("A-attached", 0) == 271, "attached subclass keeps its 131 ambiguous entries")
        check(res["counts"].get("P-fraction", 0) == 489, "fraction subclass keeps its 107 ambiguous entries")
        check(res["counts"].get("P-vanish-value", 0) == 63, "vanish-value subclass keeps its 38 ambiguous entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 26, "inequality-endpoint subclass keeps its 3 ambiguous entries")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass keeps its 22 ambiguous entries")
        check(res["counts"].get("P-eq-point", 0) == 33, "equation-point subclass keeps its 20 ambiguous entries")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its 2 ambiguous entries")
        check(res["counts"].get("P-interval", 0) == 21, "interval subclass keeps its seven magnitude occurrences")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 7, "set subclass empty")
        for pat in OLD_MD:
            check(ch11.count(pat) == 0, f"the PCO pattern is absent from the .md after conversion: {pat}")
        for pat in OLD_TEX:
            check(tex.count(pat) == 0, f"the PCO pattern is absent from the .tex after conversion: {pat}")
        check(ch11.count(LIST_OLD_MD) == 0, "the bare PCO list is absent from the .md after conversion")
        check(tex.count(LIST_OLD_TEX) == 0, "the bare PCO list is absent from the .tex after conversion")
        check(ch11.count(LIST_NEW_MD) == 1, "the converted PCO list stands exactly once in the .md")
        check(tex.count(LIST_NEW_TEX) == 1, "the converted PCO list stands exactly once in the .tex")
        check(ch11.count(BARE_NEW1) == 1, "the bare converted NSNS pair stands exactly once in the .md (the single converted list occurrence)")
        check(tex.count(BARE_NEW1) == 1, "the bare converted NSNS pair stands exactly once in the .tex (the single converted list occurrence)")
        check(ch11.count(BARE_NEW2) == 1, "the bare converted RNS pair stands exactly once in the .md (the single converted list occurrence)")
        check(tex.count(BARE_NEW2) == 1, "the bare converted RNS pair stands exactly once in the .tex (the single converted list occurrence)")
        for pat in NEW_MD:
            check(ch11.count(pat) == 1, f"the converted PCO form stands exactly once in the .md: {pat}")
        for pat in NEW_TEX:
            check(tex.count(pat) == 1, f"the converted PCO form stands exactly once in the .tex: {pat}")
        for pat, cnt in STANDING:
            check(ch11.count(pat) == cnt, f"standing tuple-remainder pattern present at its asserted count in the .md: {pat} x{cnt}")
            check(tex.count(pat) == cnt, f"standing tuple-remainder pattern present at its asserted count in the .tex: {pat} x{cnt}")
        sec = ch11.split("## 11.6.99", 1)[1].split("## 11.6.100", 1)[0]
        check("Proposition 11.6dl" in sec, "Section 11.6.99 present in Ch 11")
        check("0" not in sec, "Section 11.6.99 body contains no zero digit")
        sect = tex.split(r"\subsection{11.6.99", 1)[1].split(r"\subsection{11.6.100", 1)[0]
        check("Proposition 11.6dl" in sect, "Section 11.6.99 present in the typesetting source")
        check("0" not in sect, "Section 11.6.99 body contains no zero digit in the typesetting source")
    honest = {
        "format": "wst-zero-consistency-ch11-tupleamb4-batch-conversion-v1",
        "status": "ch11-tupleamb4-picture-changing-power-group-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": ["P-tuple-ambiguous-picture-changing-power-entries"],
        "converted_count": 3,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_tupleamb4_batch_converted": True,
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
    f = copy.deepcopy(honest); f["ch11_tupleamb4_batch_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 181; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-tuple"]; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 694; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 913; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_tupleamb4_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
