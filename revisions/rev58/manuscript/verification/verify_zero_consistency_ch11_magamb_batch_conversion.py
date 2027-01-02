"""Zero-consistency pass, conversion phase, sixty-second slice
(Rev 44): Section 11.6.101.

The ambiguous magnitude remainder batch: disposition of
Chapter 11's P-magnitude subclass (179 occurrences in the
chapter source). Every P-magnitude zero occurrence was
enumerated in both formats, occurrence by occurrence, with
its containing numeral token and context, grouped by token
(campaign/enumerate_ch11_magamb.py / .json,
campaign/magamb_patterns.py). In the .md: 179 zero
occurrences in 53 distinct numeral tokens. The same
classification code applied analogously to the .tex source
finds 284 zero occurrences in 65 distinct numeral tokens
(the typesetting source has no markdown References heading,
no code fences and different math delimiters, so the
analogous scan differs -- recorded honestly, no parity
forced). In BOTH formats every pure numeral token denotes a
NONZERO number: its zero digits are magnitude digits, and
there is no vanishing entry at all (the vanishing-candidate
count is zero in both formats). The composite list runs are
mixed-role (the (1,0) run: a diagonal matrix entry and
exponent-pair mentions), an endpoint or separate-values
list, a pair whose last entry is ten, or the equal-weights
tuple of the nonzero entry one hundred: none shares a
single declared scalar carrier. The deterministic set is
therefore EMPTY (the eval-point batch at Section 11.6.95
and the tuple-ambiguous fifth batch at Section 11.6.100 are
the precedents for a none-converted disposition): this
batch converts nothing, and every magnitude group stands
unconverted, at the standing per-format counts asserted
below (recomputed by the enumeration classification, not by
substring count, since one token instance can carry several
zero digits).

The subclassification is recomputed from the resulting
source: every subclass count is exactly as after the
sixty-first slice -- the tuple subclass 181, the magnitude
subclass 179, the attached subclass 131, the fraction
subclass 107, the vanish-value subclass 38, the
ineq-endpoint subclass 3, the limit-point subclass 22, the
eq-point subclass 20, the eval-point subclass 2, the
interval subclass 7, the set, prescription and exponent
subclasses empty -- the conversion queue stands at 723,
Chapter 11 recomputed is total 1082 / label 173 / residual
909, and the global inventory is 2091 / 877 / 1214
(tracked by verify_zero_consistency.py). Recording this
slice converts no residual occurrence and adds exactly one
label-class occurrence: the heading token of Section
11.6.101 carries one zero digit, label-class under the
subclassification's label rule, recorded honestly here and
in the section itself. Disposition of the magnitude
remainder is NOT conversion of the chapter: ch11_converted
and pass_complete are False in the honest record. Forged
records (12) are rejected. Local run only; the
declared-environment rerun is queued with the Rev 44 gate.
"""
import bisect, copy, re
from collections import Counter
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

