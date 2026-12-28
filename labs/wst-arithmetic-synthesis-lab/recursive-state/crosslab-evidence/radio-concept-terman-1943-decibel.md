# Concept record — The decibel as a typed ratio delta (Terman, 1943)

signature_id: radio-concept-terman-1943-decibel
source_book: Radio Engineers' Handbook (Terman, McGraw-Hill, 1943)
status: candidate

## Principle (in the source's terms)

The handbook opens its tables with the decibel table (Sec. 1, Table 1,
PDF p. 15 / printed p. 1): current and voltage ratios and power ratios
mapped to decibels. A decibel figure never states an amount; it states a
*ratio* between two amounts of the same kind, on a logarithmic scale
chosen so that cascaded ratios add.

## Source records

- OCR slice text and table-image record, PDF p. 15 (printed p. 1):
  "1. Decibel Table — Current and voltage ratio / Power ratio / Db".
- Pilot OCR PDF:
  `books/radio-service-data-handbooks/ocr/terman-radio-engineers-handbook-1943-p1-150-ocr.pdf`.

## Witnessed pair

- state_a: the reference reading (denominator of the ratio).
- state_b: the compared reading (numerator).
- Neither state is recoverable from the decibel figure alone; the figure
  witnesses the *relation* between the pair and nothing else.

## Typed delta

The decibel is the archetypal typed delta: a difference that is only
meaningful with its type (power ratio: 10·log₁₀; voltage/current ratio:
20·log₁₀) and its reference. Adding decibels composes ratios — the
delta algebra is multiplicative underneath and additive on the surface,
and confusing the two types is a category error the table's two columns
exist to prevent.

## Typed-zero behaviour

0 dB is not nothing: it is the typed statement "the two readings are
equal" (ratio exactly 1). A zero delta with the pair retained — the
handbook's table begins at this equality point and extends in both
directions (gain and loss are the same table read with opposite signs).

## Verdict

PRESENT-BUT-UNNAMED

Basis: WCAS's TypedDelta already refuses bare differences, but the lab
has no named instance of a *pure-relation* delta — one whose two states
are deliberately unrecoverable from the delta itself, with the type
(power vs amplitude) carried as part of the delta's identity.

## WCAS analogue candidate

A `RatioDelta` form of TypedDelta: stores the ratio type (power /
amplitude / count), the reference state's identity (not its value), and
the log value; equality is the typed zero of this form. Directly usable
for cross-scale comparisons in the labs (e.g. chunk-count or score
ratios across runs).

## Cheapest verification

Read Table 1 in the OCR slice (PDF p. 15) and confirm the two ratio
columns map to the same dB column with the factor-of-two relation
between their logarithms (done at extraction: the table-image record
preserves the printed table for human verification).

## Present-day status

still-load-bearing — the decibel remains the universal ratio unit of
engineering; the 1943 table is the modern definition.
