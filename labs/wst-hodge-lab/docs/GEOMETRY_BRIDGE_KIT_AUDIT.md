# Geometry Bridge Kit (2): review and primitive Segre support

Source: collaborator-supplied HodgeGeometryBridgeKit(2).zip, received 2026-12-29.
The kit is an example-level geometric workbench, not a universal Hodge proof.
The earlier canonical exclusion draft is retained unchanged: the kit's older
copy uses a vacuous rational square-root-of-five hypothesis and omits our union
gap and sextic margin additions. The kit pathfinder is not a drop-in replacement
for the WST pathfinder: its CLI and semantics differ. Its figures use fixture
data and are not new live WST computations.

## Exact replay

The kit's non-Fermat sextic has three binary blocks
\(B_\lambda(u,v)=u^6+v^6+\lambda(v-iu)u^5\), for \(\lambda=1,2,3\).
The plane \(P\) is defined by \(v_j=iu_j\) for all three pairs. Replaying its
script independently gives nonzero resultants
-189749+186624i, 1712896+1772928i, 12465171+559872i, hence smoothness by the
binary critical-point argument. Its exact partial-trace sample has norm
squares 12, 7 and 84. The classical normal bundle computation yields
\([P]^2=21\) and its primitive square is \(125/6\).

## New exact support construction

Take the two linear sections \(v_1=iu_1, v_2=iu_2\). The residual equation is
\(B_1(u_0,v_0)=0\), yielding a reduced degree-six surface \(S\) containing
\(P\). Over C, it is the union of six projective planes; squarefreeness and
the absence of a root at infinity are checked over Q(i). By standard
intersection theory, \([S]=h^2\). The rational primitive cycle
\(p=[P]-[S]/6\) has \(p\cdot h^2=0\) and \(p^2=125/6\).

In the 6-by-2 Segre coordinates \(z_{i,a}\) of P11, impose all 15 rank-one
minors, four linear equations \(z_{3,a}=iz_{2,a}, z_{5,a}=iz_{4,a}\),
and two sextic column equations \(B_1(z_{0,a},z_{1,a})=0\).
On each of the 12 nonzero-coordinate charts the rank-one equations give
the explicit inverse \(z_{k,l}=z_{k,a}z_{i,l}/z_{i,a}\).
Thus these equations cut out exactly Segre(S x P1) as a projective set.
The two additional linear equations \(z_{1,a}=iz_{0,a}\) cut out Segre(P x P1).
All equations and chart identities are checked exactly in
`kit_sextic_primitive_segre.py`.

The OMA SmallSupport predicate in the supplied statement is ProjAlg plus
five avoiding hyperplanes for k=4 (not merely a numeric dimension label).
Here the five explicit forms are the coefficients of
\((u_0+v_0t+u_1t^2+u_2t^3)(w_0+w_1t)\).
They are linear in the Segre coordinates and cannot all vanish on the support
because both factor polynomials are nonzero over C. This meets the classical
SmallSupport avoidance argument directly and the product support dimension 3
is below the test bound 4. The equations are defined over Q(i); decomposition
into six individual planes may require a larger splitting field.
The classical product pairing of \(p\times[P^1]\) with the primitive
class and normalized line class is 125/6. This is one specific nonzero
primitive pairing, not the arbitrary target Hodge-class detector.

## Formal interfaces and limits

The kit's SegrePartialTraceBridge definitions agree with the supplied OMA
statement's full complex matrix HSpace and projector denominator. Explicit
global continuous partial traces are valid on all matrices; they recover
the factors on pure normalized Segre projectors. The proof candidate needs
kernel replay in the pinned OMA/Mathlib environment. The other candidate modules
are preserved separately, with the out-of-namespace print-axioms references
qualified in HodgeGeometricBridge. HodgeKitSegreAvoidance is a new candidate
for the coefficient nonvanishing sublemma. No uncompiled file counts as a
Lean proof. The abstract ForwardOMAGeometricBridge structure has unconstrained
proposition fields, so its construction/extraction does not certify actual
geometry or supply an actual H1 witness.

The remaining universal obligations include the map from an actual source to the
specified target, a supported singular chain, boundary-zero verification,
cycle-class compatibility, exact Alexander–Whitney evaluation for the specified
cocycle, and the arbitrary rational Hodge-class detector. None is closed merely
by these example-level equations or the fixture visualizer.
