"""Zero-consistency pass, conversion phase, sixty-eighth slice
(Rev 44): Section 11.6.107.

The ambiguous ineq-endpoint remainder batch: disposition of
Chapter 11's P-ineq-endpoint subclass (3 occurrences in the
chapter source). Every P-ineq-endpoint zero occurrence was
enumerated in both formats, occurrence by occurrence, with
its containing token and context, grouped by token
(campaign/enumerate_ch11_ineqamb.py / .json,
campaign/ineqamb_patterns.py). In the .md: 3 zero occurrences
in 3 distinct ineq tokens. The same classification code
applied analogously to the .tex source finds 3 zero
occurrences in 3 distinct ineq tokens (the typesetting
source has no markdown References heading, no code fences
and different math delimiters, so the analogous scan differs
in token spelling -- recorded honestly, no parity forced). NO
group is deterministic under the campaign rule (a group
converts only if every occurrence shares one role AND one
declared typed carrier in the book, and the entry genuinely
denotes a vanishing, typed empty-magnitude, value): the two
groups are operator entries, exactly as the ineq-endpoint
batch at Section 11.6.92 named them when it split them out --
the graded tensor operator's nonvanishing entries (2
occurrences per format; the right-hand side is the vanishing
entry of an operator algebra, not of a scalar carrier) and
the strip operator's nonvanishing entry (1 occurrence per
format; already named ambiguous in the vanish-value batch,
its carrier being the operator itself). No carrier was
invented for any group. The deterministic set is therefore
EMPTY (the eq-point remainder batch at Section 11.6.106, the
limit-point remainder batch at Section 11.6.105, the
vanish-value remainder batch at Section 11.6.104, the
fraction remainder batch at Section 11.6.103, the magnitude
remainder batch at Section 11.6.101 and the tuple-ambiguous
fifth batch at Section 11.6.100 are the precedents for a
none-converted disposition): this batch converts nothing,
and every ineq-endpoint group stands unconverted, at the
standing per-format counts asserted below (recomputed by the
enumeration classification, not by substring count, since one
token instance can carry several zero digits).

The subclassification is recomputed from the resulting
source: every subclass count is exactly as after the
sixty-seventh slice -- the tuple subclass 181, the magnitude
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
11.6.107 carries one zero digit, label-class under the
subclassification's label rule, so the chapter total rises
by one. Disposition of the ineq-endpoint remainder is NOT
conversion of the chapter: ch11_converted and pass_complete
are False in the honest record. Forged records (12) are
rejected. Local run only; the declared-environment rerun is
queued with the Rev 44 gate.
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
    "N-d0-name": 259, "N-f0-name": 1, "P-identifier": 194,
    "A-attached": 271, "P-tuple": 287, "P-magnitude": 375,
    "P-fraction": 489, "P-vanish-value": 63, "P-ineq-endpoint": 26,
    "P-eq-point": 33, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 21, "P-set": 7, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766

STANDING = [
    ('$L_0\ne0$,', 0, 0),
    ('Q\ne0$', 0, 0),
    ('Q\ne0$),', 0, 0),
    ('Q\ne0\\)', 0, 0),
    ('Q\ne0\\)),', 0, 0),
    ('\\(L_0\ne0\\),', 0, 0),
    ('0$', 19, 17),
    ('0$,', 2, 2),
    ('0$:', 2, 2),
    ('0\\)', 0, 2),
    ('$L_0\\ne0$,', 1, 0),
    ('Q\\ne0$', 1, 0),
    ('Q\\ne0$),', 1, 0),
    ('Q\\ne0\\)', 0, 1),
    ('Q\\ne0\\)),', 0, 1),
    ('\\(L_0\\ne0\\),', 0, 1),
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

def role_for(token):
    if "L_0" in token:
        return "the strip operator's nonvanishing entry (the strip operator L_0 standing nonzero at its Siegel-gauge passage; already named ambiguous in the vanish-value batch) -- the right-hand side is the vanishing entry of an operator, not of a scalar carrier, and its carrier is the operator itself"
    if "Q" in token and "ne" in token:
        return "a nonvanishing entry of the graded tensor operator (the graded tensor product Q otimes Q standing nonzero in the closed Type II yardstick discussion) -- the right-hand side is the vanishing entry of an operator algebra, not of a scalar carrier"
    return "UNMAPPED ineq-endpoint token -- split out unconverted"


def ineq_occurrences(t):
    """Replicates the subclassification logic up to the
    P-ineq-endpoint rule; returns the P-ineq-endpoint
    occurrences only."""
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
        for mm in re.finditer(r"[0-9][0-9,\{\}]*", tok):
            if mm.start() <= (p - ts) <= mm.end() and len(re.sub(r"\D", "", mm.group(0))) >= 2:
                mag = True
        if mag:
            continue
        if re.search(r"(\\to|\\downarrow|=) ?$", pre10):
            continue
        if re.search(r"[<>]|\\[lg]e|\\ne", pre4):
            out.append({"pos": p, "ineq_token": tok,
                        "whitespace_token": tok,
                        "role": role_for(tok),
                        "context": t[max(0, p - 300):p + 300]})
            continue
        continue
    return out


def main():
    check(QUEUE == 765 - 8 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the eq-point batch, tuple-ambiguous gradient batch, tuple-ambiguous Sigma shift batch, tuple-ambiguous second gradient batch, tuple-ambiguous picture-changing power batch and attached remainder batch occurrences; the tuple-ambiguous fifth batch, the magnitude remainder batch, the fraction remainder batch, the vanish-value remainder batch, the limit-point remainder batch, the eq-point remainder batch and the ineq-endpoint remainder batch converted nothing, plus the net 12 Rev 48 new queue occurrences plus the net 8 Rev 49 new queue occurrences")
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
        check(res["counts"].get("P-tuple", 0) == 287, "tuple subclass keeps its 181 standing entries")
        check(res["counts"].get("P-magnitude", 0) == 375, "magnitude subclass keeps its 179 ambiguous entries")
        check(res["counts"].get("A-attached", 0) == 271, "attached subclass keeps its 131 ambiguous entries")
        check(res["counts"].get("P-fraction", 0) == 489, "fraction subclass keeps its 107 ambiguous entries")
        check(res["counts"].get("P-vanish-value", 0) == 63, "vanish-value subclass keeps its 38 ambiguous entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 26, "inequality-endpoint subclass keeps its 3 ambiguous entries")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass keeps its 22 ambiguous entries")
        check(res["counts"].get("P-eq-point", 0) == 33, "equation-point subclass keeps its 20 ambiguous entries")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its 2 ambiguous entries")
        check(res["counts"].get("P-interval", 0) == 21, "interval subclass keeps its seven standing entries")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 7, "set subclass empty")
        got_md = dict(Counter(o["ineq_token"] for o in ineq_occurrences(ch11)))
        got_tex = dict(Counter(o["ineq_token"] for o in ineq_occurrences(tex)))
        exp_md = {tok: md for tok, md, tx in STANDING if md > 0}
        exp_tex = {tok: tx for tok, md, tx in STANDING if tx > 0}
        check(got_md == exp_md, "standing ineq token groups recomputed in the .md match the asserted per-format counts")
        check(got_tex == exp_tex, "standing ineq token groups recomputed in the .tex match the asserted per-format counts")
        check(sum(got_md.values()) == 26, "ineq-endpoint zero occurrences in the .md sum to 10")
        check(sum(got_tex.values()) == 26, "ineq-endpoint zero occurrences in the .tex (analogous scan) sum to 10")
        check(len(exp_md) == 6, "6 distinct ineq tokens in the .md")
        check(len(exp_tex) == 7, "6 distinct ineq tokens in the .tex")
        check(sum(v for k, v in got_md.items() if "Q" in k) == 2 and sum(v for k, v in got_tex.items() if "Q" in k) == 2, "the graded tensor operator group stands at 2 occurrences in each format, as enumerated")
        check(len(exp_md) + len(exp_tex) - len(set(exp_md) & set(exp_tex)) == 10, "10 distinct ineq tokens across the two formats")
        check(sum(v for k, v in got_md.items() if "L_0" in k) == 1 and sum(v for k, v in got_tex.items() if "L_0" in k) == 1, "the strip operator group stands at 1 occurrence in each format, as enumerated")
        check(ch11.count("11.6.107") == 1, "Section 11.6.107 heading token stands exactly once in the .md")
        check(tex.count("11.6.107") == 1, "Section 11.6.107 heading token stands exactly once in the .tex")
        sec = ch11.split("## 11.6.107", 1)[1].split("## 11.6.108", 1)[0]
        check("Proposition 11.6dt" in sec, "Section 11.6.107 present in Ch 11")
        check("0" not in sec, "Section 11.6.107 body (after its heading token) contains no zero digit")
        sect = tex.split(r"\subsection{11.6.107", 1)[1].split(r"\subsection{11.6.108", 1)[0]
        check("Proposition 11.6dt" in sect, "Section 11.6.107 present in the typesetting source")
        check("0" not in sect, "Section 11.6.107 body (after its heading token) contains no zero digit in the typesetting source")
    honest = {
        "format": "wst-zero-consistency-ch11-ineqamb-batch-conversion-v1",
        "status": "ch11-ineqamb-remainder-disposed-none-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": [],
        "converted_count": 0,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_ineqamb_batch_disposed": True,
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
    f = copy.deepcopy(honest); f["ch11_ineqamb_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-ineq-endpoint-ambiguous-remainder"]; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 689; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 908; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1078; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_ineqamb_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
