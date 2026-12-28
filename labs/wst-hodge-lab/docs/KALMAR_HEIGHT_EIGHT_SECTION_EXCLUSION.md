# Kalmár Jacobian height-eight section exclusion

2026-12-28. Extends KALMAR_HEIGHT_FOUR_SECTION_EXCLUSION.md and
KALMAR_HEIGHT_SIX_SECTION_EXCLUSION.md. Exact finite-field arithmetic;
not a geometric Picard-rank computation or a Fermat cycle construction.

## Degree-two intersection divisor

On the existing Weierstrass K3 V^2=U^3-27 I U-27 J, with homogeneous
coefficient degrees 8 and 12 over P1, all good reductions used satisfy
the exact GF(p) squarefree degree-24 discriminant check. There are
24 irreducible I1 fibers with a smooth infinity fiber. Shioda height
of a nonzero section P is 4+2(P.O), so height eight means P.O=2.
The specialization argument in the earlier notes applies unchanged:
the effective section closure specializes to a degree-one horizontal
curve (a section) plus kF because all fibers are irreducible. The
self-intersection -2 forces k=0, and P.O=2 is preserved. In particular
the specialized section cannot equal O, whose self-intersection is -2.

The intersection divisor on the base is an effective degree-two divisor
defined over the ground field. Over F_p it can be a doubled rational
point, two distinct rational points, OR one irreducible degree-two closed
point. The last case is essential. Represent the divisor by a nonzero
homogeneous quadratic D up to scalar. In the affine coordinate use
unique monic polynomials D of degree 0,1,2; missing degree is multiplicity
at infinity. This gives p^2+p+1 possibilities: p+1 double rational,
p(p+1)/2 split and (p^2-p)/2 irreducible.

The Weierstrass coordinates have pole orders two and three per unit of
intersection with O, and transition weights 4 and 6. Thus multiply by
D^2 and D^3 to obtain homogeneous forms A and B of degrees 8 and 12:
U=A/D^2, V=B/D^3. They obey the homogeneous identity

    B^2 = A^3 - 27 I A D^4 - 27 J D^6.

At every geometric root of D, A must be nonzero (and then B is nonzero).
This means no common projective root of A,D; the check includes infinity
and the irreducible quadratic remainder test. Conversely an exact identity
with this coprimality supplies a section of height eight. The usual
extension across the base follows from properness; the exact pole orders
at D follow from the nonzero values. Hence the ansatz is exhaustive.

## Finite-field exhaustive engine

For each D, enumerate A by its values at nine distinct rational points
of P1 for p>=11; choose the nine smallest allowed sets. A homogeneous
degree-eight form is determined by those nine values. At each point,
the RHS must be square, and if D=0 then A must be nonzero. For p=7,
all eight rational points are used and one free coefficient spans the
one-dimensional interpolation kernel (the homogeneous polynomial
vanishing at all eight points). Thus no form is lost.

The meet-in-the-middle split into four and five interpolation values
uses bitsets for every remaining rational-point constraint. A pair
survives precisely if every remaining sum is in its allowed set.
Additional necessary tests evaluate at 18 representatives in F_(p^2)
using an explicit nonsquare delta and the field F_p[s]/(s^2-delta).
A value is square iff its norm a^2-delta*b^2 is square in F_p (including
zero); this follows from cyclicity of the finite-field multiplicative
group. Any polynomial square necessarily passes every such test.
After these screens construct the actual polynomial A, check projective
coprimality, form the full RHS and recover its exact polynomial square
root. A nonzero square contributes both signs. No floating point,
probabilistic sieve, or assumption that a rational-pole graph suffices.

The Python driver independently verifies every returned identity and
coprimality condition. Regression tests check the count of pole types,
all receipt tuple counts, known synthetic positive identity, and four
direct tuple controls without meet-in-the-middle or extension filtering
(three pole types at 7, one chart at 11). They also run the unfiltered
direct control on the actual irreducible-pole positive example at 11.
The synthetic example is not a smooth K3 result.

## Results

| Surface | x-base common exclusion prime | y-base common exclusion prime |
|---|---:|---:|
| 2,3 | 7 | 13 |
| 2,5 | 11 | 11 |
| 2,7 | 7 | 17 |
| 2,11 | 17 | 11 |
| 2,19 | 11 | 11 |
| 3,7 | 17 | 17 |
| 3,19 | 11 | 11 |
| 5,7 | 7 | 11 |
| 5,11 | 11 | 11 |

All 18 common-prime runs exclude heights 4,6,8 (the first two heights
from the previously committed certificates). Two additional (3,7)
prime-11 controls were run. The reverse pencil at 11 has two signed
height-eight sections with D=t^2+9t+2. Its discriminant 7 modulo 11 is
a nonsquare, so these sections would have been missed by a rational-pole
only enumeration. Both signed sections are recorded; neither is claimed
to lift to characteristic zero. The corresponding prime-17 count is zero.

20 runs, 3,178 quadratic pole divisors, 62,185,748,656 interpolation
tuples represented by the exact bitset sieve, 3,425,438,651 surviving
all rational-point conditions, 18,237 passing the extension-field
filters, 18,159 coprime exact polynomial-square candidates. (The huge
tuple count is represented by the meet-in-the-middle enumeration, not
a claim of that many individual polynomial multiplications.)

Consequently every nonzero rational section of every pencil has
Shioda height at least 10. Over a number field the same holds when a
prime of residue degree one lies over the corresponding common prime
in the table. This does not bound the height of sections over arbitrary
number fields, establish existence or nonexistence over Qbar, or give
a new independent divisor or a Fermat correspondence. The exact
geometric Picard ranks and four Fermat seeds are still open.
No new Lean/kernel qualification is claimed.

Replay all 20 stored rows, including controls, from the lab root:
```
python3 src/kalmar_height_eight_sections.py \
  --replay-receipt witnesses/kalmar-height-eight-sections.json \
  --json-out /tmp/kalmar-height-eight-replay.json
cmp /tmp/kalmar-height-eight-replay.json witnesses/kalmar-height-eight-sections.json
PYTHONPATH=src python3 -m unittest -v src/test_kalmar_height_eight_sections.py
```
The independent search command with --prime-limit 17 replays the 18
common-prime lanes; the receipt replay additionally checks the two
prime-11 controls. At the higher primes the search can take several
minutes on a single CPU.
