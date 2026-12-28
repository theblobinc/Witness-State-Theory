#!/usr/bin/env python3
"""Step 414 diagnostic: map combined-file error lines to segments; inspect
segment boundaries, step388 naming, sorry/admit occurrences with context."""
import json, pathlib, re

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
QUEUE = list(range(348, 354)) + list(range(358, 390))
out = {}
base = (LAB / "lean" / "ProjectionFibres.lean").read_text()
idx = base.rfind("end DuoProj")
prefix_lines = base[:idx].count("\n") + 1
out["base_prefix_lines"] = prefix_lines
pos = prefix_lines
mapping = []
for n in QUEUE:
    hits = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    if not hits:
        mapping.append({"step": n, "file": None})
        continue
    txt = hits[0].read_text()
    lines = txt.count("\n") + 2  # driver adds \n before and after
    mapping.append({"step": n, "file": hits[0].name, "start_line": pos + 1,
                    "end_line": pos + lines, "n_lines": lines,
                    "has_end_duoproj": "end DuoProj" in txt,
                    "has_namespace": "namespace DuoProj" in txt,
                    "theorems": len(re.findall(r"^theorem\s+\S+", txt, flags=re.M)),
                    "sorry_ctx": [m.start() for m in re.finditer(r"\b(sorry|admit)\b", txt)][:5]})
    # context for sorry hits
    for e in mapping:
        if e.get("sorry_ctx"):
            t2 = hits[0].read_text()
            e["sorry_snippets"] = [t2[max(0, s-60):s+40].replace("\n", " ") for s in e["sorry_ctx"]]
    pos += lines
out["mapping"] = mapping
for target in (13217, 13306, 13353, 15100):
    seg = [m for m in mapping if m.get("start_line") and m["start_line"] <= target <= m["end_line"]]
    out[f"line_{target}"] = seg
# combined file lines around first errors
comb = (LAB / "lean" / "ProjectionFibresQueue.lean").read_text().splitlines()
out["combined_total_lines"] = len(comb)
out["combined_13210_13225"] = comb[13209:13225]
out["combined_13348_13358"] = comb[13347:13358]
out["combined_15095_15101"] = comb[15094:15101]
out["step388_glob_all"] = [p.name for p in sorted((LAB / "lean").glob("*388*"))]
(LAB / "results" / "step414_diag_receipt.json").write_text(json.dumps(out, indent=1))
print(json.dumps({"base_prefix_lines": prefix_lines,
                  "line_13217": out["line_13217"], "line_15100": out["line_15100"],
                  "step388": out["step388_glob_all"]}))
