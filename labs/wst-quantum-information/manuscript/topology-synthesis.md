# Topology-preserving functional synthesis

Module: `wsqit/topology_synthesis.py` — profile
`wsqit-topology-synthesis/v1`. Suite:
`verification/verify_topology_synthesis.py`. Kernel:
`formal/TopologySynthesis.lean` (concrete arithmetic certificates
only).

## Problem

Queue items 2–4 compute topological data from geometry: exact
linking numbers of polygonal components, the Jones polynomial of a
diagram, and the bigraded Khovanov-style witness. This item is the
inverse direction. The prescribed object is a *linking profile*
(m₁, …, m_k), 1 ≤ k ≤ 3, |m_i| ≤ 3 — prescribed values of the
linking functional on pairs of components: Lk(C₀, C_i) = m_i for a
reference component C₀ and its satellites, Lk(C_i, C_j) = 0 for
i, j ≥ 1. Synthesis must produce explicit polygonal geometry whose
computed linking matrix is exactly the prescribed one, or fail.

## Construction

All coordinates are integers. C₀ is the rectangle with corners
(x, ±3, 0) spanning every satellite slab. Satellite i occupies its
own x-slab (width 8|m_i| + 6 for a coil, 14 for a zero satellite,
gap 6), so any two satellites are separated by a plane x = const
and their linking number is 0. A satellite with m_i ≠ 0 is a
rectangular helix coiling |m_i| times around the bottom edge of
C₀ (the segment y = −3, z = 0): vertices cycle through the (y, z)
corners (−7, −4), (−7, 4), (1, 4), (1, −4) while x advances by 2
per vertex, closing along a return rail at (y, z) = (−9 − 2i,
−6 − 2i), outside every other satellite's coil rectangle and slab.
As built the coil winds once per turn with linking number −|m_i|
against C₀; reversing the vertex order gives +|m_i|. A satellite
with m_i = 0 is a rectangle in its own slab in the plane
z = −25 − 10i with y-range shifted by −6i (two zero satellites
never share a plane or an edge line, so generic projections exist),
separated from C₀ by a horizontal plane and from the other
satellites by vertical planes, hence unlinked with everything.

## Prescription versus realization

The record keeps the two apart as typed parts: `target_profile`
is what was prescribed, `realized_matrix` is the full pairwise
matrix the exact linking functional of `wsqit/polygonal_linking.py`
computed on the synthesized geometry (which itself cross-checks
every generic projection direction before returning a value). The
synthesizer raises `ArithmeticError` rather than returning a record
when the realized matrix differs from the target matrix derived
from the profile. Synthesis is a deterministic construction, not a
search: two calls with the same profile return identical records.

## What is verified, and what is not

Gates (targeted suite, plus the preceding bigraded-signature,
Jones, and polygonal-linking regressions when run on prod4):
single-satellite profiles (+1, −1, +2, −3, 0); the two-satellite
profile (1, −1); the three-satellite profile (2, 0, −3) realizing
the full 4×4 target matrix; the all-zero profile (0, 0); an
independent recomputation of every pairwise linking number from
the returned wire record; determinism; vertex counts (reference 4,
a coil of t turns 4t + 2, a zero satellite 4; total 32 for
(2, 0, −3)); and rejection of malformed profiles (empty, more than
three satellites, |m| > 3, non-integer, non-tuple, boolean).

Limitations: only star-shaped linking profiles against a single
reference component are synthesized — a general symmetric integer
matrix with nonzero satellite–satellite entries is not claimed.
The bounds (k ≤ 3, |m_i| ≤ 3) are the verified domain, not a
theorem about realizability beyond them. The synthesized geometry
is verified for its linking matrix only; its Jones polynomial and
bigraded signature are computable by queue items 3–4 but are not
asserted here. This is not full harness qualification.
