# Concept record — Mutual inductance and the coefficient of coupling (Terman, 1943)

signature_id: radio-concept-terman-1943-coupling-coefficient
source_book: Radio Engineers' Handbook (Terman, McGraw-Hill, 1943)
status: candidate

## Principle (in the source's terms)

Two coils share flux through their mutual inductance M. The coefficient
of coupling k = M/√(L₁L₂) prices how much of each coil's flux links the
other: "Closely coupled coils usually have a value of k of 0.5 or
greater. Coils with a coefficient of 0.01 or less are said to be loosely
coupled" (Sec. 2, Par. 13, PDF p. 79 / printed p. 65). Terman gives M for
the working geometries — parallel wires, coaxial solenoids, concentric
figures — as geometry formulas and correction tables (Par. 13–17,
PDF pp. 79–88).

## Source records

- OCR slice text, PDF pp. 79–88 (printed 65–74): coupling definitions,
  mutual-inductance formulas, Tables 16–17 correction terms.
- Diagram records for the geometry figures in the same range
  (Figs. 36–44 region; record_kind: diagram).

## Witnessed pair

- state_a: coil 1 read alone — its self-inductance L₁, its own flux.
- state_b: coil 1 read with coil 2 present and coupled — the same coil
  now carries a mutual term; energy and signal cross between the two.
- The pair is witnessed by k: at k → 0 the second reading collapses to
  the first; at k → 1 the two coils behave as one component.

## Typed delta

k is a typed, dimensionless coupling strength in [0, 1] — the delta
between the isolated and coupled readings is typed by the shared-flux
fraction, and Terman's own vocabulary bands it (loose ≤ 0.01, close
≥ 0.5). The delta is symmetric (M is the same both ways) but the
*effect* is not: it scales with each side's own L.

## Typed-zero behaviour

k = 0 is an exact statement (no shared flux) only in the ideal geometry;
in any physical layout there is residual stray coupling. The handbook
treats the loose-coupling band as a named regime rather than as zero —
a typed near-zero with its own design rules (this is the regime the
crystal-radio lane exploits for selectivity).

## Verdict

PRESENT-BUT-UNNAMED

Basis: WCAS channels (IsolationChannel, inter-lane handoffs) already
behave as couplings of varying strength, but the lab has no named typed
quantity for coupling strength between two witnessed components, with
banded regimes (isolated / loose / close / unified).

## WCAS analogue candidate

A `CouplingCoefficient` on every channel between two components or
lanes: a typed value in [0, 1] with banded regimes, recorded with the
pair it couples; k = 0 claims require the same evidence standard as any
exact zero, and the loose band is a named state, not an absence.

## Cheapest verification

Verify the definitional passage in the OCR text of PDF p. 79 (quoted
above) and one geometry formula against its figure record (Fig. 36,
two parallel wires, PDF p. 81).

## Present-day status

still-load-bearing — k and M are unchanged in modern magnetics and
wireless-power design; the banded loose/close vocabulary is still used.
