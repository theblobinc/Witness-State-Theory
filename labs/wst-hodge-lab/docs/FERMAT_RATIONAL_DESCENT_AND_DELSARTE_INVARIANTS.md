# Rational Fermat fourfold descent and targeted Delsarte invariants

2026-12-28. Classical proof construction and exact finite replay; no
new integral saturation or Lean geometric qualification. This is a
generalization lane complementary to the sextic formal geometry.
The classical rational Hodge conjecture is known for many Fermat cases;
we claim no priority for those cases. The finite results use Shioda's
published theorem, not the recent Heavy Sack preprint.

## 1. Complete finite witness criterion

For a degree m Fermat fourfold F, the primitive characters are
a=(a0,...,a5), with 1<=ai<m, sum ai=0 mod m. Shioda [1], Theorem I,
identifies their one-dimensional complex eigenspaces. Rational Hodge
support comprises exactly the characters for which

$$\sum_i [t a_i]_m=3m\quad\text{for every }t\in(\mathbb Z/m)^\times.$$

Here [ ] is the least nonnegative residue. This counts complex
eigenspaces in the complexification of the rational Hodge space,
not merely the complex (2,2) dimension. Hyperplane square adds one
rational algebraic direction.

Use three sufficient constructions, all covered by Shioda Theorem II
and its corollary:
1. Join/cone, r=1,s=3, second summand (2.6),(2.7): choose a pair
   summing to m. The remaining four characters satisfy the surface
   Hodge criterion for every unit; the pair represents reduced
   H^0 of a degree-m set of points. The surface divisor is algebraic
   by Lefschetz (1,1), so the join class is algebraic.
2. Surface-product, r=s=2, first summand (2.5),(2.14): split into
   two triples b,c. Append s=-sum b mod m and t=-sum c mod m,
   both nonzero. They are complementary. Both completed surface
   words must have residue sum 2m at every unit. Shioda's invariant
   tensor transfer sends their algebraic divisor product to the
   specified fourfold line.
3. Curve-product, r=s=2, second summand (2.4), Theorem II(c2):
   if the two triples both have sum 0 mod m, their two primitive
   curve lines tensor to type (1,1) at every Galois conjugate, by
   the original fourfold condition (the respective twists in the
   second summand account for (2,2)). Their rational orbit lies in
   divisor classes on the smooth product of curves by Lefschetz
   (1,1). Shioda's algebraicity correspondence supplies the
   target line. The individual curve factors are not divisor
   classes and need not have rational structure individually.

All three classifications are stable under unit multiplication
as existence criteria. Even though individual character lines are
cyclotomic, their Galois orbits descend: in a rational vector space
the Q-subspace spanned by actual cycle classes is stable under the
diagonal algebraic action, and complexification contains each of the
listed eigenspaces. Equality on their entire Galois-stable Hodge
support gives rational equality by faithful scalar extension.
This is not an integral descent or denominator bound.

## 2. Exact rational-degree sweep

For exhaustive enumeration, sort the six entries. The first five
are nondecreasing and the sixth is forced by the ordinary Hodge sum
3m. Reject out-of-range or unordered sixth entries, and test the
remaining unit sums. Multiply each accepted multiset by
6!/product factorial(multiplicity) to recover labelled eigenspaces.
The three construction tests above produce explicit decompositions
on each multiset, transports by coordinate permutations give the
same result for every labelled character.

| m | Rational primitive | Join | Surface product (additional) | Curve product (additional) | Unresolved |
|---:|---:|---:|---:|---:|---:|
| 6 |1,751|1,721|30|0|0|
|10|19,881|19,521|360|0|0|
|12|52,991|49,421|3,570|0|0|
|14|77,401|72,361|5,040|0|0|
|15|78,260|76,100|2,160|0|0|
|18|264,671|227,201|37,470|0|0|
|20|346,381|306,061|40,320|0|0|
|21|215,120|206,480|8,640|0|0|
|24|745,211|607,781|137,430|0|0|
|27|301,940|297,620|4,320|0|0|
|30|2,106,431|1,532,681|573,750|0|0|
|33|557,600|547,520|7,200|0|2,880|
|36|1,923,971|1,497,581|357,270|8,640|60,480|
|42|5,661,851|4,017,521|1,640,010|0|4,320|
|45|1,543,040|1,509,200|25,200|0|8,640|

The categories are disjoint by priority, not intrinsic subspaces.
Degree 12 independently replays with a labelled five-coordinate scan
and a distinct triple-sum inequality check, yielding identical
49,421/3,570 counts. All 174 sorted degree-12 witnesses are retained
in the compact JSON. Zero unresolved gives a classical rational
proof by the stated published theorems. These are not new kernel
proofs. Degree 21 and 27 had published results [2]; we do not make
novelty claims for the other degrees either without a literature audit.

## 3. Cover-kernel targeting, rather than solving the entire source

