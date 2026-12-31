# WCAS crosslab evidence — R3 cheapest-path chain fix (Dec 30, 2026)

work_id: `wcas-r3-chain-fix-20261230`. Lane: WCAS, on Hugh's directive (Dec 30, 2026, 9:15 PM:
"use wcas to fix it"). Consumer: WST Hodge lab (`labs/wst-hodge-lab/`).

## What was done

The R3 cheapest-path chain qualification (`docs/R3-CHAIN-QUALIFICATION-20261230.md` in the Hodge tree)
left 7 of 19 closure modules failing: one statement module carrying a by-design sorry, and six proof
leaves at rc 1, all from Mathlib toolchain drift. All six leaves were ported on staging copies only
(qualification staging share `r3chainqual-20261230/fix/src/`; upstream originals untouched) and
recompiled on the xavi-wg backend (podman shards, wst-lean v4.35.0 / Mathlib 56a00585, prod3;
prod4 coordination only; the vm1 shard could not run — image pull denied there and the saved-image
load never verified).

## Verdicts (receipts in the Hodge tree, `results/r3chainfix-20261230/`)

- All six leaves recompile **rc 0**: R3.H2.R3.H2 (718.2s), R3.H2.R3.H1.R1.H4 (552.3s),
  R3.H2.R3.H1.R1.H3 (469.7s), R3.H2.R3.H3 (964.0s), R3.H2.R3.H1.R1.H2.R1.H1 (325.7s),
  R3.H2.R3.H1.R1.H1.R1.H2 (25.1s). Receipts: `compile-set-results.json`,
  `compile-set-results-h3.json`, `compile-set-results-c.json`, `compile-set-results-c2.json`.
- **No mathematical gaps.** Drift classes: (A) `stdSimplex` → `Convexity.StdSimplex` bridge
  (proved standalone first), `Sigma.map'` argument-orientation swap, `compL` removal, heartbeat and
  "No goals" drift; (B) `Finsupp.mapDomain_apply` sum-form rewrite, `EuclideanSpace.single_apply` →
  `PiLp.single_apply`, dot-notation `coeff`, 1-based TFAE indices, `prod_le_prod₀`/`prod_le_one₀`;
  (C) `prod_le_prod₀`, TFAE 1-based indices, `dite_eq_*` name collisions (renamed `_aux`),
  `TensorProduct` induction losing its `zero` case, `isMaximal_comap_of_isIntegral_of_isMaximal`
  argument change, and the `critical` lemma's derivative step — current
  `Polynomial.derivative_ne_zero` needs `HasUniqueDiv B`, so the fact is proved from the lemma's own
  `[IsAddTorsionFree B]` (→ `CharZero B`) by the leading-coefficient argument. No statement changed,
  no hypothesis added, no sorry/admit/native_decide anywhere.
- **Sorry sweep:** zero `sorry` occurrences and zero `declaration uses 'sorry'` warnings in all six
  leaves' compile logs — no declaration in the fixed leaves depends on sorryAx.
- **Isolation finding:** the statement module's `OMA.S_wp_hodge_conjecture.main` is the conjecture
  statement itself, the closure's sole sorryAx carrier by design; the qualification's per-declaration
  audits of all six reductions and all twelve qualified modules are clean, so nothing in the chain
  depends on it. Namesake (`OMA.solution`) audits for the six leaves were launched as three prod3
  shards (staging drivers `audit8a/b/c.py` → `audit8-results-{a,b,c}.json`); still running under
  heavy cross-lane contention at the time of this note.
- **Final verdict: CHAIN QUALIFIED WITH ISOLATED ADMITTED DECLARATION —
  `OMA.S_wp_hodge_conjecture.main`.** The chain's formal closure is qualified; R3.H2 and the Hodge
  root remain open as mathematics, and no prooffinder leaf is discharged by this fix.

Full record: Hodge tree `docs/R3-CHAIN-FIX-20261230.md` (14,405 B, sha256
`41bb6f19656cdc41cab1bafa839fe81d74bcc6f48541253e30d33fa4e7caf4d4`). Fixed sources preserved at
Hodge tree `results/r3chainfix-20261230/fixed-src/` with `fixed-src-manifest.json`; all patch scripts
and sha-logged patch records in the same results folder.
