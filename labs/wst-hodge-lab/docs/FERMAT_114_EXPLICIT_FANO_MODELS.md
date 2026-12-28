# Explicit degree-114 Fano models and involution divisors

2026-12-28. Follow-up to FERMAT_114_CARRIER_GEOMETRIC_AUDIT.md.
The arithmetic replay is src/fermat_114_fano_models.py, with
witnesses/fermat-114-fano-models.json. No numerical optimization
is trusted. All multipliers, barycentric constraints, supporting
normals, lattice indices and the indicated Groebner calculation
are exact; the geometric interpretation invokes Batyrev
(arXiv:2307.16306, Theorem 5.3 and Corollary 5.5).
No further degree census was launched.

## 1. Exact minimum multipliers

For each Newton simplex P, maximize t over barycentric lambda >=0,
sum lambda=1, subject to k dot lambda >=t for every nonzero integral
normal vector k of minimum 0 satisfying k dot v ==0 mod 114.
Then mu(P)=1/t_max. At a candidate with positive lambda, any
k_i>floor(t/lambda_i) makes the inequality strict; hence it is
enough to check a finite rectangular box to certify feasibility.
The script enumerates every normal in each such box using rational
arithmetic. A positive dual linear combination certifies optimality.

For A=(39,57,63,80,103), t=4/5 and mu=5/4. The four normals

    (0,2,0,0,0), (1,0,1,3,0), (1,0,3,0,0), (2,0,0,1,4)

with respective weights (2,1,1,1)/5 give the constant vector
(4/5,...,4/5). Equality forces all four inequalities tight and
the optimum is exactly the segment

    lambda=(7/20-9z/4,2/5,3/20+3z/4,1/10+z/2,z),
    11/285 <= z <= 7/57.

The two bounding normals are (0,0,1,1,13) and (7,0,0,1,1);
both endpoints are exhaustively verified feasible. Thus the
Fine interior of mu P is one-dimensional, and its common
support consists exactly of the above four normals.

For B=(1,25,43,57,102), t=24/25 and mu=25/24. The five
normals in the earlier Farkas proof, weighted (1,12,2,3,7)/25,
give the constant vector (24/25,...,24/25); equality forces
the unique verified point

    lambda=(241/1425,211/1425,217/1425,12/25,24/475).

The common support has exactly five normals. Both optima
therefore sharpen the earlier empty Fine-interior certificates.

## 2. A: explicit degree-two del Pezzo fibration

In the original quotient lattice M_A=114 Z^4+Z A', the line
direction has primitive vector d=(-18,0,6,4). It belongs to
M_A since d=20 A'+114(-7,-10,-11,-14). It is primitive
because the dual functional n=(-5,-1,4,0)/114 pairs to 1
with d, and pairs integrally with M_A. The toric base character is

    q=x1^-18*x3^6*x4^4
     =t_A^20*z1^-7*z2^-10*z3^-11*z4^-14.

The difference of endpoints of F(mu P) is 3d/2. The quotient
lattice M_A/Zd has rank three, and its dual (scaled by 114)
has integral parametrization
(s,2t,s+2u,3(s-u)). Indeed orthogonality to d and the
A' congruence give precisely this parametrization.
The four common supporting normals have coordinates relative
to this basis (0,1,0),(1,0,0),(1,0,1),(-2,-2,-1).
They generate the quotient dual lattice (gcd of maximal minors
one), and the primitive positive relation has weights (2,1,1,1).
They are the fan of weighted projective 3-space P(2,1,1,1).
The homogeneous monomial exponents at the five vertices are
the five columns of the normal matrix. Splitting M_A along d
using n gives powers q^(-5),q^(-1),q^4,1,1, respectively.
Consequently the generic fiber over K=Q(q) of the toric model is

    q^-1*y1^2 + q^-5*y2*y3*y4^2 + q^4*y2*y3^3
        + y2^3*y4 + y4^4 = 0
    in P_K(2,1,1,1).

This is not just a numerical toric type: it is the explicit
Laurent polynomial on the quotient torus in Cox coordinates.
The map is birational on the dense tori by the primitive
lattice splitting and the fact that the rays generate the
quotient dual lattice.

