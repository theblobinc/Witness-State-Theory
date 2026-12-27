# Exact polygonal linking and knot diagrams

Module: `wsqit/polygonal_linking.py` — profiles
`wsqit-polygonal-linking/v1` and `wsqit-polygonal-knot-diagram/v1`.
Suite: `verification/verify_polygonal_linking.py`. Kernel:
`formal/PolygonalLinking.lean` (concrete crossing-sum certificates only).

## Construction

Loops are closed polygons with vertices in Q^3, declared explicitly as
tuples of rational triples. Two components must be disjoint in 3D; this
is checked exactly, segment pair by segment pair, before anything else.
For a projection direction, an inter-component crossing is a transverse
interior-interior intersection of the projected segments with distinct
heights; its sign is the sign of det(over, under) of the projected
strand directions. The linking number is half the signed crossing sum.
A direction is *generic* for the pair when no projected pair is a point,
collinear-overlapping, endpoint-touching, or height-tied. The module
evaluates every generic direction in its candidate list and returns a
record only when all of them agree on the linking number; disagreement
raises ArithmeticError, so the returned integer is a property of the
link, not of the projection. The record carries the exact crossing list
(edge indices, signs, and the rational parameters t, s) from the first
generic direction, plus a count of the generic directions checked.

`polygonal_diagram` returns the same style of record for the
self-crossings of one embedded loop in the first generic direction:
crossing list, count, and writhe (the signed self-crossing sum). Writhe
is a diagram quantity — it depends on the chosen direction, which the
record names — unlike the linking number, which is checked across all
generic directions. This typed distinction (diagram record vs invariant)
is the input discipline the Jones-polynomial iteration builds on.

## What is verified, and what is not

Gates (targeted suite, plus the preceding twisted-homology regressions
when run on prod4): Hopf link Lk = +1 (two +1 crossings); a disjoint
unlinked pair Lk = 0; a Solomon-type double winding Lk = +2 (six
crossings, signs +1 +1 +1 −1 +1 +1); orientation reversal of one
component negates Lk; swapping the components preserves it; the mirror
image negates it; subdivision of every edge and rational scaling by 1/2
preserve it. Reidemeister test cases, as explicit polygonal
configurations in the assembly geometry (move set per the Dasgupta
slides): R1 — a diamond kink detour on one edge adds exactly one
self-crossing (writhe −1 in direction (1, 3, 2)) and leaves Lk = +1;
R2 — a detour of one strand across another and back adds a cancelling
crossing pair (count 2 → 4, extra signs {+1, −1}) and leaves Lk = +1;
R3 — a vertex slide across the other component's corner preserves the
crossing count and the sign multiset while one crossing migrates from
A-edge 2 to A-edge 1, and leaves Lk = +1. Rejections: components whose
edges intersect, a zero-length edge, a loop with fewer than three
vertices, and a non-embedded (bowtie) loop for the diagram record.

Limitations: linking numbers are for two-component polygonal links in
the declared coordinates; there is no adapter yet from `Assembly`
geometry, and no Milnor-type higher linking (the arithmetic-topology
references — Morishita's *Knots and Primes*, the Venkatesh lecture —
mark that as the direction beyond pairwise linking). The diagram record
is the input for the Jones iteration (queue item 3); no polynomial is
computed here. This is not full harness qualification.
