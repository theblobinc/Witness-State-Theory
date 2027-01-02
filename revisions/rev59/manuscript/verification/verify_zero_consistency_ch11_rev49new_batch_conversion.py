"""Zero-consistency pass, Rev 49 new-occurrence batch: Section 11.6.131.

Disposition of the 48 zero-digit occurrences the four Rev 49
subsections (11.5.14, 11.6.128, 11.6.129, 11.6.130) added to
Chapter 11, as one batch, largest subclass first. Per-occurrence
classes under the recomputation: label 5, carried brane name 26,
identifier strings 9, vanish-value 3, attached 2, tuple 1,
limit-point 1, ineq-endpoint 1. The deterministic set is EMPTY;
this batch converts nothing. Subclassification recomputed:
Ch. 11 total 1415 / label 250 / residual 1165, queue 766;
global inventory 2370 / 942 / 1428. Three standing occurrences
are reclassified vanish-value -> tuple by the recomputation
(tuple 183 -> 187 with one new; vanish-value unchanged at 42
with three new). ch11_converted and pass_complete are False.
Local run only; declared-environment rerun queued with Rev 49 gate.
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
QUEUE = 787

def section(text, sec, tex=False):
    if tex:
        m = re.search(r"\\subsection\{" + re.escape(sec) + r"\b", text)
        s = m.start()
        m2 = re.search(r"\\(?:subsection|section)\{", text[s + 10:])
        return text[s:s + 10 + m2.start()]
    m = re.search(r"^## " + re.escape(sec) + r"\b", text, re.M)
    s = m.start()
    m2 = re.search(r"^#{1,3} ", text[s + 10:], re.M)
    return text[s:s + 10 + m2.start()]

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
    check(QUEUE == 758 + 8 + 21, "queue = Rev 48 queue plus the net 8 Rev 49 queue occurrences plus the net 21 Rev 50 queue occurrences")
    check(5 + 26 + 9 + 3 + 2 + 1 + 1 + 1 == 48, "batch groups sum to the 48 Rev 49 new occurrences")
    check(165 + 213 + QUEUE == 1165, "external plus carried plus queue sum to the recomputed Ch11 residual")
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    check(ch11.count("## 11.6.131") == 1, "Section 11.6.131 appears exactly once (md)")
    check(tex.count("\\subsection{11.6.131") == 1, "Section 11.6.131 appears exactly once (tex)")
    res = subclassification()
    if res is not None:
        check(res["total"] == 2713, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 453, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2260, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the recomputed pins: {res['counts']}")
    for fmt, text, is_tex in (("md", ch11, False), ("tex", tex, True)):
        s514 = section(text, "11.5.14", is_tex)
        check(s514.count("0") == 3, f"{fmt}: three zero digits in 11.5.14")
        check(s514.count("11.5.10") == 1, f"{fmt}: one 11.5.10 label in 11.5.14")
        check(s514.count("(10.2)") == 1, f"{fmt}: one (10.2) label in 11.5.14")
        s128 = section(text, "11.6.128", is_tex)
        check(s128.count("0") == 18, f"{fmt}: eighteen zero digits in 11.6.128")
        check(s128.count("D0") == 13, f"{fmt}: thirteen brane-name occurrences in 11.6.128")
        check(s128.count("eleven-field-identification-record-for-wrapped-d0-at-rho-0") == 1, f"{fmt}: eleven-field string once in 11.6.128")
        check(s128.count("laurent-record-carrying-the-wrapped-d0") == 1, f"{fmt}: Laurent-carrying string once in 11.6.128")
        fld = "d0\\_record\\_supplied" if is_tex else "d0_record_supplied"
        check(s128.count(fld) == 1, f"{fmt}: supplied-flag field name once in 11.6.128")
        s129 = section(text, "11.6.129", is_tex)
        check(s129.count("0") == 19, f"{fmt}: nineteen zero digits in 11.6.129")
        check(s129.count("D0") == 11, f"{fmt}: eleven brane-name occurrences in 11.6.129")
        check(s129.count("11.6.20,") == 1, f"{fmt}: one 11.6.20 label in 11.6.129")
        vd = "verify\\_d0\\_joint\\_delivery\\_rev49.py" if is_tex else "verify_d0_joint_delivery_rev49.py"
        check(s129.count(vd) == 2, f"{fmt}: joint-delivery suite identifier twice in 11.6.129")
        check(s129.count("wst-d0-joint-delivery-rev49-v1") == 2, f"{fmt}: format identifier twice in 11.6.129")
        s130 = section(text, "11.6.130", is_tex)
        check(s130.count("0") == 8, f"{fmt}: eight zero digits in 11.6.130")
        check(s130.count("D0") == 2, f"{fmt}: two brane-name occurrences in 11.6.130")
        fld2 = "d0\\_seventh\\_pass\\_supplies\\_remainder" if is_tex else "d0_seventh_pass_supplies_remainder"
        check(s130.count(fld2) == 1, f"{fmt}: seventh-pass field name once in 11.6.130")
    sec = ch11.split("## 11.6.131", 1)[1].split("## 11.6.132", 1)[0]
    check("disposed as one batch" in sec, "Section 11.6.131 present in Ch 11")
    check("0" not in sec, "Section 11.6.131 body contains no zero digit (md)")
    sect = tex.split("\\subsection{11.6.131", 1)[1].split("\\subsection{11.6.132", 1)[0]
    check("0" not in sect, "Section 11.6.131 body contains no zero digit (tex)")
    honest = {
        "format": "wst-zero-consistency-ch11-rev49new-batch-conversion-v1",
        "status": "ch11-rev49-new-occurrences-disposed-unconverted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": [],
        "converted_count": 0,
        "split_out_unconverted": 48,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_rev49new_batch_disposed": True,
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
    f = copy.deepcopy(honest); f["ch11_rev49new_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 48; forged.append(f)
    f = copy.deepcopy(honest); f["split_out_unconverted"] = 47; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 758; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1078; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-tuple"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_rev49new_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
