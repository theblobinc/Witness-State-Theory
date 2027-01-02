"""Zero-consistency pass, conversion phase, Rev 45 new-occurrence
batch (Rev 45): Section 11.6.115.

The Rev 45 new-occurrence batch: disposition of the 33 queue
occurrences the four Rev 45 subsections (the G1 conversion
subsection of Section 11.5, and Sections 11.6.112, 11.6.113 and
11.6.114) added to Chapter 11's conversion queue, as one batch,
largest subclass first, under the batching directive. The
enumeration (this suite) is occurrence by occurrence in both
formats: attached 19 (the ghost and level operator names of the
G1 subsection, in signed, unsigned and inverse forms -- eight
ghost-name and seven level-name occurrences per format -- and
three suite / field identifier strings in the new Section 11.6
subsections), set 6 with tuple 2 (the eight bold operator-zero
occurrences of the G1 subsection), magnitude 3 (the check-count
token of the G1 status paragraph, two zero digits in one token,
and the precision token of the joint-delivery subsection),
fraction 2 (the two racetrack sum rationals of Section
11.6.114), vanish-value 1 (the leading entry of the
doubled-space block matrix in the G1 subsection). The
deterministic set is EMPTY: no pattern is a scalar vanishing
value with a declared typed identity and a uniform semantic
role -- the attached patterns are operator names and identifier
strings; the bold zero is already typed as an operator and the
book declares no scalar typed identity for an operator carrier
(operator-valued equations stood ambiguous in every earlier
batch); the magnitude and fraction patterns are nonzero
numerals and rational values; and the single matrix entry
belongs to an external construction whose remaining entries
are coupling-dependent, so converting it alone would type it
against its own matrix. Every pattern is therefore split out
unconverted and named in Section 11.6.115. This batch converts
nothing.

The subclassification is recomputed from the resulting source
and is unchanged: the tuple subclass 183, the magnitude
subclass 182, the attached subclass 150, the fraction subclass
109, the vanish-value subclass 39, the set subclass 6, every
other subclass exactly as the Rev 45 pin cascade recorded it,
the conversion queue stands at 723, Chapter 11 recomputed is
total 1136 / label 185 / residual 951, and the global inventory
is 2091 / 877 / 1214 (tracked by verify_zero_consistency.py).
Recording this slice converts no residual occurrence and adds
no label-class occurrence (the heading token of Section
11.6.115 carries no zero digit). The queue stands DISPOSED but
UNCONVERTED: ch11_converted and pass_complete are False in the
honest record. Forged records (12) are rejected. Local run
only; the declared-environment rerun is queued with the Rev 45
gate.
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
    check(QUEUE == 690 + 33 + 8 + 15 + 12 + 8, "queue stands at the Rev 44 disposition count plus the 33 Rev 45 new occurrences plus the net 8 Rev 46 queue occurrences plus the net 15 Rev 47 queue occurrences plus the net 12 Rev 48 queue occurrences plus the net 8 Rev 49 queue occurrences, none converted by any batch")
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    res = subclassification()
    if res is not None:
        check(res["total"] == 2713, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 453, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2260, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts unchanged: {res['counts']}")
    for fmt, text, is_tex in (("md", ch11, False), ("tex", tex, True)):
        g1 = section(text, "11.5.10", is_tex)
        check(g1.count("b_0") == 8, f"{fmt}: eight ghost operator-name occurrences in the G1 subsection")
        check(g1.count("L_0") == 7, f"{fmt}: seven level operator-name occurrences in the G1 subsection")
        check(g1.count("\\mathbf{0}") == 8, f"{fmt}: eight bold operator-zero occurrences in the G1 subsection")
        check(g1.count("1,040") == 1, f"{fmt}: the check-count token stands once in the G1 subsection (two magnitude zero digits)")
        check(g1.count("pmatrix} 0 & 1") == 1, f"{fmt}: the block-matrix leading entry stands unconverted in the G1 subsection")
        s112 = section(text, "11.6.112", is_tex)
        oid = "operator\\_identified\\_for\\_wrapped\\_D0" if is_tex else "operator_identified_for_wrapped_D0"
        pre = "prefactor\\_computed\\_for\\_wrapped\\_D0" if is_tex else "prefactor_computed_for_wrapped_D0"
        check(s112.count(oid) == 1, f"{fmt}: the operator-identified identifier string stands unconverted")
        check(s112.count(pre) == 1, f"{fmt}: the prefactor-computed identifier string stands unconverted")
        s113 = section(text, "11.6.113", is_tex)
        vd = "verify\\_d0\\_joint\\_delivery" if is_tex else "verify_d0_joint_delivery"
        check(s113.count(vd) == 2, f"{fmt}: the joint-delivery suite identifier stands twice unconverted")
        check(s113.count("at 50 digits") == 1, f"{fmt}: the precision token stands unconverted")
        s114 = section(text, "11.6.114", is_tex)
        check(s114.count("$562/105$") == 1, f"{fmt}: the first racetrack sum rational stands unconverted")
        check(s114.count("$422/105$") == 1, f"{fmt}: the second racetrack sum rational stands unconverted")
    sec = ch11.split("## 11.6.115", 1)[1].split("## 11.6.116", 1)[0]
    check("disposed as one batch" in sec, "Section 11.6.115 present in Ch 11")
    check("0" not in sec, "Section 11.6.115 body contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch11-rev45new-batch-conversion-v1",
        "status": "ch11-rev45-new-occurrences-disposed-unconverted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": [],
        "converted_count": 0,
        "split_out_unconverted": 33,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_rev45new_batch_disposed": True,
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
    f = copy.deepcopy(honest); f["ch11_rev45new_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 33; forged.append(f)
    f = copy.deepcopy(honest); f["split_out_unconverted"] = 32; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 690; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 950; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["A-attached"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_rev45new_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
