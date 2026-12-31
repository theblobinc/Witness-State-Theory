# Fermat-114 beta: explicit alpha2 surface source (2026-12-31)

Status: **proved geometric construction for the alpha2 cyclic quotient**; alpha1 explicit birational model but no selected ruled source in this note. No target Hodge class or frontier leaf is claimed discharged here. This is independent of finite profile rank.

## 1. Quotient convention

Put m=114. On the torus chart x4=1 of the hyperplane sum x_i=0, use the cyclic cover Y_A defined by w^m=prod_{i=0}^3 x_i^{A_i}. This is the character quotient of the Fermat threefold: x_i=(z_i/z4)^m and w=prod_{i=0}^3(z_i/z4)^{A_i}. We work over C (or the exact cyclotomic coefficient field). A primitive A gives the quotient by the kernel of its character. Multiplication of A by a unit modulo m does not change the kernel.

Take alpha2=(39,63,68,80,92), and A=13 alpha2 mod114=(51,21,86,14,56); sum A=228. gcd(114,51,21,86,14,56)=1.

## 2. Explicit cubic family and rational curves

Let c be any torus point of Y_A, represented by projective hyperplane coordinates c_i with sum c_i=0 and the normalized root w_c. Consider the cubic in [r:s:t:u]:

F_c=c0*t*u^2+c1*t^3+c2*r*s^2+c3*r^2*u+c4*s*u^2.

The monomial map into the quotient on its torus is

x0=(c0/c4)*t/s,
x1=(c1/c4)*t^3/(s*u^2),
x2=(c2/c4)*r*s/u^2,
x3=(c3/c4)*r^2/(s*u),
w=w_c*r*t/u^2.

Indeed the exponent sums in (r,s,t,u) for the five monomials weighted by A_i are (114,228,114,228). Normalizing by the x4 monomial (s*u^2)^2 leaves the indicated root. The equation sum x_i+1=0 is exactly F_c=0 divided by c4*s*u^2. The point g0=[1:1:1:1] maps to c.

Use the specialization c=(1,1,1,1,-4), w_c any of the 114 roots. F_c is smooth. At u=0 the gradient equations force r=s=t=0. At u=1 the r,s,t partials imply r=-s²/2, s³=-4, t²=-1/3. The u partial is 2t+r²-8s=0, so t=9s/2. Thus s²=-4/243, contradicting s^6=16. Consequently smoothness holds on an open family (this is a genuine smooth selected cubic surface).

On u=1 near g0 write tangent vector v=(p,q,h), and expand F_c(g0+λv)=λL+λ²Q+λ³C. At the specialization:

L=3p-2q+4h, Q=(p+q)^2+3h², C=pq²+h³.

On L=0, q=(3p+4h)/2. The binary forms 4Q and 4C become (5p+4h)^2+12h² and p(3p+4h)^2+4h³. At h=0 neither vanishes simultaneously; the affine resultant at h=1 is 678352, nonzero. Q has distinct zeros, and neither is in C=0. By the openness of these conditions, the generic tangent section gives the explicit rational third-intersection map

g(v)=g0-(Q(v)/C(v))*v, v in P(ker L).

At the two roots of Q this map takes the value g0, and its derivative is a nonzero multiple of the corresponding tangent direction. The parameter line P(ker L) is rational over the function field of c: e.g. solve for q when the coefficient of q in L is nonzero. This is not an assumption of rationality of the cubic surface.

## 3. A single two-dimensional parameter source

Let S0 be the cyclic quotient torus slice x0=-1/4 (the normalized x4=1 chart), taking an irreducible component through the chosen point c*. It is smooth near c*: the base hyperplane torus is smooth, x0 is a submersion there, and the Kummer cover is etale because w≠0. Restrict the family of rational third-intersection curves to S0, obtaining an explicit rational map

Phi:S0 x P^1 -->> Y_A.

