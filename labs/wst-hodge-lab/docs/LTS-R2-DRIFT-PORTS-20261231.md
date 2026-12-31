# LTS R2 drift ports — 2026-12-31

Work identity: `lts-r2-drift-ports-20261231`. Lane: port the genuine
Mathlib-drift failures of the LeftToSolve Hodge R2 route to the pinned
fleet toolchain (Lean 4.35.0, Mathlib 56a00585, image
`wst-lean:v4.35.0`), statement-preserving only, retest the
cascade-blocked files as their roots clear, and land the ported files
into the tree at the mirror paths under
`labs/wst-hodge-lab/upstream/open-math-agents/`.

Baseline reconciliation: the dispatch text quoted the first lane's
count of 64 of 141. The lane's own ledger (`ledger_rows.json` in the
staging area) is the authoritative count and has 140 route files: 63
qualified at baseline, 25 reproduced failures, and 52 cascade-blocked
files. All reporting below uses the ledger's 140.

## Verdicts

**Route total: 140 of 140 qualified.** Every one of the 77 target
files (the 25 reproduced failures and the 52 cascade-blocked files)
now compiles at rc 0 in the pinned image, and every headline
declaration's axiom audit is exactly the standard set (propext,
Classical.choice, Quot.sound) with no `sorryAx` and no
`native_decide`. There are no files still failing, no files still
blocked, and no meaning-change stops.

### The 25 reproduced failures — all ported and qualified

| Module | Verdict | Receipt |
|---|---|---|
| `OMAReductions.R_wp_hodge_conjecture_R2_H1_R1_H1_R2` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H1_R1_H2_R3` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H2_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R1_H2_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R1_H2_R3` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H2_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H1.R1.H1` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H1.R1.H2.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H1.R1.H2.R1.H3` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H1.R1.H2.R1.H4` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H1.R1.H2.R2.H1` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H1.R1.H2.R2.H2` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H1.R1.H2.R2.H3` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H1.R1.H2.R2.H4` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H1.R2.H4` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H1.R2.H4.R1.H3` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H2` | QUALIFIED | manual |
| `wp-hodge-conjecture.R2.H3.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R1.H2.R2.H1.R2.H1.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R1.H2.R2.H1.R2.H3` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H4` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R3.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R3.H3` | QUALIFIED | prod3-driver |

### The 52 cascade-blocked files — all qualified on retest

