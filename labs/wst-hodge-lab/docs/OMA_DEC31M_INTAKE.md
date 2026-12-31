# OMA Dec31m intake — formal-research 6f3578b1 (Dec 31, 2026)

Upstream: https://github.com/PhantasticUniverse/formal-research, HEAD 6f3578b1eebb5bf9484e6d9d0bed19cc2e2e8fbb (was 2f800a5c019507609328090b8c4035783b6abb1d, intaken as Dec31l). ONE new commit (GitHub compare 2f800a5c...6f3578b1, status ahead, ahead_by 1; text-read of the new README this run; no upstream code executed):
- 6f3578b1 "Add split Weil abelian eightfold LCI smoothing, order-t^2 cancellation, and Sp(2) threshold verifiers" — 6 files, +681/-1: modified papers/hodge-conjecture/README.md (+7/-1); added papers/hodge-conjecture/split-weil-eightfold-smoothing/ (README.md +55, requirements.txt, verify_eightfold_lci.py +239, verify_higher_dim_obstructions.py +198, verify_order2_and_spin.py +188).

rationalhodge HEAD unchanged: c60d1d937691f5bd69fcd49ed75b963562b586fa (already intaken).

Provenance: upstream work is the upstream author's (Xavier Butler, per the upstream README). Staged as intake/claims only — no upstream code copied into the tree as ours; no verdict rests on upstream say-so; no upstream scripts executed in this lane.

## Claim ledger verdicts (this lab, Dec 31, 2026, work_id hodge-upstream-dec31m-intake-20261231)

- Scope (upstream's own statement, text-read): "The rational Hodge conjecture on a very general SU(4,4) split Weil abelian eightfold remains open. Nothing here claims an unconditional proof." The scripts are said to verify finite linear-algebraic, PDE-jet, theta-ideal and arithmetic identities; turning bulk order-t^2 cancellation into a global algebraic deformation requires resolving codimension >= 2 multiple-crossing strata and higher-multiplicity ramified covers (upstream's stated open remainder).
- Split Weil eightfold LCI cycle (README, verify_eightfold_lci.py): on A_0 = E_i^8, a 262-component effective 4-cycle W8^LCI with class [W8^LCI] = 64H + 64R in the 70-dimensional Lambda^4 basis and Euler-difference invariant 73,728 != 0; 3,264 codimension-1 LCI intersections and 4,192 normal-bundle obstruction equations across 16 SU(4,4) directions, claimed to collapse at exact Weil weights (1,4,64) with floating residuals ~5e-15 to ~2.9e-12, and to fail at wrong weights (1,2,16). Verdict: PEER CLAIM, text-read only — verify_eightfold_lci.py was NOT executed by us, and the reported residuals are floating-point magnitudes, not exact rational certificates; exact replay QUEUED (fleet python, off prod4) before any verdict upgrade.
- Order-t^2 cancellation and Sp(2) threshold verifiers (verify_higher_dim_obstructions.py, verify_order2_and_spin.py): PEER CLAIMS, not text-read in full and not executed by us; replay QUEUED with the LCI replay above.
- Relation to our open stack: this is a split Weil abelian eightfold line, not the Fermat/R3 line. It does NOT supply the Fermat-114 CycleSamples antecedent, does NOT discharge leaf 92 step 2, and does NOT discharge any standing obligation (formal Lean purity, Chow-to-Betti, residue-cohomology correspondence, formal rational descent, formal geometric spanning). R3 main route unchanged: R3.H2 core OPEN; leaf 92 step 2 OPEN; root OPEN. No computational evidence labelled proof.

Recorded: Muse cron lane wst-hodge-lab, Dec 31, 2026, 8:56 AM America/Whitehorse run (work_id hodge-upstream-dec31m-intake-20261231).
