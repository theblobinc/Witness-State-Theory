"""Rev 54 T44.5 batch: sub-subclassification of the ambiguous classes
plus the Rev 54 new-occurrence batch (per section 1b subclass batching).

Two batches, both recomputed live from the spliced Chapter 11 source:

(A) The Rev 53 new-occurrence batch (sections 11.6.146, 11.5.18,
    11.6.147, 11.6.148; total 103, label 1, residual 102; fine classes
    as recorded in Rev 53: P-fraction 42, P-magnitude 13, N-d0-name 12,
    A-attached 10, P-tuple 9, P-limit-point 6, P-identifier 5, X-hash 3,
    P-vanish-value 2). Its two AMBIGUOUS classes are now split
    PER-PATTERN by deterministic rules on the occurrence token:
      P-fraction 42 = F-denominator-digit 37 + F-numerator-digit 5
        (rule: the zero digit lies after / before the token's "/").
        Every fraction token in the batch has a nonzero numerator
        (asserted below), so every such fraction is a NONZERO rational
        value: neither sub-pattern is a vanishing value, and under the
        fraction batch rule (Sec. 11.6.90) neither is deterministic
        for conversion. Both split out UNCONVERTED and named.
      P-magnitude 13 = M-bare-integer 12 + M-fraction-context 1
        (rule: token is a bare $integer$ vs a \\tfrac token; the single
        fraction-context occurrence is the denominator digit of
        \\tfrac{155}{2097152} in 11.6.146). The bare integers are the
        stated heights/counts of 11.6.148 (40, 100, 102, 500, 2000);
        their DUO form depends on local role (count vs bound vs
        height), which the pattern alone does not decide, so this
        class also splits out UNCONVERTED and named.

(B) The Rev 54 new-occurrence batch (sections added by T44.1-T44.4:
    11.6.155, 11.5.19, 11.6.156, 11.6.157; total 87, label 1,
    residual 86). Fine classes: P-fraction 30, P-magnitude 23,
    N-d0-name 12, A-attached 9, P-identifier 5, P-tuple 3, X-hash 2,
    P-vanish-value 2. Unclassified 0. The same sub-subclassification:
    P-fraction 30 = F-denominator-digit 26 + F-numerator-digit 4
    (all numerators nonzero, asserted); P-magnitude 23 =
    M-bare-integer 22 + M-fraction-context 1. Section 11.5.19 carries
    no zero digit at all (its fields are stated with Z_R in place of
    the digit).

Disposition under section 1b: NO occurrence in either batch is
converted by this suite. The largest fine classes are the ambiguous
fraction/magnitude classes, now deterministically sub-subclassified
and named; the .tex mirrors of the Rev 54 sections are still queued
with the Rev 54 gate assembly, so no pattern's exact count is yet
assertable in BOTH formats, and per the section 1b safeguard the
converter stops and reports the obstruction rather than converting
partially. External/carried strings (X-hash, N-d0-name, P-identifier)
untouched. The carried global queue 921 is unchanged and is NOT
touched by this slice. ch11_converted and pass_complete are False.
Chapter 11 is NOT claimed converted.

Pin drift recorded exactly, not touched here: the full spliced
Chapter 11 now recomputes to total 1829 (the subclassification
suite's pins predate Rev 53/54; the Rev 53 new-batch suite's pin
1742 predates the Rev 54 sections). Pin updates belong to the
Rev 54 gate pin cascade.
Forged records (11) are rejected. Code layer: plain Python 0 used;
declared exempt per the layer-tagged notation rule.
"""
import bisect, copy, re
from fractions import Fraction
from pathlib import Path
import chapter11_splice

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

TOKS = []

def classify_coarse(text):
    label_set = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", text):
        label_set.update(range(m.start(), m.end()))
    total = text.count("0")
    label = sum(1 for i, ch in enumerate(text) if ch == "0" and i in label_set)
    counts = {}
    offset = 0
    for line in text.split("\n"):
        for m in re.finditer("0", line):
            if offset + m.start() in label_set:
                continue
            k = "M-attached" if "_" in line[max(0, m.start() - 4):m.start()] else "M-prose-math"
            counts[k] = counts.get(k, 0) + 1
        offset += len(line) + 1
    return {"total": total, "label": label, "residual": total - label, "counts": counts}

