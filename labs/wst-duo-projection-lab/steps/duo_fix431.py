#!/usr/bin/env python3
import json, pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R = json.loads((LAB / "results/step430_diag.json").read_text())
out = []
out.append(f"compile_rc={R['compile_rc']} theorems={R['theorems_extracted']} disk={R.get('math_disk_mb')}")
for seg, blocks in R["error_blocks_by_segment"].items():
    out.append(f"SEG {seg}: {len(blocks)} blocks")
    for b in blocks[:3]:
        first = b.split("\n")[0]
        out.append("  " + first[:220])
out.append("IDIOMS: " + json.dumps(R.get("idiom_hits", {}))[:1500])
(LAB / "results/step430_summary.txt").write_text("\n".join(out))
print("\n".join(out)[:900])
