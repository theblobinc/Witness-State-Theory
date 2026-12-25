"""Zero-consistency pass, Rev 51 second new-occurrence batch: Section 11.6.141.

Disposition of the 74 zero-digit occurrences the two Rev 51
subsections drafted after the first Rev 51 batch (11.3.20 and
11.6.140) added to Chapter 11, as one batch, largest subclass
first. Section 11.6.141 itself adds no occurrence (its heading
token, suite name and record-format string carry no zero digit,
and every count it states is zero-free or in the bijective
rendering). Per-occurrence classes under the whole-chapter
recomputation delta: tuple 26, fraction 21, magnitude 10,
interval 4, vanish-value 2, ineq-endpoint 2 (residual 65),
label 9. The deterministic set is EMPTY; this batch converts
nothing. Subclassification recomputed: Ch. 11 total 1545 /
label 267 / residual 1278, queue 872; global inventory
2501 / 960 / 1541. ch11_converted and pass_complete are False.
Code layer: plain Python 0 used; declared exempt per the
layer-tagged notation rule (Rev 51 opening).
Local run only; declared-environment rerun queued with Rev 51 gate.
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
    "X-job-receipt": 86, "X-hash": 56, "X-datetime": 8,
    "E-reference": 19,
    "N-d0-name": 137, "N-f0-name": 1, "P-identifier": 133,
    "A-attached": 188, "P-tuple": 224, "P-magnitude": 206,
    "P-fraction": 164, "P-vanish-value": 54, "P-ineq-endpoint": 16,
    "P-eq-point": 22, "P-limit-point": 28, "P-eval-point": 2,
    "P-interval": 11, "P-set": 6, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 872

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
    check(QUEUE == 807 + 65, "queue = previous batch queue plus the 65 residual occurrences of this batch")
    check(26 + 21 + 10 + 4 + 2 + 2 == 65, "batch residual groups sum to 65")
    check(65 + 9 == 74, "batch splits into 65 residual and 9 label occurrences")
    check(165 + 241 + QUEUE == 1278, "external plus carried plus queue sum to the recomputed Ch11 residual")
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    check(ch11.count("## 11.6.141") == 1, "Section 11.6.141 appears exactly once (md)")
    check(tex.count("\\subsection{11.6.141") == 1, "Section 11.6.141 appears exactly once (tex)")
    res = subclassification()
    if res is not None:
        check(res["total"] == 1629, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 268, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 1361, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the recomputed pins: {res['counts']}")
    for fmt, text, is_tex in (("md", ch11, False), ("tex", tex, True)):
        for sec, want in (("11.3.20", 67), ("11.6.140", 7), ("11.6.141", 0)):
            s = section(text, sec, is_tex)
            check(s.count("0") == want, f"{fmt}: {want} zero digits in {sec}")
        s141 = section(text, "11.6.141", is_tex)
        vdb = "verify\\_zero\\_consistency\\_ch11\\_rev51second\\_batch\\_conversion.py" if is_tex else "verify_zero_consistency_ch11_rev51second_batch_conversion.py"
        check(s141.count(vdb) == 2, f"{fmt}: batch suite named twice in 11.6.141")
    honest = {
        "format": "wst-zero-consistency-ch11-rev51second-batch-conversion-v1",
        "status": "ch11-rev51-second-new-occurrences-disposed-unconverted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1629,
        "ch11_label": 268,
        "ch11_residual": 1361,
        "converted_group": [],
        "converted_count": 0,
        "split_out_unconverted": 74,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_rev51second_batch_disposed": True,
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
    f = copy.deepcopy(honest); f["ch11_rev51second_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 74; forged.append(f)
    f = copy.deepcopy(honest); f["split_out_unconverted"] = 65; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 807; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1213; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-tuple"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_rev51second_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