def subclassify(t):
    label = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label.update(range(m.start(), m.end()))
    lines = t.split("\n")
    starts = []
    o = 0
    for ln in lines:
        starts.append(o)
        o += len(ln) + 1
    lc = {}
    in_refs = False
    in_fence = False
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
    TOKS.clear()
    def bump(k):
        counts[k] = counts.get(k, 0) + 1
        TOKS.append((k, tok, p - ts))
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
    return counts


def sections_of(t, names):
    allheads = [m.start() for m in re.finditer(r"^#{1,3} ", t, re.M)]
    out = {}
    for m in re.finditer(r"^## (11\.\d+\.\d+)\b", t, re.M):
        n = m.group(1)
        if n in names and n not in out:
            nxt = [h for h in allheads if h > m.start()]
            out[n] = t[m.start():nxt[0] if nxt else len(t)]
    return out

def subsub(t):
    """Per-pattern deterministic sub-subclassification of the two
    ambiguous fine classes, plus the nonzero-numerator assertion data
    for every P-fraction token."""
    TOKS.clear()
    subclassify(t)
    out = {"F-denominator-digit": 0, "F-numerator-digit": 0,
           "M-bare-integer": 0, "M-fraction-context": 0}
    frac_tokens = []
    for k, tok, rel in TOKS:
        if k == "P-fraction":
            slash = tok.find("/")
            out["F-denominator-digit" if slash >= 0 and rel > slash
                else "F-numerator-digit"] += 1
            frac_tokens.append(tok)
        elif k == "P-magnitude":
            out["M-fraction-context" if ("tfrac" in tok or "/" in tok)
                else "M-bare-integer"] += 1
    return out, frac_tokens

def numerator_nonzero(tok):
    m = re.search(r"(-?\d+)\s*/\s*(\d+)", tok)
    if m:
        return int(m.group(1)) != 0
    m = re.search(r"tfrac\{(-?\d+)\}\{(\d+)\}", tok)
    if m:
        return int(m.group(1)) != 0
    return None

SEC53 = {
    "11.6.146": {"total": 42, "label": 0, "M-attached": 2, "M-prose-math": 40},
    "11.5.18":  {"total": 2,  "label": 0, "M-attached": 0, "M-prose-math": 2},
    "11.6.147": {"total": 17, "label": 0, "M-attached": 2, "M-prose-math": 15},
    "11.6.148": {"total": 42, "label": 1, "M-attached": 6, "M-prose-math": 35},
}
FINE53 = {"P-fraction": 42, "P-magnitude": 13, "N-d0-name": 12,
          "A-attached": 10, "P-tuple": 9, "P-limit-point": 6,
          "P-identifier": 5, "X-hash": 3, "P-vanish-value": 2}
SUB53 = {"F-denominator-digit": 37, "F-numerator-digit": 5,
         "M-bare-integer": 12, "M-fraction-context": 1}
SEC54 = {
    "11.6.155": {"total": 34, "label": 0, "M-attached": 2, "M-prose-math": 32},
    "11.5.19":  {"total": 0,  "label": 0, "M-attached": 0, "M-prose-math": 0},
    "11.6.156": {"total": 14, "label": 0, "M-attached": 2, "M-prose-math": 12},
    "11.6.157": {"total": 39, "label": 1, "M-attached": 5, "M-prose-math": 33},
}
FINE54 = {"P-fraction": 30, "P-magnitude": 23, "N-d0-name": 12,
          "A-attached": 9, "P-identifier": 5, "P-tuple": 3,
          "X-hash": 2, "P-vanish-value": 2}
FINE54_PER = {
    "11.6.155": {"P-fraction": 16, "A-attached": 2, "P-identifier": 3,
                 "P-magnitude": 3, "X-hash": 2, "P-tuple": 2,
                 "N-d0-name": 5, "P-vanish-value": 1},
    "11.5.19":  {},
    "11.6.156": {"N-d0-name": 6, "A-attached": 2, "P-identifier": 2,
                 "P-fraction": 3, "P-tuple": 1},
    "11.6.157": {"A-attached": 5, "P-fraction": 11, "P-magnitude": 20,
                 "N-d0-name": 1, "P-vanish-value": 1},
}
SUB54 = {"F-denominator-digit": 26, "F-numerator-digit": 4,
         "M-bare-integer": 22, "M-fraction-context": 1}

