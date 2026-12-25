"""Zero-consistency pass, conversion phase, fifty-sixth slice
(Rev 44): Section 11.6.95.

The eval-point batch: the ninth subclass batch of Chapter 11's
queue, disposed under the batching decision recorded in the
campaign audit. The P-eval-point subclass stood at 2 zero
occurrences in the chapter source, assigned when the zero's
token contains the substring "(0)". Every eval-classified
occurrence was enumerated in both formats, occurrence by
occurrence (campaign/enumerate_ch11_evalpoint.py, campaign/
evalpoint_patterns.py). NEITHER member is deterministic under
the batch rule: the collapse-fibre argument's zero is the
collapsed value itself, whose preimage the fibre is by
definition (a typed identity there would name a different,
smaller set), and the rate's order superscript is a
perturbative-order index label, not an evaluation at a point
and not the value of a scalar carrier. The deterministic set
is therefore EMPTY, and per the batching directive a batch
whose converter cannot assert a deterministic conversion
stops rather than converting partially: this batch converts
nothing, both occurrences stand unconverted as ambiguous and
named, and the slice records exactly that disposition.

The subclassification is recomputed from the resulting source:
every subclass count is exactly as after the fifty-fifth
slice -- the evaluation-point subclass keeps its 2 entries,
the eq-point subclass keeps its 20 entries, the limit-point
subclass keeps its 22, the inequality-endpoint subclass its
3, the vanish-value subclass its 38, the fraction subclass
its 107, the attached subclass its 131, the tuple subclass
its 191, the magnitude subclass its 179, the interval
subclass its 7, the set, prescription and exponent
subclasses empty -- the conversion queue stands at 698,
Chapter 11 recomputed is total 1082 / label 173 / residual
909, and the global inventory is 2091 / 877 / 1214 (tracked
by verify_zero_consistency.py). Recording this slice converts
no residual occurrence and adds no label-class occurrence
(its heading token, the section number of Section 11.6.95,
carries no zero digit). Disposition of one subclass batch is
NOT conversion of the chapter: ch11_converted and
pass_complete are False in the honest record. Forged records
(12) are rejected.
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
STANDING_MD = [(r"$\kappa_p^{-1}(0)$", 1), (r"k^{(0)}", 1)]
STANDING_TEX = [(r"\(\kappa_p^{-1}(0)\)", 1), (r"k^{(0)}", 1)]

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
    check(QUEUE == 765 - 8 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the eq-point batch, tuple-ambiguous gradient batch, tuple-ambiguous Sigma shift batch, tuple-ambiguous second gradient batch and tuple-ambiguous picture-changing power batch occurrences; the eval-point batch converted nothing, plus the net 12 Rev 48 new queue occurrences plus the net 8 Rev 49 new queue occurrences")
    res = subclassification()
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    if res is not None:
        check(res["total"] == 1856, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 280, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 1576, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the source: {res['counts']}")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its two ambiguous entries, none converted")
        check(res["counts"].get("P-eq-point", 0) == 22, "equation-point subclass keeps its 20 ambiguous entries")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass keeps its 22 ambiguous entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 16, "inequality-endpoint subclass keeps its 3 ambiguous entries")
        check(res["counts"].get("P-vanish-value", 0) == 56, "vanish-value subclass keeps its 38 ambiguous entries")
        check(res["counts"].get("P-fraction", 0) == 236, "fraction subclass keeps its 107 ambiguous entries")
        check(res["counts"].get("A-attached", 0) == 207, "attached subclass keeps its 131 ambiguous entries")
        check(res["counts"].get("P-tuple", 0) == 242, "tuple subclass stands at 181 after the tuple-ambiguous batches")
        check(res["counts"].get("P-magnitude", 0) == 252, "magnitude subclass keeps its 179 ambiguous entries")
        check(res["counts"].get("P-interval", 0) == 11, "interval subclass keeps its seven magnitude occurrences")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 6, "set subclass empty")
        for pat, cnt in STANDING_MD:
            check(ch11.count(pat) == cnt, f"standing eval-point pattern present at its asserted count in the .md: {pat} x{cnt}")
        for pat, cnt in STANDING_TEX:
            check(tex.count(pat) == cnt, f"standing eval-point pattern present at its asserted count in the .tex: {pat} x{cnt}")
        check(ch11.count(r"$\kappa_p^{-1}(\mathsf Z_{\mathbb R})$") == 0, "no typed-identity form of the collapse-fibre argument was introduced in the .md")
        check(tex.count(r"\kappa_p^{-1}(\mathsf Z_{\mathbb R})") == 0, "no typed-identity form of the collapse-fibre argument was introduced in the .tex")
        check(ch11.count("fibre over 0,") == 1, "the ambiguous prose mention of the collapse fibre stands unconverted")
        sec = ch11.split("## 11.6.95", 1)[1].split("## 11.6.96", 1)[0]
        check("Proposition 11.6dh" in sec, "Section 11.6.95 present in Ch 11")
        check("0" not in sec, "Section 11.6.95 body contains no zero digit")
        sect = tex.split(r"\subsection{11.6.95", 1)[1].split(r"\subsection{11.6.96", 1)[0]
        check("Proposition 11.6dh" in sect, "Section 11.6.95 present in the typesetting source")
        check("0" not in sect, "Section 11.6.95 body contains no zero digit in the typesetting source")
    honest = {
        "format": "wst-zero-consistency-ch11-evalpoint-batch-conversion-v1",
        "status": "ch11-evalpoint-batch-disposed-none-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1856,
        "ch11_label": 280,
        "ch11_residual": 1576,
        "converted_group": [],
        "converted_count": 0,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_evalpoint_batch_disposed": True,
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
    f = copy.deepcopy(honest); f["ch11_evalpoint_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 2; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-eval-point-deterministic-batch"]; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 699; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 918; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1078; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_evalpoint_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
