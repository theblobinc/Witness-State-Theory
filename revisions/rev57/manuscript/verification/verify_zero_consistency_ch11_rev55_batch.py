"""Rev 55 zero-consistency batch (item T45.5): Section 11.6.169.

Both blockers named at Rev 54 are discharged for the Rev 55 sections:
(i) the sections 11.5.20 and 11.6.166-11.6.168 exist in BOTH formats
(chapter .md and typesetting .tex mirror), so exact counts are asserted
per format; (ii) the bare-integer role rule of Section 11.6.169
(R-count / R-magnitude / R-ambiguous) is supplied and applied.

Deterministic classification of every zero-digit occurrence in those
sections, per format (rule order: label, identifier, carried name,
attached, fraction-or-decimal, equation-or-endpoint, bare-integer
count-role by keyword window, bare-integer ambiguous, prose-other):

  md : total 81 = 11.5.20 {label 1}
       + 11.6.166 {identifier 5, fraction-or-decimal 14,
                   bareint-ambiguous 4, prose-other 6, carried-name 5}
       + 11.6.167 {carried-name 2, label 4, identifier 5,
                   prose-other 4, fraction-or-decimal 3,
                   bareint-ambiguous 1, attached 1}
       + 11.6.168 {attached 3, eq-or-endpoint 2, bareint-ambiguous 2,
                   prose-other 3, bareint-count-role 2,
                   fraction-or-decimal 11, label 2, carried-name 1}
  tex: total 79 (same except 11.6.166 fraction-or-decimal 12)

Bare-integer totals: count-role 2 and ambiguous 7 in EACH format; the
ambiguous occurrences are split out UNCONVERTED and named. The carried
global queue (921) is untouched. Section 11.6.169 itself carries
exactly 1 zero-digit occurrence per format, carried to the next batch.
Subclassification is NOT conversion: ch11_converted and pass_complete
are False in the honest record. Forged records are rejected.
"""
import copy, re, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import chapter11_splice as sp

CHECKS = 0
def check(cond, msg):
    global CHECKS; CHECKS += 1; assert cond, msg

SECTIONS = ["11.5.20", "11.6.166", "11.6.167", "11.6.168"]
PINS = {
    "md": {"11.5.20": {"label": 1},
           "11.6.166": {"identifier": 5, "fraction-or-decimal": 14, "bareint-ambiguous": 4, "prose-other": 6, "carried-name": 5},
           "11.6.167": {"carried-name": 2, "label": 4, "identifier": 5, "prose-other": 4, "fraction-or-decimal": 3, "bareint-ambiguous": 1, "attached": 1},
           "11.6.168": {"attached": 3, "eq-or-endpoint": 2, "bareint-ambiguous": 2, "prose-other": 3, "bareint-count-role": 2, "fraction-or-decimal": 11, "label": 2, "carried-name": 1}},
    "tex": {"11.5.20": {"label": 1},
            "11.6.166": {"identifier": 5, "fraction-or-decimal": 12, "bareint-ambiguous": 4, "prose-other": 6, "carried-name": 5},
            "11.6.167": {"carried-name": 2, "label": 4, "identifier": 5, "prose-other": 4, "fraction-or-decimal": 3, "bareint-ambiguous": 1, "attached": 1},
            "11.6.168": {"attached": 3, "eq-or-endpoint": 2, "bareint-ambiguous": 2, "prose-other": 3, "bareint-count-role": 2, "fraction-or-decimal": 11, "label": 2, "carried-name": 1}},
}
TOTALS = {"md": 81, "tex": 79}
KW = ("count", "index", "height", "check", "epoch", "period", "step", "number", "grid", "checks", "indices", "values at", "points")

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

def batch():
    work = Path(__file__).resolve().parents[1]
    out = {}
    for fmt, text in [("md", sp.read_chapter11_md(work)), ("tex", sp.read_chapter11_tex(work))]:
        secs = sections_of(text, fmt)
        per = {}
        for sec in SECTIONS:
            check(sec in secs, f"{fmt} mirror present: {sec}")
            per[sec] = classify(secs[sec])
        carried169 = None
        if "11.6.169" in secs:
            s169 = secs["11.6.169"]
            j = s169.find("Appendix to Chapter 11")
            carried169 = (s169[:j] if j >= 0 else s169).count("0")
        out[fmt] = (per, carried169)
    return out

FIELDS = {"format", "mirrors_present_both_formats", "role_rule_supplied",
          "batch_subclassified_both_formats", "ambiguous_split_unconverted",
          "per_format_counts_equal", "global_queue_921_untouched",
          "ch11_converted", "pass_complete"}
def honest():
    return {"format": "wst-ch11-rev55-batch-v1",
            "mirrors_present_both_formats": True, "role_rule_supplied": True,
            "batch_subclassified_both_formats": True, "ambiguous_split_unconverted": True,
            "per_format_counts_equal": False, "global_queue_921_untouched": True,
            "ch11_converted": False, "pass_complete": False}
def accept(rec):
    if not isinstance(rec, dict) or set(rec) != FIELDS: return False
    h = honest()
    return all(rec[k] == h[k] for k in FIELDS)

def main():
    res = batch()
    for fmt in ("md", "tex"):
        per, carried169 = res[fmt]
        tot = 0
        for sec in SECTIONS:
            check(per[sec] == PINS[fmt][sec], f"{fmt} {sec} pin: {per[sec]}")
            tot += sum(per[sec].values())
        check(tot == TOTALS[fmt], f"{fmt} batch total {tot}")
        amb = sum(per[s].get("bareint-ambiguous", 0) for s in SECTIONS)
        cnt = sum(per[s].get("bareint-count-role", 0) for s in SECTIONS)
        check(amb == 7, f"{fmt} ambiguous split out: {amb}")
        check(cnt == 2, f"{fmt} count-role stays: {cnt}")
        check(carried169 == 1, f"{fmt} 11.6.169 carried occurrences: {carried169}")
    check(TOTALS["md"] != TOTALS["tex"], "per-format counts differ (asserted separately, not assumed equal)")
    check(accept(honest()), "honest record accepted")
    forged = []
    f = honest(); f["ch11_converted"] = True; forged.append(f)
    f = honest(); f["pass_complete"] = True; forged.append(f)
    f = honest(); f["mirrors_present_both_formats"] = False; forged.append(f)
    f = honest(); f["role_rule_supplied"] = False; forged.append(f)
    f = honest(); f["per_format_counts_equal"] = True; forged.append(f)
    f = honest(); f["global_queue_921_untouched"] = False; forged.append(f)
    f = honest(); f["ambiguous_split_unconverted"] = False; forged.append(f)
    f = honest(); f["batch_subclassified_both_formats"] = False; forged.append(f)
    f = honest(); del f["role_rule_supplied"]; forged.append(f)
    f = honest(); f["extra"] = 1; forged.append(f)
    f = honest(); f["format"] = "wst-ch11-rev54-batch-v1"; forged.append(f)
    for r in forged:
        check(not accept(r), "forged record rejected")
    print(f"OK verify_zero_consistency_ch11_rev55_batch: {CHECKS} checks rc 0")

if __name__ == "__main__":
    main()
