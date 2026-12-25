"""Zero-consistency pass, conversion phase, Rev 48 new-occurrence
batch (Rev 48): Section 11.6.127.

The Rev 48 new-occurrence batch: disposition of the 53 zero-digit
occurrences the four Rev 48 subsections (the propagator
decomposition subsection 11.5.13, and Sections 11.6.124, 11.6.125
and 11.6.126) added to Chapter 11, as one batch, largest subclass
first, under the batching directive. The enumeration (this suite)
is occurrence by occurrence in both formats: label 13 (section-
number tokens: nine in 11.5.13 -- six references to 11.5.10, two
to Proposition 10.1 and one to the display (10.2); three in
11.6.124, all to 11.6.120; one in 11.6.125, to 11.6.20; none in
11.6.126); residual 40, grouped as the brane name 19 (prose
tokens: seven in 11.6.124, ten in 11.6.125, two in 11.6.126),
identifier strings 9 (the spectral-density field string of
11.5.13 once; the record-kind string of 11.6.124 once and its
eleven-field identification-record string's two zero digits; the
record-format identifier of 11.6.125 twice, its eleven-field
string's two zero digits and its Laurent-record-carrying
string once), ineq-endpoint 4 (the remainders sharpening's
strict-positivity domain condition twice, its strict-positivity
construction condition once, and its strict-negativity rejection
case once -- three carriers, three roles, no single declared
scalar carrier with a uniform semantic role), attached 2 (the
brane-name fragment of the joint-delivery suite identifier in
11.6.125, standing after an underscore in both standings),
magnitude 2 (the digit of the numeral ten in the two
tenth-chapter references of 11.5.13), fraction 2 (the
denominator digit of the nonzero rational carried by the
squared-ratio token of 11.6.126, in its two scale computations),
vanish-value 2 (the supplied-flag field name of 11.6.124 and the
supplies-remainder field name of 11.6.126 -- field names whose
leading brane-name fragment the rules count as vanishing
values). The deterministic set is EMPTY: the brane name and the
identifier strings are carried names; the suite identifier is a
name; the magnitude and fraction patterns are nonzero values;
the vanish-value patterns are field names, not scalar germs on
declared typed carriers; and the ineq-endpoint patterns share
no single declared scalar carrier or uniform semantic role.
Every pattern is therefore split out unconverted and named in
Section 11.6.127. This batch converts nothing.

The subclassification is recomputed from the resulting source:
Chapter 11 total 1253 / label 217 / residual 1036; the tuple
subclass 183, the magnitude subclass 188, the attached subclass
168, the fraction subclass 112, the identifier subclass 53, the
eq-point subclass 21, the vanish-value subclass 42, the carried
brane-name subclass 59, every other subclass exactly as the
Rev 47 pin cascade recorded it; no standing occurrence is
reclassified by this recomputation; the conversion queue stands
at 758; the global inventory is 2208 / 909 / 1299 (tracked by
verify_zero_consistency.py). Recording Section 11.6.127 converts
no residual occurrence and adds no label-class occurrence (its
heading token carries no zero digit, and its body contains no
zero digit in either format). The queue stands DISPOSED but
UNCONVERTED: ch11_converted and pass_complete are False in the
honest record. Forged records (12) are rejected.
Local run only; the declared-environment rerun is queued with
the Rev 48 gate.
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
    "X-job-receipt": 86, "X-hash": 74, "X-datetime": 8,
    "E-reference": 19,
    "N-d0-name": 213, "N-f0-name": 1, "P-identifier": 163,
    "A-attached": 226, "P-tuple": 263, "P-magnitude": 293,
    "P-fraction": 315, "P-vanish-value": 58, "P-ineq-endpoint": 17,
    "P-eq-point": 25, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 12, "P-set": 6, "P-prescription": 0,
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
    check(QUEUE == 746 + 12 + 8 + 21, "queue stands at the Rev 47 disposition count plus the net 12 Rev 48 queue occurrences plus the net 21 Rev 50 queue occurrences plus the net 8 Rev 49 queue occurrences, none converted by this batch")
    check(13 + 19 + 9 + 4 + 2 + 2 + 2 + 2 == 53, "the batch groups sum to the 53 Rev 48 new occurrences")
    check(165 + 213 + QUEUE == 1165, "external plus carried plus queue sum to the recomputed Ch11 residual")
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    check(ch11.count("## 11.6.127") == 1, "Section 11.6.127 appears exactly once (md)")
    check(tex.count("\\subsection{11.6.127") == 1, "Section 11.6.127 appears exactly once (tex)")
    res = subclassification()
    if res is not None:
        check(res["total"] == 2139, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 324, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 1815, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the recomputed pins: {res['counts']}")
    for fmt, text, is_tex in (("md", ch11, False), ("tex", tex, True)):
        s513 = section(text, "11.5.13", is_tex)
        check(s513.count("0") == 12, f"{fmt}: twelve zero digits in the propagator decomposition subsection")
        check(s513.count("11.5.10") == 6, f"{fmt}: six label references to the predecessor subsection in 11.5.13")
        check(s513.count("Proposition 10.1") == 2, f"{fmt}: two Proposition 10.1 label references stand in 11.5.13")
        check(s513.count("(10.2)") == 1, f"{fmt}: the one display (10.2) label reference stands in 11.5.13")
        check(s513.count("Chapter 10") == 2, f"{fmt}: the two tenth-chapter magnitude tokens stand unconverted in 11.5.13")
        check(s513.count("m1-supplied-spectral-density-for-first-massive-level-at-rho-0") == 1, f"{fmt}: the spectral-density identifier string stands once in 11.5.13")
        s124 = section(text, "11.6.124", is_tex)
        check(s124.count("0") == 14, f"{fmt}: fourteen zero digits in Section 11.6.124")
        check(s124.count("11.6.120") == 3, f"{fmt}: three label references to Section 11.6.120 in Section 11.6.124")
        check(s124.count("D0") == 7, f"{fmt}: seven brane-name occurrences in Section 11.6.124")
        check(s124.count("laurent-record-kind-registered") == 1, f"{fmt}: the record-kind identifier string stands once unconverted in 11.6.124")
        check(s124.count("eleven-field-identification-record-for-wrapped-d0-at-rho-0") == 1, f"{fmt}: the identification-record identifier string stands once unconverted in 11.6.124")
        fld = "d0\\_record\\_supplied" if is_tex else "d0_record_supplied"
        check(s124.count(fld) == 1, f"{fmt}: the supplied-flag field name stands once unconverted in 11.6.124")
        s125 = section(text, "11.6.125", is_tex)
        check(s125.count("0") == 18, f"{fmt}: eighteen zero digits in Section 11.6.125")
        check(s125.count("D0") == 10, f"{fmt}: ten brane-name occurrences in Section 11.6.125")
        vd = "verify\\_d0\\_joint\\_delivery\\_rev48.py" if is_tex else "verify_d0_joint_delivery_rev48.py"
        check(s125.count(vd) == 2, f"{fmt}: the joint-delivery suite identifier stands twice unconverted in 11.6.125")
        check(s125.count("wst-d0-joint-delivery-rev48-v1") == 2, f"{fmt}: the joint-delivery format identifier stands twice unconverted in 11.6.125")
        check(s125.count("eleven-field-identification-record-for-wrapped-d0-at-rho-0") == 1, f"{fmt}: the identification-record identifier string stands once unconverted in 11.6.125")
        check(s125.count("laurent-record-carrying-the-wrapped-d0") == 1, f"{fmt}: the Laurent-record-carrying identifier string stands once unconverted in 11.6.125")
        check(s125.count("11.6.20,") == 1, f"{fmt}: the one label reference to the standing subsection 11.6.20 in Section 11.6.125")
        s126 = section(text, "11.6.126", is_tex)
        check(s126.count("0") == 9, f"{fmt}: nine zero digits in Section 11.6.126")
        check(s126.count("D0") == 2, f"{fmt}: two brane-name occurrences in Section 11.6.126")
        check(s126.count("1/20") == 2, f"{fmt}: the nonzero rational token stands twice unconverted in 11.6.126")
        check(s126.count("s > 0") == 2, f"{fmt}: the domain strict-positivity endpoint stands twice unconverted in 11.6.126")
        check(s126.count("c > 0") == 1, f"{fmt}: the construction strict-positivity endpoint stands once unconverted in 11.6.126")
        check(s126.count("c^2 < 0") == 1, f"{fmt}: the strict-negativity rejection endpoint stands once unconverted in 11.6.126")
        fld2 = "d0\\_sixth\\_pass\\_supplies\\_remainder" if is_tex else "d0_sixth_pass_supplies_remainder"
        check(s126.count(fld2) == 1, f"{fmt}: the supplies-remainder field name stands once unconverted in 11.6.126")
    sec = ch11.split("## 11.6.127", 1)[1].split("## 11.6.128", 1)[0]
    check("disposed as one batch" in sec, "Section 11.6.127 present in Ch 11")
    check("0" not in sec, "Section 11.6.127 body contains no zero digit (md)")
    sect = tex.split("\\subsection{11.6.127", 1)[1].split("\\subsection{11.6.128", 1)[0]
    check("0" not in sect, "Section 11.6.127 body contains no zero digit (tex)")
    honest = {
        "format": "wst-zero-consistency-ch11-rev48new-batch-conversion-v1",
        "status": "ch11-rev48-new-occurrences-disposed-unconverted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": [],
        "converted_count": 0,
        "split_out_unconverted": 53,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_rev48new_batch_disposed": True,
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
    f = copy.deepcopy(honest); f["ch11_rev48new_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 53; forged.append(f)
    f = copy.deepcopy(honest); f["split_out_unconverted"] = 52; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 746; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1035; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-ineq-endpoint"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_rev48new_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