| Module | Verdict | Receipt |
|---|---|---|
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R1_H2_R1_H1_R1` | QUALIFIED | vm1-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R1_H2_R1_H1_R1_H1_R1` | QUALIFIED | vm1-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R1_H2_R2_H1_R1_H1_R1_H1_R1_H1_R1_H1_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R1_H2_R3_H1_R1` | QUALIFIED | vm1-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R1_H2_R3_H1_R1_H1_R1` | QUALIFIED | vm1-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R1_H2_R3_H1_R1_H1_R1_H1_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1` | QUALIFIED | vm1-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1_H2_R1` | QUALIFIED | vm1-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1_H3_R1` | QUALIFIED | vm1-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1_H3_R1_H1_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1_H3_R1_H1_R1_H2_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1_H3_R1_H1_R1_H2_R1_H1_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1_H3_R1_H1_R1_H2_R1_H1_R1_H2_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1_H3_R1_H1_R1_H2_R1_H1_R1_H2_R1_H1_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1_H3_R1_H1_R1_H2_R1_H1_R1_H2_R1_H1_R1_H1_R1` | QUALIFIED | prod3-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1_H3_R2` | QUALIFIED | vm1-driver |
| `OMAReductions.R_wp_hodge_conjecture_R2_H3_R2_H3_R1_H4_R1_H3_R2_H1_R1` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H1.R1.H1.R2.H2` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H1.R1.H1.R2.H4` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H1.R1.H2.R3.H3` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H2.R1.H1` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H2.R1.H2` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H1.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H2` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H3` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R1.H2.R1.H3` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R1.H2.R3.H1.R1.H1.R1.H1.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R1.H2.R3.H1.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H2.R1.H1` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R2.H2.R1.H3` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H1` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H3` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H2.R1.H1` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H2.R1.H3` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H1` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H1` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H2.R1.H1.R1.H1.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H2.R1.H1.R1.H1.R1.H3` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H2.R1.H1.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H2.R1.H1.R1.H3` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H2.R1.H1.R1.H4` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H2.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H2.R1.H3` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H2.R1.H4` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H3` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H2` | QUALIFIED | prod3-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H2` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R2.H1.R1.H1` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R2.H1.R1.H2` | QUALIFIED | vm1-driver |
| `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R2.H2` | QUALIFIED | vm1-driver |

### Meaning-change stops

None. In particular the one candidate stop — R2.H2's `simplexEquiv`,
whose upstream form routes through `TopCat.toSSetObjEquiv`, which now
lands in `C(Convexity.StdSimplex ℝ (Fin (len+1)), ↑E)` while the
statement module's `Simplex` is built on the deprecated
`_root_.stdSimplex` — is not a stop: a statement-preserving bridge
exists and was used (see the bridge section below).

## The StdSimplex bridge

The bridge construction was lifted verbatim from the WCAS R3-chain
fix (work_id `wcas-r3-chain-fix-20261230`; record
`docs/R3-CHAIN-FIX-20261230.md`, sha `9b6484e24970d460…`; fixed source
`results/r3chainfix-20261230/fixed-src/wp-hodge-conjecture.R3.H2.R3.H2.lean`,
sha `3e4934ecc49a7e93…`), where the identical section compiled rc 0 in
the same image for three R3 leaves. It defines `baryToNew` and
`baryOfNew` via `Finsupp.equivFunOnFinite`, proves continuity from
`Convexity.StdSimplex.isEmbedding_toFun_comp_weights` (the induced
topology characterization), assembles `baryHomeomorph`, proves the
map-intertwining lemma `baryHomeomorph_map` via `stdSimplex.map_coe`
and `Finsupp.equivFunOnFinite_symm_coe`, and defines
`simplexEquiv := (TopCat.toSSetObjEquiv …).trans
(Homeomorph.continuousMapCongr (baryHomeomorph n).symm
(Homeomorph.refl E))`. The statements of `simplexEquiv`,
`simplexEquiv_map`, and `simplexEquiv_face` are byte-identical to the
originals; only definitions and proof scripts changed. Provenance is
recorded here and in a comment at the head of the lifted block in
each file that carries it.

The same transplant (with the file's own `private` modifiers kept)
was applied to every embedded copy of the section that the cascade
retest exposed: R2.H2.R1.H1, R2.H2.R1.H2, R2.H3.R2.H2.R1.H3,
R2.H3.R2.H3.R1.H3, R2.H3.R2.H3.R1.H4.R1.H2.R1.H3,
R2.H3.R2.H3.R1.H4.R1.H2.R1.H1, and
R2.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2. In each copy the
accompanying `Sigma.map'` named-family swap (fix class 12) was
applied at the copy's own `incl_index` site where present.

## Fix classes applied (all statement-preserving)

0. `Finset.prod_le_prod` / `Finset.prod_le_one` for real-valued
   products: the single-hypothesis group forms require
   `MulLeftMono ℝ`, which does not exist; the correct current names
   are the GroupWithZero forms `Finset.prod_le_prod₀`
   `(h0 : ∀ i ∈ s, 0 ≤ f i) (h1 : ∀ i ∈ s, f i ≤ g i)` and
   `Finset.prod_le_one₀` `(h0) (h1 : ∀ i ∈ s, f i ≤ 1)`, which take
   exactly the nonnegativity hypothesis the originals passed. Every
   site was restored to the ₀ form with its original arguments (an
   intermediate single-hypothesis port was superseded). ℕ-valued
   sites keep the group form. The same class covers
   `Finset.one_le_prod` → `Finset.one_le_prod₀` (one site, in the
   R2.H3.R1.H2.R2.H1 reduction chain) and the tactic-form site
   `apply Finset.prod_le_prod` in R2.H3.R2.H3.R1.H4.R1.H3.R2.H2,
   which became `apply Finset.prod_le_prod₀` with the new
   nonnegativity goal discharged by `positivity` and the comparison
   goal keeping its original proof.
0b. `WithTop.coe_le_coe` side goals: at every site of the form
   `(by simp; exact WithTop.coe_le_coe.mpr (show (2 : ℕ∞) ≤ ⊤ from
   le_top)…)`, `simp` now closes the side goal by itself and the
   `exact` is extra; the block was reduced to `simp` plus the
   original closing delimiters. Sites were taken per file from its
   own fresh compile log (the count varies per copy: six in
   R2.H1.R1.H1 plus a seventh that only began erroring once its
   predecessors were fixed, four in R2.H1.R1.H2.R2.H1, six each in
   R2.H1.R1.H2.R2.H2 and R2.H1.R1.H2.R2.H3, seven in
   R2.H1.R1.H2.R2.H4, four in R2.H3.R2.H2.R1.H1). One incident is
   recorded for honesty: an early pass deleted the `exact` line
   outright, which removed the by-block's closing delimiters with it
   and broke five files with parse errors; all five were repaired
   the same session with the delimiter-preserving form above and
   recompiled clean, and no landed file carries the broken form.
