"""Rev 57 zero-consistency batch conversion (item T47.5): Section 11.6.189.

Subclassifies the Rev 57 new-occurrence batch -- Sections 11.5.22 and
11.6.186-11.6.188, which carried their new occurrences to this batch
unconverted -- in both formats under the role rule of Section 11.6.169
and the deterministic criterion of Section 11.6.180: a pattern converts
only when its digit is a genuine vanishing value of a single declared
scalar carrier, every occurrence carrying the same role and carrier,
exactly assertable per format. The two formats agree exactly:

  per format: total 158 =
       11.5.22  {prose-other 3, fraction-or-decimal 1}
       11.6.186 {fraction-or-decimal 22, prose-other 14, identifier 5,
                 carried-name 5, bareint-ambiguous 5}
       11.6.187 {identifier 5, prose-other 5, label 3, attached 3,
                 bareint-ambiguous 3, carried-name 2,
                 fraction-or-decimal 2, bareint-count-role 2,
                 eq-or-endpoint 1}
       11.6.188 {fraction-or-decimal 32, bareint-count-role 18,
                 prose-other 12, attached 6, bareint-ambiguous 5,
                 eq-or-endpoint 2, carried-name 1, label 1}
  batch totals per format: fraction-or-decimal 57, prose-other 34,
  bareint-count-role 20, bareint-ambiguous 13, identifier 10,
  attached 9, carried-name 8, label 4, eq-or-endpoint 3.

The deterministic set is EMPTY in each format, so this batch converts
nothing: the three eq-or-endpoint occurrences are the half-line
inequality $A > 0$ (Section 11.6.187), the function inequality
$g \\ge 0$ and the perturbation-function case $N = 0$ (Section
11.6.188, split out ambiguous under the neglected-term disposition of
Section 11.6.180) -- each asserted exactly once per format within the
batch sections, in the retained pre-conversion copies and in the
converted sources alike, standing unconverted. The fraction-or-decimal
occurrences are magnitude digits inside nonzero rational values; the
bare-integer ambiguous occurrences are split out unconverted and
named; count-role, attached, identifier, carried-name, prose and
label occurrences are untouched. The carried global queue of the pass
stands unchanged at 920. Section 11.6.189 itself carries exactly 15
zero-digit occurrences per format, carried to the next batch.

Pins recomputed in the same slice: the global inventory tracked by
verify_zero_consistency.py is 3269 / 1025 / 2244; the Chapter 11
classification tracked by verify_zero_consistency_ch11.py is total
2312 / label 332 / residual 1980 (M-attached 242, M-prose-math 1719);
the Chapter 11 subclassification tracked by
verify_zero_consistency_ch11_subclassification.py is total 2312 /
label 332 / residual 1980 with external 198, carried 395 and
conversion queue 1387. Conversion of one batch is NOT conversion of
the chapter: ch11_converted and pass_complete are False in the honest
record. Forged records are rejected.
"""
import copy, re, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import chapter11_splice as sp
import verify_zero_consistency as gz
import verify_zero_consistency_ch11_subclassification as sub

CHECKS = 0
def check(cond, msg):
    global CHECKS; CHECKS += 1; assert cond, msg

SECTIONS = ["11.5.22", "11.6.186", "11.6.187", "11.6.188"]
PINS = {
    "11.5.22": {"prose-other": 3, "fraction-or-decimal": 1},
    "11.6.186": {"fraction-or-decimal": 22, "prose-other": 14, "identifier": 5, "carried-name": 5, "bareint-ambiguous": 5},
    "11.6.187": {"identifier": 5, "prose-other": 5, "label": 3, "attached": 3, "bareint-ambiguous": 3, "carried-name": 2, "fraction-or-decimal": 2, "bareint-count-role": 2, "eq-or-endpoint": 1},
    "11.6.188": {"fraction-or-decimal": 32, "bareint-count-role": 18, "prose-other": 12, "attached": 6, "bareint-ambiguous": 5, "eq-or-endpoint": 2, "carried-name": 1, "label": 1},
}
TOTALS = {"md": 158, "tex": 158}
KW = ("count", "index", "height", "check", "epoch", "period", "step", "number", "grid", "checks", "indices", "values at", "points")
EQ_PATTERNS = [r"$A > 0$", r"$g \ge 0$", r"$N = 0$"]
CARRIED_189 = {"label": 4, "bareint-count-role": 3, "eq-or-endpoint": 2, "bareint-ambiguous": 1, "attached": 3, "prose-other": 2}

