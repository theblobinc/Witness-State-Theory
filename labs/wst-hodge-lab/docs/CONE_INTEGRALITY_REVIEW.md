# Independent integrality review of the sextic cone candidate

This note responds to Muse ledger Part 35 (27 Dec 2026). It strengthens
SINGLE_CONE_COMPLETION.md at the two identified extension steps, and
derives the cone pairing factor rather than merely observing the norm.
It does not assert a new general Hodge theorem or a checked Lean proof.

## 1. Integral surface homology, without assuming a rational Fourier basis is unimodular

Use the integral primitive-homology presentation in Looijenga,
*Fermat varieties and the periods of some hypersurfaces*, Prop. 2.1
and Cor. 2.2 (https://arxiv.org/abs/1005.1733).
For the sextic surface let G=(Z/6)^3, represented by first-three
coordinate phases with the last coordinate phase zero. The presentation
of primitive integral homology is the group-ring quotient by the four
full orbit-sum relations, one for each coordinate action. The fourth
action is the inverse simultaneous shift of the first three. Its
orbit-sum is unchanged by inverting the shift.

The code constructs every relation row (36 distinct cosets for each
of four actions, 144 rows in the 216 formal translates). Eliminate
the first three coordinate relations by replacing the label 5 in
each coordinate by minus the sum of labels 0 through 4. This is
an explicit monic, hence integral and unimodular, quotient operation.
After these eliminations the free module has rank 125. Project the
remaining 36 simultaneous-shift relations onto that module. Their
row Hermite elimination has 20 nonzero pivots, all equal to 1.
Consequently the full relation lattice is primitive of rank 111,
and the quotient is free of rank 105. This matches primitive b2.

The selected period vector v (row 53, 216 integral entries) annihilates
all 144 relations, so it defines an integral functional on the
actual primitive integral presentation, not only on its rationalization.
The independent exact Fourier check shows type (1,1).

The degree-one line splits the degree map on H2(S,Z): every integral
class is a sum of an integral degree-zero class and an integer
multiple of that line. By Poincare duality the full middle
intersection pairing is unimodular (the surface is simply connected
by the Lefschetz hyperplane theorem, so H2 is torsion-free).
On the rational primitive subspace the Fourier comparison with
the Pham pairing gives the unique primitive rational class with
functional v. Its pairing with that same line is -2. Therefore
it evaluates integrally on the entire integral lattice, hence
is itself integral by unimodularity. Its degree is zero by
primitivity. Its square is -234.

This is not an assumption that some 85 rational character vectors
form an integral basis. The explicit relation quotient, integral
functional and supplemental line are what certify integrality.
Lefschetz (1,1) now ensures an integral divisor class D, possibly a
formal difference of effective curves. No defining equations for
D itself are asserted.

## 2. Exact divisor quotient and compact class relation

Generate period rows of the explicit line and Aoki, diagonal, weighted
curves, including all coordinate permutations and diagonal translates.
Deduplicate rows up to sign, preserving curve descriptors and degree.
The first two families give 180 distinct signed rows, all four give
324. Both sets have rank 85. Integer row Hermite reduction, then
projection onto its 85 pivot coordinates, computes the index by the
determinant ratio against the saturated surface Fourier basis. The
saturated projected determinant is 1 in both calculations.

| Curve families | Rank | Index | Local quotient |
|---|---:|---:|---|
| Line + Aoki | 85 | 3^18 | (Z/3)^18 |
| All four | 85 | 3^6 | (Z/3)^6 |

No other primes occur; the modular rank deficits 18 and 6 equal
the valuation of the exact indices, excluding higher powers.
The target D has order exactly 3 in both quotients.

A search for a compact relation supplied 54 explicitly indexed
curves, integer coefficients of absolute value at most 7, sum
of absolute coefficients 127, and total numerator degree 6.
The exact period and degree replay gives

    3[D] = sum_i c_i [C_i] - h_S.

Here signs are incorporated in the signed curve coefficients
in divisor-compact-relation.json; h_S is the surface hyperplane
class. The relation holds in integral cohomology by primitive
periods plus degree. It is not a division theorem in the Chow
group, nor a claim that D is a single known curve. The operator
search uses SciPy MILP only to find a small witness; its mathematical
validity follows from exact integer replay, not numerical optimality.

## 3. Direct comparison on the chosen divisor

Let T be the cone correspondence in SINGLE_CONE_COMPLETION.md:
pull back along the projective bundle over S and then properly
push forward to X. For the chosen base embedding, the cone of
h_S has class h_X^2. Flat pullback and proper pushforward are
defined on integral cycle groups with their usual functorial
Betti class maps. Thus T(D) is *already an integral algebraic
cycle*, independent of any formula for periods.

Applying T to the cohomology relation gives

    3[T(D)] = sum_i c_i [Cone(C_i)] - h_X^2.

For each of the 54 terms, independently construct the cone's
complete-intersection factors and residue determinant in the
required permutation. Apply the actual root-of-unity phase
to the determinant coefficients for its translation, then
evaluate its exact fourfold periods and plane pairing. No
evaluation of T(D) from rational spanning is used in this
calculation. Each term agrees with the cone expression at all
7776 labels. This is 419904 exact period-entry comparisons,
plus the plane pairing computations.

The weighted sum has periods exactly 3 times the previously
predicted cone vector. Its plane pairing after subtracting h_X^2
is -3, hence T(D) has plane pairing -1. The 3125 affine periods
match the original cone-completion certificate hash; with the actual
plane pairing appended, the full 3126-entry integral row has SHA256
d64bcf20ffa942918afff5cd54facf2ab96b21eba13fa69d80a49a76bdd5b4bf. Cancelling 3 in a
torsion-free target of period evaluations is elementary; it
does not divide an algebraic cycle. The chosen divisor's
period comparison is now direct through its exact integral
cohomology relation. The broader rational-spanning argument
in SINGLE_CONE_COMPLETION.md is no longer needed for this step.

For coordinate-permutation action on period vectors, do not assume
a general sign-transforming integral group-ring generator under
all projective permutations (compare Looijenga Remark 2.3).
The signed permutation rule used in the certificates follows
instead from transforming the residue determinant and its
differential form: the sign is the coordinate determinant,
the exponent tuple permutes, and the gamma/root-difference
weights are symmetric. On the Hodge space it extends by
rational linearity from explicit complete-intersection cycles
already spanning this space. The action on cohomology of actual
algebraic cycles is integral independently of that comparison.

## 4. Derive the cone intersection identity

For degree m and primitive surface characters b=(b0,b1,b2,b3)
with sum zero mod m, define zeta=e^(2 pi i/m) and
d(t)=delta_(t,0)-delta_(t,1). In the chosen coordinates the
cone period function is

    C(v)(g0,g1,g2,g3,g4)
      = v(g0+1,g1+1,g2+1) d(g3-g4).

The degree-m case uses the analogous phase embedding. Let a
be a primitive fourfold character. Use the unnormalized
Fourier sum with negative exponents. Separate the last two
affine variables by writing g3=g4+t. Their sum vanishes unless
a3+a4=0 mod m. When a3=u and a4=-u, a5=b3,
the Fourier coefficient is

    C(v)^hat(a) = m zeta^(b0+b1+b2) (1-zeta^(-u)) v^hat(b).

Here u runs through 1,...,m-1. The coefficient for C(w) at
-a has the inverse phase and the conjugate factor. Their product
is m^2 (1-zeta^(-u))(1-zeta^u) v^hat(b) w^hat(-b).

The primitive Pham pairing formula in dimension n uses the
sign (-1)^(n(n+1)/2), normalization 1/m^(n+1), and denominator
product_j (1-zeta^(a_j)). In dimension four the denominator
contains exactly the two extra factors above, which cancel.
The dimension-four sign is +1; dimension two has sign -1.
The m^2 numerator cancels the extra m^2 in the normalization.
For every surface character b there are m-1 values of u, so

    <C(v), C(w)>_prim = -(m-1) <v,w>_prim.

This identity refers to primitive pairings; it is not a universal
formula for nonprimitive cycles with their degree contributions.
For m=6 and D^2=-234, the result is 1170. The exact bilinear
pairing engine independently verifies ten cases on D, a line,
an Aoki curve and a weighted curve, including the off-diagonal
pairings D.line=-2 -> 10 and D.Aoki=1 -> -5.

## 5. Qualifications and parallel validation

These additions directly address Muse's two objections under the
standard classical integral Pham, residue, Poincare duality,
Lefschetz (1,1) and cycle-class functoriality theorems. The
earlier full-rank arithmetic together with the integral cone
construction is a classical finite sextic proof candidate
for independent review. Lean geometric qualification remains
outstanding. HodgeConePairing.lean is an uncompiled conditional
finite-sum lemma only, not a geometric proof. No priority claim.

The independent degree scan counts Galois-stable primitive
fourfold Hodge characters and the subset paired by linear
planes. For degrees 3,4,5, the full linear-plane row matrix
also has a nonzero full-rank minor at the corresponding
degree prime, with determinant residues 2,1,1. This is
arithmetic validation of the reusable approach subject to
the appropriate general period comparison, not a new theorem.

Degree 7 is a further rational linear-span validation target;
degrees 8,9,10 have deficits 2580,2880,12120 respectively.
They require additional geometric cycles. Full-rank modular
certificates for these degrees remain open in this lab.
