# Upstream intake — formal-research moved (2027-01-01, Hodge run 0746)

Intake by wst-hodge-lab cron run 0746, 2027-01-01 7:46 AM America/Whitehorse.
Provenance: upstream repos are read-only for us; their work is theirs — nothing
copied into this tree, no verification rests on their say-so.

## formal-research (PhantasticUniverse)

- HEAD seen: 60981fd48b0b129633dacbf6651e229642beec28 (git ls-remote, rc 0)
- Previous intaken HEAD: 63362b6baa820d144832140640334a6bdcfc0246 (run 0716)
- Compare: status ahead, ahead_by 1, total_commits 1.
- Commit 60981fd48b0b129633dacbf6651e229642beec28 — 2027-01-01T14:41:17Z —
  "Realize a split fifteen-parameter Gaussian Weil family and isolate the one-arc generation bound"
  (stats: +552/-3 approx from compare file list, 10 files).
- Files (10, under papers/hodge-conjecture/): README.md (modified +1/-0);
  split-weil-eightfold-smoothing/README.md (modified +2/-0);
  split-weil-eightfold-smoothing/bundles/E8_PRYM.md (added +79);
  split-weil-eightfold-smoothing/bundles/MIXED.md (added +57);
  split-weil-eightfold-smoothing/bundles/README.md (modified +3/-1);
  split-weil-eightfold-smoothing/bundles/UNIFORM.md (added +114);
  split-weil-eightfold-smoothing/bundles/check_connected_mutations.py (modified +61/-2);
  split-weil-eightfold-smoothing/bundles/replay.sh (modified +1/-0);
  split-weil-eightfold-smoothing/bundles/verify_e8.py (added +196);
  split-weil-eightfold-smoothing/bundles/verify_prym.py (modified +38/-0).
- Claim extracted (upstream title, paraphrased tightly): a split
  fifteen-parameter Gaussian Weil family is realized and a one-arc
  generation bound is isolated, with new E8/Prym, mixed and uniform bundle
  notes and a new verifier verify_e8.py.
- CLAIM LEDGER: UNVERIFIED / UNFORMALIZED. Upstream code was NOT copied and
  NOT executed in this lane; adoption requires our own fleet recomputation
  or fleet-lean qualification. No Hodge obligation is discharged.

## rationalhodge (patrickkelava1994-bot)

- HEAD seen: 7b000fa616e12f1c42aa69d848d01b9aa51f9350 (git ls-remote, rc 0) — UNCHANGED.

## Disposition

- Intake staged as doc + manifest only
  (docs/UPSTREAM-INTAKE-20270101-0746-FORMAL-RESEARCH-WEIL.md,
  witnesses/oma-jan01-0746-formal-research-manifest.json).
- No new Lean module in the commit, so no Lean qualification attempted.
- R3 main route unchanged: R3.H2 core OPEN; leaf 92 OPEN; root OPEN.
  Standing obligations remain OPEN.
