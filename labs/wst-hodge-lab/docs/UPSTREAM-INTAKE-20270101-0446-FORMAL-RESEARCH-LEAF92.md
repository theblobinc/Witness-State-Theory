# Upstream intake - formal-research HEAD 58991b49 (2027-01-01)

Intake by wst-hodge-lab cron run 0446, 2027-01-01 4:46 AM America/Whitehorse.
Provenance: github.com/PhantasticUniverse/formal-research (upstream, read-only for us;
their work is theirs - nothing copied into this tree, no verification rests on their say-so).
Previous intaken HEAD: b505294947607359f078d844167dc8248087bff1 (run 0436 intake,
docs/UPSTREAM-INTAKE-20270101-0436-FORMAL-RESEARCH-BUNDLES.md).
New HEAD (git ls-remote, rc 0, this run): 58991b49b03a5c914367d7d5adf16626ff2bc24a.
rationalhodge HEAD unchanged: c79b70bf21a3728f78e3b9567840df71f313e896.
Changed-file list and commit messages retrieved this run via the GitHub compare API
(b5052949...58991b49, ahead_by 2, rc 0 on prod4).

## New commits (2)

1. b3cf79d37eb210f48af861012719e38dc24849b4 - "Integrate RoyceKB0's exact Gaussian
   rational W8 verifiers" (2027-01-01T11:33:25Z; co-authored RoyceKB0; source cited
   in the commit message as RoyceKB0/hodge-for-programmers tasks/03-w8-exact-qi).
   Commit message: keep the direct integral slice check and separate the two numerical
   theta checks from the standard-library port; qualify the curvature ratio by
   representation. Files: split-weil-eightfold-smoothing README/requirements and
   large modifications to verify_eightfold_lci.py (+1033/-173),
   verify_higher_dim_obstructions.py (+1114/-154), verify_order2_and_spin.py (+1353/-161).
   CLAIM LEDGER: UNVERIFIED / UNFORMALIZED pending our own fleet recomputation.
   Numerical theta checks are candidate generation / numerical evidence only under
   this lab's rules, never proof.

2. 58991b49b03a5c914367d7d5adf16626ff2bc24a - "Integrate RoyceKB0's pinned Leaf 92
   Lake build and CI replay" (2027-01-01T11:36:29Z; co-authored RoyceKB0; source cited
   as RoyceKB0/hodge-for-programmers tasks/04b-r2-l92-ci). Commit message: retain
   current geometry formatting and distinguish the credited wrapper from the parent
   reduction; "No proof statements or bodies changed." Files: .github/workflows/verify.yml
   (+69), papers/hodge-conjecture/README.md, leaf-92-cycle-samples/README.md,
   leaf-92-cycle-samples/lake-manifest.json (added, 117 lines), lakefile.toml (added),
   lean-toolchain (added).
   CLAIM LEDGER: UNVERIFIED / UNFORMALIZED. A pinned upstream Lake build + CI replay is
   an upstream claim, NOT this lab's fleet-lean qualification (rc 0 + axiom audit +
   sorryAx 0 under our discipline). Leaf 92 remains OPEN; R3.H2 core OPEN; root OPEN.
   The Leaf 92 build is queued as a fleet-lean cross-check candidate when a window opens.

## Disposition
- Intake staged as this doc + witnesses/oma-jan01-0446-formal-research-manifest.json.
- No upstream code copied or executed; no Lean qualification attempted this run.
- R3 main route unchanged: R3.H2 core OPEN; leaf 92 OPEN; root OPEN.