0c. `rankTest` (R2.H3.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H2):
   `Function.Injective.encard_range` is now an equality
   `(range f).encard = ENat.card α`, so the old
   `encard_range.trans le` chain no longer elaborates; it was
   replaced by `rw [← ind.injective.encard_range]` on the goal
   followed by the original `encard_le_eRk_of_subset` term.
0d. The cascade files that embed their own copies of the R2.H2
   machinery received the same bridge lift, the same `eval_entry`
   fixes, and the same `Sigma.map'` f/g swap as R2.H2 itself (see
   the bridge section for the full list of copies).

1. `contDiff_apply` family argument: `contDiff_apply ℝ ℝ X` →
   `contDiff_apply ℝ (fun _ => ℝ) X`, and the ℂ and ℝ-ℂ analogues
   (the second argument is now the dependent family).
2. `Finset.prod_le_one` / `Finset.prod_le_prod`: see class 0 above
   (the ₀ forms with the original nonnegativity arguments restored).
3. Bare `MvPolynomial.coeff` is dot-notation only: `coeff i p` →
   `p.coeff i` and its special forms (`C (coeff 0 p)`,
   `congrArg (coeff M) e`, `coeff u (pderiv i p)`,
   `coeff t.val (P v)`), with local-`coeff` files and
   `no_critical_jet`/`jet_surjective` lines excluded; the same
   replacement for fully qualified `MvPolynomial.coeff` in R2.H2's
   `entry`/`eval_entry`/`specialize_coeff`. Two deeper sites of the
   same class surfaced in the cascade: `let a := coeff i q` and
   `let b := coeff j q` in the `Orbit.descend` proof of
   R2.H3.R2.H3.R1.H4.R1.H3.R2.H1.R1.H1 became `q.coeff i` and
   `q.coeff j`.
4. Trailing tactics: `(by simp; decide)` → `(by simp)`; a stray
   `decide` after `norm_num` deleted in R2.H2; per-site deletions
   where `simp` now closes a goal and a following tactic was extra.
5. `Finsupp.mapDomain_apply` sum form: the old injective-argument
   rewrite was replaced at every `succAbove` site (19 sites) by a
   `have` proved from `Finsupp.mapDomain_apply` +
   `Finsupp.sum_eq_single`, with the third bullet closing by
   `rw [Finsupp.single_apply, if_pos rfl]` alone — probe-verified
   against the file's actual `Finsupp.equivFunOnFinite.symm t.val`
   form (the originally prescribed third bullet,
   `exact Finsupp.notMem_support_iff.mp h`, is a "no goals" error
   under the current `sum_eq_single` hypothesis shape).
6. `IsCompact.elim_directed_family_closed` new signature: the
   disjointness argument is now passed as
   `Set.disjoint_iff_inter_eq_empty.mpr away`, and the conclusion is
   a `Disjoint`, consumed as `Set.disjoint_left.mp hi bad.1 bad.2`
   (probe-verified conclusion shape).
7. `MvPolynomial.isHomogeneous_zero` takes σ and R explicitly: the
   `Finset.induction_on` base case in R2.H2.R1 was replaced by
   `simpa using (MvPolynomial.isHomogeneous_zero (σ := Fin (n + 1))
   (R := ℂ) 1)` (the unannotated form does not elaborate;
   probe-verified).
8. R2.H2 ENat calc step: after
   `MvPolynomial.ringKrullDim_of_isNoetherianRing` and
   `ringKrullDim_eq_zero_of_field`, the goal
   `0 + ↑(ENat.card (Fin s)) = ↑s` closes by plain `simp`
   (probe-verified).
9. TFAE restructure (R2.H1.R1.H1, R2.H1.R1.H2.R2.H1): the current
   `tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain` list has
   seven items with `IsDedekindDomain` no longer at the position the
   old `.out 3 4` proof assumed; the integral-closure item (position
   4, 1-based) is now proved as a standalone `have key` and closed
   with `.out 4 5` (probe-verified). The companion apply-form sites
   `apply ((tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain
   R).out 3 4).mp` in four `principal_of_height` copies
   (R2.H1.R1.H2.R2.H2, R2.H1.R1.H2.R2.H3, R2.H1.R1.H2.R2.H4,
   R2.H3.R2.H2.R1.H1) were shifted to `.out 4 5` with the body
   constructing the current item-4 conjunction.
