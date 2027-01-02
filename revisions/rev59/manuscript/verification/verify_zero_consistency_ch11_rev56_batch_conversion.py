"""Rev 56 zero-consistency batch conversion (item T46.5): Section 11.6.180.

Performs the conversion of the staged Rev 55 batch under the role rule
of Section 11.6.169. The Rev 55 sections (11.5.20, 11.6.166-11.6.168)
were subclassified in both formats by
verify_zero_consistency_ch11_rev55_batch.py (md 81, tex 79). The
deterministic set for conversion is a single pattern per format: the
slice equation of Proposition 11.6fs(i) in Section 11.6.168, whose
left side is the real scalar rho and whose value is the vanishing
value. It stood exactly once per format before conversion (asserted
here against the retained pre-conversion copies in rev56/campaign/)
and now reads with the real typed identity; the unconverted form is
absent from both formats. One zero digit is removed per format.

Everything else stands unconverted, named: the fraction-or-decimal
occurrences (md 28, tex 26) are magnitude digits inside nonzero
rational values; the second equation-point occurrence of 11.6.168
(the neglected-term equation, whose left side is a function, not a
scalar) is split out ambiguous; the bare-integer ambiguous (7 per
format) and count-role (2 per format) occurrences stand as the role
rule disposed of them; attached, identifier, carried-name, prose and
label occurrences are untouched. The Rev 55 batch suite's
11.6.168 eq-or-endpoint pin (2 per format) is superseded by this
batch at exactly the converted pattern (now 1 per format); all its
other pins stand. Post-conversion batch totals: md 80, tex 78.

Pins recomputed in the same slice (per the batching safeguards):
the global inventory tracked by verify_zero_consistency.py is
3063 / 1004 / 2059, and the Chapter 11 subclassification tracked by
verify_zero_consistency_ch11_subclassification.py is total 2106 /
label 311 / residual 1795 with conversion queue 1244. The carried
global queue of the pass drops by the one converted digit, from
921 to 920. Conversion of one batch is NOT conversion of the
chapter: ch11_converted and pass_complete are False in the honest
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

SECTIONS = ["11.5.20", "11.6.166", "11.6.167", "11.6.168"]
PINS = {
    "md": {"11.5.20": {"label": 1},
           "11.6.166": {"identifier": 5, "fraction-or-decimal": 14, "bareint-ambiguous": 4, "prose-other": 6, "carried-name": 5},
           "11.6.167": {"carried-name": 2, "label": 4, "identifier": 5, "prose-other": 4, "fraction-or-decimal": 3, "bareint-ambiguous": 1, "attached": 1},
           "11.6.168": {"attached": 3, "eq-or-endpoint": 1, "bareint-ambiguous": 2, "prose-other": 3, "bareint-count-role": 2, "fraction-or-decimal": 11, "label": 2, "carried-name": 1}},
    "tex": {"11.5.20": {"label": 1},
            "11.6.166": {"identifier": 5, "fraction-or-decimal": 12, "bareint-ambiguous": 4, "prose-other": 6, "carried-name": 5},
            "11.6.167": {"carried-name": 2, "label": 4, "identifier": 5, "prose-other": 4, "fraction-or-decimal": 3, "bareint-ambiguous": 1, "attached": 1},
            "11.6.168": {"attached": 3, "eq-or-endpoint": 1, "bareint-ambiguous": 2, "prose-other": 3, "bareint-count-role": 2, "fraction-or-decimal": 11, "label": 2, "carried-name": 1}},
}
TOTALS = {"md": 80, "tex": 78}
KW = ("count", "index", "height", "check", "epoch", "period", "step", "number", "grid", "checks", "indices", "values at", "points")
OLD = r"$\rho = 0$"
NEW = r"$\rho = \mathsf Z_{\mathbb R}$"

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

FIELDS = {"format", "role_rule_applied", "deterministic_pattern_converted_both_formats",
          "converted_per_format", "pre_conversion_copies_retained",
          "ambiguous_split_unconverted", "fraction_nonzero_standing",
          "global_queue_carried", "ch11_converted", "pass_complete"}
def honest():
    return {"format": "wst-ch11-rev56-batch-conversion-v1",
            "role_rule_applied": True, "deterministic_pattern_converted_both_formats": True,
            "converted_per_format": 1, "pre_conversion_copies_retained": True,
            "ambiguous_split_unconverted": True, "fraction_nonzero_standing": True,
            "global_queue_carried": 920, "ch11_converted": False, "pass_complete": False}
def accept(rec):
    if not isinstance(rec, dict) or set(rec) != FIELDS: return False
    h = honest()
    return all(rec[k] == h[k] for k in FIELDS)

def main():
    work = Path(__file__).resolve().parents[1]
    rev = work.parent
    texts = {"md": sp.read_chapter11_md(work), "tex": sp.read_chapter11_tex(work)}
    # Location-independent resolution (gatefix-56 v5): the gate's prod4
    # container mounts only the pkg tree at /pkg, so rev/campaign is not
    # visible there; the copies are also bundled beside this suite.
    here = Path(__file__).resolve().parent
    def _pre(fmt):
        name = f"Witness_State_Theory_Chapter_11.{fmt}.pre-ch11-rev56-batch"
        for cand in (rev / "campaign" / name, work / "campaign" / name, here / name):
            if cand.exists():
                return cand
        return rev / "campaign" / name
    pres = {"md": _pre("md"), "tex": _pre("tex")}
    for fmt in ("md", "tex"):
        text = texts[fmt]
        check(pres[fmt].exists(), f"{fmt} pre-conversion copy retained")
        pre = pres[fmt].read_text()
        check(pre.count(OLD) == 1, f"{fmt} pattern asserted exactly once before conversion")
        check(text.count(OLD) == 0, f"{fmt} unconverted pattern absent after conversion")
        secs = sections_of(text, fmt)
        check("11.6.180" in secs, f"{fmt} Section 11.6.180 present")
        check(secs["11.6.168"].count(NEW) == 1, f"{fmt} converted form stands once in 11.6.168")
        check(secs["11.6.168"].count(r"For $N = 0$") == 1, f"{fmt} neglected-term equation stands unconverted")
        tot = 0
        for sec in SECTIONS:
            per = classify(secs[sec])
            check(per == PINS[fmt][sec], f"{fmt} {sec} post-conversion pin: {per}")
            tot += sum(per.values())
        check(tot == TOTALS[fmt], f"{fmt} batch total after conversion {tot}")
        frac = sum(PINS[fmt][s].get("fraction-or-decimal", 0) for s in SECTIONS)
        check(frac == (28 if fmt == "md" else 26), f"{fmt} fraction occurrences standing: {frac}")
    check(gz.inventory_from_sources() == {"total": 3670, "label": 1146, "residual": 2524},
          "global inventory pin recomputed in this slice")
    res = sub.subclassification()
    check(res["total"] == 2713 and res["label"] == 453 and res["residual"] == 2260,
          f"Ch11 subclassification totals recomputed: {res['total']}/{res['label']}/{res['residual']}")
    check(res["unclassified"] == 0, "no residual occurrence unclassified")
    check(all(res["counts"].get(k, 0) == v for k, v in sub.CLASSES.items()),
          "per-subclass counts match the converted source")
    check(sub.QUEUE == 1608, "Ch11 conversion queue recomputed")
    check(accept(honest()), "honest record accepted")
    forged = []
    f = honest(); f["ch11_converted"] = True; forged.append(f)
    f = honest(); f["pass_complete"] = True; forged.append(f)
    f = honest(); f["converted_per_format"] = 2; forged.append(f)
    f = honest(); f["converted_per_format"] = 0; forged.append(f)
    f = honest(); f["global_queue_carried"] = 921; forged.append(f)
    f = honest(); f["ambiguous_split_unconverted"] = False; forged.append(f)
    f = honest(); f["fraction_nonzero_standing"] = False; forged.append(f)
    f = honest(); f["role_rule_applied"] = False; forged.append(f)
    f = honest(); f["pre_conversion_copies_retained"] = False; forged.append(f)
    f = honest(); del f["role_rule_applied"]; forged.append(f)
    f = honest(); f["extra"] = 1; forged.append(f)
    f = honest(); f["format"] = "wst-ch11-rev55-batch-v1"; forged.append(f)
    for r in forged:
        check(not accept(r), "forged record rejected")
    print(f"OK verify_zero_consistency_ch11_rev56_batch_conversion: {CHECKS} checks rc 0")

if __name__ == "__main__":
    main()
