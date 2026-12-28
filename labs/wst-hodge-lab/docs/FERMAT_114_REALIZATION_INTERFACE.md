# Degree-114 realization interface

The companion Lean file `Fermat114GeometricRealization.lean` is a rational
linear-algebra interface for genuine algebraic-cycle correspondences, not a
construction of a variety, Hodge realization functor, or geometric cycle.

Let `cl : C →ₗ[ℚ] H` and `cl' : D →ₗ[ℚ] J` be the source and target
cycle-class maps, supplied by geometry. A `Transfer` supplies two maps, on
cycles and on classes, and the commutative cycle-class square. Composition
is proved. A source-cycle generator result extends to its rational span.

If a chosen target class h has pullback lift(h) in the source cycle-class
range and the push-pull identity is T.classes(lift(h)) = d·h with d≠0,
the actual normalized representative is d⁻¹·T.cycles(c), where c realizes
lift(h). This works with finite-dominant graph correspondences, provided the
geometric push-pull and well-defined cycle maps are established. The
subspace version proves realization of every target class in a subspace.
The alternate supported-surjection theorem needs only source realization
and surjectivity on the target subspace.

For two factor support maps, product trace scales arbitrary tensors by
the product a·b of the trace degrees, rather than the sum, and the
product pullback cannot annihilate a nonzero tensor. The final
`product_divisor_transfer` combines that fact with a support divisor
representative and a rational target cycle projector. It concludes the
existence of an actual rational target cycle with precisely the nonzero
projected class.

Remaining inputs in a geometric application:
- Identify the actual quotient/resolution and support spaces.
- Realize the specified graph pushforward/pullback and projector as actual
  algebraic correspondences, with compatible class maps.
- Verify on each selected carrier factor the trace scalars (or construct
  a rational support lift by surjectivity).
- Establish that the chosen support lift is a rational (1,1) class after
  Tate shifts, hence realized by a divisor by Lefschetz (1,1); or provide
  the cycle directly.
- Show the target carrier projection is nonzero. This can be done by a
  separate eigen-observation calculation; it is not a target-cycle
  assumption.

The separate `Fermat114FourCurveBridge.lean` proves exact residue
arithmetic for the alternative four-curve route. The beta word, the
surface word [6,63,102,57], and the A+B carrier pass the unit-residue Hodge
test. The beta+surface word is a permutation of the carrier plus pairs
[5,109], [6,108], [32,82]. Conditional on the realization of beta and on
geometrically sound surface, permutation, join and cancellation rules,
the carrier is realized. No geometric premise is inferred from arithmetic.
