# Hilbert chart frontend — lines on cubic surfaces

Frontier items 11–14, first artifact.
Implementation: `src/hilbert_line_frontend.py`.

In the Grassmannian graph chart over `(x0:x2)`, lines are
`x1 = -u - (a0 u + a1 v)`, `x3 = -v - (b0 u + b1 v)`. For a cubic
surface `F` the incidence conditions are the four coefficients
of `F` restricted to the line — explicit polynomial equations in
the chart parameters, i.e. equations of the Hilbert scheme of
lines in this chart, with the universal family given by the
graph parametrization itself.

Fermat cubic results (exact): Jacobian at the centre line is
`-3 I` (determinant 81), so the centre is an isolated smooth
chart point; the chart contains **18** of the 27 lines, and the
remaining 9 are exactly the `(0,2)(1,3)` pairing class, excluded
because `x2/x0` is constant on them. Total accounted: 27.

This connects directly to the deformation probes: the same
chart coordinates are the graph-slice parameters, and the
incidence Jacobian is the order-1 deformation operator. Next
steps: relative chart over the space of cubics (incidence
correspondence with the universal cubic), then planes on cubic
fourfolds in the analogous `G(3,6)` chart, where the fourfold
obstruction theory of `DEFORMATION_PROBE.md` lives.

SPDX-License-Identifier: MIT OR Apache-2.0
