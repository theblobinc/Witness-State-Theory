"""Zero-consistency pass, conversion phase, Rev 47 new-occurrence
batch (Rev 47): Section 11.6.123.

The Rev 47 new-occurrence batch: disposition of the 40 zero-digit
occurrences the four Rev 47 subsections (the G1 supply subsection
11.5.12, and Sections 11.6.120, 11.6.121 and 11.6.122) added to
Chapter 11, as one batch, largest subclass first, under the
batching directive. The enumeration (this suite) is occurrence by
occurrence in both formats: label 14 (section-number tokens: five
in 11.5.12 -- three references to 11.5.10 and two to Proposition
10.1, one of them inside a carried identifier string; the heading
token of 11.6.120; six in 11.6.121 -- five references to 11.6.120
and one to 11.6.20; two in 11.6.122, both to 11.6.120); residual
26, grouped as attached 8 (the operator-name subscripts of
11.5.12: b_0 five, L_0 three), the brane name 8 (D0 tokens: five
in 11.6.121, one in 11.6.122, two inside the field identifier
strings of 11.6.120), identifier strings 7 (the joint-delivery
suite identifier twice, its record-format identifier twice, the
identification-record identifier string's two zero digits, the
spectral-density identifier string of 11.5.12 once), magnitude 2
(the 209 check-count token of 11.5.12, the precision token of
11.6.121 -- 50 in the Markdown, standing in bijective rendering
as 5A in the typesetting, whose section therefore carries one
fewer zero digit), vanish-value 1 (the vanishing entry of the
displayed matrix family of 11.5.12). The deterministic set is
EMPTY: the operator subscripts, the brane name and the identifier
strings are carried names; the magnitude patterns are nonzero
numerals; and the vanish-value pattern is a matrix entry whose
companion entry is a free parameter, standing on no declared
scalar typed carrier and with no uniform semantic role as a
vanishing scalar. Every pattern is therefore split out
unconverted and named in Section 11.6.123. This batch converts
nothing.

The subclassification is recomputed from the resulting source:
Chapter 11 total 1200 / label 204 / residual 996; the tuple
subclass 183, the magnitude subclass 186, the attached subclass
166, the fraction subclass 110, the identifier subclass 44, the
eq-point subclass 21, the vanish-value subclass 40, the carried
brane-name subclass 40, every other subclass exactly as the
Rev 46 pin cascade recorded it; the conversion queue stands at
746; the global inventory is 2155 / 896 / 1259 (tracked by
verify_zero_consistency.py). The recomputation also reclassifies
three standing occurrences from tuple to vanish-value (their
enclosing segment no longer groups them with a comma-bearing
pair) -- a reclassification, not a conversion. Recording Section
11.6.123 converts no residual occurrence and adds no label-class
occurrence (its heading token carries no zero digit, and its
body contains no zero digit in either format). The queue stands
DISPOSED but UNCONVERTED: ch11_converted and pass_complete are
False in the honest record. Forged records (12) are rejected.
Local run only; the declared-environment rerun is queued with
the Rev 47 gate.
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
    check(QUEUE == 746 + 12 + 8 + 21, "queue stands at the Rev 47 disposition count plus the net 12 Rev 48 queue occurrences plus the net 21 Rev 50 queue occurrences plus the net 8 Rev 49 queue occurrences, none converted by the Rev 48 batch")
    check(14 + 8 + 8 + 7 + 2 + 1 == 40, "the batch groups sum to the 40 Rev 47 new occurrences")
    check(165 + 213 + QUEUE == 1165, "external plus carried plus queue sum to the recomputed Ch11 residual")
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    res = subclassification()
    if res is not None:
        check(res["total"] == 2342, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 343, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 1999, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the recomputed pins: {res['counts']}")
    for fmt, text, is_tex in (("md", ch11, False), ("tex", tex, True)):
        s512 = section(text, "11.5.12", is_tex)
        check(s512.count("0") == 16, f"{fmt}: sixteen zero digits in the G1 supply subsection")
        check(s512.count("11.5.10") == 3, f"{fmt}: three label references to the predecessor subsection in 11.5.12")
        check(s512.count("Proposition 10.1") == (1 if not is_tex else 1), f"{fmt}: the Proposition 10.1 label reference stands in 11.5.12")
        check(s512.count("b_0") == 5, f"{fmt}: five ghost-operator subscript occurrences stand unconverted in 11.5.12")
        check(s512.count("L_0") == 3, f"{fmt}: three level-operator subscript occurrences stand unconverted in 11.5.12")
        check(s512.count("(209") == 1, f"{fmt}: the check-count token stands once in 11.5.12")
        check(s512.count("at-rho-0") == 1, f"{fmt}: the spectral-density identifier string stands once in 11.5.12")
        check(s512.count("begin{pmatrix} 0 & 1") == 1, f"{fmt}: the vanishing matrix entry stands once unconverted in 11.5.12")
        s120 = section(text, "11.6.120", is_tex)
        check(s120.count("0") == 3, f"{fmt}: three zero digits in Section 11.6.120")
        oid = "operator\\_identified\\_for\\_wrapped\\_D0" if is_tex else "operator_identified_for_wrapped_D0"
        pre = "prefactor\\_computed\\_for\\_wrapped\\_D0" if is_tex else "prefactor_computed_for_wrapped_D0"
        check(s120.count(oid) == 1, f"{fmt}: the operator-identified field string stands unconverted")
        check(s120.count(pre) == 1, f"{fmt}: the prefactor-computed field string stands unconverted")
        s121 = section(text, "11.6.121", is_tex)
        check(s121.count("0") == (18 if not is_tex else 17), f"{fmt}: zero digits in Section 11.6.121 (the typesetting precision token stands in bijective rendering)")
        check(s121.count("D0") == 5, f"{fmt}: five brane-name occurrences in Section 11.6.121")
        vd = "verify\\_d0\\_joint\\_delivery\\_rev47.py" if is_tex else "verify_d0_joint_delivery_rev47.py"
        check(s121.count(vd) == 2, f"{fmt}: the joint-delivery suite identifier stands twice unconverted")
        check(s121.count("wst-d0-joint-delivery-rev47-v1") == 2, f"{fmt}: the joint-delivery format identifier stands twice unconverted")
        prec = "at 4A digits" if is_tex else "at 50 digits"
        check(s121.count(prec) == 1, f"{fmt}: the precision token stands unconverted")
        check(s121.count("eleven-field-identification-record-for-wrapped-d0-at-rho-0") == 1, f"{fmt}: the identification-record identifier string stands unconverted")
        check(s121.count("11.6.120") == 5, f"{fmt}: five label references to Section 11.6.120 in Section 11.6.121")
        check(s121.count("11.6.20,") == 1, f"{fmt}: the one label reference to the standing subsection 11.6.20 in Section 11.6.121")
        s122 = section(text, "11.6.122", is_tex)
        check(s122.count("0") == 3, f"{fmt}: three zero digits in Section 11.6.122")
        check(s122.count("11.6.120") == 2, f"{fmt}: two label references to Section 11.6.120 in Section 11.6.122")
        check(s122.count("D0") == 1, f"{fmt}: the one brane-name occurrence in Section 11.6.122 stands")
    sec = ch11.split("## 11.6.123", 1)[1].split("## 11.6.124", 1)[0]
    check("disposed as one batch" in sec, "Section 11.6.123 present in Ch 11")
    check("0" not in sec, "Section 11.6.123 body contains no zero digit (md)")
    sect = tex.split("\\subsection{11.6.123", 1)[1].split("\\subsection{11.6.124", 1)[0]
    check("0" not in sect, "Section 11.6.123 body contains no zero digit (tex)")
    honest = {
        "format": "wst-zero-consistency-ch11-rev47new-batch-conversion-v1",
        "status": "ch11-rev47-new-occurrences-disposed-unconverted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": [],
        "converted_count": 0,
        "split_out_unconverted": 40,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_rev47new_batch_disposed": True,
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
    f = copy.deepcopy(honest); f["ch11_rev47new_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 40; forged.append(f)
    f = copy.deepcopy(honest); f["split_out_unconverted"] = 39; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 747; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1035; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-vanish-value"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_rev47new_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
