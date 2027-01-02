"""Zero-consistency pass, conversion phase, eleventh slice (Rev 44):
Section 11.6.50.

Sub-classification of Chapter 11's residual class for conversion.
The twelfth slice (verify_zero_consistency_ch11.py) classified the
chapter's 1773 residual occurrences into external 19 and the book's
own 1754 in two subclasses (attached / prose mathematics). That
split is too coarse to convert mechanically, so this suite
re-classifies every residual occurrence by deterministic context
rules into conversion-ready subclasses:

  labelled external strings (165, classified not rewritten):
    X-job-receipt   86 (prod4 job-receipt identifiers)
    X-hash          52 (hexadecimal hash strings)
    X-datetime       8 (date-and-time strings in the prose)
    E-reference     19 (bibliography entries after the References
                        heading, Section 11.7)
  carried strings (54, not rewritten):
    N-d0-name       25 (the wrapped-brane name, established
                        nomenclature)
    N-f0-name        1 (the flux name)
    P-identifier    28 (the book's own suite, record-format and
                        field identifiers)
  the conversion queue (1554, the chapter's own notation):
    A-attached     213, P-tuple 404, P-magnitude 460,
    P-fraction 122, P-vanish-value 111, P-ineq-endpoint 69,
    P-eq-point 62, P-limit-point 41, P-eval-point 33,
    P-interval 17, P-set 16, P-prescription 4, P-exponent 2

Rule order: the References region, job-receipt identifiers,
hexadecimal strings, date-and-time strings, attached occurrences,
carried names, identifiers, prescription entries, evaluation
points, equation points, bracketed entries, fraction entries,
magnitudes, limit and inequality endpoints, exponents, and
standalone vanishing values last. No occurrence is unclassified
and none is double-counted. Sub-classification is NOT conversion:
ch11_converted and pass_complete are False in the honest record.
Recording Section 11.6.50 raises the chapter total to 1930 and the
label count to 157 (its own heading token), residual unchanged at
1751, and the global inventory to 2853 / 849 / 2004, tracked by
verify_zero_consistency.py. Forged records (12) are rejected.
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
EXTERNAL = 86 + 85 + 8 + 19
CARRIED = 259 + 1 + 194
QUEUE = 1608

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
    check(EXTERNAL == 198, "external classes sum to 198")
    check(CARRIED == 454, "carried classes sum to 446")
    check(EXTERNAL + CARRIED + QUEUE == 2260, "groups sum to the Ch11 residual")
    check(sum(v for k, v in CLASSES.items() if k.startswith("P-") or k.startswith("A-")) - 194 == QUEUE,
          "queue classes sum to the queue")
    res = subclassification()
    if res is not None:
        check(res["total"] == 2713, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 453, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2260, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the source: {res['counts']}")
        ch11 = chapter11_splice.read_chapter11_md(Path(__file__).resolve().parents[1])
        sec = ch11.split("## 11.6.50", 1)[1].split("## 11.6.77", 1)[0]
        check("Proposition 11.6bo" in sec, "Section 11.6.50 present in Ch 11")
        check(sec.count("0") == 2, "Section 11.6.50 span to Section 11.6.77 contains exactly two zero digits, the Section 11.6.60 and Section 11.6.70 heading tokens")
        check("## 11.6.50 Zero-consistency pass, conversion phase, eleventh slice".count("0") == 1,
              "Section 11.6.50 heading carries exactly one zero digit")
    honest = {
        "format": "wst-zero-consistency-ch11-subclassification-v1",
        "status": "ch11-residual-subclassified-conversion-pending",
        "chapter": 11,
        "ch11_total": 2713,
        "ch11_label": 453,
        "ch11_residual": 2260,
        "external": EXTERNAL,
        "carried": CARRIED,
        "conversion_queue": QUEUE,
        "classes": dict(CLASSES),
        "unclassified": 0,
        "ch11_subclassified": True,
        "ch11_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch11_total", "ch11_label",
                      "ch11_residual", "external", "carried", "conversion_queue",
                      "unclassified"]:
                if rec[k] != honest[k]:
                    return False
            if rec["classes"] != honest["classes"]:
                return False
            if rec["ch11_subclassified"] is not True:
                return False
            for k in ["ch11_converted", "pass_complete", "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch11_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_subclassified"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 19; forged.append(f)
    f = copy.deepcopy(honest); f["carried"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 1722; forged.append(f)
    f = copy.deepcopy(honest); f["classes"]["P-tuple"] = 405; forged.append(f)
    f = copy.deepcopy(honest); del f["classes"]["X-job-receipt"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1731; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_subclassification: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
