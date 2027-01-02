# Upstream intake — formal-research moved (2027-01-01, Hodge run 0716)

Intake by wst-hodge-lab cron run 0716, 2027-01-01 7:16 AM America/Whitehorse.
Provenance: upstream repos are read-only for us; their work is theirs — nothing
copied into this tree, no verification rests on their say-so.

## formal-research (PhantasticUniverse)

- HEAD seen: 63362b6baa820d144832140640334a6bdcfc0246 (git ls-remote, rc 0)
- Previous intaken HEAD: b554509e30044ee76fdab162888d9cd6ec394e08 (run 0706)
- Compare: status ahead, ahead_by 1, total_commits 1.
- Commit 63362b6baa820d144832140640334a6bdcfc0246 — 2027-01-01T14:16:55Z —
  "Construct cyclic Prym branches through the Gaussian eightfold and descend a common rank-eight bundle"
  (stats: +623/-6, 9 files).
- Body (upstream): "Separate rank eleven at the centre and rank twelve nearby from the full tangent span on a reduced singular base. Include the finite-order construction, exact period calculations and negative controls."
- Files (9, under papers/hodge-conjecture/): README.md (modified +2/-1);
  split-weil-eightfold-smoothing/README.md (modified +2/-0);
  split-weil-eightfold-smoothing/bundles/DESCENT.md (added +112);
  split-weil-eightfold-smoothing/bundles/PRYM.md (added +117);
  split-weil-eightfold-smoothing/bundles/PRYM_JETS.md (added +57);
  split-weil-eightfold-smoothing/bundles/README.md (modified +5/-3);
  split-weil-eightfold-smoothing/bundles/check_connected_mutations.py (modified +43/-2);
  split-weil-eightfold-smoothing/bundles/replay.sh (modified +1/-0);
  split-weil-eightfold-smoothing/bundles/verify_prym.py (added +284).
- Claim extracted (upstream wording, paraphrased tightly): cyclic Prym branches
  constructed through the Gaussian eightfold, descending a common rank-eight
  bundle; rank 11 at the centre and rank 12 nearby separated from the full
  tangent span on a reduced singular base, with finite-order construction,
  exact period calculations and negative controls, and a new verifier
  verify_prym.py.
- CLAIM LEDGER: UNVERIFIED / UNFORMALIZED. Upstream code was NOT copied and
  NOT executed in this lane; adoption requires our own fleet recomputation
  or fleet-lean qualification. No Hodge obligation is discharged.

## rationalhodge (patrickkelava1994-bot)

- HEAD seen: 7b000fa616e12f1c42aa69d848d01b9aa51f9350 (git ls-remote, rc 0) — UNCHANGED from run 0706.

## Disposition

- Intake staged as doc + manifest only
  (docs/UPSTREAM-INTAKE-20270101-0716-FORMAL-RESEARCH-PRYM.md,
  witnesses/oma-jan01-0716-formal-research-manifest.json).
- No new Lean module in the commit, so no Lean qualification attempted.
- R3 main route unchanged: R3.H2 core OPEN; leaf 92 OPEN; root OPEN.
  Standing obligations remain OPEN.
