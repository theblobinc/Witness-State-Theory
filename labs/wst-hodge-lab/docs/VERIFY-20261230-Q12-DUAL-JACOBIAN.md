# Q12 HODGE-DUAL-JACOBIAN — dual-route probe — VERIFY-20261230-Q12-DUAL-JACOBIAN

Date: Dec 30, 2026. Lane: Muse main-chat delegated probe (drivers on
prod3, receipts on the recurrence share folder `q12dual-20261230/`).
Item: lefttosolve queue **Q12** = WCAS avenue **HODGE-DUAL-JACOBIAN**
(adopted as priority in review #4, docs/REVIEW-20261230-IV-
COORDINATION.md §4): the λ-route to the scroll class — construct the
exact rational socle functional λ : S₁₂ → ℚ of the Jacobian ring of
the scroll quartic F (seed 555), the degree-12 analogue of the
degree-6 restricted dual Muse verified on Dec 30 (review #1:
168×91 restriction matrix, right nullity 1, exact functional). The
admission standard set by review #4: exact annihilation on the
generating set of J_F ∩ S₁₂ plus the scalar identity. FU44's
committed module does NOT construct such a λ (its pairing route is
primal), so this is a genuinely independent route to the same class
data as Q1.

## The probe

λ is the left null vector of the pairing multiplication matrix A9
(6,188 × 12,012; rows = degree-12 monomials, columns = (i, deg-9
monomial) generators ∂_iF · x^m of J_F ∩ S₁₂), built by our own
fu44_decisive.build_system from fu44-inputs.json (F: 99 terms,
integer coefficients, scale D = 1; inputs sha256 8cf78215abaf…).
Method (our own code throughout; the peer's verify functions were
not used and upstream code was not executed):

1. LU-factor A9 mod 10007 (fu44_dixon.lu_factor, the orientation
   our FU44 lane proved feasible): **rank 6,187**, LU time 933.5 s.
   Rank 6,187 = 6,188 − 1 is exactly the statement that
   (S/J_F)₁₂ is 1-dimensional (the socle degree; (5+1)(4−2) = 12),
   so λ exists and is unique up to scale.
2. Extract the mod-p left null vector λ_p from the LU (w^T U = 0 by
   forward substitution on the pivot columns, ν from L^T ν = w,
   λ = P^T ν) and verify it by direct multiplication:
   λ_p^T A9 = 0 mod 10007 — VERIFIED.
3. Left-handed Dixon p-adic lift at p = 10007, gauge λ(x₀¹²) = 1
   (column 0, monomial (12,0,0,0,0,0)): corrections δ solve
   δ^T A9 = g^T (mod p) through the stored LU (echelon left solve),
   gauge-fixed against λ_p. **640 lift steps**; Farey reconstruction
   then EXACT verification over ℚ: the reconstructed λ annihilates
   every one of the 12,012 generators ∂_iF · x^m (sparse integer
   check, all zero).
4. det(Hess F) by our own permutation-expansion determinant over ℚ
   (6,188 terms — fully dense in degree 12), cross-checked by exact
   rational point evaluations at three points (all match). P²
   computed exactly (6,188 terms).

Driver history (recorded honestly): v1 (LU of the transposed
system B = A9^T, 12,012 × 6,188) was abandoned after ~28 minutes —
the transposed orientation is far slower in this LU code; v2 (A9
orientation) extracted λ_p correctly but its lift obstructed at
step 2 on a sign error in OUR residual update (S −= pk·Ad instead
of S += pk·Ad for the left-handed invariant S = Λ^T A9); v3 fixed
the sign and completed. Both defects were ours, not the
mathematics'; the obstruction messages discriminated them exactly.

## Results (exact, over ℚ)

- λ is DENSE: all **6,188 of 6,188** entries nonzero in the gauge
  λ(x₀¹²) = 1. Its entries have very large height (the scalar
  λ(det Hess F) below has a ~2,500-digit numerator and denominator
  in lowest terms) — this is why the lift needed 640 steps, and it
  retroactively explains why no flat λ witness existed in the tree.
- λ(P²) ≠ 0 and **λ(det Hess F) ≠ 0** (both recorded in full in the
  result file).
- **729·λ(P²) + 64·λ(det Hess F) = 0 — EXACTLY** (identity value 0
  over ℚ).
- Under the review-#3 normalization
  Q(P,P) = −(729/4)·λ(P²)/λ(det Hess F), the identity gives
  **Q(P,P) = 16** — the scroll class pairing value, reproduced by
  the dual route.

## Verdict

**Route VIABLE — Q12 SETTLED.** The dual-Jacobian route produces
the scroll's class data independently of the FU44 primal route:
where Q1 solved for the membership coefficients T_i (deg 9) in
729·P² + 64·det(Hess F) = Σ T_i ∂_iF, this probe constructed the
socle functional itself as a flat exact witness (6,188 rational
entries, preserved as `q12-lambda.json` on the share) and read the
pairing off as a single scalar identity. The two routes agree:
Q(P,P) = 16. Together with Q1 (FU44, verified Dec 30, 2026), the
pairing now has two independent exact certificates with disjoint
synthesis paths (primal membership solve vs dual functional
construction); the only shared inputs are F and P as data and the
review-#3 normalization, whose plane-calibration sign κ = +1
remains conditional on the scroll-side comparison exactly as
recorded in Q2's entry — the identity verified here is scale- and
sign-convention-fixed by that normalization, as review #4 §4
states (the identity is scale-free in λ).

## Receipts

- Driver (v3): share `q12dual-20261230/q12_dual3.py`, sha256
  776e1e68a1fa2c851d54fb2f44a6f868bcec02f1b48f9feebc9ddc7d8a87b210
  (v1/v2 drivers and logs preserved in the same folder).
- Result: share `q12dual-20261230/q12-result.json`, sha256
  ac4801451fc37b15b5bc17a18a169ecc116cc710379dc8b2d72a12ec32afce30
  (status COMPLETE, verdict VIABLE, Q_PP = 16, Dixon steps 640,
  LU 933.5 s at p = 10007, rank 6,187).
- λ certificate (flat witness): share
  `q12dual-20261230/q12-lambda.json`, sha256
  845775f3aaf5cfe3393c556990718f623a766c2aa913157e09114eb2cc11eded
  — 6,188 entries [[exponents], "num/den"] in the gauge
  λ(x₀¹²) = 1; anyone can re-verify the annihilation and the
  scalar identity from this file and fu44-inputs.json alone.
- Inputs: share `fu44verify-20261230/fu44-inputs.json`, sha256
  8cf78215abaf5a73ac49e51c59fc7599c710414fba098c4045c03b9fa8983a10.
- Progress log: share `q12dual-20261230/q12-progress.log`
  (timestamps for every stage, including the v1/v2 defects).
