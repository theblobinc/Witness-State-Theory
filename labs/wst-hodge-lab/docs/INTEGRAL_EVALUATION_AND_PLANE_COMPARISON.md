# Integral evaluation criterion and cross-matching plane comparison

2026-12-27. This is a classical derivation and exact computational comparison,
with a separate unqualified Lean proof draft. No unconditional sextic theorem.

## 1. Integral evaluation without a perfection assumption

Write the segment of an integral chain complex as
`A --b--> B --d--> C`, with d b = 0. Assume an integral linear map
s:C→B with d s d = d. Define p(x)=x−s(d x). Then d p=0, and p restricts
to the identity on ker d.

* Any functional F on H=ker(d)/im(b) extends to B by F([p(x)]).
  It vanishes on im(b) because p(b(y))=b(y).
* If a cochain f vanishes on ker d, then f(p(x))=0, so
  f(x)=f(s(d x)). Thus f=(f∘s)∘d is an actual integral coboundary.

These give surjectivity and injectivity, respectively, of cocycle-modulo-
coboundary evaluation into the integral dual of H. Neither a perfect
pairing nor an assumed UCT isomorphism is used in this argument.

For the genuine singular chains of a smooth complex sextic fourfold,
classical integral weak Lefschetz gives H_3(X,Z)=H_3(P^5,Z)=0
(Huybrechts, *The geometry of cubic hypersurfaces*, §1.1(ii),
https://www.math.uni-bonn.de/people/huybrech/Notes.pdf, which states the
general smooth ample hypersurface theorem). Smoothness here follows from
the nonvanishing projective gradient 6x_i^5. All singular chain groups
are free abelian. Since H_3=0, B_3=im d_4=ker d_3. The quotient C_3/B_3
is im d_3, a subgroup of the free abelian C_2, hence free abelian
(including in infinite rank). Therefore the surjection C_3→im d_3
splits, giving a retraction r:C_3→B_3. As B_3 itself is free,
C_4→B_3 also splits via t:B_3→C_4. Set s=t r. Then d_4 s d_4=d_4
integrally.

This reduces the concrete UCT identification to formalization of weak
Lefschetz in homology, free abelian subgroups/splittings, and the actual
singular chain quotient comparison. The draft
`lean/drafts/HodgeIntegralEvaluationCriterion.lean` defines the projection
and proves the extension/coboundary identities at an explicit split-map
premise. It is unqualified; it neither proves Lefschetz nor supplies s
for the Fermat complex.

## 2. Actual linear planes across distinct matchings

Use a primitive twelfth root mu and a matching M of {0,...,5} with
three pairs (i,j), and let eta=mu^(2t+1). Plane equations are
x_i=eta x_j. The 15 matchings and 216 phase triples give 3240 planes.

Put two sets of equations in a graph with edges labelled by powers
of mu (opposite orientation negates the exponent). In each connected
component, propagation of the exponents assigns relative phases.
If a closed walk has nonzero exponent mod 12, all coordinates in
that component must vanish. Otherwise one independent coordinate is
free. Hence k consistent components give the linear projective
intersection P^(k−1), or the empty scheme if k=0. This calculation
uses the defining equations only, not the residue model. The
intersection is reduced, and the intersection of tangent planes is
the tangent space of the common linear projective subspace.

For k≥1 write Y=P^(k−1) and m=k−1. The clean excess bundle has
K-class TX|Y − TP|Y − TQ|Y + TY, so its total Chern class is
(1+h)^k/(1+6h), by Euler and hypersurface normal sequences.
The integral of its component of degree m gives the actual
intersection number (1−(−5)^k)/6. For k=0 the empty intersection is
zero, the same formula. This uses the classical excess-intersection
theorem (also used in LINEAR_PLANE_VERTICAL_SLICE.md).

## 3. Independent residue numerator comparison

For a single pair write L=u−eta v and
G=Σ_{j=0}^5 u^(5−j)(eta v)^j, so LG=u^6+v^6.
A direct derivative calculation gives

    det ∂(L,G)/∂(u,v) = 6 Σ_{r=0}^4 eta^(r+1) u^(4−r) v^r.

For the entire plane multiply the three factors and the permutation
sign of the flattened matching. The result is a 125-term polynomial
with coefficients 6^3 times signed twelfth roots. The code independently
constructs it from the defining phase triple; the base polynomial agrees
exactly with cycle_certificates.residue("linear").

For a pair of planes, multiply complementary exponents (each coordinate
sums to 4). If S is the resulting signed root sum with 6^6 removed,
the classical residue normalization predicts primitive product −S/6
and actual product (1−S)/6. Reduction in Z[mu] uses mu^4=mu^2−1, with
no floating-point approximation.

All 3240 relative pairings against a fixed base plane agree:

| Actual intersection | Count |
|---:|---:|
| 21 | 1 |
| −4 | 51 |
| 1 | 723 |
| 0 | 2465 |

Every ordered pair is covered by symmetry: the permutation and sixth-root
diagonal group acts transitively on the planes. The geometric product
is invariant under this action. For the residue numerator the two
permutation signs cancel and phase factors for complementary exponent
vectors cancel, since the sum of the corresponding character labels
is 6 in every coordinate. Thus 10,497,600 ordered pairs are covered,
not separately evaluated. This gives a cross-matching Gram comparison
for the entire linear family, including mixed matching intersections.

The comparison validates the relative Gram normalization for this family,
but it does NOT identify individual signed Pham periods: a difference
in cohomology coordinates preserving the Gram matrix could escape a
Gram-only test. The integral Pham/residue comparison and geometric
binding of the full signed matrix entries remain outstanding.

## Reproduction

    python src/plane_cross_matching.py /tmp/plane-cross-matching.json
    PYTHONPATH=src python -m unittest discover -s tests -p test_plane_cross_matching.py

Three tests passed. The compact certificate records the full relative
table hash, per-matching counts, and scope. No large matrix is published.
