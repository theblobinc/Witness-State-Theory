# F3 quintic block scales — the 100 q_O computed at cycle level

Date: Dec 31, 2026. Lane: work_id `hodge-f3-quintic-scales-20261231`
(main-chat delegated lane; drivers on prod3 and vm1 via the
recurrence share folder `f3q-20261231/`; no compute on prod4).

## What was owed

The F3 deciding test (docs/VERIFY-20261230-Q14-F3.md) verified the
orbit-sector decomposition of the Fermat quintic fourfold at
character level: 400 admissible characters in exactly 100 Galois
orbits of size 4, sector ranks summing to 400, and every per-sector
Gram determinant nonzero **at unit orbit scale**. That record's
scope note named the one quantity still missing for the full
cycle-level form of check (i): the 100 projector-block scales q_O,
"the Fourier coefficients of the d = 5 linear planes against the
100 sector projectors". This run computes them.

## Definition (pinned by the screening record, derived where it is not)

The screening record defines the scale through the factorisation
det G_O = (permutation factor) · q_O^|O|, with q_O "the orbit's
cycle Fourier scale", and names the computation as the Fourier
coefficients of the d = 5 linear planes against the sector
projectors. It does not spell out the arithmetic recipe, so the
recipe is derived here from the sextic analogue in
src/cycle_certificates.py, whose construction this run mirrors
step for step:

- Coefficient field Q(ζ₅), carried as exact integer tuples (the
  sextic carries Q(μ, c) the same way). The linear-plane ratio is
  λ = −ζ₅, with λ⁵ = −1.
- For each coordinate pair (u, v), the plane's complete-intersection
  factors are (u − λv) and Σ_{j=0..4} u^(4−j)(λv)^j; their product
  is u⁵ + v⁵ (asserted in the driver, mirroring the sextic
  factorisation assert). The residue R is the determinant of the
  6×6 Jacobian of the six factors; every exponent of R has sum 9
  and maximum 3 (asserted). R has 64 terms.
- The pairing is the sextic pair() at degree 5:
  pair(A, B) = −(1/5⁷) · Σ_e A_e · B_{3−e}, the exponent 7 being
  the same ambient-variables-plus-one as the sextic's 6⁷.
- Support: all 720 coordinate permutations of R, the permutation's
  parity sign folded into the stored coefficient, the first
  permutation reaching a character being the selected one — the
  sextic code's convention verbatim. The support covers all 400
  admissible characters (asserted), as the screening's deficit-0
  finding predicts.
- The scale of a character a, with selected seed exponent e and raw
  seed coefficient v₀ = R[e], is q_a = −(v₀ · R[3−e]) / 5⁷. The
  sextic asserts this product lands in Q for its blocks; the same
  rationality is asserted here for every character. The orbit
  scale q_O is q_a for any member of the orbit; all four members
  of every orbit were required to reproduce it exactly (asserted),
  which is the Galois-consistency check that the scale is a
  property of the orbit and not of the representative.

Calibration: with this normalisation the linear plane's own
primitive self-pairing comes out pair(R, R) = 64/5 exactly, which
is the Chern-class value (d² − 3d + 3) − 1/d at d = 5 — the same
identity the sextic code asserts at d = 6 (125/6). The 5⁷
normalisation is therefore the lab's convention carried across,
not a free choice made here.

## Result

**All 100 orbit scales are exactly q_O = 1/5.** Every scale is a
nonzero rational, so the cycle-data factor of check (i) is nonzero
at every one of the 100 sectors: with the linear planes' actual
Fourier coefficients in place of the unit scale, each sector's
Gram determinant retains its nonzero permutation factor times
(1/5)⁴. The uniformity is itself a consistency signal: the seed
residue's 64 coefficients each have reflected product −5⁶, and
64 · 5⁶ = 5⁷ · (64/5) is exactly the self-pairing numerator, so
the per-character scales and the plane's self-pairing are two
readings of the same coefficient table.

## Verification

- The primary driver (src/f3q_scales.py, sha256 fd5dedb1a556792439daf3f9c5584d65ec69da115ed70799bd1a351c9b674f84) ran as
  four detached shards — shards 0 and 1 on prod3, shards 2 and 3 on
  vm1 — each recomputing the residue, the support and the census
  independently, each emitting 25 primary orbits plus 5 overlap
  orbits of a neighbouring shard. All 16 true cross-shard overlap
  records agreed exactly with the owning shard's primary values
  (8 distinct orbits covered; each shard's 5-orbit window also
  contains one of its own primaries by the interleaving).
- An independent second implementation (src/f3q_check.py, sha256
  ccf60dd0949613b12fe244262325be6058150ca1a8cbb5e3741371d5fe56c6c3) — a different coefficient-ring representation
  (group-ring 5-tuples modulo the diagonal relation, against the
  primary's 4-tuple cyclotomic basis) and a different determinant
  route (the product of the three 2×2 pair-Jacobian determinants,
  against the primary's generic 6×6 recursion) — reproduced all
  100 scales exactly on prod3. It also evaluated every orbit's
  coefficient product in floating-point complex arithmetic: worst
  relative error 1.75e-16, and every product real, as a rational
  scale requires.
- The merger (run on prod3) asserted the calibration flag in every
  output, the partition of the 100 orbits across the shards, and
  exact agreement everywhere before writing the results file.
- Results: results/f3-quintic-block-scales-20261231.json
  (sha256 55f2b9aa5816deaee5b020f4ed7e916270b6fb52e34001349c52f6f2631afa99), carrying all 100 orbits with their members
  and scales, and the verification summary.

Invocation record: shard launches under host_command invocation
ids c49e1acc… (shard 0, first attempt — transport timeout, no log
or output artifact ever appeared, verified non-execution),
3f2f71c0… (shard 0 relaunch, pid 2066447 on prod3), 3228cf9d…
(shard 1, pid 2051568 on prod3), 6c02a0d8… (check, pid 2054787 on
prod3), fcf26eb0… (shard 2, pid 381578 on vm1), 94891764…
(shard 3, pid 382491 on vm1); merge under 2378a077… (first pass,
failed on this lane's own over-strict overlap-count assertion —
20 records covering 8 distinct orbits, zero disagreements) and
868f42ac… (second pass, same assertion family — the count is 16
true cross-shard records, not 20, for the interleaving reason
recorded in the merger) and dae18cf8… (corrected, rc 0).

## Interpretation (minimal, and computational throughout)

What this says: at the Fermat quintic fourfold, the F3 sector
decomposition now holds at cycle level for the linear-plane family
— every one of the 100 rational sectors carries an explicit
algebraic cycle family (the linear planes) whose projector-block
scale is exactly 1/5, hence nonzero, so the block Gram
determinants of check (i) are nonzero with the true cycle data,
not only at unit scale. Combined with the screening's deficit-0
finding (every admissible character lies in linear-plane support),
the linear planes alone supply nonzero cycle data in every
sector.

What it does not say: a nonzero block scale in every sector is
the spanning certificate's finite input, not the spanning theorem.
Whether the sector blocks' cycle classes actually span the
400-dimensional rational Hodge space still passes through the
same open geometric obligations as at the sextic — the
Chow-to-Betti cycle-class identification, the residue-period
comparison, and rational descent — and nothing here is a proof of
the Hodge conjecture for the quintic or any new case. The quintic
Σ negative regression for the four-level admission gate is
untouched by this computation and stands as recorded.
