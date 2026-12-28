# Explicit base-field two-covering and divisor construction route

2026-12-28. Companion to KALMAR_JACOBIAN_CONSTANT_GAUGE.md,
KALMAR_RDP_AND_TRANSLATED_GRAPH_FRONTIER.md and
KALMAR_ARITHMETIC_SECTION_AND_SPLITTING_OBSTRUCTIONS.md.
The construction is a classical binary-quartic two-covering brought
into our exact Kalmár normalization. It is not a Fermat correspondence.

## 1. Collaborator audit and original map

The uploaded kalmar_bridge_descent_audit.zip (SHA256
e92632ce61d185135bb338fd2e3a033902ed464d1b863ef9a8b886e6c0494031)
passes its five unit tests and structural self-test. Its actual report2
I,J comparison passes. Its original map specification was blank.
It assumes the infinity-point extension s^2=a4, different from the
root extension used in the earlier explicit map. We supplied a new
explicit infinity-point map and ran the collaborator's quotient-field
checker with its inverse.

Let K=Q(x) and F=a*y^4+b*y^3+c*y^2+d*y+e, a=s^2 nonzero.
Put X=2*s*w+2*a*y^2+b*y, Y=-((4*a*y+b)*w+s*F_y).
Define U=9X+3c, V=27Y. With I,J the usual binary quartic invariants,
V^2=U^3-27IU-27J and dU/V=-(1/3)dy/w. The inverse on a dense open
recovers X=U/9-c/3, Y=V/27, y=(4sY-B)/(2A) and
w=(X-2a*y^2-b*y)/(2s), with A=b^2-4ac-4aX, B=-2bX-4ad.
This is a birational map over K(s), hence an isomorphism of smooth
projective curves. The infinity point P+ on the positive sheet
maps to the Weierstrass origin. The other point P- maps to

    T_U=9b^2/(4a)-6c,
    T_V=27s*(d-bc/(2a)+b^3/(8a^2)).

Expansion at infinity and universal polynomial identities verify
this expression and that T lies on E, with sigma(T)=-T.
The nontrivial Galois action s->-s changes U by -36sw and V by
54sF_y; the collaborator checker confirms that both coordinates
fail descent, while the equation, differential and inverse pass.
The field-extension map cannot simply be labeled a K-isomorphism.

## 2. Add the conjugate: descent without a section

Let phi_s and phi_{-s} be the two maps C->E over K(s).
They pull back the holomorphic differential by the same nonzero
constant -1/3. Since morphisms of elliptic curves after choice of
origins are translates of homomorphisms, in characteristic zero
their difference is a translation. Evaluate at P-: phi_{-s}=phi_s-T.
Their sum is [2]phi_s-T. It is Galois invariant. More explicitly
its chord slope is -3F_y/(2w), giving

    U0=(9F_y^2-12F*F_yy)/(4F),
    V0=(27F_y^3-54F*F_y*F_yy+36F^2*F_yyy)/(8w^3).