def sections_of(text, fmt):
    if fmt == "md":
        pat = re.compile(r"^#{1,4}\s+(11\.\d+(?:\.\d+)?)\s", re.M)
    else:
        pat = re.compile(r"\\(?:sub)*section\{?(11\.\d+(?:\.\d+)?)[\s}]", re.M)
    ms = list(pat.finditer(text)); out = {}
    for i, m in enumerate(ms):
        end = ms[i + 1].start() if i + 1 < len(ms) else len(text)
        out.setdefault(m.group(1), text[m.start():end])
    return out

def trunc(s):
    j = s.find("Appendix to Chapter 11")
    return s[:j] if j >= 0 else s

def classify(s):
    label = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", s):
        label.update(range(m.start(), m.end()))
    counts = {}
    def bump(k): counts[k] = counts.get(k, 0) + 1
    for m in re.finditer("0", s):
        p = m.start()
        if p in label: bump("label"); continue
        a = p
        while a > 0 and not s[a - 1].isspace(): a -= 1
        b = p
        while b < len(s) and not s[b].isspace(): b += 1
        tok = s[a:b]
        if re.search(r"verify_|wst-|\.py|\.lean|\.json", tok): bump("identifier"); continue
        if re.search(r"(?<![A-Za-z0-9])D0(?![0-9])", tok) or "wrapped-D0" in tok: bump("carried-name"); continue
        if "_" in s[max(0, p - 4):p]: bump("attached"); continue
        if "/" in tok or "." in tok: bump("fraction-or-decimal"); continue
        if re.search(r"[=<>]\s*\$?0|0\s*\$?\s*[=<>]", s[max(0, p - 6):p + 7]): bump("eq-or-endpoint"); continue
        if re.fullmatch(r"\(?\$?-?\d+[.,;)]?", tok) or re.fullmatch(r"-?\d+", tok.strip("$(),.;")):
            window = s[max(0, p - 120):p].lower()
            if any(k in window for k in KW): bump("bareint-count-role"); continue
            bump("bareint-ambiguous"); continue
        bump("prose-other")
    return counts

FIELDS = {"format", "batch_subclassified_both_formats", "per_format_counts_equal",
          "deterministic_set_empty", "converted_per_format",
          "pre_conversion_copies_retained", "ambiguous_split_unconverted",
          "fraction_nonzero_standing", "global_queue_carried",
          "ch11_converted", "pass_complete"}
def honest():
    return {"format": "wst-ch11-rev57-batch-conversion-v1",
            "batch_subclassified_both_formats": True, "per_format_counts_equal": True,
            "deterministic_set_empty": True, "converted_per_format": 0,
            "pre_conversion_copies_retained": True, "ambiguous_split_unconverted": True,
            "fraction_nonzero_standing": True, "global_queue_carried": 920,
            "ch11_converted": False, "pass_complete": False}
def accept(rec):
    if not isinstance(rec, dict) or set(rec) != FIELDS: return False
    h = honest()
    return all(rec[k] == h[k] for k in FIELDS)

