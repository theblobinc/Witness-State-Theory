# Relative-charge reconstruction on actual isogenous elliptic fourfolds

2026-12-29. Extension of the relative-charge engine and the family in
`HODGE_ISOGENY_DEGREE_BARRIER.md`. This is a complete exact replay of
the **rational primitive middle Hodge space of this specific family**,
with a classical geometric identification; it is not a universal
support existence proof or a kernel-checked triangulation theorem.

## Geometric input and chain provenance

Choose a non-CM complex elliptic curve E = C/(Z + tau Z), Im(tau)>0.
For an integer ell >=2, let E' = C/((1/ell)Z + tau Z), and let
f:E->E' be the quotient induced by the identity on C. It is an
algebraic isogeny of degree ell (holomorphic maps between projective
elliptic curves are algebraic). For prime ell it has the arithmetic
minimality property discussed in the degree-barrier note. No explicit
polynomial equations for E' are computed by this particular replay.
One may take E to be the non-CM Legendre example from that note, so
the curves and isogeny can be taken over algebraic numbers.

Let A=E x E' and X=A x P1 x P1 with complex dimension 4. Give each
elliptic curve its real torus product CW structure (one vertex, two
1-cells, one 2-cell), each P1 its standard point/2-cell structure,
and use product cells. All integral cellular differentials vanish:
the torus is a product of circles with zero cellular boundary, and
the same is true for the spheres. For a coordinate product of full
elliptic/P1 factors and the chosen origins/basepoints, its CW cells
are an actual subcomplex of X, and the usual cellular relative
chain complex computes the homology of the geometric pair.

The ambient homology has basis (m,p), where m records the selected
torus 1-cells e1,e2,e3,e4 and p the selected two projective 2-cells U,V.
Its degree is |m|+2|p|. The Betti vector is
(1,4,8,12,14,12,8,4,1). X's H4 intersection matrix J is obtained
by complementing both masks, with the exterior-algebra permutation
sign on torus cells, i.e. Poincare duality for this product.
Integration of the polarization h=3a+3b+u+v (where a,b are the
elliptic point classes and u,v the projective point classes) on
homology is computed by cap/removing the corresponding pairs or
sphere factors, with the exterior signs. This is a classical cellular
model with identified algebraic supports, not arbitrary assigned
matrix data. The cohomology ring and cup/cap identities follow from
the Kunneth product and standard circle/sphere cup products.

## Actual algebraic support generators

Set F1=E x {0}, F2={0} x E'. Let G be the graph of f. The isogeny
on integral H1 maps e1 to ell*e3, e2 to e4. The algebraic automorphism
S(x,y)=(x,y+f(x)) of A sends F1 to G; its inverse subtracts f(x).
Extend by identity on the projective factors. Its integral action
on torus H1 is

    e1 -> e1+ell e3,   e2 -> e2+e4,   e3 -> e3,   e4 -> e4.

Higher actions are exterior powers; the code computes every minor
of the appropriate small size. For G times a projective P1, the
pair is isomorphic by S to a coordinate-subcomplex pair. Thus the
transported quotient complex computes the actual relative homology;
it is not an assertion that G itself is a subcomplex of the original
product cells. The checks verify S's H4 action is unimodular and
preserves J.

Name eight actual algebraic surfaces (using U,V also as names of
the projective factor fundamental cycles):

    C0=A x {pt} x {pt},
    C1=F1 x U, C2=F1 x V,
    C3=F2 x U, C4=F2 x V,
    C5={0} x {0} x U x V,
    C6=G x U, C7=G x V.

Omitted projective factors in C1--C4,C6,C7 are basepoints. The
coordinate union C0..C5 is literally a CW subcomplex. Its six
middle generators are independent.

## A nonambient residual, exact exclusion and reconstruction

The cycle delta=G-F1-ell F2 satisfies delta.F1=delta.F2=0 and
delta^2=-2 ell on A. See the earlier degree-barrier note.
Define the primitive class r=delta (u-v), whose Poincare dual is

    r_PD = C1-C2+ell C3-ell C4-C6+C7.

The code checks h cap r_PD=0 and r^2=4 ell>0. Every one of the
six coordinate supports pairs to zero; hence the relative
functional descends through the actual coordinate-union quotient.
That pair has H4(X,Y)=Q^8 and charge rank 8; the target's charge
does not vanish. For each of the graph supports separately, its
relative homology and charge both have rank 13, and pairing
with r is respectively -2 ell, +2 ell. The functional cannot
descend through either such relative map. These are actual
algebraic detectors, and exact support/reconstruction certificates.

The full union of all eight distinct irreducible algebraic surfaces
has H4 the sum of their fundamental-class groups: pairwise
intersections have complex dimension <=1, hence H3 and H4 of
the intersections vanish by algebraic triangulability and real
dimension <=2. Apply Mayer-Vietoris inductively (compatible
triangulation of this finite algebraic family, or its corresponding
closed subcomplexes). Thus the verified direct sum of top
homology images computes exactly the union's image in H4(X). This
does NOT compute its full H4(X,Y), since H3(Y)->H3(X) could have a
kernel. The output expressly leaves that relative rank null and
states charge rank =14-8=6. The target has zero charge for this union.

## Complete primitive rational reconstruction in this family

Since E and E' are isogenous non-CM elliptic curves, NS(A)_Q has
rank 3 by the standard decomposition into the two fiber classes
and Hom(E,E')_Q of rank 1 (equivalently the Hom description of
the cross (1,1) classes). See the cited intersection formula and
references in the degree-barrier note. By Kunneth, the rational
Hodge (2,2) group of X has rank

    1 + 2*3 + 1 = 8.

The eight surfaces above have independent integral homology columns;
therefore they span the full **rational Hodge** group of this
particular X, but not all H4. The program checks the cap matrix
restricted to these columns has rank 5, hence primitive rank 3.
A convenient integral orthogonal Q-basis of the primitive space is

    s1 = C1-C2-C3+C4,
    s2 = 2C0-3(C1+C2+C3+C4)+18C5,
    r_PD = C1-C2+ell C3-ell C4-C6+C7.

Its Gram matrix is exactly diag(4,108,4 ell); the code checks this
and all three reconstruction receipts using the WST support checker.
No claim is made that this basis is a saturated integral lattice.
The dimension computation uses the classical non-CM Hodge rank;
it is not a general numerical Hodge-type oracle.

## Reproduction

    python3 src/hodge_fourfold_relative_isogeny.py --json-out /tmp/fourfold-relative.json

The default six values ell=2,3,5,7,11,13 check 18 actual relative
pair controls (six coordinate-union exclusions and twelve graph
detectors), six full-union target reconstructions and eighteen
primitive basis reconstructions. The matrices are exact rational.
An alternative integer ell>=2 may be passed by --ell. Arithmetic
minimal isogeny degree is not inferred for composite ell. No
new theorem about arbitrary projective varieties, no proof of
universal producer existence, and no dependence on an unverified
general CAD or geometry oracle is claimed.

