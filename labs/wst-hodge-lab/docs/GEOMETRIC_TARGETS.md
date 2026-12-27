# Fermat sextic: explicit geometric construction targets at 3
2026-12-27. All statements identifying period vectors with integral cohomology
are conditional on the published integral vanishing-cycle generation and
residue-period comparison described in LOCAL_SATURATION.md. No claim of
integral algebraicity of the divided classes or of novelty of the five
seed constructions is made.

## Orbit enlargement and obstruction

Start with the 1752-row integral period matrix (includes h^2).
A deterministic search over the first 96 translate labels for the 125
selected permutation groups tests 10353 further cycles. Eight increase
rank mod 2 from 1744 to 1752, proving 2-saturation of the enlarged cycle
lattice (the prior exact discriminant excludes other primes except 3).
All 1751 original primitive cycle rows replay exactly, including the
intersection with the selected plane. The scan alone is not exhaustive.

At 3, take the span of the first 3125 columns; the last column is
dispensable since h^2 pairs to 1 with the selected plane and 0 with
vanishing cycles. For each of the five diagonal coordinate shifts and
five adjacent coordinate transpositions, transform the affine period
array. Extend label 0..4 in any coordinate to label 5 via minus the
sum of the other labels (all characters have nonzero entries). A
chart-changing permutation subtracts the new last coordinate modulo 6;
this is valid because character sums are 18. Coordinate permutation
includes its sign. Verify transformations by direct cyclotomic
evaluation for one seed from each family, all ten generators (30
random-free controls). For every accepted independent row, apply all
ten generators. Continue until the queue is empty; check each new row
against direct period evaluation. The initial 1218 primitive-projection
basis rows plus 8 new rows require 12260 generator applications.
Hence this is a genuine invariant-span closure, not a sample of
permutations. The full known three-family span has rank 1227 including
h^2. Independent bit-packed rank replay agrees.

The 16 actual added cycles (8 for each prime) yield a finite lattice
with index 3^585 in its saturation. The nonzero inclusion Smith
valuations at 3 are 0:1227, 1:468, 2:54, 3:3; 16 further slots in
the rectangular Smith routine are zeros by the known characteristic-zero
rank 1752, not unresolved positive invariants. The complete orbit
lattice has index between 3^525 and 3^585 in the saturation: its
mod-3 deficit forces at least 525 positive valuations; it contains
this finite enlarged lattice. Its exact higher-primary index remains open.

## Two alternative geometric seeds

For variables a,b,c, write
  q=a^2+b^2+c^2,
  G=a^4+b^4+c^4-a^2*b^2-a^2*c^2-b^2*c^2.
Then a^6+b^6+c^6=qG+3(abc)^2.

Two more complete intersections in the sextic fourfold are:
- q=0, d-mu*e=0, sqrt(3)*abc+i*f^3=0 (degrees 2,1,3).
- q(a,b,c)=q(d,e,f)=0, abc+i*def=0 (degrees 2,2,3).

The split factors multiply to the defining sextic by the displayed
identity and the earlier linear factorization. The first two equations
in each scheme form a regular sequence with integral complex quotient:
the rank-three conic equation is irreducible, and the second equation
is either a disjoint linear equation or an irreducible conic in disjoint
variables. The latter quotient is the coordinate ring of a product of
irreducible affine cones over C, hence integral. The third equation is
nonzero therein (for the first family set a=b=c=d=e=0,f=1; for the second
set a=b=c=0 and d=e=1,f=i*sqrt(2)). It is therefore a nonzero divisor.
The resulting homogeneous regular sequence is pure codimension two in
the smooth sextic, by the same classical scheme-purity argument used
for earlier cycles; no assertion of reducedness is required.
The normal sequence gives degree 6 and 12, self-intersection 66 and
120, and primitive squares 60 and 96, all independently replayed in
the exact Jacobian-residue computation. Residue support sizes 30/36.

Their seed periods are contained in the established invariant mod-3
span. Testing all ten symmetry actions on each seed (20 controls)
confirms the action convention. Consequently every translate of both
alternative seeds is also contained in that span. The five tested
families together leave exactly 525 missing mod-3 directions.

## Explicit target quotient

The original integer period rows have 533 independent mod-3 relations.
Divide each relation by 3, check all ambient periods integral,
subtract its degree times the selected plane (or an appropriate
multiple of h^2), and compute the primitive intersection square using
the exact Gram matrix. Sort by primitive norm, then support size.
Greedy rank extension of the closed family span produces 465 independent
primitive targets with denominator 3. Smallest norm found in this
search is 82 (not a global minimum proof).

