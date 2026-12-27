# Sextic integral Hodge spanning: single-cone completion certificate

**Status:** complete candidate classical argument and exact computational
rank certificate, conditional on the standard integral Pham and residue
comparisons and the cone correspondence proof below. Independent mathematical
review and Lean qualification remain outstanding. This is specifically the
Fermat sextic fourfold; no general Hodge conjecture claim or novelty priority
claim is made.

## 1. Inputs and purpose

Let S be the Fermat sextic surface in P^3 and X the Fermat sextic
fourfold in P^5 over C. The earlier ten-family lattice of actual cycles
and the hyperplane square has rank 1752, is saturated away from 3, and
has exact remaining quotient (Z/3)^45 according to CONTACT_CONICS.md.
Its period matrix hash is recorded in contact-conic-search.json.

Luengo, *The Heavy Sack Theorem*, v4 (7 Dec 2026),
https://hexagonmath.org/pdf/2612.00772v1, proposes integral transfers
from products of divisor classes on Fermat surfaces. We first tested
its candidate Fourier transfer. A pair of surface divisor vectors
(53,70) and their symmetry orbit gave all 45 missing directions.
A much simpler construction suffices: use divisor vector 53 and an
ordinary line in the other factor. This is a projective cone
correspondence, and its required comparison can be calibrated using
explicit curves rather than assuming the preprint's general transfer
theorem.

## 2. Integral divisor on S

