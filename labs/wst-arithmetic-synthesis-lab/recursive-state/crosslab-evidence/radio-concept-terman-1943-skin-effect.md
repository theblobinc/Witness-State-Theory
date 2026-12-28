# Concept record — Skin effect and effective resistance (Terman, 1943)

signature_id: radio-concept-terman-1943-skin-effect
source_book: Radio Engineers' Handbook (Terman, McGraw-Hill, 1943)
status: candidate

## Principle (in the source's terms)

At radio frequencies the current in a conductor crowds toward the surface:
skin effect, eddy currents, and proximity effect make the *effective*
(a-c) resistance of a wire or coil many times its d-c resistance, because
the flux linkages — and hence the inductance and the current distribution
itself — are reduced in the conductor's interior (Sec. 2, Par. 4, PDF
pp. 44–51 / printed pp. 30–37). Terman tabulates the resistance ratio
(a-c/d-c) against a skin-depth parameter and gives the design consequence:
hollow or ribbon conductors, and Litz wire, recover the lost cross-section.

## Source records

- OCR slice text, PDF pp. 44–51 (printed 30–37): skin-effect derivation,
  Table 4 resistance ratios, ribbon-vs-round comparison, proximity effect.
- Table-image records for the tabulated pages in the same range
  (record_kind: table-image, cell provenance machine-read-unverified).
- Pilot OCR PDF:
  `books/radio-service-data-handbooks/ocr/terman-radio-engineers-handbook-1943-p1-150-ocr.pdf`.

## Witnessed pair

- state_a: the d-c (nameplate) reading of the conductor — resistance from
  geometry and resistivity alone, current uniform over the cross-section.
- state_b: the a-c (in-service) reading at a stated frequency — resistance
  multiplied by the tabulated ratio, current confined near the surface.

## Typed delta

The delta is a *frequency-typed ratio*: R_ac/R_dc as a function of the
skin-depth parameter. The same conductor is two different components
under the two readings, and the delta between them is carried by the
frequency, not by any change in the object.

## Typed-zero behaviour

The interior of the conductor tends toward a zero-current region as
frequency rises — but it is a *suppressed* zero (exponential crowding),
never an absent one: the interior still sets the inductance and the
loss. Collapsing the conductor to its surface reading discards the
typed interior state.

## Verdict

PRESENT-BUT-UNNAMED

Basis: WCAS's CalibratedProbe already distinguishes a nameplate reading
from an in-service reading and prices the difference, but the lab has no
named pattern for "the object's effective value is a function of the
observation frequency, with a suppressed interior that still contributes
to the state".

## WCAS analogue candidate

A frequency-typed (more generally, probe-regime-typed) effective-value
record: every measured quantity carries the regime under which it was
read, and the delta between regimes is a first-class typed ratio, with
the suppressed component retained as a typed near-zero rather than
dropped.

## Cheapest verification

Spot-check the OCR text of PDF p. 46 against Table 4's parameter
definition (z from the skin-depth equation) — the pilot manifest records
the per-page confidence for these pages; the table itself is preserved
as a table-image record for human verification.

## Present-day status

still-load-bearing — skin and proximity effects are standard in modern
RF, power-electronics, and interconnect modelling; the 1943 tables are
the same physics in pre-computer form.