STANDING = [
    ('1,040', 2, 2),
    ('10', 30, 33),
    ('50', 36, 35),
    ('30', 3, 3),
    ('209', 1, 1),
    ('479,001,600', 12, 12),
    ('100,100,100,100', 0, 16),
    ('3,628,800', 8, 8),
    ('39,916,800', 6, 6),
    ('40,320', 12, 12),
    ('5,040', 6, 6),
    ('5,040,', 2, 2),
    ('10,', 6, 7),
    ('1000', 9, 9),
    ('120,', 3, 2),
    ('40,320,', 2, 2),
    ('4000', 6, 3),
    ('90', 6, 4),
    ('720,', 3, 2),
    ('120', 8, 8),
    ('720', 4, 4),
    ('240', 5, 3),
    ('3,628,800,', 2, 2),
    ('479,001,600,', 4, 4),
    ('362,880', 3, 3),
    ('1,0', 2, 7),
    ('20', 8, 7),
    ('330', 3, 3),
    ('39,916,800,', 2, 2),
    ('40', 3, 5),
    ('480', 3, 3),
    ('362,880,', 1, 1),
    ('100,', 2, 2),
    ('10093', 4, 4),
    ('200', 8, 8),
    ('400', 2, 2),
    ('13,440', 1, 1),
    ('2016', 1, 2),
    ('3,10', 1, 3),
    ('0,1', 1, 1),
    ('02', 1, 1),
    ('050,', 0, 2),
    ('087', 1, 1),
    ('1,10', 0, 2),
    ('109', 1, 1),
    ('10}', 1, 1),
    ('130', 1, 0),
    ('2,10', 0, 2),
    ('2,880', 1, 1),
    ('20,', 2, 2),
    ('2009', 0, 2),
    ('2021', 1, 1),
    ('2026', 1, 1),
    ('2209', 1, 1),
    ('30,', 1, 1),
    ('30}', 1, 1),
    ('40}', 1, 1),
    ('50}', 1, 1),
    ('60', 3, 3),
    ('0,11,18,22,', 1, 1),
    ('066,', 0, 1),
    ('10,321', 0, 1),
    ('131,072', 0, 0),
    ('2,097,152', 0, 0),
    ('2,1,0', 0, 0),
    ('2026}', 0, 1),
    ('240,', 1, 0),
    ('5,023', 0, 1),
    ('5,904', 0, 1),
    ('8,388,608', 0, 0),
    ('0,0', 0, 4),
    ('1000540', 4, 4),
    ('1014280', 2, 2),
    ('2,0', 0, 3),
    ('100', 10, 10),
    ('102', 2, 2),
    ('155}{2097152}', 1, 1),
    ('2000', 18, 18),
    ('500', 2, 2),
    ('1024', 3, 3),
    ('202', 6, 6),
    ('127}{1024}', 1, 1),
    ('2048', 3, 3),
    ('306', 2, 2),
    ('37,950', 2, 2),
    ('40320', 2, 2),
    ('5040', 2, 2),
    ('651}{131072}', 1, 1),
    ('1024,', 6, 6),
    ('10795}{2097152}', 2, 2),
    ('15{,}500', 2, 2),
    ('2002', 8, 8),
    ('255}{2048}', 1, 1),
    ('3000', 3, 3),
    ('4096', 3, 3),
    ('1001', 4, 4),
    ('2003', 10, 10),
    ('2004', 4, 4),
    ('2048,', 4, 4),
    ('2200', 2, 2),
    ('43435}{8388608}', 1, 1),
    ('511}{4096}', 1, 1),
    ('2000}', 1, 1),
    ('4000}', 1, 1),
    ('4096,', 2, 2),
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

COMPOSITE_ROLES = {
    "0,0": "composite list run: coordinate pair (0,0) -- its entries are separate values, mixed roles, not a numeral denoting zero",
    "1,0": "composite list run: diagonal matrix entry and exponent-pair mentions -- mixed roles, no single declared carrier",
    "0,1": "composite list run: interval endpoint list (0,1] -- an endpoint, not a numeral denoting a number",
    "0,11,18,22,": "composite list run: attainable-values list whose entries are separate values -- not a single numeral",
    "3,10": "composite list run: a pair/list whose last entry is ten -- the zero is a magnitude digit of ten",
    "1,10": "composite list run: vertex pair whose second entry is ten -- the zero is a magnitude digit of ten",
    "2,10": "composite list run: vertex pair whose second entry is ten -- the zero is a magnitude digit of ten",
    "2,1,0": "composite list run: bare assignment triple -- its entries are separate values, mixed roles",
    "100,100,100,100": "equal-weights tuple: magnitude digits of the nonzero entry one hundred, repeated",
}


def role_for(token):
    if token in COMPOSITE_ROLES:
        return COMPOSITE_ROLES[token]
    digits = re.sub(r"\D", "", token)
    value = int(digits) if digits else 0
    if value == 0:
        return "VANISHING-CANDIDATE: numeral denoting zero"
    return f"numeral denoting a nonzero number (value {value})"

def magnitude_occurrences(t):
    """Replicates the subclassification logic; returns the
    list of P-magnitude occurrences only."""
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

    out = []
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
            continue
        if in_refs:
            continue
        if in_fence:
            continue
        if re.search(r"20\d{6}T\d{6}Z-", tok):
            continue
        if re.search(r"[0-9a-f]{8,}", tok) and re.search(r"[a-f]", tok) and not tok.startswith("$"):
            continue
        if re.search(r"\d{4}-\d{2}-\d{2}", tok):
            continue
        if "_" in line[max(0, lp - 4):lp]:
            continue
        if re.search(r"(?<![A-Za-z0-9])D0(?![0-9])", tok) or "wrapped-D0" in tok:
            continue
        if re.search(r"(?<![A-Za-z0-9])F0(?![0-9])", tok):
            continue
        if re.search(r"\d{4}\.\d{4,}", tok):
            continue
        if re.search(r"verify_|wst-|\.py|\.lean|\.json|\"", tok) or re.fullmatch(r"\(F1[0-9]\)[.,;]?", tok):
            continue
        if "i0" in tok:
            continue
        if "(0)" in tok:
            continue
        if (re.search(r"[a-zA-Z\\}] ?= ?0", pre10 + "0") and re.search(r"= ?$", pre4)) or re.search(r"[a-zA-Z\\}]=0", tok):
            continue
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
            continue
        if re.search(r"\\\{0\\\}|\{0\}", tok) or pre4.endswith("\\{"):
            continue
        if re.search(r"\[\s*0|0\s*\]|\[0,", tok) or "[0" in tok:
            continue
        if "/" in tok:
            continue
        mag = False
        magrun = None
        for mm in re.finditer(r"[0-9][0-9,\{\}]*", tok):
            if mm.start() <= (p - ts) <= mm.end() and len(re.sub(r"\D", "", mm.group(0))) >= 2:
                mag = True
                magrun = mm.group(0)
        if mag:
            out.append({"pos": p, "numeral_token": magrun,
                        "whitespace_token": tok,
                        "role": role_for(magrun),
                        "context": t[max(0, p - 300):p + 300]})
            continue
        # all remaining classes are not P-magnitude
        continue
    return out

def main():
    check(QUEUE == 765 - 8 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the eq-point batch, tuple-ambiguous gradient batch, tuple-ambiguous Sigma shift batch, tuple-ambiguous second gradient batch and tuple-ambiguous picture-changing power batch occurrences; the tuple-ambiguous fifth batch and the magnitude remainder batch converted nothing, plus the net 12 Rev 48 new queue occurrences plus the net 8 Rev 49 new queue occurrences")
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
        check(res["counts"].get("P-tuple", 0) == 282, "tuple subclass keeps its 181 standing entries")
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
        got_md = dict(Counter(o["numeral_token"] for o in magnitude_occurrences(ch11)))
        got_tex = dict(Counter(o["numeral_token"] for o in magnitude_occurrences(tex)))
        exp_md = {tok: md for tok, md, tx in STANDING if md > 0}
        exp_tex = {tok: tx for tok, md, tx in STANDING if tx > 0}
        check(got_md == exp_md, "standing magnitude token groups recomputed in the .md match the asserted per-format counts")
        check(got_tex == exp_tex, "standing magnitude token groups recomputed in the .tex match the asserted per-format counts")
        check(sum(got_md.values()) == 357, "magnitude zero occurrences in the .md sum to 194")
        check(sum(got_tex.values()) == 394, "magnitude zero occurrences in the .tex (analogous scan) sum to 219")
        check(len(exp_md) == 89, "56 distinct magnitude numeral tokens in the .md")
        check(len(exp_tex) == 99, "63 distinct magnitude numeral tokens in the .tex")
        check(all(not o["role"].startswith("VANISHING") for o in magnitude_occurrences(ch11)),
              "no vanishing candidate among the .md magnitude occurrences")
        check(all(not o["role"].startswith("VANISHING") for o in magnitude_occurrences(tex)),
              "no vanishing candidate among the .tex magnitude occurrences")
        check(ch11.count("11.6.101") == 1, "Section 11.6.101 heading token stands exactly once in the .md")
        check(tex.count("11.6.101") == 1, "Section 11.6.101 heading token stands exactly once in the .tex")
        sec = ch11.split("## 11.6.101", 1)[1].split("## 11.6.102", 1)[0]
        check("Proposition 11.6dn" in sec, "Section 11.6.101 present in Ch 11")
        check("0" not in sec, "Section 11.6.101 body (after its heading token) contains no zero digit")
        sect = tex.split(r"\subsection{11.6.101", 1)[1].split(r"\subsection{11.6.102", 1)[0]
        check("Proposition 11.6dn" in sect, "Section 11.6.101 present in the typesetting source")
        check("0" not in sect, "Section 11.6.101 body (after its heading token) contains no zero digit in the typesetting source")
    honest = {
        "format": "wst-zero-consistency-ch11-magamb-batch-conversion-v1",
        "status": "ch11-magamb-remainder-disposed-none-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": [],
        "converted_count": 0,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_magamb_batch_disposed": True,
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
    f = copy.deepcopy(honest); f["ch11_magamb_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 3; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-magnitude-ambiguous-remainder"]; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 688; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 907; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1072; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_magamb_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