10. `EuclideanSpace.single_apply` → `PiLp.single_apply` (renamed).
11. `MvPolynomial.coeff_zero` is now a protected, type-changed
    proposition (`(0).coeff = 0` as a function equality): bare
    `coeff_zero` in MvPolynomial contexts was qualified to
    `MvPolynomial.coeff_zero` (Polynomial-context sites untouched).
    The same qualification was needed in `simp only` lists in two
    deeper cascade files (R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H1
    and R2.H3.R2.H3.R1.H4.R1.H3.R2.H1.R1.H1). At the seven
    `hnz (by rw [he, MvPolynomial.coeff_zero])` closer sites, the
    rewrite does not close the goal under the protected form; the
    probe-verified closer is `hnz (by rw [he]; simp)`.
12. `Sigma.map'` argument order: R2.H2's `incl_index` named families
    `(f := …) (g := …)` were swapped to match the current
    `Sigma.map'` direction (probe-verified), and likewise in every
    embedded copy.
13. R2.H2 `eval_entry`: `rw [linearForm]` fails ("failed to rewrite
    using equation theorems"); replaced by an `rfl` `have` giving
    `linearForm`'s unfolding, rewritten with `rw [hlin]`. The proof's
    `change` step (definitional unfolding of the match definitions
    `entry`/`columnValue`) times out at `isDefEq` under the current
    Mathlib even at 400,000 heartbeats — reproduced in a minimal
    replica (probe11) at the default 200,000 — and was replaced by
    `simp only [entry, columnValue]`, which rewrites by the
    generated equation lemmas without the definitional search; the
    replica compiled the replacement clean at default heartbeats.
    A `set_option maxHeartbeats 400000 in` on the declaration is
    retained as insurance; the statement is unchanged.
14. Missing import (R2.H3.R1.H2.R3.H1.R1.H2): the file's use of
    `MvPolynomial.support_neg` failed with a typeclass synthesis
    error for `SubtractionMonoid ((R : Type _) → [CommSemiring R] →
    Type _)`. Diagnosis (probes 14–20): `MvPolynomial.support_neg`
    is declared in `Mathlib.Algebra.MvPolynomial.CommRing`, which is
    absent from this file's transitive import graph, so the name
    fell back to generalized field notation and resolved to
    `Function.support_neg` applied to the `MvPolynomial` constant
    itself, whose statement then demands that impossible instance.
    The fix adds `import Mathlib.Algebra.MvPolynomial.CommRing`
    after the file's existing import line; no proof text changed,
    and the file then compiled clean with its original
    `support_neg` rewrite untouched.
15. Instance-synthesis budget (R2.H3.R2.H3.R1.H4.R1.H3.R2.H1.R1.H1,
    theorem `chart_fill`): the `Algebra.IsAlgebraic ↥L ↥B`
    synthesis needed by `h.restrictScalars L` exceeds the default
    `synthInstance.maxHeartbeats` (20,000) under the current
    instance graph. The declaration is prefixed with
    `set_option synthInstance.maxHeartbeats 80000 in`, which changes
    only the elaboration budget; the statement and the proof terms
    are unchanged, and the file compiles clean at that budget.

## Cascade retest

The 52 cascade-blocked files were retested in dependency-level
waves (levels 3 through 12) across prod3 and vm1 as their roots
cleared, each wave launched only for modules whose project imports
were all qualified. Every wave's fresh errors were fixed per file
from its own log, using the classes above; the peeling layers that
appeared below the first errors (the bridge copies, the protected
`coeff_zero` sites, the bare `coeff` terms, the tactic-form product
site, the missing import, and the instance budget) are recorded in
classes 0d, 3, 11, 14, and 15. Final state: all 52 qualified.

## Landing

All 77 ported files were copied into the tree at their manifest
`orig` paths under `labs/wst-hodge-lab/upstream/open-math-agents/`,
each only after verifying that the tree file's sha256 still equalled
the manifest's recorded original sha. Result: 77 landed, 0 skipped
for a moved tree file, 0 held back. The full per-file landed sha
list is in the staging area's `landing_report.json`; the merged
per-file verdicts are in `merged_verdicts.json` beside it.

## Receipts

Staging: `/srv/xavi-recurrence-vm1-prepare/r2ports-20261231/`
(prod3 view `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/r2ports-20261231/`):
`results.json` (prod3 driver), `results-vm1.json` (vm1 driver),
per-module logs in `logs/`, `merged_verdicts.json`,
`landing_report.json`, and the probe files `probe*.lean`/`probe*.out`
referenced by the fix classes above.
