# Cover transfer and the universal support boundary

2026-12-29; goal is rational Millennium Hodge. This note distinguishes
the new supplied source, a classical geometry criterion, and the
remaining existence problem. No universal proof is claimed.

## Supplied files and audit

* HodgeJackpotMasterScaffold.lean: global partial traces, Segre algebraic
  support and hyperplane avoidance, orbit projectors, rational separation.
  SegreSupportedResidualCycle is a STRUCTURE supplied as input to
  assemble_oma_segre_family_witness; it is not a theorem of existence.
* HodgeDeRhamLefschetzAndCycleConstructor.lean: finite smooth-image
  union support packaging, chain pushforward and single-support
  extraction. The Lefschetz (1,1) adapter assumes hSheafLefschetz11,
  already including the divisor-resolution decomposition and supported
  comparison filling; it does not derive these from an off-diagonal
  period condition alone. The Fourier-pool hPool premise requests z0
  in Alg_j with B(r,z0) nonzero while r is orthogonal to Alg_j.
  This directly contradicts orthogonality. The proof is a legitimate
  conditional separation argument, but the projector is not a
  construction of that seed. Use the smaller CURRENT span S when
  looking for new seeds in the true algebraic span Alg; the scaffold's
  strict_rank_increase_of_residual_detect already makes this distinction.
* OMAGuard.lean: compares theorem type to catalogued imported statement
  using the Lean kernel. Its shown code does not recursively audit
  axiom dependencies. A type match must be accompanied by an axiom
  audit; a conditional theorem of a reduction is not its conclusion.

The source files are reviewed as supplied, without rewriting the
collaborator's originals. Upstream and toolchain status is recorded
separately from its mathematical content.

## Geometry-preserving cover transfer criterion

Let X be smooth projective, r in H^{2k}(X,Q) a nonzero rational Hodge
class, and f:T->X a morphism from smooth projective T. For an algebraic
k-cycle Z of T, proper pushforward is algebraic (possibly zero).
The projection formula gives

    <r, f_*[Z]> = <f^*r, [Z]>.

Thus any certified detecting cycle upstairs transfers to an actual
detector downstairs. In the finite or generically finite surjective
case of equal dimensions, f_* f^* = deg(f) id on rational cohomology,
so f^*r is nonzero. If rational Hodge is known for T in dimension k,
then Hodge-Riemann/Lefschetz duality on T gives a rational Hodge
class of complementary degree with nonzero pairing with f^*r, hence
a detecting algebraic k-cycle. This is the standard Hodge descent
along generically finite covers, not a new proof of that theorem.

A potentially more economical producer searches a family of maps
f_i:T_i->X where the source rational Hodge conjecture is known in
cycle dimension k, and whose pullbacks jointly detect the unresolved
rational Hodge classes. It needs one nonzero f_i^*r, not an isomorphism
or coverage of every ambient cohomology class. Projection formula
gives a concrete divisor or correspondence generation protocol.
For dim(T_i)=k+1, the source algebraic cycle is a divisor, so classical
Lefschetz (1,1) suffices (the OMA comparison is still a formal task).
If all f_i^* kill a residual, those maps cannot help.

For a fourfold and primitive middle class r with h*r=0, a smooth
ample hyperplane section i:D->X of class m h cannot detect r:
i_* i^*r=m h*r=0. The Gysin i_*:H^4(D)->H^6(X) is injective
by Poincare duality and weak Lefschetz (i^*:H^2(X)->H^2(D)
is an isomorphism). Thus i^*r=0. Searching only smooth ample
hyperplane sections will fail, irrespective of their positivity.
Special divisors, singular supports, non-inclusion maps or genuine
correspondences must be considered. Allowing T to map onto any
already known detecting surface would make the criterion equivalent
to the existence of the original cycle, and is not a solution.

The Lean gate verifies the push-pull nonzero step, adjoint detection,
transport through a known source detector, and strict rank increase
after a transferred seed. Algebraic cycle realization of the transfer,
actual projective morphisms, Hodge structures and duality are not
newly kernel-formalized by this gate.

## Segre producer and the exact outstanding theorem

Given an actual detector Z in X and a rational orientation of P1,
the product with P1 is a natural source of a nonzero product pairing
on Segre(X x P1), when the cross-product and cap comparisons have
been established. The supplied scaffold packages this. It does not
construct Z from an arbitrary Hodge residual. Conversely, a genuine
Segre-supported product detector would let the OMA support-lowering
argument proceed once its pushforward/cap hypotheses are established.

The challenge is hence to construct a family of source maps with
jointly detecting pullbacks without already assuming the Hodge
conjecture, or to produce the supported residual cycle directly.
The finite degree obstruction shows that no fixed ambient-invariant
cutoff is enough. The proposed arithmetic map generator and
relative-charge gate can certify successes and prune a supplied family,
but cannot justify universal generation alone.
