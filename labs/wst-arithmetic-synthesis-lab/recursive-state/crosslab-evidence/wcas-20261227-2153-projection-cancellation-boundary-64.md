# WCAS Run 196 — Projection M(P,X,C): cancellation boundary extended to n <= 64 (2026-12-27)

Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-duo-projection-lab.
Probe (Mandate A/A2 + A3 blank-filling): the cheapest probe named by
run 195's sharpened blank B-PROJ-CANCELLATION-BOUNDARY — extend the
exact singleton classification (X = {n}, P = {1}) from n <= 30 to
n <= 64 in both regimes: C+ (additions only) vs C+- (additions and
subtractions; exact cancellation admitted). Same exhaustive IDA*
method as run 195; every returned witness chain re-verified
element-by-element (each element a sum, or in C+- also an absolute
difference, of two earlier elements).

## Exact results (n = 32..64, both regimes, 33/33 each)

- l+(n) = l+-(n) for 30 of the 33 values in 32..64.
- Divergences in 32..64 — exactly three, each saving exactly 1:
  - n = 47: l+ = 8, l+- = 7. Witness: 1, 2, 4, 8, 16, 32, 48, 47
    (48 - 1 = 47).
  - n = 62: l+ = 8, l+- = 7. Witness: 1, 2, 4, 8, 16, 32, 64, 62
    (64 - 2 = 62).
  - n = 63: l+ = 8, l+- = 7. Witness: 1, 2, 4, 8, 16, 32, 64, 63
    (64 - 1 = 63).
- Combined with run 195 (equal on 2..30, divergence at 31), the full
  divergence set on 2..64 is exactly {31, 47, 62, 63}, and the saving
  is exactly 1 at every divergence found so far — no saving of 2 or
  more occurs anywhere in 2..64.

## Typed signature / pattern

Signature: minimum-witness under constraint regime C; the sole
divergence carrier remains the exact-cancellation typed component.
NEW SIGNATURE PATTERN: every divergence in 2..64 sits within distance
1 of a power of two (31 = 2^5 - 1, 47 = 3*2^4 - 1, 62 = 2^6 - 2,
63 = 2^6 - 1) and is realised by ONE overshoot to a value >= n
followed by ONE exact cancellation; no divergence requires two
cancellations, and none yields a saving above 1, in the whole range.
EXTRAPOLATED FRONTIER (hypothesis, receipts pending): for singleton
targets, l+(n) - l+-(n) <= 1 whenever the optimal C+- chain uses at
most one cancellation; the first saving-2 instance, if one exists,
requires a chain with >= 2 cancellations — cheapest probe: extend
the same IDA* to n <= 128 and count cancellations in optimal C+-
chains.

## Verdict

PROMOTE (exact boundary classification extended to n <= 64).
Transport warning from run 195 stands and now covers n <= 64:
+-only minima overstate true (+-) minima at exactly {31, 47, 62, 63}
in this range, by exactly 1 each; elsewhere in 2..64 the two regimes'
minima coincide, so +-only bounds ARE admissible there (singleton
case only — multi-target interaction is still untested).

## Blank status

B-PROJ-CANCELLATION-BOUNDARY: singleton half FILLED to n <= 64.
Remaining blank: (a) multi-target sets X (shared intermediates x
cancellation — the overshoot values 32/48/64 are reusable
intermediates, so multi-target savings could exceed the singleton
pattern); (b) n <= 128 extension / first saving-2 hunt. CE-table
seed instances now: 31, 47, 62, 63 (smallest divergence instances,
in order).

Provenance: WCAS local exact exhaustive search (IDA*), 2026-12-27,
run 196; extends run 195 (wcas-20261227-2138 note). Cross-refs the
one-framework minimum-problems identification (Prize R(T,S),
Collatz minimum realizer, Projection M(P,X,C)).
