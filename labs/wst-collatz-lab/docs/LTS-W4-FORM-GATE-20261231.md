# LTS W4 — Formalization of the displacement gates (W4-FORM-GATE)

Work identity: `collatz-w4-form-gate-20261231`. Date: 2026-12-31.
Status: **the formalization gap W4-FORM-GATE named in
`docs/LTS-W4-CANDIDATE-BOUND-ATTACK-20261231.md` (§6) is CLOSED.**
Lemma 5 of that document (the displacement gates) is now proved in
Lean and kernel-qualified. The candidate bound itself is **not**
proved: descent at the least realizer remains open, and the residual
core class isolated by the gates is exactly the target of
**W4-G2-CORE, which stays OPEN**. Nothing here is submission-ready.

## Recovery classification: (b) — partial work completed

The original lane ended without a final report (outcome UNKNOWN).
Recovery inspection found, in the recurrence-share staging folder
`w4gate-20261231/`:

- a complete draft module `CollatzModular/DisplacementGatesW4.lean`
  (sha256 `084a1571c3a41bc51bb5adb5d9175c0455ea32bc332d7d16f35d10d24a8d1402`),
  never compiled successfully and never landed in the tree;
- a chain-compile receipt for its dependency `CoreArith.lean` only
  (rc 0, 137.7 s, prod3, `wst-lean:v4.35.0`); the chain died before
  the `CandidateBoundW4` and gates steps (no output files);
- API probes (probe2–probe7), mostly rc 1 — consistent with a lane
  that stalled on the draft's compile errors.

Nothing for this work identity existed in the lab tree, in
`docs/`, or in STATE.md. The completion below started from that
draft; **no theorem statement was changed** — all repairs are in
proof bodies or imports, each probe-verified standalone on prod3
before the full compile (probes `ProbeFG*.lean` in the same staging
folder).

## What is proved (module contents)

Module: `lean-modular/CollatzModular/DisplacementGatesW4.lean`
(landed sha256
`8422c64c7ded8b77c722bdb74c081edab9574d5f38e52015dff27856b232a1b4`;
also imported by the root module `CollatzModular.lean`, new sha
`217a0d87bf22ce6afea0e43ce616641f7419984d0d08bdb35fbf54063d092eee`).
Vocabulary: `D = 2^{A_k}`, `P = 3^k`, `E = D - P`, `S = S_k`,
displacement `t` with `m = n + 2t` over ℤ, residue `t0` the least
element of `[0, E)` with `2·D·t0 ≡ S (mod E)`, `h = gcd(S, E)`,
`H = dispBound k = ⌊(k-1)/6⌋`.

- `disp_seq` — the rearranged closed form: `S = E·n + 2·D·t` over ℤ.
- `dispResidue_exists`, `dispResidue_unique` — `t0` exists (Bezout)
  and is unique, given `gcd(2D, E) = 1`. For `E = 1` the bound
  `t0 < 1` forces `t0 = 0`, as the document stipulates.
- `disp_properties` — **Lemma 5(i):** every realizer's displacement
  satisfies `t ≡ t0 (mod E)` and `h ∣ t`.
- `disp_le_bound` — **Lemma 5(ii):** any positive displacement
  obeys `t ≤ H`, given the prefix bound `S ≤ k·3^{k-1}` and the
  crossing `3^k < D`.
- `SsumOf_le_bound` — that prefix bound in the lab's word
  vocabulary: proper prefixes non-crossing (`2^{A_j} ≤ 3^j` for
  `j < k`) implies `SsumOf a k ≤ k·3^{k-1}`.
- `coprime_two_mul_pow_sub` — the coprimality the gates consume,
  in word vocabulary: `gcd(2·2^A, 2^A - 3^k) = 1` whenever
  `3^k < 2^A`, `A, k ≥ 1`.
- `disp_t0_gate` — **Lemma 5(iii), the t₀-gate:** if `t0 > H` then
  the realizer descends (`m < n`).
- `disp_h_gate` — **Lemma 5(iv), the h-gate:** if `H < h < E` then
  the realizer descends (`m < n`).
- `disp_core` — **the core-class corollary:** a non-descending
  realizer at which neither gate fires, with `H < E`, has
  displacement exactly `t0`, i.e. `E·n = S - 2·D·t0` over ℤ — the
  realizer is pinned to `n(t0) = (S - 2·D·t0)/E`. (Proved for an
  arbitrary realizer; the document states it for the least
  realizer `Rg`. The equation pins the realizer uniquely, which is
  the deciding content.)
- `w4g_bound_of_descent` — descent at a realizer gives the
  candidate bound in subtraction-free form `S + E ≤ n·E`
  (via the `CandidateBoundW4` factorization).