Use the boundary-safe transfer from GENERAL_HODGE_TRANSFER_PROGRAMME.
Let q:F dashrightarrow X be the Delsarte torus cover, with exponent
matrix Q on the five projective torus coordinates. Let K=ker q on
the tori. Because the composition with the monomial exponent A map
is m-th power, K is a subgroup of the diagonal phase group of F.
The closure of the graph is invariant under K acting on F and
trivially on X. Therefore its pullback of every rational Hodge
class on X is K-invariant. We need only algebraicity of the
K-invariant rational Hodge space on F, not all of F.

The character of K associated to a=(a0,...,a5), sum 0 mod m, is
represented on the projective torus by the first five coordinates.
It is trivial precisely when

$$a_{0:5}\in Q^T\mathbb Z^5\pmod m.$$

Indeed the character lattice exactness for a torus isogeny identifies
the trivial-on-kernel characters with the image lattice. Also m Z^5
is in the lattice since m Q^{-1} is integral.
Generate the subgroup modulo m by breadth-first search from zero
using the five rows of Q. Its size is m^5/|det Q|; check this identity
exactly. Append the uniquely determined sixth residue and filter the
primitive Hodge criterion. The quartic independently replays via
integrality of (Q^T)^{-1} a for all labelled primitive Hodge words,
rather than subgroup generation.

| Chain target degree | Fermat degree | Hodge invariants | Join | Surface product | Residual |
|---:|---:|---:|---:|---:|---:|
|3|6|14|14|0|0|
|4|12|102|102|0|0|
|5|20|204|204|0|0|
|6|30|980|948|32|0|
|7|42|738|738|0|0|
|8|56|1,050|1,050|0|0|
|9|72|2,504|2,456|48|0|
|10|90|5,320|4,936|384|0|

Thus the normalized smooth non-diagonal chain fourfolds of degrees
3 through 10 all pass the sufficient rational transfer criterion.
The hyperplane square on F is separately algebraic. The supported
difference on X is algebraic by the boundary Gysin argument in
the preceding note. This gives a classical proof using published
geometric theorems and the explicit finite checks, not a new claim
that all Fermat source degrees 42,56,72,90 are solved. In fact F42
itself has 4,320 unresolved characters under the three tests; those
do not appear in the invariant subspace of this chain target.
No integral result follows from dividing by the cover degree.

## 4. Real obstruction for this construction: degree 33

The four sorted unresolved types at m=33 are
(1,4,16,22,25,31), (2,8,11,17,29,32),
(5,11,14,20,23,26), (7,10,13,19,22,28).
Each consists of six distinct entries, so each has 720 permutations;
together 2,880. They lie in one Galois-plus-permutation package
(multiplication of the first type by 2,5,7 modulo 33 supplies the
other sorted types). This matches the existence of an obstruction
to Shioda's criterion reported in [2]. It is a limitation of the
three constructions, NOT evidence of nonalgebraicity.

Simply enlarging the degree by a multiple cannot evade these tests:
for m'=km and a'=ka, reduction of units mod m' onto units mod m is
surjective (CRT choosing lifts avoiding the additional prime factors).
One has [t ka_i]_{km}=k [t a_i]_m. Complementary pairs, balanced
completed triples, and triples with zero sum modulo the degree
therefore hold for a' exactly when they hold for a. This excludes a
naive degree-raising strategy on these particular characters. Other
correspondences may still reach them.

Next: inspect the known exceptional degree-33 families and actual
correspondences beyond the three elementary decompositions. In parallel,
use the targeted invariant criterion to enumerate further Delsarte
matrices, prove the pure Hodge graph/support map in Lean, and continue
the actual sextic rank and geometry gates separately.

## 5. Reproduction

From lab root:
```
PYTHONPATH=src python3 -m unittest discover -s tests -p test_fermat_rational_descent.py
python3 src/fermat_rational_descent.py > regenerated.json
```
The summary stores exact counts, every degree-12 sorted type, all
degree-33 residual types, selected chain witnesses, and SHA-256
commitments to deterministically regenerated type tables (not kernel
proofs). Six regression tests pass. The source-defined independent
labelled and inverse-transpose checks are intentionally restricted to
tractable degree 12; higher-degree counts use the sorted/BFS engine.

[1] T. Shioda, The Hodge Conjecture for Fermat Varieties, Math. Ann.
245 (1979), 175–184, Theorems I, II, equations (2.4)–(2.7), (2.11)–(2.14),
corollary and conditions (P1),(P2); Section 3 Lemma 1 for curve products.
https://gdz.sub.uni-goettingen.de/download/pdf/PPN235181684_0245/PPN235181684_0245.pdf

[2] G. da Silva Jr., Notes on the Hodge conjecture for Fermat varieties,
Experimental Results 2 (2021), e22, DOI 10.1017/exp.2021.14.
https://www.cambridge.org/core/journals/experimental-results/article/notes-on-the-hodge-conjecture-for-fermat-varieties/214625A5A650A760059F9C06D92A196D
