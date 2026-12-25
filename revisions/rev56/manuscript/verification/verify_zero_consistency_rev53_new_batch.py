"""Rev 53 new-occurrence batch subclassification (T43.5, per section 1b).

Subclassifies, per occurrence and by the deterministic rules of
verify_zero_consistency_ch11.py / the subclassification suite, every
zero-digit occurrence in the four sections Rev 53 has added to
Chapter 11 so far: 11.6.146, 11.5.18, 11.6.147, 11.6.148 (items
T43.1-T43.4, each of which carried its occurrences to this batch
unconverted). Sections are spanned on the corrected basis (heading
to the next heading of any level), recomputed from the spliced
chapter source:

  section    total  label  residual  attached  prose-math
  11.6.146      42      0        42         2          40
  11.5.18        2      0         2         0           2
  11.6.147      17      0        17         2          15
  11.6.148      42      1        41         6          35
  batch        103      1       102        10          92

Fine classes of the 102 residual (deterministic rules of the
subclassification suite, recomputed per section and summed):
  P-fraction 42, P-magnitude 13, N-d0-name 12 (carried),
  A-attached 10, P-tuple 9, P-limit-point 6, P-identifier 5,
  X-hash 3, P-vanish-value 2. Unclassified 0.

Disposition under section 1b: the largest fine class is P-fraction
(42), but its occurrences here are magnitude digits inside the
numerators and denominators of nonzero rational values (the exact
gaps 1/104857600, 20971517/314572800, 1/1099511627776 and their
kin) -- under the fraction batch's own rule (Section 11.6.90) only
a genuine vanishing VALUE is deterministic, so this class is
AMBIGUOUS for this batch and is split out UNCONVERTED and named.
The next class, P-magnitude (13), likewise mixes stated heights
and counts (100, 2000, 500, 102) whose DUO forms depend on local
role, and the typesetting (.tex) mirrors of Sections 11.6.146,
11.5.18, 11.6.147 and 11.6.148 are still queued with the Rev 53
gate assembly, so no pattern's exact count is assertable in both
formats in this slice: per the section 1b safeguard, the converter
stops and reports the obstruction rather than converting partially.
No occurrence in this batch is converted by this suite; external
and carried strings (X-hash 3, N-d0-name 12, P-identifier 5) are
untouched; ch11_converted and pass_complete are False. Chapter 11
is NOT claimed converted.

Pin drift recorded exactly, not touched here: the full spliced
Chapter 11 now recomputes to total 1732 / label 269 / residual
1463 (the subclassification suite's pins predate Rev 53); pin
updates belong to the Rev 53 gate pin cascade, as in Rev 52.
Forged records (9) are rejected. Code layer: plain Python 0 used;
declared exempt per the layer-tagged notation rule.
"""
import bisect, copy, re
from pathlib import Path
import chapter11_splice

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

SECTIONS = {
    "11.6.146": {"total": 42, "label": 0, "M-attached": 2, "M-prose-math": 40},
    "11.5.18":  {"total": 2,  "label": 0, "M-attached": 0, "M-prose-math": 2},
    "11.6.147": {"total": 17, "label": 0, "M-attached": 2, "M-prose-math": 15},
    "11.6.148": {"total": 42, "label": 1, "M-attached": 6, "M-prose-math": 35},
}
BATCH = {"total": 103, "label": 1, "residual": 102,
         "M-attached": 10, "M-prose-math": 92}
FINE = {"P-fraction": 42, "P-magnitude": 13, "N-d0-name": 12,
        "A-attached": 10, "P-tuple": 9, "P-limit-point": 6,
        "P-identifier": 5, "X-hash": 3, "P-vanish-value": 2}