The formulas contain no s. They are defined over K on F != 0,
and extend to a morphism of the smooth projective generic fibers
because C is a smooth complete curve and E proper.
The map has degree four: geometrically it is multiplication by
two composed with an isomorphism and a translation. It is the
classical two-covering of a binary quartic, in this normalization
(see T. Fisher, *The invariants of a genus one curve*, and
*Finding rational points on elliptic curves using 6-descent and
12-descent*, Prop. 5.1,
https://www.dpmms.cam.ac.uk/~taf1000/papers/6and12-JALG.pdf).
The exact normalization here is independently derived, not copied
from that proposition.

Write N=9F_y^2-12F F_yy, M=27F_y^3-54F F_y F_yy+36F^2 F_yyy.
The universal checked polynomial identities are

    M^2-N^3+432 I N F^2+1728 J F^3=0,
    3(N_y F-N F_y)+M=0.

Together with w^2=F they give the target equation and
dU0/V0=-(2/3)dy/w. The universal checks also verify the chord
addition identities, the inverse formulas, and T's equation.
All 18 pencils (nine surfaces, both projections) independently pass
the denominator-cleared identities after substituting their actual
coefficient tables. The collaborator's general-purpose quotient
run for the larger descended formulas was interrupted for symbolic
cost; our exact polynomial verification replaces that execution,
not its result. The collaborator checker did complete for the
non-descended infinity map.

## 3. Minimality over the indicated rational function field

All 18 Jacobian j-invariants are nonconstant by exact polynomial
differentiation, so their geometric endomorphism rings are Z
(characteristic zero CM j-invariants are algebraic constants).
The earlier rational local-fiber obstruction was independently
replayed on 16 of the 18 pencils. It gives period=index=2 over
Q(base) for those 16, including both projections of (2,3).
For any nonconstant K-map C->E, choose a geometric origin of C
and identify the two curves. Such a map equals multiplication by
an integer n != 0 followed by translation. Its degree is n^2,
and descent implies n annihilates the Weil-Chatelet class [C]:
this follows by applying the Galois action to the translated
homomorphism and taking the associated coboundary. Thus n is
even where [C] has order two. The explicit degree-four map attains
the minimum. For the other two pencils there is a degree-four
map but the minimum (1 or 4) is not established. This uses standard
torsor theory, not a Lean proof.
Nonsquareness of a4 alone is never used to conclude no section.

## 4. Surface geometry and Mordell-Weil route

For each of the 18 Jacobians the invariant discriminant is
squarefree of degree 24 (nonzero leading coefficient), I,J of
degrees at most 8,12. At every simple discriminant root, I is
nonzero, since I=J=0 would make the order at least two. Hence the
Weierstrass model is minimal there and the singular fibers are
I1, with no singular fiber at infinity after line-bundle scaling.
The Jacobian elliptic surface over P1 has line bundle O(2), section,
no multiple fibers, and trivial canonical bundle and H^1(O)=0;
it is a K3.

The rational degree-four map of surfaces, over Q, is dominant
because it preserves the base and has degree four on a generic
fiber. Its graph closure is an explicit algebraic correspondence.
It pulls back the holomorphic two-form
dx wedge dU/V to -(2/3) dx wedge dy/w. The nonzero rational Hodge
morphism on transcendental H^2 can be defined using a resolution of
the graph. For smooth projective complex K3s the transcendental
rational Hodge structures are simple: a nontrivial proper Hodge
substructure or its polarized complement with no (2,0) part would
be rational of type (1,1), hence algebraic by Lefschetz (1,1),
contrary to the orthogonal complement of NS. Therefore the induced
map of transcendental structures is an isomorphism. In particular
the two K3s have equal geometric Picard numbers. Shioda-Tate now
gives rank E(Qbar(base))=rho(S)-2 because all 24 singular fibers are
irreducible and the Jacobian has a section.

| Surface | Upper bound on geometric MW rank, either projection |
|---|---:|
| (2,3) | 6 |
| (2,5) | 12 |
| (2,7) | 12 |
| (2,11) | 10 |
| (2,19) | 10 |
| (3,7) | 12 |
| (3,19) | 8 |
| (5,7) | 12 |
| (5,11) | 12 |

This provides a constructive divisor target distinct from the
previous direct splitting-graph searches. On C the involution
w->-w sends U0->U0 and V0->-V0; the map intertwines that involution
with negation on E. Given a non-torsion section P of E over a number
field's function field, let D_P and D_{-P} be closures of the
degree-four pullback divisors on S. Their difference is
anti-invariant. On the generic fiber its class in Pic^0 is [4]P:
the class of P-(-P) is [2]P and the pullback of multiplication by
2 on an elliptic Picard variety is multiplication by 2 (translation
acts trivially on Pic^0). Hence that restriction is not torsion,
and the class on S is nonzero in NS, since Pic^0(S)=0.
This would be an explicit higher-degree multisection construction
as soon as a non-torsion Jacobian section is found. No such section
has been found in this checkpoint. The constructed surface
correspondence is to the Jacobian only, not to a Fermat fourfold.

## Replay

From lab root:

    python src/kalmar_quartic_descent_correspondence.py --local results/kalmar-local-section-obstruction.json --prior-dir results --json-out /tmp/descent.json

The receipt hashes the earlier Picard and local witness inputs.
The collaborator review receipt records the archive hash, actual
map specification and the completed external audit. The next
step is explicit non-torsion sections over number fields, their
pullbacks and intersection pairing, and eventually a separate
nonzero projected correspondence to Fermat seeds 70,110,114,168.
