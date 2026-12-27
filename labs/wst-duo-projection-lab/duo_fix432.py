#!/usr/bin/env python3
import json, pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R = json.loads((LAB / "results/step430_diag.json").read_text())
counts = {k: len(v) for k, v in R["error_blocks_by_segment"].items()}
entry = f"""
## Step 430-432 — 2026-12-22 ~22:48-22:55 PCT (full diagnostic of remaining queue segments)
- Step430 (job 20261223T055103Z-5fe7f0216c, reg a4300001..., start a4300002..., driver sha e06bcacf... MATCH) rc 0: combined recompile rc 1, theorems 173, error blocks by segment {json.dumps(counts)} (total {sum(counts.values())}). Receipts: results/step430_diag.json, results/step430_errors_full.txt, results/step430_summary.txt (step431 job 20261223T055304Z-aeb23ddfdf rc 0).
- Signatures: 351 unsolved goals (rankFromSNF cons case); 358 List.Sorted invalidField x3 (dot-notation .Sorted, NOT the literal List.Sorted grepped in step 419 — that is why the 418/419 patch was a no-op); 359 rewrite pattern mismatch on decide-wrapped List.filter + Decidable (strictInc359) synthesis failures; 360 Decidable (strictInc360) synthesis; 369 application type mismatch x2; 372 rewrite pattern not found; 375 omega failure + type mismatch x2; 378 largest block (14: type mismatch + synthInstanceFailed); 381/382/383 shared pattern (Function expected + unsolved goals, 13 blocks across the three).
- Classification: computationally verified within stated bounds (diagnostic receipts) / queue theorems remain UNPROVED (compile rc 1).
- Verdict: EXTENDING (B.11). No DRIFTING streak. Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 157/158 echelon scope. Disk 26,642 MB.
- NEXT (step 433): excerpt-driven patches — 381/382/383 shared idiom first, then 378, then 358 (.Sorted sites), 359/360 (Decidable instances for strictInc), 351, 369, 372, 375; standalone-in-combined verification per segment, then full recompile + axioms.
"""
st = LAB / "STATE.md"
with st.open("a") as f: f.write(entry)
out = []
for n in (358, 359, 360, 369, 372, 375, 378, 381, 382, 383, 351):
    h = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    if h:
        out.append(f"===== {h[0].name} =====")
        out.append(h[0].read_text())
(LAB / "results/step432_excerpts.txt").write_text("\n".join(out))
print("STATE appended; excerpts bytes", len("\n".join(out)))