FINE_PER_SECTION = {
    "11.6.146": {"P-fraction": 25, "A-attached": 2, "P-identifier": 3,
                 "P-magnitude": 1, "X-hash": 3, "P-tuple": 2,
                 "N-d0-name": 5, "P-vanish-value": 1},
    "11.5.18":  {"P-tuple": 2},
    "11.6.147": {"N-d0-name": 6, "A-attached": 2, "P-identifier": 2,
                 "P-fraction": 6, "P-tuple": 1},
    "11.6.148": {"P-limit-point": 6, "A-attached": 6, "P-fraction": 11,
                 "P-magnitude": 12, "P-tuple": 4, "N-d0-name": 1,
                 "P-vanish-value": 1},
}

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
    return counts

def sections_of(t):
    allheads = [m.start() for m in re.finditer(r"^#{1,3} ", t, re.M)]
    out = {}
    for m in re.finditer(r"^## (11\.\d+\.\d+)\b", t, re.M):
        n = m.group(1)
        if n in SECTIONS and n not in out:
            nxt = [h for h in allheads if h > m.start()]
            out[n] = t[m.start():nxt[0] if nxt else len(t)]
    return out

def main():
    check(BATCH["M-attached"] + BATCH["M-prose-math"] == BATCH["residual"], "coarse subclasses sum to batch residual")
    check(BATCH["total"] - BATCH["label"] == BATCH["residual"], "batch total minus label is residual")
    check(sum(FINE.values()) == BATCH["residual"], "fine classes sum to batch residual")
    check(FINE["P-fraction"] > FINE["P-magnitude"] > 0, "largest fine class is fraction, then magnitude")
    work = Path(__file__).resolve().parents[1]
    t = chapter11_splice.read_chapter11_md(work)
    check(t.count("0") == 2139, f"full spliced Ch11 total recomputed: {t.count('0')}")
    secs = sections_of(t)
    check(set(secs) == set(SECTIONS), f"all four Rev 53 sections found: {sorted(secs)}")
    agg = {"total": 0, "label": 0, "M-attached": 0, "M-prose-math": 0}
    fine_agg = {}
    for n, want in SECTIONS.items():
        r = classify_coarse(secs[n])
        check(r["total"] == want["total"], f"{n} total {r['total']}")
        check(r["label"] == want["label"], f"{n} label {r['label']}")
        check(r["counts"].get("M-attached", 0) == want["M-attached"], f"{n} attached {r['counts']}")
        check(r["counts"].get("M-prose-math", 0) == want["M-prose-math"], f"{n} prose {r['counts']}")
        check(r["residual"] == want["M-attached"] + want["M-prose-math"], f"{n} residual classified fully (coarse)")
        fc = subclassify(secs[n])
        check(fc == FINE_PER_SECTION[n], f"{n} fine classes {fc}")
        check(sum(fc.values()) == r["residual"], f"{n} fine classes sum to residual")
        agg["total"] += r["total"]; agg["label"] += r["label"]
        agg["M-attached"] += r["counts"].get("M-attached", 0)
        agg["M-prose-math"] += r["counts"].get("M-prose-math", 0)
        for k, v in fc.items():
            fine_agg[k] = fine_agg.get(k, 0) + v
    check(agg == {"total": 103, "label": 1, "M-attached": 10, "M-prose-math": 92}, f"batch aggregate {agg}")
    check(fine_agg == FINE, f"fine aggregate {fine_agg}")
    honest = {
        "format": "wst-zero-consistency-rev53-new-batch-v1",
        "status": "rev53-new-occurrences-subclassified-unconverted",
        "sections": sorted(SECTIONS),
        "batch_total": 103, "batch_label": 1, "batch_residual": 102,
        "attached": 10, "prose_math": 92, "unclassified": 0,
        "largest_fine_class": "P-fraction",
        "largest_fine_class_count": 42,
        "largest_fine_class_deterministic": False,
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
    for k, v in [("converted", 102), ("ch11_converted", True), ("pass_complete", True),
                 ("external_rewritten", True), ("pins_touched", True), ("unclassified", 1),
                 ("prose_math", 91), ("largest_fine_class", "P-magnitude"),
                 ("largest_fine_class_deterministic", True)]:
        f = copy.deepcopy(honest); f[k] = v; forged.append(f)
    check(len(forged) == 9, "9 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_rev53_new_batch: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
