# Upstream intake — formal-research moved (2027-01-01, Hodge run 0626)

Intake by wst-hodge-lab cron run 0626, 2027-01-01 6:26 AM America/Whitehorse.
Provenance: upstream repos are read-only for us; their work is theirs — nothing
copied into this tree, no verification rests on their say-so.

## formal-research (PhantasticUniverse)

- HEAD seen: 77d5486afe586c2e8ae2c6b0e7e0e16774521920 (git ls-remote, rc 0)
- Previous intaken HEAD: b17acf146536292785d0c0c21e3910bc302e0667 (run 0616)
- Commit 77d5486afe586c2e8ae2c6b0e7e0e16774521920 —
  "Restrict cross-splitting traces by lift spaces and test eight-corner …"
  (GitHub commit page, crawled 2027-01-01 13:27 UTC).
- Files listed on the commit page (8, under
  papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/):
  COUPLING.md (added); PAIR_CENSUS.md (added); README.md (modified);
  check_connected_mutations.py (modified); replay.sh (modified);
  verify_coupling.py (added); verify_pairs.py (added).
  (Commit page lists 7 distinct paths in its header summary; full stats not
  independently recomputed in this lane.)
- Claim extracted (upstream wording, paraphrased tightly): cross-splitting
  traces are restricted by lift spaces; a path through a bundle moving along
  a complementary disk cannot contribute to the primitive obstruction trace;
  an eight-corner realization is tested in which the full quadratic equation
  fails for every nonzero period even with arbitrary internal arrows, while
  preserving the primitive class; a third pairwise complementary splitting
  is also treated. The commit itself states its proofs are mathematical
  arguments without Lean verification.
- CLAIM LEDGER: UNVERIFIED / UNFORMALIZED. Upstream code was NOT copied and
  NOT executed in this lane; adoption requires our own fleet recomputation
  or fleet-lean qualification. No Hodge obligation is discharged.

## rationalhodge (patrickkelava1994-bot)

- HEAD seen: 7b000fa616e12f1c42aa69d848d01b9aa51f9350 (git ls-remote, rc 0) — UNCHANGED from run 0616.

## Disposition

- Intake staged as doc + manifest only
  (docs/UPSTREAM-INTAKE-20270101-0626-FORMAL-RESEARCH-COUPLING.md,
  witnesses/oma-jan01-0626-formal-research-manifest.json).
- No new Lean module in the commit, so no Lean qualification attempted.
- R3 main route unchanged: R3.H2 core OPEN; leaf 92 OPEN; root OPEN.
  Standing obligations remain OPEN.
