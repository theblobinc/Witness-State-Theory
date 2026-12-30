# Fermat-to-general deformation probe (frontier 27/32)

Implementation: `src/fermat_deformation_probe.py`.

Experiment: the complementary-pair line
`L0: x1=-x0, x3=-x2` on the Fermat cubic surface, deformed along
non-diagonal cubic directions `G = x0^2 x2` and `G = x0 x1 x2`
in the graph slice `x1 = -u - sum A_n t^n`,
`x3 = -v - sum B_n t^n` with `(u,v)=(x0,x2)`.

Results (exact over Q, residuals verified by substitution):

- `G = x0^2 x2`: `A = (v/3, 0, 0, -v/81)`,
  `B = (0, -u/9, -v/81, 0)` through order 4.
- `G = x0 x1 x2`: `A = (-v/3, 0, 0, 0)`, `B = (0, 0, v/81, 0)`
  through order 4.
- The order-by-order operator
  `(A,B) -> -3u^2 A - 3v^2 B` is onto cubic forms in `(u,v)`
  (`u^2`- and `v^2`-multiples of linear forms span all four
  cubic monomials), so this line is formally unobstructed in the
  graph slice for every cubic direction `G`.

Scope: formal power-series transport of one explicit linear
cycle off the Fermat locus. Algebraization (existence of an
algebraic line family over a curve germ through the Hilbert
scheme) and the Hodge-class transport statement in a smooth
family are standard next steps, not asserted here.

## Fourfold follow-up (loop iteration 3)

`src/fermat_fourfold_deformation.py` runs the same probe for the
pair-join linear plane on the Fermat cubic fourfold over
`Q(sqrt(-3))`. There the operator
`(A,B,C) -> -3 zeta^2 (u^2 A + v^2 B + w^2 C)` is injective with
image exactly the cubics in `(u,v,w)` with zero `uvw`
coefficient, so the `uvw` coefficient of each order's source is
an exact obstruction functional:

| Direction `G` | Result |
|---|---|
| `x0 x2 x4` | obstructed at order 1, obstruction `1` |
| `x1 x2 x4` | obstructed at order 1, obstruction `zeta` |
| `x0^2 x2` | unobstructed through order 5 (closed u,v subsystem) |
| `x0^2 x4`, `x0 x2^2` | unobstructed through order 5 |
| `x0^2 x2 + x2^2 x4` | passes orders 1–2, obstructed at order 3, obstruction `2/9` |

This is the expected picture from deformation theory: a linear
plane on a cubic fourfold deforms only along a proper
Hodge-locus-type sublocus of directions, and the probe returns
the exact obstruction value rather than a numerical residual.
The order-1 obstruction is a single linear functional on the
56-dimensional space of cubic monomial directions: exactly the
8 monomials with one factor from each complementary pair are
obstructed at order 1 (values `zeta^(#odd factors)`), kernel
dimension 55 at first order. Higher-order conditions are
polynomial in the direction, so the full unobstructed locus is
a cone inside that hyperplane (the mixed example above lies in
the hyperplane but is obstructed at order 3).

Loop iteration 4 computed the order-2 obstruction as an exact
quadratic form `Q2` over `Q(zeta)` on the 55-dim hyperplane
(coefficient-level field arithmetic, cross-checked against the
sympy recursion): `Q2` has **rank 18 and kernel dimension 37**,
its diagonal vanishes on every basis monomial direction, and
its polar form is nonzero, e.g. for the pair
`x0^3` and `x1 x2 x4 - zeta * x0 x2 x4` the polar value is
`zeta/6` (so their sum has order-2 obstruction `zeta/3`).
Directions deforming through order 2 are exactly the quadric
cone `Q2 = 0` inside the hyperplane; the order-3 obstruction is
then a cubic form on that cone (next computation).

Loop iteration 5: the order-3 obstruction formula (derived in
`fermat_fourfold_deformation.py`, cross-validated: the mixed
direction gives exactly `2/9`, matching the sympy recursion)
**vanishes identically on the 37-dimensional radical of `Q2`**:
basis, pair-sum, triple-sum and double-sum values all vanish,
which by polarization determines every coefficient of a cubic
form. Hence every radical direction deforms through order 3.
This does not identify the radical with coordinate-change
directions: e.g. the tangent monomial `x0^2 x5` is not in the
radical, because second-order obstruction along a *linear*
path is path-dependent.

Loop iterations 6–7 resolved the radical's meaning. The
order-4 obstruction formula (cross-validated against the sympy
recursion: 24 of 1128 plain-monomial pairs are first obstructed
at order 4, e.g. `x0^2 x2 + x2 x4^2` with value `-2/27` in both
computations) vanishes on every radical basis direction, and
the structural reason is now verified: **every radical basis
vector restricts to zero on `L0`**, i.e.
`radical ⊆ ker(restriction to L0)` (37 inside the 46-dim
kernel; restriction rank 10). For any such direction the
undeformed plane itself satisfies `F_t|_{L0} = t·G|_{L0} = 0`
for all `t`, so radical directions are unobstructed at *every*
order with zero correction forms — the order-3 and order-4
vanishing are corollaries, not accidents. The remaining
deformation questions are the quartic form's polarization on
the wider `Q2=0` cone and a conceptual characterization of
`radical ⊊ ker(restriction)` (the 9 missing dimensions are
detected by `dG/dx_odd` polar terms).

SPDX-License-Identifier: MIT OR Apache-2.0
