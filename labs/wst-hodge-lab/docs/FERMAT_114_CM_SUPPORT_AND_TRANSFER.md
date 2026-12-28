# Degree 114 CM support correspondences and normalized divisor transfer

This is an existence-level classical algebraic geometry proof, not a symbolic
description of the selected covering surfaces, their divisors, or the
correspondences in coordinates. The accompanying finite arithmetic certificate
checks the normalization independently. The inputs are the previously checked
Fermat A/B quotient geometry and the explicit polarized CM models. The final
zero-gluing correspondence to the eightfold and cancellations to the fourfold
are separate from this note; they require their already documented geometric
transfer and trace arguments. No general Hodge conjecture is assumed.

## 1. Primitive support and the actual algebraic surjection

Let X be the smooth diagonal Fermat threefold of degree m=114. Write
A=(39,57,63,80,103), B=(1,25,43,57,102). Let G=(Z/m)^5/diagonal
act by coordinate multiplication. In ratio coordinates the character map
alpha:G -> Z/m is the dot product with alpha, and K_alpha is its kernel.
It is surjective: use g_A=(23,0,0,23) and g_B=(1,0,0,0) in the four ratio
coordinates. Thus |K_alpha|=m^3. On rational cohomology put

    P_alpha = (1/m^3) sum_{k in K_alpha} k^*
              composed with (1/m) sum_{j=0}^{m-1} c_m(j) (g_alpha^j)^*,

where c_m(j)=sum_{u in (Z/m)^*} exp(-2*pi*i*u*j/m) is an integer
Ramanujan sum. Each summand is the pullback of an algebraic automorphism,
represented as a transpose graph. The first operator is the finite-group
averaging projector, the second kills all nonprimitive quotient characters.
They commute, so their composition is a rational algebraic cohomology
projector with image V_alpha = direct sum of the 36 lines of characters
u alpha, u a unit. The standard fermat primitive cohomology decomposition
gives each such complex line multiplicity one. There is no ambient odd
H^3 from P^4. The age formula gives Hodge type (4-age,age-1) on each line.
The verified ages are 2 and 3, so V_alpha(1) is a weight-one Hodge
structure. Opposite characters are both included. Cup product on V_alpha
is nondegenerate: cup product on H^3(X) is perfect, is G-invariant,
and pairs a character only with its inverse (each inverse occurs in
V_alpha). In particular, this use of duality does not presuppose
the algebraicity of the required carrier class.

The previous Fine-interior arithmetic checks prove that the Laurent torus
models for X/K_A and X/K_B have empty Fine interiors. The five monomials
are affinely independent, so the simplex face polynomials are nondegenerate.
The standard Fine-interior/nonnegative Kodaira dimension theorem together
with threefold uniruledness for kappa=-infinity therefore makes their smooth
projective resolutions Y_alpha uniruled. This is a classical theorem input;
see Batyrev--Kasprzyk--Schaller, On the Fine Interior of Three-Dimensional
Lattice Polytopes, Theorem 1.3, and Batyrev, Canonical models of toric
hypersurfaces, Algebraic Geometry 10 (2023), 394--431.

For clarity, produce the algebraic support directly. By uniruledness choose
a dominant generically finite rational map S x P^1 --> Y_alpha with S a
smooth projective surface. Resolve its indeterminacy by smooth-center
blowups p:W -> S x P^1 and a morphism f:W -> Y_alpha. The degree trace
f_* f^* = deg(f) id gives a surjection H^3(W) -> H^3(Y_alpha).
The blowup formula shows that H^3(W) is spanned by images of

    H^3(S), H^1(S)(-1), H^1(C_l)(-1),

where C_l are the nontrivial smooth curve centers. Blowups at points
contribute nothing in degree three. Replace H^3(S) by H^1(S)(-1)
using cup product with an ample divisor (the forward hard Lefschetz map);
this is an algebraic operation, with no need to invoke its inverse.
The Kunneth injections into H^3(S x P^1) are pullback and external
product, and each blowup injection is pullback followed by exceptional
Gysin. They are all algebraic correspondences.

Let pi:X -> X/K_alpha and mu:Y_alpha -> X/K_alpha be quotient and resolution.
Rational quotient cohomology identifies with the invariant cohomology
by finite-group averaging (the finite map has no higher rational fiber
cohomology, and invariant direct image is the constant sheaf). Resolve
the rational map X --> Y_alpha by b:Z -> X and h:Z -> Y_alpha.
Then pi b = mu h, and b_* h^* mu^* gamma = pi^* gamma by degree-one
trace. Hence the algebraic correspondence b_* h^*, followed by P_alpha,
maps onto V_alpha. It follows that for each alpha there is an actual
finite tuple of smooth projective surfaces/curves Z_{alpha,i} and rational
algebraic correspondences F_{alpha,i} in CH^{dim Z_{alpha,i}+1}
(Z_{alpha,i} x X)_Q inducing a surjection

    F_alpha: direct sum_i H^1(Z_{alpha,i},Q)(-1) -> V_alpha.

