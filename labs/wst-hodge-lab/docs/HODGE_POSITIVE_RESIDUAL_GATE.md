# Millennium Hodge: positive residual and exact detector gate (2026-12-29)

## Scope and theorem-level target

The Clay target is rational cycle-class surjectivity for every smooth complex
projective variety, not an integral statement, a single Fermat family,
or a chain-level result without comparison to algebraic cycle classes.
See Deligne's official statement at https://www.claymath.org/millennium/hodge-conjecture/
and Voisin's survey, section 2.3,
https://webusers.imj-prg.fr/~claire.voisin/Articlesweb/voisinhodge.pdf .

Let X have dimension n, and H = H^{2p}(X,Q) intersect H^{p,p}(X,C).
Let A be the rational span of all actual codimension-p algebraic cycle
classes, and S the span of a finite certified list. S <= A <= H.
For 2p <= n, write the rational Lefschetz decomposition
x = sum_j L^j x_j, with primitive x_j of degree 2(p-j).
Define

    B(x,y) = sum_j (-1)^(p-j) integral_X x_j y_j L^(n-2p+2j).

On H this is symmetric, rational and positive definite by the
Hodge-Riemann bilinear relations. For 2p > n use hard Lefschetz to
transport the positive form from degree 2(n-p); rational Hodge type
is preserved. This construction is cohomological: it DOES NOT assume
the inverse Lefschetz operator or primitive projections are induced
by algebraic correspondences.

For any target c, take its B-orthogonal projection a onto S, and
r=c-a. Then B(r,z)=0 on S and B(r,c)=B(r,r). Consequently

- r=0 exactly when c belongs to S;
- r != 0 supplies a rational Hodge class and a rational functional
  B(r,-) which annihilates S but separates c from S;
- an actual codimension-p cycle Z with B(r,cl(Z)) != 0 necessarily
  increases dim S by one when added.

The new finite procedure reaches a full Hodge basis after at most
dim H successful rank-increasing additions. This is NOT a bound on
the degree, field, search time, or height of the required cycles.
The universal assertion

    for every X,p and 0 != r in H, exists algebraic Z with B(r,cl(Z)) != 0

is equivalent to HC: if A is proper, its B-orthogonal complement in
H has a nonzero rational vector. Conversely when A=H positivity
ensures that some cycle detects r. It suffices to allow irreducible
cycles since a nonzero evaluation on a linear combination has a
nonzero summand. This sharpens the earlier arbitrary-functional
gradient detector into a residual within the actual Hodge space.
An exhaustive bounded search with no hit cannot prove r annihilates A.

For 2p>n the usual hard Lefschetz reduction also shows that algebraicity
in codimension n-p implies algebraicity in codimension p by multiplying
by the hyperplane class (no algebraic inverse needed). For p=2,n=4
on primitive Hodge classes, B is simply the middle intersection
pairing. The entire Hodge space need not have a positive *raw*
intersection matrix; use the signed decomposition.

## Exact executable gate

src/hodge_positive_residual.py accepts JSON {matrix,cycles,target}
with exact rational numbers (integers or strings, not floats).
It verifies positive definiteness, builds a B-orthogonal basis
with original coefficients, and emits the reconstruction, residual,
separating functional, rank and norm. An actual geometric input must
have an independently certified rational Hodge basis, pairing and
cycle-class coordinate map. The software cannot certify that
provenance or declare a nonalgebraic class from finite input.

    python3 src/hodge_positive_residual.py --json-out /tmp/hodge-positive-residual.json
    python3 src/hodge_positive_residual.py --input exact-input.json

Self-test: rank 2, residual (1/3,-2/3,1), norm 4/3, detector functional
(0,0,4/3); rank 3 and zero residual on adding (0,0,1). These numbers
are synthetic arithmetic controls, not Fermat intersection data.
The auxiliary Lean module proves the residual implications, not the
existence of a geometric detector or the comparison with OMA.

## What is needed from the research team

1. Universal geometry: a construction (or a uniform structural theorem)
   giving an actual Z for every nonzero rational Hodge residual.
   A rational gradient distribution alone does not establish existence.
   A proof for every Fermat fourfold would still leave arbitrary smooth
   projective varieties and higher dimensions.
2. Degree 114: provide the explicit beta cycle or dominating variety,
   equations of its maps, and a proof of the nonzero target pairing.
   Existing witness fermat-114-four-curve-carrier.json has modular
   Jacobian and combinatorial bridge data but states no explicit final
   cycle equations; fermat-114-minimal-realization-fields.json concerns
   arithmetic field constraints, not existence of cycles. Existing
   paper-level coverage labels are not independent geometry verification.
   If the geometric route works via a correspondence, supply its
   graph/closure, domains, degrees, and the proof in cohomology that
   the projected class survives pushforward. Do not assume a number-field
   lower bound on a projected class gives an equation for a representative.
3. OMA: obtain the full raw P1 Lean draft past omegaChain_sd2_z_oct.
   Finish non-boundary with a common subdivision depth; use the actual
   rational separation theorem; retain source hashes and the pinned checker
   verdict. Upstream PRs 402689, 402894, 398282 are still open as checked
   this pass. Closing this elementary P1 orientation dependency is not
   the same as closing the universal ambient-transfer theorem.
4. Supply certified Hodge coordinates/pairing and geometric class
   vectors for a real unresolved target so the new exact residual gate
   can return a mathematically meaningful candidate-search direction.

The proof of Hodge is not claimed. Numerical closeness, finite candidate
exclusion, or a Lean implication with unproved geometric premises must
not be promoted to the Millennium root.
