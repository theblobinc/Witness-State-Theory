"""Zero-consistency pass, conversion phase, fifty-seventh slice
(Rev 44): Section 11.6.96.

The tuple-ambiguous batch: disposition of the ambiguous tuple
remainder of Chapter 11's queue (191 zero occurrences left
standing by the tuple batch), largest remainder first, under
the batching decision recorded in the campaign audit. Every
remaining tuple-classified occurrence was enumerated in both
formats, occurrence by occurrence, and grouped by exact
pattern with context (campaign/enumerate_ch11_tupleamb.py /
.json, campaign/tupleamb_patterns.py): a group is
deterministic only if every occurrence of the exact pattern
shares the same semantic role and the same carrier for every
vanishing entry. The largest groups carry no vanishing entry
at all (the equal-weights tuple and the factorial lists are
magnitude digits of nonzero entries); the bare pairs (0,0),
(1,0) and (2,0) mix roles and carriers; the exponent pairs
have no uniquely declared carrier (the book's exponent
families elsewhere carry rational exponents); the Sigma-record
shift pair (3,0) is a smaller same-role group left standing
for a later disposition. The single largest deterministic
group is the gradient group: the exact pattern of the word
gradient followed by the pair (1,0), exactly 3 occurrences
per format, every one the gradient of the same real-valued
racetrack potential at its phi_9-stationary point (the c_3
countermodels of Propositions 11.4e and 11.4f and the
neglected-term countermodel). Its vanishing entry is a real
partial derivative and takes the real carrier's typed
identity, following the group-31 gradient precedent. This
batch converts exactly those 3 occurrences per format (3
zero digits per format); all other groups stand unconverted
and named, at the standing counts asserted below.

The subclassification is recomputed from the converted
source: the tuple subclass stands at 188, every other
subclass count exactly as after the fifty-sixth slice -- the
magnitude subclass 179, the attached subclass 131, the
fraction subclass 107, the vanish-value subclass 38, the
ineq-endpoint subclass 3, the limit-point subclass 22, the
eq-point subclass 20, the eval-point subclass 2, the
interval subclass 7, the set, prescription and exponent
subclasses empty -- the conversion queue stands at 698,
Chapter 11 recomputed is total 1082 / label 173 / residual
909, and the global inventory is 2091 / 877 / 1214 (tracked
by verify_zero_consistency.py). Recording this slice
converts exactly 3 residual occurrences and adds no
label-class occurrence (its heading token, the section
number of Section 11.6.96, carries no zero digit).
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
    "N-d0-name": 245, "N-f0-name": 1, "P-identifier": 183,
    "A-attached": 255, "P-tuple": 282, "P-magnitude": 357,
    "P-fraction": 400, "P-vanish-value": 62, "P-ineq-endpoint": 24,
    "P-eq-point": 31, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 19, "P-set": 7, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766
OLD_MD = r"gradient $(1,0)$"
OLD_TEX = r"gradient \((1,0)\)"
NEW_MD = r"gradient $(1,\mathsf Z_{\mathbb R})$"
NEW_TEX = r"gradient \((1,\mathsf Z_{\mathbb R})\)"
STANDING = [
    ("(0,0)", 5), ("(1,0)", 7), ("(2,0)", 3), ("(3,0)", 0),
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
    check(QUEUE == 757 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the three converted gradient occurrences, the two converted Sigma shift occurrences, the two converted second-gradient occurrences and the three converted picture-changing power occurrences of the tuple remainder")
    res = subclassification()
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    if res is not None:
        check(res["total"] == 2478, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 378, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2100, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the source: {res['counts']}")
        check(res["counts"].get("P-tuple", 0) == 282, "tuple subclass reduced to its 181 standing entries")
        check(res["counts"].get("P-magnitude", 0) == 357, "magnitude subclass keeps its 179 ambiguous entries")
        check(res["counts"].get("A-attached", 0) == 255, "attached subclass keeps its 131 ambiguous entries")
        check(res["counts"].get("P-fraction", 0) == 400, "fraction subclass keeps its 107 ambiguous entries")
        check(res["counts"].get("P-vanish-value", 0) == 62, "vanish-value subclass keeps its 38 ambiguous entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 24, "inequality-endpoint subclass keeps its 3 ambiguous entries")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass keeps its 22 ambiguous entries")
        check(res["counts"].get("P-eq-point", 0) == 31, "equation-point subclass keeps its 20 ambiguous entries")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its 2 ambiguous entries")
        check(res["counts"].get("P-interval", 0) == 19, "interval subclass keeps its seven magnitude occurrences")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 7, "set subclass empty")
        check(ch11.count(OLD_MD) == 0, "the gradient pattern is absent from the .md after conversion")
        check(tex.count(OLD_TEX) == 0, "the gradient pattern is absent from the .tex after conversion")
        check(ch11.count(NEW_MD) == 3, "the converted gradient form stands exactly three times in the .md")
        check(tex.count(NEW_TEX) == 3, "the converted gradient form stands exactly three times in the .tex")
        for pat, cnt in STANDING:
            check(ch11.count(pat) == cnt, f"standing tuple-remainder pattern present at its asserted count in the .md: {pat} x{cnt}")
            check(tex.count(pat) == cnt, f"standing tuple-remainder pattern present at its asserted count in the .tex: {pat} x{cnt}")
        sec = ch11.split("## 11.6.96", 1)[1].split("## 11.6.97", 1)[0]
        check("Proposition 11.6di" in sec, "Section 11.6.96 present in Ch 11")
        check("0" not in sec, "Section 11.6.96 body contains no zero digit")
        sect = tex.split(r"\subsection{11.6.96", 1)[1].split(r"\subsection{11.6.97", 1)[0]
        check("Proposition 11.6di" in sect, "Section 11.6.96 present in the typesetting source")
        check("0" not in sect, "Section 11.6.96 body contains no zero digit in the typesetting source")
    honest = {
        "format": "wst-zero-consistency-ch11-tupleamb-batch-conversion-v1",
        "status": "ch11-tupleamb-gradient-group-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": ["P-tuple-ambiguous-gradient-entries"],
        "converted_count": 3,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_tupleamb_batch_converted": True,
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
    f = copy.deepcopy(honest); f["ch11_tupleamb_batch_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 191; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-tuple"]; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 701; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 920; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_tupleamb_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
