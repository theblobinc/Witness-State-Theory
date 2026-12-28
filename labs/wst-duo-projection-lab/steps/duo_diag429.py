import json, pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
r = json.loads((LAB / "results/step428_compile_receipt.json").read_text())
res = {"compile_rc": r.get("compile_rc"), "error_count": r.get("error_count"),
       "theorems_extracted": r.get("theorems_extracted"),
       "errors_by_segment": {k: v[:2] for k, v in r.get("errors_by_segment", {}).items()},
       "axiom_bad_first5": r.get("axiom_bad_lines", [])[:5],
       "step348_sha_after": r.get("step348_sha_after")}
(LAB / "results/step429_diag.json").write_text(json.dumps(res, indent=1))
entry = """
## 2026-12-22 22:46 PCT — step428 (run 2026-12-22 22:33 MST schedule)
- Step422 receipt verified: job 20261223T053330Z-dce298a56b exited rc 0; fuel v2 failed standalone (conv_lhs unknown tactic in core Lean, Nat.div_lt_self proves k/2<k not (k+1)/2<k, Nat.strong_induction_on unknown, not_le.mp unknown, bMin_mono direction defect); seg350 h.2.2 patch landed; combined compile_rc 1, 50 errors, segments 348/351/358/359/360/369/372/375/378/381/382/383.
- Steps 423/424/426: fuel v3 iterations (pairwise fuel-stability by plain induction on fuel, fuel-indexed bounds, omega halving bounds, Nat.le_trans, corner-case rfl closure). Step424 diag (step425) isolated the last 2 errors to bMinF_stable_pair zero-fuel corners; step426 diag (step427) showed both were rw closing-rfl failures on bMinF 0 0.
- Step428: fuel v3 STANDALONE rc 0 — bMinF/bMin with bMinF_stable_pair, bMin_eq, bMinF_bounds, bMin_bounds, bMin_suffices, bMin_necessary, bMin_mono, bMin_le_full and concrete values (2,3,4,8) all compile core-only, no sorry. Installed into segment 348 (sha in results/step428_compile_receipt.json). Theorems extracted 166 -> 173; combined queue compile_rc still 1, errors 50 -> 44, segment 348 CLEARED from error list. Remaining error segments in results/step429_diag.json. Missing step 388 unchanged. Disk /datastore2/xavi-wg/math = 26642 MB (under 50 GB cap).
- Temporal-chain claims remain scoped to the ABSTRACT STACK MODEL until directive item A3 (RREF<->rank bridge) closes; seg348's bMin is the finite-domain/task-relative minimum-witness bound (directive B5 groundwork), now formally proved standalone.
- Verdict: EXTENDING — link to core question M(P,X,C) stated (finite b_min bound + monotonicity for task-relative witnesses); no discharge of A3 yet. Next: attack the largest remaining error segment from step429_diag (351/358+ cascade), then A3 bridge.
"""
with open(LAB / "STATE.md", "a") as f:
    f.write(entry)
print(json.dumps({"ok": True, "segs": sorted(r.get("errors_by_segment", {}).keys())}))
