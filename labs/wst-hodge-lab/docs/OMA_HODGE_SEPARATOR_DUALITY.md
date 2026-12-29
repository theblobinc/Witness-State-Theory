# Universal OMA lane: Hodge-typed separating functionals

This is a mathematical reduction, not a Lean kernel-checked geometry theorem.

Let X be smooth projective, H=H_{2k}(X,Q), and S_j the sum of the images
of H_{2k}(Y,Q) -> H for all closed projective algebraic Y in X eligible
under the OMA support bound. For the geometric dimension interpretation
of the bound, these are precisely the homology classes carried on those
subvarieties; singular homology represents them by finite rational cycles.
The OMA chain-level equivalence further needs the project's actual
SmallSupport predicate to agree with that interpretation.

The mixed Hodge structure on H_{2k}(Y) is functorial under inclusion
and the image in pure H is a rational Hodge substructure (strictness).
H is finite dimensional, so even the sum indexed by all such Y equals
a sum of finitely many of the subspaces, and is a rational Hodge
substructure. This finiteness is existential, not a bound on the degree
or equations of Y.

Suppose c is a Hodge homology class, of type (-k,-k), and c does not
belong to S_j. The nonzero image of c in H/S_j is a Hodge class.
Semisimplicity of polarizable pure rational Hodge structures splits
its one-dimensional Tate substructure. Project onto that Tate
substructure and normalize the result to take c to 1. The resulting
functional on H, viewed as a rational functional, annihilates S_j.
Under universal coefficients it is represented by a cohomology class
alpha in H^{2k}(X,Q) of type (k,k).

Moreover for every eligible inclusion i:Y->X, alpha annihilates
i_* H_{2k}(Y,Q) iff i^*alpha=0 in H^{2k}(Y,Q), by naturality of the
homology-cohomology pairing and universal coefficients over Q.
This holds for singular Y as well and does not require Poincare
duality on Y. Thus the potential separating-functional obstruction
can be searched for among rational (k,k) cohomology classes satisfying

    <alpha,c>=1,   i^*alpha=0 for every eligible Y.

To rule it out it suffices to establish that the restriction family
on these rational Hodge classes detects every class pairing
nontrivially with a target Hodge cycle. This is an exact reformulation
of the needed support theorem, not a new proof of detection.
For the OMA chain formulation, extend the normalized functional from
cycles to all chains linearly, preserving its zero values on boundaries
and supported cycles. The OMA obstruction_iff then applies.

Caution: singular support subvarieties are not interchangeable with
arbitrary continuous carriers; the Hodge substructure claim uses actual
algebraic inclusions. A finite list of restrictions can eliminate a
separator when it detects the whole relevant target, but failure on a
list cannot certify vanishing for all possible Y.

This points to two separate evidence gates:
- Universal Hodge-typed restriction detection (open).
- Equivariant orbit saturation for rank-one Fermat modules (conditional
  lemma and exact finite arithmetic control in OMA_CYCLOTOMIC_SEPARATOR.md).

No assumption of the general Hodge conjecture is used to obtain the
Hodge-typed separator. Standard mixed Hodge functoriality and
semisimplicity are used at the classical mathematical level.
