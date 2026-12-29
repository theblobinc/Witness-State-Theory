# Extracting algebraic surfaces from an n-dimensional Kalmár gradient

2026-12-29 — collaborator proposal: generate a surface section from an n-dimensional gradient; possibility of quaternionic/hypercomplex parameterizations.

## Result

This proposal has an exact constructive interpretation. Starting with the actual weighted Kalmár exponent recurrence on three prime axes, the code constructs eight smooth projective K3 surface sections (four zero-coordinate controls, including a repeated pair model, and four nonzero-coordinate candidate sections). These are concrete algebraic surfaces, not numerical surfaces fitted to period data. The construction generalizes to any number of prime axes by fixing all but two. This does not prove a correspondence to the indexed Fermat fourfolds or the universal Hodge assertion.

For a prime tuple p, let C(a) be the weighted ordered-factorization recurrence. Its formal generating function is

    C(x) = prod(1-p_i*x_i) / (2*prod(1-p_i*x_i)-prod(1-x_i)).

The script independently verifies every coefficient of the denominator identity on the 5^3 grid for each tuple. Take the rectangular truncation F(x)=sum_{0<=a_i<=4} C(a)x^a. The global higher-dimensional algebraic model is a double cover of (P1)^r with branch multidegree (4,...,4). No ambient smoothness is asserted. Choose the two active coordinates x,y and freeze the others at algebraic values c. Then the restriction is the surface w²=G(x,y)=F(x,y,c). The projective compactification is the double cover of P1×P1 branched on G of bidegree (4,4).

In affine coordinates (x,y,w,x_3,...,x_r), use the constraints (w²-F,x_3-c_3,...,x_r-c_r). Their Jacobian minor in the constrained coordinates equals 2w. Away from w=0 its kernel has complex dimension two (real dimension four). On the section the tangent fields are

    U=(2w,0,G_x), V=(0,2w,G_y),
    w[U,V]=-G_y U+G_x V.

Both annihilate H=w²-G. Normalizing by 2w makes the fields commute. All these identities are checked exactly in SymPy, without numerical approximation.

## Projective certification

The Jacobian minor only addresses the unramified affine patch. To certify the global surface, use four projective charts of the base. Over the common odd prime 101, both resultants Res_y(G,G_y), Res_y(G,G_x) have gcd 1 in each chart. A singular branch point would be a common zero of all three equations and thus a root of both resultants. This rules out branch singularities over the algebraic closure of F_101. The relative singular locus of the integral branch hypersurface (defined locally by its equation and relative derivatives) is closed in the proper base over Z_(101). If a singularity existed in characteristic zero, properness would specialize its closed image to the special fiber. Thus the branch is smooth over C. Standard double-cover formulas for smooth (4,4) branch give trivial canonical class and H¹(O)=0; consequently the surfaces are K3s. Their two pullback ruling classes have intersection matrix [[0,2],[2,0]]. These last statements are classical deductions, not new kernel-checked Lean geometry.

Four prime tuples (2,5,7), (2,5,11), (2,3,19), (2,3,7) index degrees 70,110,114,168 respectively. For each we freeze the third coordinate at 0 then 1. The zero slice recovers the corresponding two-prime recurrence exactly (2,3 recovers the original supplied certificate). The nonzero slices incorporate the third prime axis, producing new candidate branch polynomials. All eight pass the four-chart certificate at 101. Indexing by a conductor is not evidence of a Fermat correspondence.

## Two hard controls

1. On the Fermat sextic fourfold, put x_1=i*x_0, x_3=i*x_2, x_5=i*x_4 over Q(i). The exact equation substitution vanishes, the three linear gradients have rank three on the affine cone, and the projective quotient is a plane of complex dimension two. For its class L, using H^4=6 and L.H²=1, the normal bundle computes L²=21. The primitive class p=L-H²/6 has p.H²=0 and p²=125/6. Thus this gradient-generated known surface has a nonzero primitive pairing. It is not a new Fermat eigenseed.
2. Polynomial fields U=∂_x+y∂_y and V=∂_z on A³ commute and have rank two everywhere, but the leaf y=exp(x), z arbitrary, is Zariski dense in A³. To see this, write a putative relation as sum P_j(x,z) exp(jx)=0, specialize z to constants, and divide by the maximal exponential; as x→+∞ the top polynomial would tend to zero and hence vanish. Repeat. Thus even exact polynomial tangent fields and Frobenius integrability do not ensure an algebraic surface.

## Implications for WST and Left to Solve

Use holomorphic algebraic first integrals rather than unconstrained numerical integration:
- Generate candidate low-degree polynomial equations from the recurrence/gradient. Verify ideal containment in the actual target X, projective closure and dimension. Verify gradients and local rank, including the correct complex structure and chart transition.
- Construct explicit proper algebraic maps or correspondences to the actual X. Certify a nonzero pairing with the specific unresolved Hodge orbit or dual functional, not just positive degree.
- Distinguish support existence, smooth resolution, and cohomological detection. Existing Kalmár candidate sections satisfy the first gate only in their own ambient model. For R2.H3.R3.H1 the required support also has to live in X×P¹ and fit the j+1 bound, with the specified product-pairing evaluation nonzero.
- Quaternionic coordinates can encode four real dimensions. They are optional (and do not guarantee holomorphicity relative to the target complex structure or algebraic closure). A genuine holomorphic surface needs a J-invariant real rank-four tangent space, plus the above algebraic and cohomological certificates. The explicit complex polynomial approach already works.

Next: use the new input surfaces as candidate sources for a bounded low-degree correspondence search to the degree-114 carrier; reject nonzero transcendental-period evidence as a substitute for nonzero cycle pairing. The universal Hodge conjecture and Kalmár→Fermat bridge are still open.

## Replay

    python3 src/kalmar_gradient_surface_certificate.py --json-out witnesses/kalmar-gradient-surface-certificate.json

Requires existing kalmar_k3_toric_period.py and SymPy. The JSON includes exact equations, coefficient tables, good-reduction prime and chart resultant degrees, gradient pivot and bracket identities, and both hard controls. No numerical thresholds or random search.
