# Universal Hodge target: tensor-gradient bridge, exclusions, and visual control

Scope: rational Millennium Hodge conjecture. Neither a universal theorem
nor a Lean kernel proof is claimed. This report places the tensor-gradient
idea at the actual missing geometric interface.

## Exact gradient-fiber criterion

Let X be smooth projective of dimension d and U a nonempty affine open.
Suppose f_1,...,f_(d-k) are rational functions regular on U, and at a point
of the fiber f=c their differentials have full rank d-k. The fiber is
smooth of dimension k near that point by the Jacobian criterion. Its
unique local irreducible component has dimension k, and its projective
Zariski closure in X is an algebraic k-fold. If an algebraic tangent
distribution has that rank k and annihilates every f_i, it coincides
with the fiber tangent space there; no assumption of a global regular
function on projective X is made.

Conversely, if Z is an irreducible k-fold in smooth X, choose a smooth
point of Z and an affine neighborhood. The regular embedding at that
point admits d-k generators of its ideal locally whose differentials
are independent (conormal exact sequence). Shrinking the open if
necessary makes Z an irreducible component of their common zero locus.
The functions extend rationally on X. Thus the closures of these
gradient-defined components exhaust the algebraic k-folds, not all
rational Hodge classes by assumption.

Let c be a rational Hodge homology class in H_(2k)(X,Q). Suppose for
EVERY rational functional L with L(c)!=0, we can find such a fiber
component Z with L([Z])!=0. Finite-dimensional rational separation then
implies c is in the span of algebraic k-cycle classes: if not, choose
a functional annihilating their entire span but not c. Conversely,
if c is algebraic, at least one component of a finite expression for
c detects every L(c)!=0, and the generic local construction supplies
its rational-gradient description. This is an equivalence, not a
proof of the existence of the required parameters.

For actual OMA H1, product with P^1 of the detected Z has complex
dimension k+1<=j+1, and the normalized Alexander-Whitney evaluation
is L([Z])!=0. The earlier matrix-projector and support certificates
supply the classical product construction. The universal detector is
therefore sufficient for H1, and is the open seed in the dependency
engine. We do not count example successes, failed search branches or
a hypothetical detector as evidence of that universal seed.

## Tensor times gradient: exact positive and negative controls

For the degree-114 nonzero third-axis Kalmár slice set H=w^2-G(x,y).
With v=(x,y,w), write a=H_x,b=H_y,c=H_w and use the skew tensor
P=[[0,c,-b],[-c,0,a],[b,-a,0]].
The symbolic certificate checks Jacobi (Poisson identity), P grad H=0,
and the upper 2x2 minor 4w^2. On w!=0 rank is two and H is a rational
Casimir. The Hamiltonian fields P grad x and P grad y are tangent to
H=0. Earlier good-reduction checks establish the smooth projective
double-cover K3 model. This does NOT provide a correspondence with
the target Fermat eigenspace.

A decisive negative control uses D=partial_X+Y partial_Y and
E=partial_Z on affine C^3. The polynomial Poisson tensor D wedge E
is rank two everywhere, satisfies Jacobi, and gives Hamiltonian
fields D=P grad Z and -E=P grad X. Its leaf Y=exp(X), Z free
is not algebraic: a polynomial vanishing there would give a finite
sum of polynomials in X times exp(jX) for each fixed Z. Divide by
the highest exponential and let real X go to +infinity to conclude
the highest polynomial is zero, then descend. All coefficients vanish.
Its Zariski closure is all C^3. So polynomial tensor times polynomial
gradient, rank and involutivity alone do not ensure an algebraic leaf.
This is an affine counterexample to the local inference; not a
counterexample to projective HC. Soliton absorption/radiation/entropy
labels can rank analytical candidates but have no proved connection
to algebraic first integrals or nonzero cycle-class pairing.

## Visual control

Run plot_hodge_gradient_bridge.py using the gradient receipt. It shows
the real unramified positive sheet of the actual Kalmár degree-114
slice and the real transcendental leaf, with tangent arrows.
This is a preliminary numerical visualization, not a complex-projective
certificate or a test of the universal theorem.

## Dependency engine and Lean preliminary audit

The AND pathfinder is now run against the universal theorem, with
classical lemma seeds explicitly labelled. The actual path does not
reach either the Millennium root or the OMA H1 kernel theorem.
A separate hypothetical path with the universal detector supplied
reaches the classical root but still lacks the kernel comparison.
This records the proof gap, not a proof of its closure.
The existing Kalmár exclusions remain scoped to their graph families;
they cannot seed target_detector.

The uploaded HodgeExclusionPreliminary.lean (SHA256
727b33b7302242261b27ea2f2e3ee3d292d2ee9ba812cc90c3286971a5fe4aa0)
is preserved in the original upload; the WST draft changes the
sqrt(5) factorization field from Q to R because s5^2=5 is impossible
in Q. The dyadic margin hypotheses were checked by exact rational
interval arithmetic, but no actual root enclosure is proved there.
Added union-gap rule (minimum common margin, same defect) and the
sextic plane distance barrier 125/6. On the intersection of domains,
summing defects and margins is valid, but repeating the same
certificate only scales the same inequality and adds no independent
information. The typed status declarations are labels, not proof
payloads. No Lean kernel acceptance is claimed.

Reproduce:
  python3 src/hodge_universal_gradient_bridge.py --input witnesses/kalmar-gradient-surface-certificate.json --json-out witnesses/hodge-universal-gradient-bridge.json
  python3 src/plot_hodge_gradient_bridge.py --input witnesses/kalmar-gradient-surface-certificate.json --out witnesses/hodge-gradient-bridge-visual.png
