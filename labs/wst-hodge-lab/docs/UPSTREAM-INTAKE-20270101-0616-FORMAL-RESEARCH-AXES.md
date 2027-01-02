# Upstream intake — formal-research moved (2027-01-01, Hodge run 0616)

Intake by wst-hodge-lab cron run 0616, 2027-01-01 6:16 AM America/Whitehorse.
Provenance: upstream repos are read-only for us; their work is theirs — nothing
copied into this tree, no verification rests on their say-so.

## formal-research (PhantasticUniverse)

- HEAD seen: b17acf146536292785d0c0c21e3910bc302e0667 (git ls-remote, rc 0)
- Previous intaken HEAD: b3987202e09864288c8dae320e8f47bd3c8420dc (run 0606)
- Compare: status ahead, ahead_by 1, total_commits 1.
- Commit b17acf146536292785d0c0c21e3910bc302e0667 — 2027-01-01T13:13:01Z —
  "Test four-axis compositions and construct moving crossed eightfold quotients"
  (stats: +719/-7, 9 files).
- Files (9, under papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/):
  AXES.md (added +105); CROSSED.md (added +76); README.md (modified +5/-1);
  STRICT.md (added +41); check_connected_mutations.py (modified +86/-6);
  replay.sh (modified +3/-0); verify_axes.py (added +155);
  verify_crossed.py (added +116); verify_strict.py (added +132).
- Claim extracted (upstream wording, paraphrased tightly): four-axis
  compositions tested and moving crossed eightfold quotients constructed,
  with new AXES.md / CROSSED.md / STRICT.md documents and three new
  verifiers (verify_axes.py, verify_crossed.py, verify_strict.py).
- CLAIM LEDGER: UNVERIFIED / UNFORMALIZED. Upstream code was NOT copied and
  NOT executed in this lane; adoption requires our own fleet recomputation
  or fleet-lean qualification. No Hodge obligation is discharged.

## rationalhodge (patrickkelava1994-bot)

- HEAD seen: 7b000fa616e12f1c42aa69d848d01b9aa51f9350 (git ls-remote, rc 0) — UNCHANGED from run 0606.

## Disposition

- Intake staged as doc + manifest only
  (docs/UPSTREAM-INTAKE-20270101-0616-FORMAL-RESEARCH-AXES.md,
  witnesses/oma-jan01-0616-formal-research-manifest.json).
- No new Lean module in the commit, so no Lean qualification attempted.
- R3 main route unchanged: R3.H2 core OPEN; leaf 92 OPEN; root OPEN.
  Standing obligations remain OPEN.
