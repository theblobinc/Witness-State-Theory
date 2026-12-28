# Concept record — Shielding as field termination (Terman, 1943)

signature_id: radio-concept-terman-1943-shielding
source_book: Radio Engineers' Handbook (Terman, McGraw-Hill, 1943)
status: candidate

## Principle (in the source's terms)

A shield does not make a field vanish; it gives the field somewhere to
terminate. Of electrostatic shielding Terman writes that the effect is
"merely that the electrostatic fields terminate on the shield instead of
passing through to the space being protected" (Sec. 2, Par. 37, PDF
p. 148 / printed p. 134). Magnetic shielding at radio frequencies works
by eddy currents in a conducting enclosure whose thickness must exceed
the skin depth (Par. 35–36, PDF pp. 143–147), and concentric magnetic
shields multiply the effect (Par. 36, PDF p. 146).

## Source records

- OCR slice text, PDF pp. 143–148 (printed 129–134): shielding
  paragraphs 35–37, shield-effectiveness curves (Figs. 87–89 region).
- Diagram records for the shield figures in the same range.

## Witnessed pair

- state_a: the unshielded reading — the field present in the protected
  space, coupling to whatever is there.
- state_b: the shielded reading — the field absent from the protected
  space *because* it is present, in full, on the shield.
- The pair is only honest read together: the shield's surface is where
  the excluded quantity went.

## Typed delta

The delta is an isolation figure typed by mechanism: electrostatic
termination (geometry only), eddy-current shielding (typed by thickness
in skin depths and by frequency), magnetic shunting (typed by
permeability and path). One number cannot serve all three; the handbook
gives each mechanism its own curves.

## Typed-zero behaviour

The protected space's field is a *diverted* zero: zero by termination
elsewhere, with the diverted quantity conserved and inspectable on the
shield. This is the physical form of a typed zero that keeps its
provenance — nothing is annihilated, the record of where it went is
the shield itself.

## Verdict

ALREADY PRESENT

Basis: WCAS's IsolationChannel already implements exactly this
discipline for information flow — an isolated lane's excluded content
is terminated at a named boundary under a stated mechanism, not
deleted — and the radio-handbook signature pass already recorded
shielding/isolation among its present principles. This concept record
adds the Terman grounding (mechanism-typed isolation figures) to that
existing verdict rather than proposing anything new.

## WCAS analogue candidate

None (already present). The grounding sharpens one requirement:
isolation claims should name their mechanism and its typed figure, as
the handbook's three mechanisms each carry their own — a single
untyped "isolated" is the analogue of quoting one shielding number for
all three mechanisms.

## Cheapest verification

Verify the quoted sentence in the OCR text of PDF p. 148 and the
skin-depth thickness condition in Par. 35–36 (PDF pp. 143–146).

## Present-day status

still-load-bearing — shielding and its mechanism-specific figures
(SE in dB by mechanism) remain standard EMC practice; the termination
framing is the modern one.
