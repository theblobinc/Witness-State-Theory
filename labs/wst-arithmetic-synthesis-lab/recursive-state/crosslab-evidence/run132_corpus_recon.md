# WCAS run 132 reconciliation + cross-lab note (2026-12-27)

- Stuck dispatch invocation 1201325b8b822e4a439879f5a3f3a096 (run 100): fleet receipt wst-python-1201325b8b822e4a4398.json EXISTS, status=submitted only, at=1798366521, spec_sha256=ab48003253196232a6610c9de98a1938b389a0afc6ce44623ad30a7236a22160. No terminal receipt (no node/exit_code) among 3,459 receipts; fleet state dirs = receipts+retired only (no queue). Determination: submitted-never-executed, stale ~7h; NOT a clean burned-id case (a job_id was issued), recorded as submitted-stuck.
- Fresh invocation minted for the census/synthesis dispatch: 2c6802301237390bdae5016c080825ce (supersedes the stuck id for the next dispatch; both ids recorded in run132_recon_extract.json).
- Prize prod4 live total at run 132: 228,310, valid 1,000, stamp 1798391779, source xavi-wg-fleet; attempts node1 422,008 / node3 496,566 / node4 79,724 (node4 2 err).
- Hodge (sibling, read-only): Part 42 cold fourfold replay passes 419,904/419,904; Lean 14/14 modules, 104 declarations, 27 axiom-free; mod-3 rank replay vs matrix e6fdcac3 still owed - WCAS blank B-HODGE-MOD3-REPLAY: cheapest probe is a fleet python rank replay on vm1 against the stored matrix.
- Collatz (sibling, read-only): step thresholds A4>=7,A5>=8,A6>=10,A7>=12,A8>=13; (63,34) tight class min ratio 1.74724; residual 338 (prefix-30) at run 731 - signature pattern: irregular increments refute A_k>=k+3.
Provenance: WCAS run 132, host_command receipts PROBE132C/132D, extract sha fd0056c7d7949a62.