Write u=y2,v=y3,w=y4. The double cover of P^2 is branched
over the plane quartic
q^-5*u*v*w^2 + q^4*u*v^3 + u^3*w + w^4 = 0.
At q=1 the three homogeneous partial derivatives have no
common projective zero: each affine chart u=1,v=1,w=1
has Groebner basis [1] over Q, as independently replayed.
Smoothness is open, so the generic branch quartic is smooth.
The generic fiber is a smooth degree-two del Pezzo surface
(-K pulled back from O(1), (-K)^2=2).
Batyrev Corollary 5.5 alternatively gives the Q-Fano fibration.

### An explicit involution-sensitive algebraic witness

The line u=0 meets the branch quartic in w^4=0, a hyperflex.
Its preimage splits over K'=K(s), s^2=-q:

    E_+: u=0, y1=s*w^2,
    E_-: u=0, y1=-s*w^2.

On the generic surface each is a smooth rational curve,
parametrized by [v:w], projecting isomorphically to the line.
The covering involution y1 -> -y1 exchanges them, as does
the quadratic field involution s -> -s. Their sum is the
pullback of the line and equals the anticanonical divisor.
By adjunction E_+^2=E_-^2=-1; using (-K)^2=2 gives
E_+ dot E_-=2. Hence

    (E_+-E_-)^2=-6 != 0.

This supplies an explicit nonzero anti-invariant divisor class
on the generic algebraic surface and an invariant sum.
After the base change q=-s^2 and closure in a projective smooth
model, these produce genuine divisors (surfaces in the total
threefold), defined over Q on that base-change model. This
does NOT yet prove that their difference or associated
correspondence has a nonzero projection on the degree-114
H^3 character, nor that they suffice to form the required
cross tensor. Their fiberwise intersection computation is
not a substitute for a threefold correspondence.

A concrete next step is to compute the remaining bitangents
of this branch quartic over a finite extension of Q(q).
Seven mutually disjoint exceptional curves on a degree-two
del Pezzo surface give a blowdown to P^2 over an extension
where they are defined. A finite base change of the q-line
would then make a rational parametrization explicit, supplying
the dominating ruled threefold and graph correspondence needed
by the carrier proof. The two above curves intersect, so they
are NOT a disjoint pair of curves for that blowdown.

## 3. B: an explicit weighted Fano threefold

With the five support normals, the scaled ray coordinates are

    (-19,-19,-19,-19), (0,0,0,2), (-1,0,4,-1),
    (0,4,-1,-1), (3,1,2,0).

Each is primitive in the dual lattice, and they generate it:
the gcd of their 4x4 minors is 114, exactly the index
of 114 N_B in Z^4 (the latter is the kernel of the surjective
B' congruence). The unique primitive positive relation is
(1,12,2,3,7). Thus the ambient toric model is P(1,12,2,3,7)
rather than an unspecified finite quotient of weighted P^4.
Its five monomial exponents are the columns of the normal
matrix; the explicit degree-24 equation is

    y4*y5^3 + y3*y4^5*y5 + y3^5*y5^2
       + y2^2 + y1^19*y3*y4 = 0.

The sum of weights is 25, and the anticanonical class has
positive index 1. The Batyrev weakly-sporadic F-hollow theorem
(5.3) gives a canonical Q-Fano model, because dim F(mu P)=0
and the source Newton simplex polynomial is nondegenerate.
We do not claim the given weighted equation is quasismooth.
A smooth resolution is uniruled and the preceding carrier
audit applies. The explicit rational-curve family on this
Fano threefold, resolutions and induced Albanese homomorphism
remain to be constructed.

## 4. What this changes

The ruling-source lane now has two identified algebraic
models, not just an existence argument based on inequalities.
The A model has an explicit fibration and a nonzero signed
divisor class. The next geometric target is a pair of actual
dominant parameter maps and the required cross-period
homomorphism with checked nonzero character projection.
The generic involution example is evidence that the proposed
symmetry split can be made geometric in this instance, not
proof that a soliton or analytic residual realizes the Hodge class.
