# Upstream intake — formal-research moved (2027-01-01, Hodge run 0646)

Intake by wst-hodge-lab cron run 0646, 2027-01-01 6:46 AM America/Whitehorse.
Provenance: upstream repos are read-only for us; their work is theirs — nothing
copied into this tree, no verification rests on their say-so.

## formal-research (PhantasticUniverse)

- HEAD seen: b554509e30044ee76fdab162888d9cd6ec394e08 (git ls-remote, rc 0)
- Previous intaken HEAD: 77d5486afe586c2e8ae2c6b0e7e0e16774521920 (run 0626)
- Commit b554509e30044ee76fdab162888d9cd6ec394e08 —
  "Detect the one-swap fourth-character obstruction and realize the firs…"
  (GitHub commit page, crawled 2027-01-01 13:47 UTC).
- Files listed on the commit page (8, under
  papers/hodge-conjecture/split-weil-eightfold-smoothing/bundles/):
  OVERLAP.md (added); README.md (modified); SWAP_ARROWS.md (added);
  check_connected_mutations.py (modified); replay.sh (modified);
  swap_weights.json (added); verify_overlap.py (added);
  verify_swap_arrows.py (added).
- Claim extracted (upstream wording, paraphrased tightly): one ordered
  swap splitting passes the primitive test but fails at the fourth
  character; joint fourth-character tests across adjacent splittings have
  ranks 4 / 8 / 12 / 16 on the 16 period entries (second variation of ch2,
  ch4, joint, endpoint), obstructing cross-splitting arrows with loops;
  a 12-direction kernel analysis in H^{1,2} / H^{1,3} (joint ranks 214 /
  403, kernels 10 / 45) and moving realizations with internal arrows are
  treated. Existence and trace arguments are stated on paper; finite
  assertions are in verify_overlap.py.
- CLAIM LEDGER: UNVERIFIED / UNFORMALIZED. Upstream code was NOT copied and
  NOT executed in this lane; adoption requires our own fleet recomputation
  or fleet-lean qualification. No Hodge obligation is discharged.

## rationalhodge (patrickkelava1994-bot)

- HEAD seen: 7b000fa616e12f1c42aa69d848d01b9aa51f9350 (git ls-remote, rc 0) — UNCHANGED from run 0626.

## Disposition

- Intake staged as doc + manifest only
  (docs/UPSTREAM-INTAKE-20270101-0646-FORMAL-RESEARCH-SWAP.md,
  witnesses/oma-jan01-0646-formal-research-manifest.json).
- No new Lean module in the commit, so no Lean qualification attempted.
- R3 main route unchanged: R3.H2 core OPEN; leaf 92 OPEN; root OPEN.
  Standing obligations remain OPEN.