- `disp_gates_word` — Lemma 5 assembled for an abstract
  first-crossing word in the lab's `cumAOf`/`SsumOf` vocabulary:
  existence of `t0`, both gates, the bound from descent, and the
  core-class pinning, as one conjunction.
- Helpers: `w4g_dvd_sub_of_modEq`, `w4g_int_dvd_of_coprime_mul`,
  `w4g_three_pow_mod_two`.

## Qualification receipts

All compiles on prod3 in podman image `wst-lean:v4.35.0`
(Lean 4.35.0, pinned Mathlib), staging folder `w4gate-20261231/`
on the recurrence share, driver `fg_driver2.py`, receipts
`corearith.out`, `fg-candw4.out`, `fg-dispgates.out`,
`fg-audit.out`, `fg-results.json`:

- `CoreArith.lean` — rc 0 (original lane's chain compile, 137.7 s;
  tree copy byte-identical, sha `d602db6a…`).
- `CandidateBoundW4.lean` — rc 0 (88.3 s cold; tree copy
  byte-identical to the qualified module, sha `b8d1d62b…`).
- `DisplacementGatesW4.lean` — **rc 0** (warnings only: two
  `push_neg` deprecations, two unused-variable lints).
- Axiom audit (`AuditGatesW4.lean`, `#print axioms` for all 15
  declarations) — rc 0; every declaration depends only on a subset
  of {propext, Classical.choice, Quot.sound}; **sorryAx absent**;
  no `native_decide` anywhere in the module.

## Repairs applied to the draft (proof bodies only)

1. Added the single narrow import `Mathlib.Tactic.Ring` — the
   draft used `ring` throughout but no imported module provides
   it. `push_cast` is unusable here: `Mathlib.Tactic.PushCast`
   has no olean in the pinned image build (probed). All five
   `push_cast` uses were replaced by explicit `Nat.cast_mul` /
   `Nat.cast_ofNat` rewrites (probe-verified).
2. `w4g_int_dvd_of_coprime_mul`: `Int.natAbs_dvd_natAbs` was
   applied in the wrong direction (`.mp` for `.mpr`, with the
   matching rewrite order).
3. `dispResidue_unique`: `Nat.mul_sub` rewrite direction fixed
   (`←`), and the inner `omega` given the residue bound `h1.1` /
   `h0.1` explicitly (omega does not project the `IsDispResidue`
   conjunction).
4. `disp_properties`: the stated `hcast` type already elaborates
   to the `Int.ModEq` form, so the draft's cast-rewrite detour was
   removed (`exact hcast`); `dvd_neg` / `dvd_sub` (not available
   under these imports) replaced by explicit witness arithmetic.
5. `disp_t0_gate`: `rcases le_or_lt …` replaced by `by_cases`
   (the `rcases` pattern failed to elaborate).
6. `disp_core`: `Int.abs_mul` (unknown constant under these
   imports) replaced by the `Int.abs_eq_natAbs` /
   `Int.natAbs_mul` route.
7. `w4g_bound_of_descent`: the factorization step restructured to
   `Int.mul_sub` expansions + commutations + `omega` (omega alone
   cannot split the nonlinear product), and the draft's
   `hED : E < D` corrected to `E ≤ D` — with `P` abstract, `E < D`
   is not available (`P = 0` is not excluded by the hypotheses);
   `E ≤ D` is all the final step uses. This is an internal
   `have`, not a statement.
8. The three `rw [← e, pow_succ]` exponent rewrites replaced by
   `conv_rhs`/`conv_lhs`-targeted rewrites (the untargeted
   rewrite also rewrote the exponent on the other side).
9. `coprime_two_mul_pow_sub`: the `Nat.gcd_dvd_left/right`
   applications after `set` needed explicit arguments under the
   `set` fold (`rw [hd]; exact Nat.gcd_dvd_right _ _`); one calc
   step's `q` rewrite restricted to the LHS via `conv_lhs`; the
   final `omega` in `hdP` replaced by
   `Nat.sub_sub_self (Nat.le_of_lt hcross)` (omega's halved-atom
   preprocessing over the mod-2 hypotheses in context did not
   close the truncated-subtraction identity).

## What remains

- **W4-G2-CORE stays OPEN.** The gates are formalized; the core
  class they isolate — words with `t0 ≤ H`, h-gate silent, and
  `n(t0) ∈ [3, 2D+1]` — is untouched. `disp_core` is precisely
  the formal statement that a counterexample to the candidate
  bound must lie in that class.
- The candidate bound (descent at the least genuine realizer of
  every first-crossing word) is **not proved**; P2 remains open.
- Nothing is submission-ready and nothing was posted to the desk.
