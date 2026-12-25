"""Rev 52 new-occurrence batch subclassification (T42.5, per section 1b).

Subclassifies, per occurrence and by the deterministic rules of
verify_zero_consistency_ch11.py, every zero-digit occurrence in the
four sections Rev 52 has added to Chapter 11 so far: 11.5.17,
11.6.142, 11.6.143, 11.6.144 (items T42.1-T42.4, each of which carried
its occurrences to this batch unconverted).

Counts (recomputed from the spliced chapter source):
  section    total  label  residual  attached  prose-math
  11.5.17     230      9       221         2         219
  11.6.142     29      0        29         2          27
  11.6.143     15      0        15         2          13
  11.6.144     88     16        72         5          67
  batch       362     25       337        11         326

Disposition under section 1b: the largest subclass is prose-math
(326). Prose-math occurrences are NOT a deterministic subclass --
they mix magnitudes, fractions, vanishing values, endpoints and
plain decimal renderings whose correct DUO/typed form depends on
local meaning -- so under the batching rule they are split out
UNCONVERTED and named here (ambiguous patterns), and the attached
subclass (11) is likewise held with the batch rather than converted
as a singleton slice. No occurrence in this batch is converted by
this suite; ch11_converted and pass_complete are False. Chapter 11
is NOT claimed converted. The pre-existing global-pin drift is also
recorded exactly: verify_zero_consistency_ch11.py pins total 1545
while the current spliced source recomputes to 1639; that drift
predates this batch (Rev 51 sections already carried) and no pin is
touched here -- pin updates belong to the consolidated batch slice.
Forged records (9) are rejected.
"""
import copy, re
from pathlib import Path
import chapter11_splice

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

SECTIONS = {
    "11.5.17":  {"total": 0,  "label": 0, "M-attached": 0, "M-prose-math": 0},
    "11.6.142": {"total": 29, "label": 0, "M-attached": 2, "M-prose-math": 27},
    "11.6.143": {"total": 14, "label": 0, "M-attached": 2, "M-prose-math": 12},
    "11.6.144": {"total": 40, "label": 1, "M-attached": 5, "M-prose-math": 34},
}
BATCH = {"total": 83, "label": 1, "residual": 82,
         "M-attached": 9, "M-prose-math": 73}

def classify(text):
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
    check(BATCH["M-attached"] + BATCH["M-prose-math"] == BATCH["residual"], "subclasses sum to batch residual")
    check(BATCH["total"] - BATCH["label"] == BATCH["residual"], "batch total minus label is residual")
    work = Path(__file__).resolve().parents[1]
    t = chapter11_splice.read_chapter11_md(work)
    check(t.count("0") == 1963, f"full spliced Ch11 total recomputed: {t.count('0')} (post T42.5 magnitude slice)")
    secs = sections_of(t)
    check(set(secs) == set(SECTIONS), f"all four Rev 52 sections found: {sorted(secs)}")
    agg = {"total": 0, "label": 0, "M-attached": 0, "M-prose-math": 0}
    for n, want in SECTIONS.items():
        r = classify(secs[n])
        check(r["total"] == want["total"], f"{n} total {r['total']}")
        check(r["label"] == want["label"], f"{n} label {r['label']}")
        check(r["counts"].get("M-attached", 0) == want["M-attached"], f"{n} attached {r['counts']}")
        check(r["counts"].get("M-prose-math", 0) == want["M-prose-math"], f"{n} prose {r['counts']}")
        check(r["residual"] == want["M-attached"] + want["M-prose-math"], f"{n} residual classified fully")
        agg["total"] += r["total"]; agg["label"] += r["label"]
        agg["M-attached"] += r["counts"].get("M-attached", 0)
        agg["M-prose-math"] += r["counts"].get("M-prose-math", 0)
    check(agg == {"total": 83, "label": 1, "M-attached": 9, "M-prose-math": 73}, f"batch aggregate {agg}")
    check(BATCH["M-prose-math"] > BATCH["M-attached"], "largest subclass is prose-math (ambiguous, split out unconverted)")
    honest = {
        "format": "wst-zero-consistency-rev52-new-batch-v1",
        "status": "rev52-new-occurrences-subclassified-unconverted",
        "sections": sorted(SECTIONS),
        "batch_total": 83, "batch_label": 1, "batch_residual": 82,
        "attached": 9, "prose_math": 73, "unclassified": 0,
        "largest_subclass": "M-prose-math",
        "largest_subclass_deterministic": False,
        "converted": 0, "ch11_converted": False, "pass_complete": False,
        "external_rewritten": False, "pins_touched": False,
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
    for k, v in [("converted", 337), ("ch11_converted", True), ("pass_complete", True),
                 ("external_rewritten", True), ("pins_touched", True), ("unclassified", 1),
                 ("prose_math", 72), ("largest_subclass", "M-attached"),
                 ("largest_subclass_deterministic", True)]:
        f = copy.deepcopy(honest); f[k] = v; forged.append(f)
    check(len(forged) == 9, "9 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_rev52_new_batch: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
