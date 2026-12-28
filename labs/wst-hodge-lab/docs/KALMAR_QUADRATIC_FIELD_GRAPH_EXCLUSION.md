# Splitting degree-one graphs over quadratic number fields

2026-12-28 — new exact number-field obstruction, not geometric Picard-rank equality.

The earlier graph certificate searched projective coefficient pairs over
prime fields. We extend it to the complete quadratic extensions, so the
obstruction holds uniformly over every number field of degree at most two.

## Reduction argument

For a graph y=A/B with A,B binary linear forms over a number field K,
the pullback branch equation is the binary octic

    H = sum_ij T_ij X1^i X0^(4-i) A^j B^(4-j).

If the graph splits on the double cover over Qbar, then H is zero or
a square up to a nonzero scalar. In the nonzero case the monic root
is defined over K: over an algebraic closure the normalized root is
unique up to sign, and the monic choice is invariant under Galois
(or recover it recursively from the coefficients). This includes the
root at infinity by homogeneous degree parity.

Fix any prime of K above an odd rational prime p. Normalize the
four graph coefficients by a local uniformizer to make them integral
with at least one unit. Normalize the homogeneous square root
similarly. Since a primitive polynomial over a DVR has primitive
square (nonzero product in the residue polynomial ring), the remaining
scalar is integral. Consequently the reduction is zero or a scalar
times a square. The reduced projective coefficient vector is nonzero,
though it can acquire a common factor or become constant. We retain
all such degenerations rather than assume the graph has good reduction.

When [K:Q] <= 2, the residue degree is 1 or 2, whether or not the
prime ramifies. Either residue field embeds in F_(p^2). Therefore an
exhaustive zero-survivor result over F_(p^2) contradicts the necessary
reduction. More generally, it excludes graphs over any K that has
even one prime of residue degree 1 or 2 above the selected p. We do
not assert that all larger number fields have such a prime.

## Computation

Write F_(p^2)=F_p[s]/(s^2-delta), with delta a nonsquare. Enumerate
all first-nonzero-normalized four-tuples in projective 3-space,
q^3+q^2+q+1 for q=p^2. A square times a scalar has constant
quadratic character at its nonzero values; include both signs and
zeros. Evaluate at every point of P1(F_q), including infinity. The
character matrix is evaluated on homogeneous base and target charts,
using that rescaling a binary quartic evaluation multiplies it by a
fourth power. If A=B=0 at a point the restriction is zero there.

Retained candidates are checked by the monic polynomial square-root
recurrence and full polynomial equality, including leading-degree
parity for roots at infinity. An independent Python checker uses
the opposite (constant-term) recurrence after accounting for powers
of the affine coordinate, and directly exhausts all projective
pairs without the character filter in three F9 controls: generic,
synthetic square, and zero. It agrees on 820 pairs per control,
including all 820 survivors for each of the last two. These controls
are not smooth K3 examples.

## Exact results

| Kalmár pair | p | Projective pairs over F_(p^2) | Square survivors |
|---|---:|---:|---:|
| 2,3 | 13 | 4,855,540 | 0 |
| 2,5 | 11 | 1,786,324 | 0 |
| 2,7 | 17 | 24,221,380 | 0 |
| 2,11 | 17 | 24,221,380 | 0 |
| 2,19 | 11 | 1,786,324 | 0 |
| 3,7 | 11 | 1,786,324 | 0 |
| 3,19 | 11 | 1,786,324 | 0 |
| 5,7 | 11 | 1,786,324 | 0 |
| 5,11 | 11 | 1,786,324 | 0 |

64,016,244 projective coefficient pairs exhausted, no character-filter
survivors and therefore no exact square survivors. Selected primes
also pass the existing two-discriminant good-prime test, though the
polynomial reduction argument itself does not require smoothness.

The search is in the x-to-y chart. A nonconstant degree-one graph is
a Möbius isomorphism and its inverse is also degree one over the same
field, so this excludes either projection direction. The result is
not an exclusion of all degree-one graphs over Qbar; degree > 2
number fields without small-residue-degree primes are not covered.
Nor does it exclude higher-degree graphs, higher-degree multisections,
or produce an independent divisor/correspondence to any Fermat seed.

## Reproduction

Run from the canonical lab root:

```sh
g++ -O3 -std=c++17 -Wall -Wextra src/kalmar_quadratic_field_graph_sieve.cpp -o /tmp/kalmar_quadratic_field_graph_sieve
python3 src/kalmar_quadratic_field_graph_sieve.py --exe /tmp/kalmar_quadratic_field_graph_sieve --json-out /tmp/kalmar-quadratic.json
```

Compare the JSON with witnesses/kalmar-quadratic-field-graph-sieve-20261228.json.
The next geometric tasks remain higher-degree/field-degree candidates,
multisections and independent divisor classes, then exact nonzero
Fermat correspondence projections. No Lean/kernel geometric proof is claimed.