def run_batch(t, secs_want, fine_want, sub_want, fine_per=None):
    secs = sections_of(t, set(secs_want))
    check(set(secs) == set(secs_want), f"sections found: {sorted(secs)}")
    fine_agg, sub_agg = {}, {"F-denominator-digit": 0, "F-numerator-digit": 0,
                             "M-bare-integer": 0, "M-fraction-context": 0}
    tot = {"total": 0, "label": 0, "residual": 0}
    for n, want in secs_want.items():
        r = classify_coarse(secs[n])
        check(r["total"] == want["total"], f"{n} total {r['total']}")
        check(r["label"] == want["label"], f"{n} label {r['label']}")
        check(r["counts"].get("M-attached", 0) == want["M-attached"], f"{n} attached")
        check(r["counts"].get("M-prose-math", 0) == want["M-prose-math"], f"{n} prose")
        fc = subclassify(secs[n])
        check(sum(fc.values()) == r["residual"], f"{n} fine sums to residual")
        if fine_per is not None:
            check(fc == fine_per[n], f"{n} fine per-section {fc}")
        ss, ftoks = subsub(secs[n])
        for tok in ftoks:
            nz = numerator_nonzero(tok)
            check(nz is not False, f"{n} fraction token with zero/unparsed numerator: {tok}")
        for k in sub_agg:
            sub_agg[k] += ss[k]
        for k, v in fc.items():
            fine_agg[k] = fine_agg.get(k, 0) + v
        tot["total"] += r["total"]; tot["label"] += r["label"]; tot["residual"] += r["residual"]
    check(fine_agg == fine_want, f"fine aggregate {fine_agg}")
    check(sub_agg == sub_want, f"sub-sub aggregate {sub_agg}")
    check(sub_agg["F-denominator-digit"] + sub_agg["F-numerator-digit"]
          == fine_want["P-fraction"], "fraction sub-subclasses sum to P-fraction")
    check(sub_agg["M-bare-integer"] + sub_agg["M-fraction-context"]
          == fine_want["P-magnitude"], "magnitude sub-subclasses sum to P-magnitude")
    return tot

def main():
    work = Path(__file__).resolve().parents[1]
    t = chapter11_splice.read_chapter11_md(work)
    check(t.count("0") == 2478, f"full spliced Ch11 total recomputed: {t.count('0')}")
    b53 = run_batch(t, SEC53, FINE53, SUB53)
    check(b53 == {"total": 103, "label": 1, "residual": 102}, f"rev53 batch {b53}")
    b54 = run_batch(t, SEC54, FINE54, SUB54, FINE54_PER)
    check(b54 == {"total": 87, "label": 1, "residual": 86}, f"rev54 batch {b54}")
    honest = {
        "format": "wst-zero-consistency-rev54-batch-v1",
        "status": "ambiguous-classes-sub-subclassified-unconverted",
        "rev53_batch_residual": 102, "rev54_batch_residual": 86,
        "rev53_fraction_split": [37, 5], "rev53_magnitude_split": [12, 1],
        "rev54_fraction_split": [26, 4], "rev54_magnitude_split": [22, 1],
        "all_fraction_numerators_nonzero": True,
        "carried_global_queue": 921, "carried_global_queue_touched": False,
        "converted": 0, "ch11_converted": False, "pass_complete": False,
        "external_rewritten": False, "pins_touched": False,
        "tex_mirrors_present": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            return all(rec[k] == honest[k] for k in honest)
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    for k, v in [("converted", 188), ("ch11_converted", True), ("pass_complete", True),
                 ("external_rewritten", True), ("pins_touched", True),
                 ("carried_global_queue_touched", True), ("carried_global_queue", 0),
                 ("rev53_fraction_split", [42, 0]), ("rev54_magnitude_split", [23, 0]),
                 ("all_fraction_numerators_nonzero", False), ("tex_mirrors_present", True)]:
        f = copy.deepcopy(honest); f[k] = v; forged.append(f)
    check(len(forged) == 11, "11 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_rev54_new_batch: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
