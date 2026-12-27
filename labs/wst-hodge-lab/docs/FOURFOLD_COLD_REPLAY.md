# Fermat sextic fourfold: cold certificate replay

## Scope and independence

This is a second implementation of the numerical replay following
Muse Part 40. It does not use the saved period matrix as a computational
input, the Orbit class, Action, cone_completion, or the earlier packed
ternary rank engine. It shares the published geometric factor
identities, exact coefficient-ring arithmetic, determinant construction,
surface seed periods and gamma/residue normalization. Consequently it
is independent in evaluator, descriptor expansion and elimination, not
an independent proof of the geometric residue correspondence or a
separate external researcher's review.

## Exact checks

1. Reconstruct the cone defining factorization for each of the 54
   explicitly translated surface curves. Compute its residue determinant.
   Evaluate its integral period spectrum using a tensor of one-coordinate
   phases. Compare every entry against the cone of the independently
   transformed surface seed row and compare each hash with the previous
   receipt. This yields 419,904 exact equalities. Also compute each fixed
   degree-one plane pairing directly from residue coefficients, and
   compare all 54. The numerator plane pairing is -3 after adding the
   hyperplane term; the target pairing is -1. The weighted primitive
   numerator is exactly 3 times the target, not simply a congruence.
2. Reconstruct all 2,248 old rows (2,247 actual-cycle descriptors and
   one hyperplane square) including the fixed-plane column, from the
   initial basis, enlargement, closure and contact-conic certificates.
   Apply permutations to six homogeneous labels, rebase on the last
   coordinate, and apply the parity. Compute the plane pairings from
   the residue coefficient pairing formula. Every recorded extra-row
   hash and the whole 2,248 x 3,126 signed-int64 matrix hash agree.
   No saved matrix is necessary. An optional local matrix comparison
   also passed element by element. All integral arithmetic casts have
   explicit period-sum bounds.
3. Compose each of the 45 recorded orbit words by substitution on all
   six homogeneous coordinates in reverse composition order, including
   signs of adjacent swaps. Evaluate on the affine labels.
4. Ordinary byte-valued Gaussian elimination (new C++ code, no bit-plane
   recurrence) records original pivot row indices, pivot column indices
   and product of unnormalized pivots. The ordered selected minor is
   replayed as a standalone matrix, with the same determinant.

| Matrix (primitive columns) | Prime | Rank | Ordered minor determinant |
| --- | ---: | ---: | ---: |
| Pre-cone | 2 | 1751 | 1 |
| Pre-cone | 3 | 1706 | 2 |
| Pre-cone + 45 cone translates | 3 | 1751 | 2 |

The hyperplane square pairs to 1 with the fixed plane and has zero
primitive periods. Hence primitive rank plus one gives full rank 1752.
The 1751 x 1751 selected minor over F3 has determinant 2 in its recorded
pivot row order and ascending column order. This supplies a lower bound
of 1751 without invoking the prior rank routine. The upper bound is the
character census, conditional on the integral/Betti comparison. Together
with the complete two-prime discriminant restriction, the two modular
full ranks imply saturation if the identified integral cycle and ambient
period maps are the actual geometric maps.

## Replay

From the lab root:

```sh
PYTHONPATH=src python src/fourfold_cold_replay.py witnesses /tmp/fourfold.json
cmp witnesses/fourfold-cold-replay.json /tmp/fourfold.json
PYTHONPATH=src python -m unittest discover -s tests -p test_fourfold_cold_replay.py
```

Requires NumPy and a C++17 compiler. All generated matrices and executable
are transient. The compact witness contains selected minor indices,
determinants and hashes; no dense matrix or executable is published.
The exact witness is not a Lean proof of the large determinant. The full
rational and integral comparison, Lefschetz (1,1), Chow-to-Betti and the
global projective scheme construction are separate formal obligations.