This is an existence construction by projective resolution and algebraic
cycle operations, not a computation of the chosen Z_{alpha,i}.

## 2. From the abstract CM model to actual Fermat support cycles

Put K=Q(zeta_m). By g_alpha^*, V_alpha is a rank-one K-module.
The model T_alpha of dimension g=18 constructed in
FERMAT_114_EXPLICIT_CM_POLARIZATION.md has H^1(T_alpha,Q) likewise rank one
over K, with identical Hodge type at each embedding, because its CM type
is the set of units of age 2. Any nonzero K-linear identification between
the two rank-one modules is therefore a Hodge isomorphism

    I_alpha : H^1(T_alpha,Q)(-1) -> V_alpha.

Fix one such identification; coefficients depend on this choice, but
nonzero projection to each conjugate line does not. Semisimplicity of
polarizable rational Hodge structures splits F_alpha, giving a rational
Hodge map

    s_alpha : H^1(T_alpha,Q) -> direct sum_i H^1(Z_{alpha,i},Q)

after untwisting, with F_alpha s_alpha(-1)=I_alpha.

The crucial point is that s_alpha can be represented algebraically:
choose an ample divisor l_alpha on T_alpha. The form

    Q_alpha(a,b) = integral_{T_alpha} a cup b cup l_alpha^{g-1}

on H^1(T_alpha) is nondegenerate. For each component s_i of s_alpha,
duality via Q_alpha identifies s_i with a unique class
delta_i in H^1(T_alpha,Q) tensor H^1(Z_{alpha,i},Q) of type (1,1):
the sign and scale are chosen by the exact requirement
    (p_Z)_*(p_T^* a cup p_T^* l_alpha^{g-1} cup delta_i) = s_i(a).
This is a rational Hodge class on the smooth projective product. The
Lefschetz (1,1) theorem supplies a rational divisor D_i representing
exactly delta_i, pure cross-Kunneth as specified. Define
    U_i = p_T^*(l_alpha^{g-1}) . D_i in CH^g(T_alpha x Z_{alpha,i})_Q.
By construction U_i acts on H^1 as s_i. Now the actual correspondence
    Gamma_alpha = P_alpha composed with sum_i (F_{alpha,i} composed with U_i)
lies in CH^{g+1}(T_alpha x X)_Q = CH^{19}(T_alpha x X)_Q.
Its action on H^1 is I_alpha. Thus the existing abstract polarized models
do connect to the Fermat eigenspaces by genuine algebraic correspondences.
The construction uses only divisors for the otherwise potentially
nonalgebraic Hodge splitting; it is not an assumption of higher-degree
Hodge realization. It does not yield equations for the chosen D_i.

## 3. Retraction by algebraic correspondences, normalized to identity

One can obtain an algebraic left inverse on the chosen cohomology component,
without invoking a general standard conjecture. The transpose correspondence
Gamma_alpha^t acts H^3(X)->H^{2g-1}(T_alpha), and its composite with Gamma_alpha
is an isomorphism H^1(T_alpha)->H^{2g-1}(T_alpha) by Poincare duality:
under integration its bilinear pairing is the perfect restriction of cup
product to V_alpha and I_alpha is onto V_alpha. Choose an algebraic
correspondence Omega_alpha in CH^1(T_alpha x T_alpha)_Q inducing the inverse
of cup product with l_alpha^{g-1} on H^{2g-1}(T_alpha). To see that Omega_alpha
exists, use Poincare duality between H^{2g-1} and H^1; the inverse hard
Lefschetz map is a Hodge map of the stated Tate shift, represented by a
rational (1,1) tensor in H^1 tensor H^1, hence by a divisor via Lefschetz
(1,1). The degree here is 2-2g as required. In particular no unknown
inverse Lefschetz conjecture in a higher cohomological degree is needed.

The endomorphism R_alpha=Omega_alpha_* Gamma_alpha^t_* Gamma_alpha_* on
H^1(T_alpha) is an invertible rational Hodge endomorphism. Apply the same
mixed divisor construction as in section 2 (now Z=T_alpha) to R_alpha^{-1},
producing V'_alpha in CH^g(T_alpha x T_alpha)_Q. Thus

    Lambda_alpha = V'_alpha composed with Omega_alpha composed with Gamma_alpha^t
      in CH^2(X x T_alpha)_Q,