To complete the remaining 60 directions, iteratively 3-saturate the
original 1752-row basis. Each relation has a last dependent coordinate
±1 and support on previous independent rows, so replacing that row
by the divided relation multiplies the lattice index by 1/3. Simultaneous
replacement is triangular. The replacement counts by round are
533, 62, 9, 2: sum 606, agreeing with the original local Smith index.
The resulting 3-local basis has full rank mod 3. Track every numerator
in the original basis and remove degree to obtain primitive classes.
Adjoin further independent targets until rank 1752.

Final 525 target denominators: 465 at 3, 50 at 9, 8 at 27, 2 at 81.
The targets are independent modulo the complete five-family span.
Their union with that span generates the mod-3 reduction of the
saturated Hodge lattice. This is a finite, explicit geometric realization
problem: find actual integral algebraic cycles mapping onto these
directions, then check higher-primary saturation. Even realizing all
directions mod 3 suffices for 3-saturation of a finite-index enlargement
of the original cycle lattice; 2 and all other primes are already
excluded for the enlarged lattice. The result is conditional on the
ambient comparison and pertains only to this sextic.

The target list is stored as exact sparse numerator terms in the original
ordered 1752 rows and positive denominators. Full list SHA256 uses
compact canonical JSON (sort_keys=True, separators=(",",":")).
Large scratch .npy matrices are not committed. The list can be
regenerated from the compact witnesses and source; the published
target list may be split into ordered shards to keep each file small.

## Reproduction

All scripts use the src and witnesses layout of the prior lab. Set
PYTHONPATH=src. Paths /tmp are regenerable scratch files.

    python src/orbit_saturation.py witnesses/translate-basis-certificate.json /tmp/ambient-periods.npy /tmp/orbit-enlargement.json /tmp/enlarged.npy 96
    python src/orbit_closure.py witnesses/translate-basis-certificate.json /tmp/enlarged.npy /tmp/orbit-closure-3.json /tmp/closed3.npy 3
    python src/new_family_search.py witnesses/translate-basis-certificate.json /tmp/closed3.npy /tmp/orbit-closure-3.json /tmp/new-family-search.json /tmp/new-families.npy
    python src/geometric_targets.py /tmp/ambient-periods.npy /tmp/raw-gram.npy /tmp/closed3.npy /tmp/geometric-targets.json /tmp/geometric-target-list.json
    python src/target_completion.py /tmp/ambient-periods.npy /tmp/raw-gram.npy /tmp/closed3.npy /tmp/geometric-target-list.json /tmp/complete-targets.json /tmp/complete-target-list.json
    python src/verify_targets.py /tmp/ambient-periods.npy /tmp/raw-gram.npy /tmp/closed3.npy /tmp/complete-targets.json /tmp/complete-target-list.json /tmp/target-replay.json

Next: start with square-82 target, investigate genuinely new cycles not
produced by five invariant orbit families. The target is a class, not a
prescribed equation: seek a geometric representative in its class or
compatible mod-3 quotient direction. Prioritize exact containment,
regular sequence/purity, residue comparison, and verified period rank
gain. Record negative searches; do not claim that the target classes
are integrally algebraic before a construction.

## Three sufficient geometric orbit representatives

A further greedy orbit search sorts target representatives by primitive
square and support. For the first representative outside the current
span, add its period vector and repeatedly apply all ten generators to
every newly independent orbit row. The existing known-family span is
already invariant, so the queue exhausts the new orbit directions.
The resulting sufficient set comprises only three targets (zero-based
indices in the complete ordered list):

| Target | Primitive square | Divisor | Numerator terms | Rank gain |
|---|---:|---:|---:|---:|
| 0 | 82 | 3 | 54 | 495 |
| 28 | 630 | 3 | 253 | 15 |
| 519 | 9610 | 27 | 1028 | 15 |

Rank trajectory 1227 -> 1722 -> 1737 -> 1752. An independent replay
of all 525 explicit symmetry words verified the three successive ranks.
This is a sufficient set, not a proven minimum number of orbit
representatives or a proven minimum norm. All three classes are
primitive and have exact integral periods. A formal geometric
representative for each class (or an integral algebraic class with
equivalent image in the mod-3 quotient at the relevant step) would,
together with the known actual cycles, suffice to close the integral
Hodge lattice for this sextic, conditional on the comparison theorems.
The 2-primary issue has already been removed for the finite enlarged
family lattice. No such new algebraic representations have yet
been established.

    python src/target_orbits.py /tmp/ambient-periods.npy /tmp/closed3.npy /tmp/complete-target-list.json /tmp/complete-targets.json /tmp/target-orbits.json
    python src/verify_target_orbits.py /tmp/ambient-periods.npy /tmp/closed3.npy /tmp/complete-target-list.json /tmp/target-orbits.json /tmp/target-orbit-replay.json
