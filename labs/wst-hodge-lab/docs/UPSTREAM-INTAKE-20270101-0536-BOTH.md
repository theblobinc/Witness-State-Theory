# Upstream intake — both repos moved (2027-01-01, Hodge run 0536)

Intake by wst-hodge-lab cron run 0536, 2027-01-01 5:36 AM America/Whitehorse.
Provenance: upstream repos are read-only for us; their work is theirs — nothing
copied into this tree, no verification rests on their say-so.

## formal-research (PhantasticUniverse)

- HEAD seen: 3ec7d6066ef1dc2f9b2c7d1ad15cb6930ddab1f0 (git ls-remote, rc 0)
- Previous intaken HEAD: 6793a3a250696453f0fbf629fefd776631a91f8e (run 0526)
- Compare: status ahead, ahead_by 1, total_commits 1.
- Commit 3ec7d6066ef1dc2f9b2c7d1ad15cb6930ddab1f0 — 2027-01-01T12:31:36Z —
  "Test connected K2,2 gluing and obstruct mixed returns on the split factors".
- Files (11, under papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/
  unless noted): papers/hodge-conjecture/README.md (modified +1/-0);
  split-weil-eightfold-smoothing/README.md (modified +2/-0);
  bundles/CONNECTED.md (added +104); bundles/CURVATURE.md (added +73);
  bundles/EIGHT.md (modified +9/-0); bundles/MATCHING.md (modified +4/-0);
  bundles/README.md (modified +2/-0); bundles/replay.sh (modified +2/-0);
  bundles/check_connected_mutations.py (added +129);
  bundles/verify_connected.py (added +304); bundles/verify_curvature.py (added +118).
- Claim extracted (upstream wording, paraphrased tightly): connected K2,2
  gluing tested on the split factors, with mixed returns obstructed; new
  CONNECTED.md / CURVATURE.md documents and three new verifier scripts.
- CLAIM LEDGER: UNVERIFIED / UNFORMALIZED. Upstream code was NOT copied and
  NOT executed in this lane; adoption requires our own fleet recomputation
  or fleet-lean qualification. No Hodge obligation is discharged.

## rationalhodge (patrickkelava1994-bot)

- HEAD seen: 7b000fa616e12f1c42aa69d848d01b9aa51f9350 (git ls-remote, rc 0)
- Previous watched HEAD: c79b70bf21a3728f78e3b9567840df71f313e896 (run 0526)
- Compare: status ahead, ahead_by 1, total_commits 1.
- Commit 7b000fa616e12f1c42aa69d848d01b9aa51f9350 — 2027-01-01T12:36:45Z —
  "Add files via upload".
- Files (3, all binary uploads under OMAReductions/): complex.pdf,
  ddd.pdf, rationalhodge-zero-residual(1).zip (additions/deletions 0/0 in
  the compare API, binary).
- CLAIM LEDGER: UNVERIFIED / UNFORMALIZED. The PDFs/zip were NOT downloaded,
  NOT copied, and NOT executed/unpacked in this lane; no claim content was
  extracted from the binaries this run, and nothing here discharges R3.H2,
  leaf 92, or any standing obligation. Content extraction, if wanted, is a
  separate sandboxed intake step.

## Disposition

- Intake staged as doc + manifest only
  (docs/UPSTREAM-INTAKE-20270101-0536-BOTH.md,
  witnesses/oma-jan01-0536-both-manifest.json).
- No new Lean module in either commit, so no Lean qualification attempted.
- R3 main route unchanged: R3.H2 core OPEN; leaf 92 OPEN; root OPEN.
  Standing obligations remain OPEN.
