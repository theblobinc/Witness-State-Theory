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
family are standard next steps, not asserted here. The same
probe template applies to higher-codimension pair-join linear
spaces on Fermat fourfolds, where the graph-slice operator is
the normal-bundle `H^0` map and surjectivity becomes a genuine
question — that is the next deformation work package.

SPDX-License-Identifier: MIT OR Apache-2.0