and Lambda_alpha_* Gamma_alpha_* is identity on H^1(T_alpha). This is a
cohomological identity on the component, not claimed to hold on all Chow
classes. It gives a concrete normalization for a nonzero transfer, with
trace constant 1 regardless of the degree of the chosen uniruled cover.

## 4. Normalize the CM mixed divisor and transfer it

Recall the cross-divisor D=c1(P_f) on T_A x T_B from the previous CM model,
whose mixed bilinear form on the homology lattices O_K x O_K is
Tr_{K/Q}(xi xy), for
xi=-(zeta^6-zeta^-6)-(zeta^7-zeta^-7)+(zeta^9-zeta^-9)
   +(zeta^12-zeta^-12)-(zeta^13-zeta^-13)-(zeta^16-zeta^-16)
   +(zeta^18-zeta^-18).
A necessary distinction is between the matrix of this bilinear form on
homology and its tensor coefficients in the trace-dual cohomology basis.
Identify K with H^1(T_alpha,Q) by x -> (y -> Tr(xy)); this is consistent
with the K-action by pullback. In the power basis put

    G_ij = Tr(zeta^{i+j}), H_ij = Tr(xi*zeta^{i+j}),
    X = matrix of multiplication by xi.
Then H=GX and the cohomology coefficients of D are
    C = G^-1 H G^-1 = X G^-1.

The exact arithmetic replay independently checks that G^-1 is the
coefficient matrix of the rational separability idempotent

    e = (1/114) sum_{j=0}^{113} zeta^j tensor zeta^-j.

It also computes xi^-1 = b/226063 with b in O_K given by the
receipt's integer polynomial. Let m_b:T_A->T_A denote multiplication by
b (a genuine algebraic endomorphism, since the lattice is preserved).
The normalized rational divisor

    D_0 = (1/226063) (m_b x id)^* D

has cross tensor C_0 = M_{xi^-1} C = G^-1. There are no other Kunneth
components of D or D_0. Under embeddings (sigma_u,sigma_v), e has value
1 for u=v, 0 otherwise by geometric-series orthogonality. Its Q-valued
detector Tr_{K/Q} composed with multiplication is exactly 36.
The receipt verifies these matrix and orthogonality identities and the
complementary Hodge types. The detector is an arithmetic linear
functional, not asserted to be a geometric intersection pairing.

Define the actual rational codimension-three cycle

    Z_0 = (Gamma_A x Gamma_B)_* D_0  on X x X.

Here a product of correspondences acts by pullback, intersection and
proper pushforward with the usual cohomological shift. Its class lies
in V_A tensor V_B, and the matched complex lines of characters
(u A,u B) all have a nonzero component: Gamma_A and Gamma_B induce the
K-linear isomorphisms I_A,I_B. The inverse product sends this class back
to e by the normalized retraction from section 3, proving directly
that [Z_0] is nonzero. In the transported basis the equal-embedding
projector fixes Z_0's class; it could additionally be applied on cycles
as the rational average (1/m) sum_j (g_A^j,g_B^{-j})^*. This avoids
using a single nonrational cyclotomic idempotent as a rational algebraic
cycle. The Fermat degree-eight carrier transfer can now use Z_0 as its
codimension-three input and the separate resolved Shioda--Katsura trace.

## 5. Number-field existence and scope

The CM abelian varieties admit models over algebraic numbers by the
classical algebraicity theorem for CM abelian varieties; X and its
diagonal automorphisms are also defined over algebraic numbers. The
finitely many cycles Gamma_alpha, Lambda_alpha, D_0 can be chosen over
some finite extension of Q, while preserving the cohomological identities:
spread each rational cycle on its fixed algebraic-number product to a
flat family over a nonempty smooth connected parameter variety over
the algebraic numbers, and specialize to an algebraic-number point.
The complex cohomology class in a fixed target is constant in this
family (the fibers are algebraically equivalent). A finite tuple of
specialized equations and coefficients has a finite number field of
definition. This is only existence of such a field, not its effective
determination. No assertion of descent to Q is made.

The cycle-level formulas, codimensions, projectors and trace normalizations
are explicit. Selection of uniruled covering surfaces, algebraic-number
models and representatives for the mixed divisors is non-effective here.
The construction is paper-level mathematics and has not been formalized
in Lean. It does not compute Picard--Fuchs periods, prove a universal
geometric constructor theorem, or solve the general Hodge conjecture.

Replay:
    python3 src/fermat_114_cm_support_normalization.py
