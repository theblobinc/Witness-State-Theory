# Global fundamental-class naturality and diagonal action

December 28, 2026. This note records the next geometric dependency after the qualified actual Fermat fundamental class, not a new kernel receipt.

Let X be the smooth complex projective Fermat sextic fourfold and let o_x be the canonical local integral orientation in H_8(X,X−{x};Z). The already-qualified global class F has r_x(F)=o_x at every x and is unique with these restrictions.

## Actual singular-chain naturality

For a continuous injective map f:X→X, the complementary subspace X−{x} maps into X−{f(x)}, by injectivity. Therefore it defines a genuine relative pair map f_x. On actual integral singular complexes the diagram for quotienting by the two complementary subspace chain images commutes: q_{f(x)} f_# = (f_x)_# q_x. This is the previously qualified relative projection naturality, applied degreewise. Taking homology gives r_{f(x)} f_* = (f_x)_* r_x, in every degree.

If f is also surjective and each (f_x)_* o_x=o_{f(x)}, then at every y choose x with f(x)=y. The square gives r_y(f_*F)=o_y; uniqueness of F proves f_*F=F. No global top homology rank assumption or choice of fundamental cycle is needed. The Lean draft HodgeFermatFundamentalNaturality uses the actual relative pair construction and the actual global fundamental-class uniqueness theorem; it keeps the local orientation premise explicit.

## Geometric discharge for diagonal sixth-root actions (classical argument)

For lambda=(lambda_0,...,lambda_5), lambda_i^6=1, the diagonal coordinate scaling preserves the sextic equation, commutes with projective scalar equivalence, and has inverse obtained by coordinatewise inversion. On a chart x_j≠0 choose k≠j with x_k≠0, as in the established Fermat coordinate construction. The chart coordinates are the four ratios u_i=x_i/x_j for i outside {j,k}; the remaining ratio x_k/x_j is recovered by the local branch of the sixth-root equation. At the image point, use the same j,k and the branch centered at the transformed x_k/x_j. The transformed free coordinates are exactly u_i'=(lambda_i/lambda_j)u_i. The branch choice is legitimate after shrinking the source neighborhood into the target chart by continuity. In coordinates centered at the source and target points, the transformation is the invertible complex diagonal linear map with these four multipliers. Its underlying real determinant is the product of |lambda_i/lambda_j|², hence positive. In fact every multiplier is a root of unity, and a path of nonzero complex multipliers yields a puncture-preserving homotopy of the centered ambient map to identity. This homotopy is in coordinate space, not a path of global Fermat automorphisms.

The qualified centered-chart identities and point-neighborhood excision should identify the actual local pair map with that centered diagonal map. Its action on the ordered local class is identity; the actual global uniqueness argument above then yields invariance of F. Formalizing the projective diagonal homeomorphism, the exact same-index chart square, and the ambient complex diagonal homotopy instantiates the local premise. These are not asserted as compiled here.

## Subsequent use

For a genuine cap product, naturality gives f_*(f^*a ∩ F)=a ∩ f_*F=a∩F. This is the required equivariance once the actual cap boundary identity, descent, and geometric duality have been formalized. The note does not establish Poincare duality, global Thom gluing, Chow rational-equivalence invariance, residue comparison or a concrete rank certificate. It is separate from the active cap-product and relative open-cover lanes.

## Qualification

Latest independently read published dependency: HodgeFermatFundamentalClass source SHA256 6fb510f44a8cfe40e3784963dc4374047805a9be25eb66502f87a11ff8fa8d47, olean SHA256 c854d0bd0e440f00f414fa608e59b6631c7baebd186880724a1e5d9d2eed6ae9 (VM1 readback matched). Draft remains unqualified; direct shell staging and unmanaged temporary path writes rejected by the execution policy. No new declarations counted.