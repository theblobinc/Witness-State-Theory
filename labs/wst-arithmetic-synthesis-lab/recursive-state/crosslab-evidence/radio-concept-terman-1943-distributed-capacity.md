# Concept record — Distributed capacity and a coil's second identity (Terman, 1943)

signature_id: radio-concept-terman-1943-distributed-capacity
source_book: Radio Engineers' Handbook (Terman, McGraw-Hill, 1943)
status: candidate

## Principle (in the source's terms)

A coil is not only an inductance. "The voltage difference that exists
between different parts of a coil produces" a distributed capacity
between its turns (Sec. 2, Par. 20, PDF p. 98 / printed p. 84), and this
parasitic capacity — with its own power factor — makes every real coil
self-resonant: below self-resonance it behaves inductively, above it
capacitively. The component's nameplate identity (an inductor) holds
only inside a frequency band; the handbook prices the parasitic term and
gives the equivalent-circuit correction (Eq. 101 region).

## Source records

- OCR slice text, PDF pp. 98–99 (printed 84–85): Par. 20, distributed
  capacity of coils, its power factor, and the resistance correction.
- Diagram records for the coil figures in the same range.

## Witnessed pair

- state_a: the component as named — an inductor of value L.
- state_b: the component as it behaves — an L in parallel with its own
  distributed C, with a self-resonant frequency where the pair cancels.
- Both states are the same physical object; the second is invisible in
  the first's name.

## Typed delta

The delta is the parasitic term itself: a typed, frequency-dependent
correction that grows until it *replaces* the named behaviour (the sign
of the reactance flips at self-resonance). It is not noise around the
identity; it is a second identity with its own resonance.

## Typed-zero behaviour

At self-resonance the coil's net reactance again passes through an
exact-cancellation zero — this time uncommanded: the operating point
where the component stops being what its name says. The handbook treats
the crossing as a boundary to stay away from, i.e. the zero is a typed
hazard state, not a neutral one.

## Verdict

ANALOGY-ONLY

Basis: the mapping to WCAS is structural, not mechanical — a WCAS
component or record likewise carries unmodelled context that can
dominate its named behaviour outside the band where the name was
earned. No WCAS object is claimed to *be* a distributed capacity; the
analogy disciplines design review (name the parasitic term, price it,
mark the band where the name holds).

## WCAS analogue candidate

None proposed as a component. Proposed as a review discipline: every
component registration states its parasitic term and the band over
which its nameplate behaviour holds — the "second identity" field —
borrowing this record's pair structure.

## Cheapest verification

Verify the Par. 20 opening passage in the OCR text of PDF p. 98
(quoted above) and the self-resonance discussion on p. 99.

## Present-day status

still-load-bearing — parasitic/distributed capacitance and
self-resonant frequency are first-order concerns in modern RF and
power magnetics; the phenomenon is unchanged, only the CAD tooling
around it is new.