It is dominant and generically finite. Here is a local differential certificate. Near c*, a simple zero v(c) of Q on P(ker L) can be chosen analytically, and Phi(c,v(c))=c, so the differential in c along this moving section is the identity on T(S0). At c*, the derivative in the curve direction has nonzero x0 component: the monomial x0=(c0/c4)*t/s has logarithmic derivative h-q at g0. If h=q, tangent equation forces p=-2h/3, giving Q=(h/3)^2+3h², which cannot vanish for nonzero v. This tangent is transverse to S0. Hence the differential of Phi has rank 3, and since source and target are threefolds the claimed dominance and generic finiteness follow.

This produces one concrete surface parameter source, with equations and a rational map, for the actual alpha2 quotient.

## 4. What the source implies for cohomological support

Choose smooth projective compactifications of S0 and Y_A and resolve the rational map Phi by a sequence of blowups of smooth centers on the product S x P1. The resulting smooth projective threefold Z maps by a generically finite morphism f to the chosen smooth model of Y_A. H^3(Z) has coniveau at least one:

- H^3(S x P1)=H^3(S) ⊕ H^1(S)⊗H^2(P1).
- H^3(S) is supported on a smooth ample curve C in S: weak Lefschetz and hard Lefschetz imply H^1(C) -> H^3(S) is surjective by Gysin. The pullback is supported on C x P1.
- The second summand is supported on S x {point}.
- Blowup contributions to H^3 are H^1 of smooth curve centers, supported on their exceptional divisors. Point blowups contribute no H^3.

The trace formula f_*f^*=deg(f) id gives supporting divisors on the smooth quotient model by taking images of these divisors (images of smaller dimension can be contained in a divisor). This is an algebraic construction, with resolution choices, of a support locus D on the quotient. It does not require extracting each resolution center numerically.

For the character eigenspace on the original Fermat threefold, resolve the rational finite quotient map X -->> Y_A. On a dense common open where the quotient map is finite etale, the restriction of the trace-pullback composite is the sum over the kernel group. A class in the alpha2 eigenspace is invariant under that group; hence its restriction is a nonzero scalar multiple of the pullback of a quotient trace class, which vanishes away from D. Add the closed complements of the common open to the inverse image of D, and take the closure in X. This gives a proper algebraic support locus for the alpha2 eigenspace. This localization argument is valid over Q(zeta_m) as well as C. It proves existence of support; it does not give an enumerated Gysin matrix or individually selected equations for every exceptional divisor.

## 5. alpha1: explicit torus birational model, not a completed ruled source

alpha1=(1,25,43,57,102). In affine variables a,b,c,y, the given lattice block yields

F=a^3*c+a*b*c^5+a^2*b^5+y^2+b*c=0.

The map to the normalized cyclic quotient is

x0=a^3/b, x1=a*c^4, x2=a^2*b^4/c, x3=y^2/(b*c), w=a*b*y.

The relation w^114=x0*x1^25*x2^43*x3^57 is exact. The following Laurent monomial inverse exists (columns ordered x0,x1,x2,x3,w):

a=(0,-7,-12,-16,32)
b=(-1,-21,-36,-48,96)
c=(-1,-23,-40,-53,106)
y=(-1,-22,-38,-50,101)

The verifier multiplies each exponent row against the forward exponent matrix to obtain the corresponding identity row; the first four forward rows have determinant -114, and the single primitive relation is the listed Kummer equation. Thus the model is birational on the torus, not merely a finite cover assertion.

A weighted compactification has weights (7,2,3,12,1), degree 24 and formal anticanonical weight 1, with homogenizing variable g and last term b*c*g^19. The affine coordinate axes of the cone expose singularities; this note does NOT infer smooth Fano or a rational parametrization from the weight count. In particular alpha1 still requires actual supporting geometry, or the independent Batyrev/Fine-interior route with its hypotheses checked. No beta join seed is claimed from alpha2 alone.

## Reproduction

Run the paired standard-library Python verifier. It checks the Kummer exponent arithmetic, monomial-map rank, tangent resultant via integer Sylvester determinant, the exact contradiction constants, and alpha1 inverse matrix. The geometric arguments are supplied above, not replaced by the verifier.
