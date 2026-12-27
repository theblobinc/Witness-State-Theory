# Complete independent signed source replay and tame DFT proof

2026-12-27. This complements the parallel TAME_FACTORIZED_SOURCE_BINDING
and explicit cone primitive checks. It works in the opposite computational
direction: full characteristic-zero six-variable determinants first, then
direct finite character sums on the complete signed integer profiles.

## Independent reconstruction

The nine nonlinear seed profiles come from the independent JavaScript
polynomial engine (adapted from nonlinear_block_period_independent.mjs).
It constructs the factor equations, verifies the Fermat identity exactly,
and expands the six-variable Jacobian determinant in the Jacobian quotient.
The explicit degree-six divisor equations are independently reconstructed
from the parameters (2,+1,-1), and the surface factors are embedded using
the coordinate substitution x3 = mu^10*x5. The vertex line is appended.
Each distinct surface permutation in the signed relation is reconstructed
before any period comparison. Seven distinct cone determinants give 54,432
signed primitive entries, without loading a saved D profile or dividing
an algebraic class by 3.

For each actual signed descriptor, pull back its primitive evaluation on
homogeneous labels by adding the shifts, undoing the permutation, rebasing
to last coordinate zero, and multiplying by the permutation sign.
For the cone, sum the actual 38 terms with their signed multiplicities,
then apply each orbit word. The hyperplane correction contributes zero
primitive period. The independent exact reference-plane comparison provides
the final column. Linear rows use the independently established topological
formula. The resulting 2,293 rows have 7,776 primitive entries each.

Only after construction is the original engine loaded as comparator:
all 7,167,918 affine-plus-plane entries agree literally. Extending the old
engine's truncated affine profiles by norm relations agrees literally for
all 17,830,368 primitive entries. The new profiles themselves annihilate
all 14,858,640 coordinate norm sums. Reduction to the integral presentation
gives the same 2,293 × 2,606 signed matrix. Both 1,752-square minors agree
with the exact SHA-256 binding manifest; the underlying raw source entries
were compared directly. These are arithmetic comparisons conditional on
the cited Pham and residue/Betti identification.

## Direct selected tame projection

For a selected wild coordinate w and tame character a, use the complete
signed integer profile v and compute the character sum directly:

    sum_{t in (Z/q)^5} omega^(-a·t) v(qw+pt).

There is no use of the previous axis-transform implementation, prior
pivots, or saved projected arrays as inputs. At p=2, coefficients are
computed in the explicit four-element multiplication table; nontrivial
Frobenius representatives are expanded by applying each entry to 1 and
omega. At p=3 the sum uses signed parity coefficients modulo 3.
Every ground-field literal is compared directly to the published block:

| Prime | Blocks | Ground entries |
|---|---:|---:|
| 2 | 122 | 36,341 |
| 3 | 32 | 113,221 |
| Total | 154 | 149,562 |

This gives another independent check of the selected source binding,
complementary to the factorized computation in the parallel lane.

## Lean theorem qualification

HodgeTameLocalDFT defines the actual cyclic DFT tables over Fin 4 and Fin 3,
including the negative exponent convention, inverse normalization (1 in
F4, 2 in F3), inverse identities and positive shift/character identities
for arbitrary functions. HodgeTameTensorDFT proves local orthogonality,
Frobenius covariance, finite coefficient laws and the full five-axis
inverse theorem by composing the five explicit coordinate maps and
reversing them. No compiler-trust axioms or old rank checker are imported.
Production-4 qualifies both in Lean 4.35.0: 12 and 20 audited declarations,
one axiom-free and 31 standard-only. Source, dependency and compiled
artifact hashes were confirmed by separate readback.

The third module HodgeTameProjectionPilot evaluates all five axes on
1,343 literal signed input integers. It verifies nine field entries: the
complete p2 character-zero 1×1 projected matrix, the complete p2 block-1
2×2 projected F4 matrix, and four entries of p3 block-0. The Lean compile
returned rc0 in 35.415 seconds, despite the MCP response timeout; a
subsequent terminal receipt and independent source/olean readback prove
completion. Its nine axioms audits are standard-only. The pilot proves
the encoded transforms on the stated literal arrays; it does not
formally derive those arrays from actual algebraic cycles or prove the
rank of all projected matrices. Projected rank block qualification remains
4/154, not increased by these input checks.

These theorems establish invertibility and the stated local character
identities, not yet the identification of encoded coefficient types with
Mathlib fields or the direct-sum spanning/determinant assembly. In
particular the remaining kernel-checked concrete source literals are a separate gate
from the computational replay, and literal source geometry and actual
Chow-to-Betti/Pham maps are still not instantiated in Lean.

## Reproduction

From lab root:

    PYTHONPATH=src python src/bind_signed_profiles.py witnesses src/nonlinear_cone_profiles_independent.mjs witnesses/nonlinear-plane-intersections.json witnesses/tame-block-rank.json /tmp/independent-primitive-binding.json
    PYTHONPATH=src python -m unittest discover -s tests -p test_independent_primitive_binding.py -v

The literal projection pilot can be regenerated with the same inputs:

    PYTHONPATH=src python src/export_tame_projection_pilot.py witnesses src/nonlinear_cone_profiles_independent.mjs witnesses/nonlinear-plane-intersections.json witnesses/tame-block-rank.json /tmp/HodgeTameProjectionPilot.lean /tmp/tame-projection-pilot.json

The three regression tests cover orientation action, direct CRT sum and
published witness counts. Full reconstruction was separately executed.
No change to the original full-width kernel progress counters; the
general Hodge conjecture and unconditional geometric sextic Lean theorem
remain open.