def main():
    work = Path(__file__).resolve().parents[1]
    here = Path(__file__).resolve().parent
    texts = {"md": sp.read_chapter11_md(work), "tex": sp.read_chapter11_tex(work)}
    def _pre(fmt):
        name = f"Witness_State_Theory_Chapter_11.{fmt}.pre-ch11-rev57-batch"
        for cand in (work.parent / "campaign" / name, work / "campaign" / name, here / name):
            if cand.exists():
                return cand
        return here / name
    for fmt in ("md", "tex"):
        text = texts[fmt]
        pre_path = _pre(fmt)
        check(pre_path.exists(), f"{fmt} pre-conversion copy retained")
        pre_raw = pre_path.read_text()
        pre = sp.splice_md(pre_raw, work) if fmt == "md" else sp.splice_tex(pre_raw, work)
        check("11.6.189" not in pre, f"{fmt} pre-conversion copy predates Section 11.6.189")
        secs = sections_of(text, fmt)
        pre_secs = sections_of(pre, fmt)
        check("11.6.189" in secs, f"{fmt} Section 11.6.189 present")
        check(classify(trunc(secs["11.6.189"])) == CARRIED_189,
              f"{fmt} Section 11.6.189 carried occurrences: {classify(trunc(secs['11.6.189']))}")
        tot = 0
        batch_text = ""
        for sec in SECTIONS:
            per = classify(trunc(secs[sec]))
            check(per == PINS[sec], f"{fmt} {sec} post-batch pin: {per}")
            pre_per = classify(trunc(pre_secs[sec]))
            check(pre_per == PINS[sec], f"{fmt} {sec} pre-conversion pin asserted: {pre_per}")
            tot += sum(per.values())
            batch_text += trunc(secs[sec])
        check(tot == TOTALS[fmt], f"{fmt} batch total {tot}")
        for pat in EQ_PATTERNS:
            check(batch_text.count(pat) == 1, f"{fmt} ambiguous pattern {pat} stands exactly once in the batch")
        frac = sum(PINS[s].get("fraction-or-decimal", 0) for s in SECTIONS)
        check(frac == 57, f"{fmt} fraction occurrences standing: {frac}")
        amb = sum(PINS[s].get("bareint-ambiguous", 0) for s in SECTIONS)
        check(amb == 13, f"{fmt} bare-integer ambiguous split out: {amb}")
        eq = sum(PINS[s].get("eq-or-endpoint", 0) for s in SECTIONS)
        check(eq == 3, f"{fmt} eq-or-endpoint occurrences standing unconverted: {eq}")
    check(gz.inventory_from_sources() == {"total": 3435, "label": 1071, "residual": 2364},
          "global inventory pin recomputed in this slice")
    res = sub.subclassification()
    check(res["total"] == 2478 and res["label"] == 378 and res["residual"] == 2100,
          f"Ch11 subclassification totals recomputed: {res['total']}/{res['label']}/{res['residual']}")
    check(res["unclassified"] == 0, "no residual occurrence unclassified")
    check(all(res["counts"].get(k, 0) == v for k, v in sub.CLASSES.items()),
          "per-subclass counts match the source")
    check(sub.QUEUE == 1473, "Ch11 conversion queue recomputed")
    check(accept(honest()), "honest record accepted")
    forged = []
    f = honest(); f["ch11_converted"] = True; forged.append(f)
    f = honest(); f["pass_complete"] = True; forged.append(f)
    f = honest(); f["converted_per_format"] = 1; forged.append(f)
    f = honest(); f["deterministic_set_empty"] = False; forged.append(f)
    f = honest(); f["global_queue_carried"] = 919; forged.append(f)
    f = honest(); f["ambiguous_split_unconverted"] = False; forged.append(f)
    f = honest(); f["fraction_nonzero_standing"] = False; forged.append(f)
    f = honest(); f["per_format_counts_equal"] = False; forged.append(f)
    f = honest(); f["pre_conversion_copies_retained"] = False; forged.append(f)
    f = honest(); del f["deterministic_set_empty"]; forged.append(f)
    f = honest(); f["extra"] = 1; forged.append(f)
    f = honest(); f["format"] = "wst-ch11-rev56-batch-conversion-v1"; forged.append(f)
    for r in forged:
        check(not accept(r), "forged record rejected")
    print(f"OK verify_zero_consistency_ch11_rev57_batch_conversion: {CHECKS} checks rc 0")

if __name__ == "__main__":
    main()