Write G=(Z/6)^3, using the chart where the fourth coordinate is 1.
For a class on S, its period vector pairs it against the 216
Pham translates of the affine generator. Pham's presentation of
primitive integral homology, in Looijenga, *Fermat varieties and the
periods of some hypersurfaces* (Prop. 2.1 and Cor. 2.2;
https://arxiv.org/abs/1005.1733), identifies the rational characters
as the four-slot vectors with nonzero entries summing to 0 mod 6.
The Hodge characters in bidegree (1,1) are precisely those summing
to 12 with entries in 1..5; the only units mod 6 are 1 and 5.
There are 85.

An integer vector on G with support on these characters is an integer
functional on primitive integral homology: the group ring relations
vanish because the vector vanishes on the rational relation space.
Primitive integral homology is the degree-zero kernel. A degree-one
line supplements it to all integral homology. The middle intersection
form of the smooth projective surface is unimodular and torsion-free.
The integer functional therefore extends to the whole homology,
hence is represented by an integral class by Poincare duality.
Its primitive projection is of type (1,1), so the whole class is
of type (1,1) since the remaining direction is the hyperplane class.
The classical Lefschetz (1,1) theorem then provides an integral
divisor class. No defining equation of the divisor is presumed.

For independent computation, start with the 85 rational trace
character vectors (one order-two character, and two real trace
vectors for each conjugate pair), then saturate by triangular
unit-pivot dependencies, first at 2 and then at 3. At primes not
dividing 6, the group Fourier decomposition is invertible, including
each two-dimensional trace basis, so this yields the integral
Fourier lattice. The mod-2 saturation replacement counts are 58,12;
the mod-3 counts are 77,21. The final lattice has rank 85 mod both
primes. For the proof it suffices merely to verify the specific
216-entry vector, independently of this basis construction.

The selected vector (index 53, zero-based) is given verbatim in
cone-completion.json. Its exact Fourier transform was checked
at all 216 characters, including the forbidden characters.
It has 30 Hodge characters in its support, self-pairing -234
on the primitive rational subspace, and primitive pairing -2
with a fixed line. Since the line supplements primitive homology,
the primitive class itself is integral: it pairs integrally against
every primitive generator and against this line. Thus we may take
the divisor D to have degree zero. Its cohomology class is nonzero.
It is an integral algebraic cycle (a formal difference of divisors),
not necessarily an effective curve.

### Normalization

In the basis of residue determinants, surface periods are computed
by the gamma multiplication/reflection identities used in the
fourfold calculations, now with four characters summing to 12.
The common scalar is normalized against the line period vector

    f_line(g0,g1,g2) = d(g0-g1) d(g2),
    d=(1,-1,0,0,0,0).

The overall sign is a choice of oriented vanishing generator.
The Pham intersection eigenvalue in surface dimension two is
minus the product of the four monodromy factors. Inverting the
pairing on the primitive Fourier space independently reproduces
the line's primitive self-intersection -25/6, equal to
(2-6)-1/6, and the Aoki, diagonal and weighted (2,3) curves'
primitive squares -12, equal to -6-36/6. This fixes the absolute
normalization; the sign convention is kept consistently through
the cone controls.

## 3. Construct the algebraic cone correspondence

Embed S into X as the base of the hyperplane cone

    z3 = mu z4,       z5 = mu^2 x3,
    (z0,z1,z2) = (x0,x1,x2),

where mu^6=-1. In the hyperplane z3=mu z4, the terms z3^6+z4^6
cancel. The hyperplane section of X is a projective cone over the
embedded S, with vertex [0:0:0:mu:1:0]. Let P be the projective
bundle over S obtained by resolving its vertex, with projection p
and proper map j into X. The integral cycle operation

    T(D) = j_* p^*(D)

is defined by flat pullback and proper pushforward. It takes
divisors on S to codimension-two algebraic cycles on X. On an
actual irreducible curve it produces its cone, generically with
degree one. On a formal difference of divisors it is linear.
The operation respects rational equivalence and its Betti cycle
class follows the corresponding cohomological correspondence.
There is no division of an algebraic cycle. The cone over a
hyperplane section of S is a two-hyperplane intersection with X,
so T sends the ambient hyperplane class to h^2, whose primitive
periods vanish.

### Required period comparison for this cone

Use last-coordinate charts for both S and X. For a surface period
vector v, define

    C(v)(g0,g1,g2,g3,g4)
       = v(g0+1,g1+1,g2+1) d(g3-g4),

where all indices are mod 6. The shifts come from mu^2 in the base
embedding. We validate C as the primitive period vector of T,
rather than assuming the general Shioda transfer.

For the line curve, and the Aoki curve given by
q=a^2-Cbc and b^3+c^3+i d^3=0 (C^3=2), write the two complementary
factor pairs exactly. For each choice of glue coordinate (four
possibilities), substitute x3=mu^-2 z5 and x0,x1,x2=z0,z1,z2
into the reordered surface factor pairs, and append the linear
factor pair in z3,z4. Their products sum exactly to the sextic
equation. The complete-intersection image residue determinant
is computed independently of the proposed transfer and evaluated
using the established fourfold period formula. The line image
has degree 1 and the Aoki image degree 6. All tested comparisons
give the above C(v) identically on all 7776 translates. The
surface and fourfold signs are chosen as in the code. The diagonal
and weighted curve analogues provide additional controls.

These controls suffice on the required rational domain:
- All left-coordinate permutations are a choice of glue position
  followed by a permutation of the first three coordinates.
  The cone commutes with first-three permutations, with their
  sign on the oriented period generator on both sides.
- All diagonal translations of S are represented by first-three
  translations and the cone intertwines those coordinate actions.
  The proposed C is equivariant by its explicit formula.
- Residue support of the line and Aoki orbits together is all
  85 surface Hodge characters; the line orbit alone covers 61.
  Each character occurs with multiplicity one. The rational
  spans of their orbits therefore fill the primitive rational
  (1,1) space. Together with the hyperplane class they span
  the rational divisor space.
- The actual cone operation and C agree on these generators,
  and both annihilate the hyperplane direction when recording
  primitive periods. By rational linearity they agree on the
  selected integral divisor D. Integrality of T(D) does not
  depend on an integral decomposition into those curve orbits.

This is the crucial independent classical comparison argument.
It does not require the general integral transfer theorem in
the preprint. The full geometric and Betti comparison remains
a review and future Lean formalization obligation.

## 4. Exact final rank

The cone of the selected divisor has primitive square 1170
(independent Fourier intersection computation), and degree zero.
Its 3125 affine periods are independently extended to the full
7776 translates and checked against the closed-form cone
expression. The SHA256 of the 3125 signed little-endian int64
period row is recorded in the certificate.

Starting with the 1707-dimensional mod-3 span of the ten-family
matrix, adding one cone and closing under the five diagonal shifts
and five adjacent permutations adds exactly 45 independent rows.
All 45 orbit words are stored and replayed using a separate rank
implementation. The resulting primitive rank is 1751, with h^2
giving full rank 1752.

The last ambient pairing (with the degree-one plane) need not be
computed for these new rows: subtract an integer multiple of h^2,
which pairs to 1 with that plane and has zero primitive periods,
to eliminate each last coordinate. This preserves algebraicity
and does not change the rank.

The finite lattice enlarged by these cones is full mod 3, and
contains a lattice already saturated at every other prime.
Conditional on the ambient integral period identification, it
is therefore saturated in the rational Hodge subspace. This is
a complete candidate integral spanning argument for this specific
fourfold using standard classical results, awaiting external
review and formal Lean qualification. The result does not give a
constructive polynomial defining the chosen divisor D or a
general conjecture proof.

## 5. Verification and provenance

- shioda_surface.py constructs the saturated surface lattice.
- surface_curves.py derives exact surface residue periods.
- shioda_controls.py verifies 16 cone controls (4 curve types x
  4 glue choices) and 6 nonlinear product controls (including the
  degree-three push multiplicity), plus the surface character
  spanning census.
- shioda_search.py reproduces the separate conditional product
  transfer check, not needed for the single-cone proof.
- cone_completion.py reconstructs the selected divisor, checks
  forbidden-character vanishing, computes both primitive norms,
  and emits and independently replays the exact 45 orbit words.
- witnesses/cone-completion.json contains the complete compact
  divisor and orbit witness.

Primary framework: Braun, Fortin, Lopez Garcia and Villaflor Loyola,
JHEP 06 (2024) 046, https://doi.org/10.1007/JHEP06(2024)046;
Looijenga (above); Villaflor Loyola's complete-intersection residue
formula; standard Lefschetz (1,1) and integral cycle-class
functoriality. Luengo's Dec 2026 preprint claims the sextic result
by a broader method; no priority claim is made here.

**Next review gates:** independent replay of all source certificates,
a cold mathematical review of the cone comparison and the integral
surface extension, explicit algebraic representatives of D if desired,
formal Chow-to-Betti and residue/Pham correspondence in Lean, and
generalization validation on other degrees. No Lean proof is asserted.

## Explicit-cycle update (2026-12-27)

The earlier Lefschetz (1,1) existence step for D is no longer needed
for the particular cone construction. See
[EXPLICIT_DIVISOR_CONSTRUCTION.md](EXPLICIT_DIVISOR_CONSTRUCTION.md).
A smooth degree-six CI over Q(mu,c0) now realizes the shifted target
E; C_known consists of the explicit 37 known terms, so D=E-C_known+H
is a signed integral algebraic divisor with no division. Direct
fourfold residue evaluation on the explicit E cone and all 37 shift
cones plus h^2 reproduces the previous full D-cone period hash and
plane pairing. The same 45 orbit words and the two modular full-rank
certificates apply to explicit cycle classes. This supersedes the older
"explicit algebraic representatives of D" gate; it does not substitute
for the classical integral ambient/residue comparison and independent
review of the new construction, or the full geometric Lean theorem.

Muse's Part 41 external fourfold replay completed at 09:51 and Part 42
reviewed the cold replay and divisor-data arguments, as reported by the
user. The new explicit equations were developed subsequently and
require their own external review.
