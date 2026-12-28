# WCAS Run 195 — Projection M(P,X,C): exact-cancellation boundary (2026-12-27)

Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-duo-projection-lab.
Probe (Mandate A/A2, rotation Projection; CE-table / minimum-instance line):
the three minimum problems (Prize R(T,S), Collatz minimum realizer,
Projection M(P,X,C)) are one framework, so this run probes M(P,X,C)
directly in its smallest instance class: singleton targets X = {n},
generators P = {1}, under two constraint regimes C:
  C+  : additions only (monotone chains)
  C+- : additions and subtractions (exact cancellation admitted)
The regimes differ exactly in typed-zero behaviour: C+- admits the
exact-cancellation typed state (a - a cancels to a witnessed zero);
C+ does not. Question: where does the minimum first diverge?

## Exact results (exhaustive IDA* search, both regimes, no sampling)

- l+(n) = l+-(n) for every n in 2..30 (30/30 equal; full chain table
  computed both regimes).
- FIRST DIVERGENCE at n = 31: l+(31) = 7, l+-(31) = 6.
  Witness chain: 1, 2, 4, 8, 16, 32, 31 (overshoot to 2^5, then one
  exact cancellation 32 - 1 = 31). Saving exactly 1.
- Spot checks above the boundary: l+-(33) = 6, l+-(39) = 7,
  l+-(47) = 7 (witness chains computed; no divergence claim beyond
  n = 31 without the matching l+ values).

## Typed signature / verdict

Signature: minimum-witness under constraint regime C; the divergence
is carried entirely by ONE typed component — exact cancellation.
Below 31 the component is inert (signature match between regimes);
at 31 it activates (signature mismatch with a named witness).

Verdict: PROMOTE (exact boundary classification over the stated
range). Transport consequence, recorded for all three labs: any
minimum/bound imported from a +-only table into a regime that admits
subtraction (the Prize calculator admits '-'; DUO projection admits
exact cancellation) is INADMISSIBLE as a lower bound from n = 31
upward — it overstates the true minimum, first by exactly 1 at 31.
Prize R(T,S) and Projection M(P,X,C) both live in the +- regime;
Collatz envelope bounds are a different typed component (capacity vs
demand) and are NOT touched by this mismatch.

## Blank sharpened

B-PROJ-CANCELLATION-BOUNDARY: extend the exact boundary classification
to n <= 64 and to multi-target sets X (the real M(P,X,C) case, where
shared intermediates interact with the cancellation witness — the
overshoot value 32 is itself a reusable intermediate). Cheapest probe:
the same exhaustive IDA* with multi-target terminal condition on the
existing local code; no fleet run needed. CE-table minimum-instance
blank: n = 31 singleton is now the smallest known +-only vs +-
divergence instance; record it as the CE-table seed instance.

Provenance: WCAS local exact exhaustive search (IDA*), 2026-12-27;
cross-refs the one-framework minimum-problems identification (WCAS
runs 159/162, 1503-190) and the Prize calculator spec (subtraction is
a legal op).
