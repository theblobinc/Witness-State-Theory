# Linear-plane vertical slice without residue input

27 December 2026. This is a classical geometric proof with explicit finite
arithmetic, not a kernel-checked construction of Chow or singular cohomology.

## 1. Actual cycles and automorphisms

Let X be the smooth sextic in P^5 over C, let μ be a primitive twelfth root
and z=μ². Fix a perfect matching of the six indices, e.g. (0,1),(2,3),(4,5).
For t in (Z/6)^3 define the plane P_t by
x_(2i)=μ z^(t_i) x_(2i+1), i=0,1,2. The three independent homogeneous
linear equations cut out a reduced P². Each pair of sixth powers cancels;
hence P_t lies in X. Smoothness of X follows from the gradient 6x_i^5,
which has no projective common zero. The plane is smooth, pure codimension
two, multiplicity one. Its homogeneous coordinate ring is a polynomial
ring in the three free coordinates. These are genuine integral cycles.
The algebraic diagonal automorphism group acts on them by phase translation.

On actual singular cohomology, use the Poincaré dual of the fundamental
class of P_t, with its complex orientation, or equivalently its classical
Chow cycle class. For a diagonal automorphism g, the pushforward sends
[P_t] to [gP_t]. Cup product is preserved since the automorphism preserves
the oriented fundamental class of X. This defines the action on these
actual classes, not a supplied residue-coordinate representation.

## 2. Exact clean intersection

Two planes for the same matching have k common phases. On a differing
pair, both coordinates must vanish. Their intersection is empty for k=0
and is a reduced P^(k−1) otherwise. Their tangent intersection equals the
tangent space of the common linear subspace, so the intersection is clean.

For Y=P^m, m=k−1, the excess bundle in X has rank m. Its K-class is
TX|Y − TP_t|Y − TP_s|Y + TY. The Euler sequence and hypersurface normal
sequence give total Chern class (1+h)^(m+1)/(1+6h). The excess intersection
formula integrates its degree-m component. Thus for k=0,1,2,3 the
intersection numbers are respectively 0,1,−4,21, i.e.
(1−(−5)^k)/6. This also independently agrees with Villaflor Loyola,
[Corollary 8.3](https://arxiv.org/pdf/1812.03964), which proves the
linear-cycle intersection formula by residue theory. The derivation here
uses the classical excess intersection theorem instead.

In particular [P]^2=21, [P]·h²=1, h⁴=6, and the primitive projection
has square 125/6. No division of an algebraic cycle is used in the integral
primitive combinations below.

## 3. Explicit projector and nonvanishing

Let A=(Z/6)^3, G(t,s)=[P_t]·[P_s]. The circulant kernel is
(1−∏_i q(t_i−s_i))/6, where q(0)=−5 and q(r)=1 otherwise.
Its one-dimensional Fourier transform is 0 at frequency zero and −6
at each nonzero frequency. Tensoring the three finite sums shows that G
has eigenvalue 36 on the trivial frequency and the 125 frequencies with
all three coordinates nonzero; it is 0 elsewhere. The primitive Gram
subtracts the constant matrix 1/6, leaving precisely the 125 nonzero
eigenvalues 36.

For f in {1,...,5}³ write z^(f·t)=u_t+v_t z with integers u_t,v_t.
The formal integral cycles U=Σu_t P_t and V=Σv_t P_t both have degree zero
because the nontrivial character sums vanish. They come from the actual
diagonal orbit; in C-coefficients their span equals the joint span of
Σ z^(f·t)P_t and its conjugate. If f=−f then V=0 and U²=7776.
Otherwise their Gram block is

    [ 5184  -2592 ]
    [ -2592  5184 ]

which has determinant 20,155,392 > 0. This numerical equality with the
separate annihilator is not used in the proof. Pairing with actual
cycles proves nonzero in actual cohomology. Distinct inverse-character
orbits are orthogonal: if gx=αx, gy=βy then invariance gives
(αβ−1)〈x,y〉=0. Distinct inverse pairs have an element with αβ≠1.
Consequently the 63 blocks (one self-inverse, 62 rank-two) certify 125
independent integral primitive algebraic classes on the one matching.
Together with h² they give 126 rationally independent classes. Hodge–Riemann
positivity on primitive (2,2) implies that zero directions in this orbit
Gram are actual zero primitive classes.

## 4. All matchings

For a matching ((i,j),...), the diagonal eigenlabel has a_i=f, a_j=−f
(mod 6), up to simultaneous inversion depending on the pushforward
convention. The inverse pair is independent of this sign. Generate all 15
matchings; the union of these supports contains 1,001 labels, or 501 inverse
blocks. Choose an actual matching for each inverse pair. The preceding
orthogonality argument applies also across different matchings. Hence the
selected **1,001 primitive integral plane combinations are linearly
independent**, using only actual plane geometry and intersection theory.
This is a lower bound without residue theory. With the classical
one-dimensional character-space identification (Looijenga §2, Griffiths
description), it is the exact linear-plane primitive span. It does not
supply the remaining 750 primitive Hodge directions.

The computation checks both quadratic coordinates of all 216 Fourier
eigen-equations and all 15,625 Gram entries of the chosen 125-column
single-orbit basis. Matching enumeration is exact. Run

    python src/linear_plane_vertical_slice.py /tmp/linear-plane.json
    python -m unittest discover -s tests -p test_linear_plane_vertical_slice.py

Compare to witnesses/linear-plane-vertical-slice.json. NumPy is used only
for bounded integer arithmetic here: input entries and sums are small
enough for int64. The closed-form Fourier reasoning is independent of
the matrix multiplication implementation.

## 5. Formalization boundary

HodgeLinearPlaneSlice.lean drafts the actual split surjective homogeneous
polynomial map, its descent through the sextic equation, invariant-pairing
orthogonality and nonzero-pairing implication. It has not yet compiled.
The classical derivation supplies the genuine projective plane, actual
cycle class, automorphism and intersection pairing for this family;
Lean still needs Proj/closed immersion, fundamental class, cup-product
compatibility and the excess theorem. It is not a zero-premise Lean
vertical slice or a proof of the full integral sextic claim.
