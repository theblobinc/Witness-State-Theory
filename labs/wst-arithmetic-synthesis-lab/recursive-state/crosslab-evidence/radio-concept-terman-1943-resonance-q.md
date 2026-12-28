# Concept record — Resonance and circuit Q (Terman, 1943)

signature_id: radio-concept-terman-1943-resonance-q
source_book: Radio Engineers' Handbook (Terman, McGraw-Hill, 1943)
status: candidate

## Principle (in the source's terms)

A series circuit of resistance, inductance, and capacity is at resonance at
the frequency where the inductive and capacitive reactances are exactly
equal; the current is then maximum and in phase with the applied voltage,
and the impedance is the resistance alone. The sharpness of the resonance
is measured by Q, "the ratio of the inductive reactance ωL to the circuit
resistance R" (Sec. 3, Par. 1). Coil losses are likewise expressed as an
equivalent series resistance, and the coil Q is the figure of merit that
prices those losses against the stored energy (Sec. 2, Par. 18–19).

## Source records

- Diagram record `radio-diagram-terman-radio-engineers-handbook-1943-p149-1`
  (PDF p. 149 / printed p. 135): Fig. 1, series resonant circuit; Sec. 3
  Par. 1 text defines resonance and Q in the passage above.
- Diagram record `radio-diagram-terman-radio-engineers-handbook-1943-p090-1`
  (PDF p. 90 / printed p. 76): Fig. 49 region — experimental Q as a function
  of frequency for a variety of single-layer coils (Sec. 2, Par. 18).
- OCR slice text, PDF pp. 149–150 (printed 135–136) and pp. 88–97
  (printed 74–83), from the pilot OCR PDF
  `books/radio-service-data-handbooks/ocr/terman-radio-engineers-handbook-1943-p1-150-ocr.pdf`.

## Witnessed pair

- state_a: the resonant reading — reactances cancelled, current maximum,
  phase zero; the circuit presents only its resistance.
- state_b: the off-resonance reading at the same components — current
  reduced and phase-shifted (leading below resonance, lagging above).
- The two readings are taken on the *same* circuit; only the drive
  frequency differs.

## Typed delta

Q is a typed, dimensionless sharpness: it prices the transition between
the two states. The delta between state_a and state_b is not a bare
number; it is (frequency offset from resonance) *typed by* Q — the same
offset is a large delta for a high-Q circuit and a negligible one for a
low-Q circuit.

## Typed-zero behaviour

At resonance the net reactance is zero by *exact cancellation* of two
opposing, individually large quantities (+jωL and −j/(ωC)) — not by
absence. The handbook's own curves keep the two components visible
("Zero losses / Dotted curves for low Q / Solid curves for high Q",
Fig. 2 region, PDF p. 149). This is a cancellation-zero, and the record
keeps both cancelled terms.

## Verdict

PRESENT-BUT-UNNAMED

Basis: WCAS already treats resonance/Q as a selector quality in the
radio-handbook signature pass (resonance selection priced by Q), but the
lab has no named object for the witnessed pair (resonant reading,
off-resonance reading) with Q as its typed delta, nor for the
exact-cancellation typed zero at the centre of the pair.

## WCAS analogue candidate

A `ResonantSelector` witness: a candidate is admitted with a sharpness
price; the typed delta between "selected" and "rejected" readings is the
offset scaled by the selector's Q. Cancellation at the centre is recorded
as a typed zero carrying both cancelled terms, never as an empty result.

## Cheapest verification

Recompute from the source: verify from the OCR text of PDF pp. 149–150
that Terman defines Q as ωL/R and resonance as exact reactance equality
(done for this record — text quoted above), and that the p. 90 record's
caption association (Fig. 49, Q vs frequency) passed the pipeline sample
check discipline.

## Present-day status

still-load-bearing — resonance and Q remain the working vocabulary of
RF design (filters, matching networks, oscillator phase noise); the 1943
formulation is the modern one.
