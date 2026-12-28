# Explicit incidence equations for degree-114 zero gluing and deletion

The previous proof uses the Shioda--Katsura resolved rational map. Here
we extract homogeneous equations of its **exceptional correspondence
support**, and the point-specialized transpose used for pair deletion.
These are explicit cycles even though the exceptional input beta cycle
and non-linear surface divisor representatives are still not given by
coordinates.

Let X^a be the degree-m Fermat hypersurface of dimension a, m=114.
For a,b>=0 let B=X^a x X^b and T=X^{a+b+2}. Write x=(x_0,...,x_(a+1)),
y=(y_0,...,y_(b+1)), z=(z_0,...,z_(a+b+3)). Let J_{a,b} be the closed
subvariety of B x T cut out by the three Fermat equations and

    x_i z_j - x_j z_i = 0        (0<=i<j<=a+1),
    y_i z_(a+2+j) - y_j z_(a+2+i)=0 (0<=i<j<=b+1).

Since x,y are nonzero projective vectors, all minors hold exactly when
z has blocks proportional to x,y, allowing one of the two blocks
to vanish. The nonzero overall z condition yields a P^1 bundle over B,
the projectivization of the sum of the two tautological line bundles.
Both blocks have vanishing Fermat sum of powers, so the target Fermat
equation is automatic on the incidence locus. J is smooth over Q
(of dimension a+b+1) and its embedding in the product is the relative
linear projectivization of that subbundle; no extra components at
one-block-zero loci. Its codimension in B x T is a+b+1.
It defines an algebraic correspondence of cohomological degree +2.

## Relate to the resolved map and normalization

The rational Shioda--Katsura map starts with M'=X^(a+1) x X^(b+1),
with last coordinates xl,yl. Locally choose affine charts x_i=y_j=1.
Its base ideal is (xl,yl) and the blow-up W is
    xl*V-yl*U=0  in M' x P^1_{[U:V]}.
For eta^m=-1 the resolved morphism f:W->T is
    z=[V*x_0:...:V*x_(a+1):eta*U*y_0:...:eta*U*y_(b+1)].
The target Fermat expression reduces to (U*yl)^m-(V*xl)^m,
divisible by the Rees relation. On the exceptional divisor E
(xl=yl=0), z runs along the full incidence line. Multiplication of U by
eta is a fiberwise automorphism; as a subvariety of B x T the image
of E by (p,f|_E) is precisely J (indeed an isomorphism), and its graph
cycle descends to Q even if the original f is defined over Q(eta).
Writing j:E->W and p:E->B, the action J_*=f_* j_* p^* follows from
push-pull and the graph correspondence formula.

The ordinary transpose acts as J^t_* = p_* j^* f^*. This is **not**
itself the inverse to J. For the exceptional b=0 eigenspace where
f^*f_*=m id (the rank-one line argument and f_*f^*=m id),
j^*j_*=-h with h=c1(O_E(1)), p_*(h)=1. Consequently

    -(1/m) J^t_* J_* = id

on that input character line. Equivalently the inverse transfer
from the target line is I=-(1/m) p_* j^* f^*. This normalizes
the trace exactly and agrees with the independently audited
blow-up argument. The unnormalized -J^t_* is also nonzero
on that line but scales by m. No identity on the entire Chow
group or all cohomology is asserted.

For complementary pair deletion put b=0. The second factor X^0
is the finite scheme y_0^m+y_1^m=0, reduced in characteristic zero.
Fix y=(eta:1) with eta primitive 228th root of unity. Restrict J to
that point: drop the y variables and replace the second block minors
by z_(a+2)-eta*z_(a+3)=0. This gives a smooth P^1-bundle J_eta over X^a,
explicit homogeneous equations over Q(eta). Its normalized negative
transpose -(1/m) J_eta^t acts by inverse exceptional transfer followed
by restriction to that point. For pair cancellation on arbitrary
cycles, choose a point with nonzero projection (at least one by
the finite Kunneth component and primitive character-line argument).
All 114 possible points have coordinates in Q(eta); the normalized
trace inverse before restriction is always the stated -(1/m) factor.
The choice of point for a final unknown cycle is not computed here.

## Explicit degree-114 chain

The four-curve route uses J_{1,1}, J_{4,1}, J_{7,1} (times the identity
on the untouched curve factors as appropriate), leading to X^10.
The added S_d(a) surface words use J_{10,2}, then J_{14,2}, then
J_{18,2} as needed. This gives X^14, X^18 and X^22, and transpose
point-restricted incidences reduce dimension by two per cancellation:
X^14 -> X^12 -> X^10 -> X^8 for the carrier,
or X^18 -> ... -> X^4 and X^22 -> ... -> X^4 for the actual seeds.
The generated receipt lists all homogeneous minors of these joins and
deletions.

These are genuine geometric correspondence equations, not only abstract
linear maps. They do NOT by themselves supply the initial codimension-two
cycle on the curve product or the supplemental non-linear Fermat
surface divisor equations. Nonvanishing of the appropriate projected
images uses the Shioda--Katsura character and trace argument, not
only verification of the polynomial identities in the replay.
The effective Jacobi-field result deals separately with descent of
the resulting projected classes, not the field of each intermediate
graph or individual component.

Primary reference: Shioda--Katsura, On Fermat varieties, Tohoku
Math. J. 31 (1979), 97-115, https://doi.org/10.2748/tmj/1178229881.
Replay: python3 src/fermat_114_transfer_equations.py
