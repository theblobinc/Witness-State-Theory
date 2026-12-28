# Codimension-indexed Fermat transfer and complementary-pair cancellation

## New checked interfaces

`FermatGeometricCancellation.lean` uses modules of rational cycles and
cohomology in a specified dimension and codimension, with their cycle-class
map. A transfer has both a linear map on cycles and one on cohomology, and
a commuting class square. Composition, scalar normalization, and passage
of realized classes through transfers are proved, rather than postulated.

For a center of dimension d and codimension r, the codimension-two blowup
has exceptional divisor E of dimension d+1 and ambient dimension d+2.
The four typed maps on cycles and cohomology are:

    p^*: center CH^r -> E CH^r
    i_*: E CH^r -> blowup CH^{r+1}
    i^*: blowup CH^{r+1} -> E CH^{r+1}
    p_*: E CH^{r+1} -> center CH^r

Multiplication by the relative hyperplane class xi maps E CH^r to E
CH^{r+1}. In the exceptional geometry the normal line bundle is
O_E(-1), so self-intersection says i^* i_* = -xi; projective-bundle
fiber integration says p_*(xi p^* h)=h. These **geometric identities
are inputs**. From them Lean derives the exceptional retraction

    (-p_* i^*) (i_* p^*) = id

on cohomology and defines the same composable, signed map on rational
cycles. If a realized class on the join pulls back under the resolved
Fermat map to n times the exceptional image of the desired class, with
n nonzero, the explicit inverse cycle is

    -(1/n) p_* i^* resolvedPull(cycle).

This requires the stated character-space/trace identity on that orbit.
For an actual geometric quotient with pull-push equal to the sum of
all deck action maps, `quotient_trace_fixed` proves that the trace on
a deck-fixed class is the degree. It does not assume every generically
finite map has a deck group or that all joined eigenspaces are fixed.

## Complementary two-entry factor

The split zero-dimensional Fermat scheme X_m^0 consists of m points.
For x^m+y^m=0, take y=1, x=zeta_(2m) zeta_m^j. In characteristic
zero these points are distinct. The product with a smooth projective
variety is a disjoint union after splitting; its cycles and cohomology
are the product of m copies of the original module. Restriction to one
component is an actual cycle map and preserves dimension/codimension.
The field Q(zeta_(2m)) is an explicit splitting field (not claimed
minimal). At m=114 this is Q(zeta_228). This determines the field of
the zero-dimensional operation, not of the unknown support cycles.

A vector in a character line of H^0(X_m^0) has coordinates proportional
to zeta_m^{aj}; at the chosen identity point j=0 the normalized
Fourier vector has value 1. The finite linear algebra lemma
`fourier_identity_evaluation` proves simultaneous evaluation of
every summand at j=0 gives its original coefficient vector. There is
no division by a potentially zero period and no cancellation of
components in distinct eigenspaces. The theorem
`complete_pair_cancel` combines the resolved pullback, exceptional
retraction and finite point restriction to construct a cycle
realizing the contracted class. It does not make the character-space
identification by itself: that and the nonzero orbit trace are
separate geometric obligations for each use of Shioda--Katsura.

Lengths are recorded explicitly: a length 2r+2 word represents a
middle class of codimension r in dimension 2r; joining lengths
2r+2 and 2s+2 gives codimension r+s+1; deleting a complementary pair
lowers both the Fermat dimension by 2 and codimension by 1.

## Degree-114 replay

`Fermat114SeedBridges.lean` checks all five literal permutations
(the length-ten carrier, three frontier seeds, and rho), all Hodge
words and every unit and pair bound, using a generic many-surface
join/many-pair deletion lemma. In particular, its pure arithmetic
inputs are not selected by a trusted optimizer. The abstract orbit
realization rules in that file remain assumptions: an application
must instantiate them with geometric correspondences such as the
codimension-indexed construction above, algebraic surface classes,
and the appropriate Galois and permutation action. It is not a proof
of the general Hodge conjecture, and no explicit equations of the
non-effective CM support divisors are provided.
