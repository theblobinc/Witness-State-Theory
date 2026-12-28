# Signature — Feedback stability (Terman, 1943) · WCAS-AV-LOOPAUDIT grounding

signature_id: radio-signature-terman-1943-feedback-stability
source_book: Radio Engineers' Handbook (Terman, McGraw-Hill, 1943)
status: candidate

Grounding note: the pilot slice is pp. 1–150; feedback is not treated
there. This signature is grounded in Terman's own feedback section —
Sec. 5, Par. 11, "Feedback Amplifiers", printed pp. 395–406 — located
through the book's index (index OCR, PDF pp. 1019–1033: "Feedback
amplifiers, 395-406") and OCR'd under the same discipline as the pilot
(300 DPI render, tesseract, per-page text retained) at PDF pp. 409–416
(printed 395–402). It is a supplementary grounding slice for this
signature only; the pilot records proper remain pp. 1–150.

## Principle (in the source's terms)

"In the feedback amplifier, a voltage derived from the amplifier output
is superimposed upon the amplifier input in such a way as to oppose the
applied signal in the normal frequency range" (printed p. 395, Fig. 31).
Gain with feedback: A′ = A/(1 − Aβ), where β is "the fraction of the
output voltage that is superimposed upon the amplifier input" and Aβ is
the feedback factor. When Aβ is large, "the amplification becomes the
reciprocal of the fraction β … and is substantially independent of the
characteristics of the amplifier itself" (p. 395). Distortion and
cross-modulation fall by the same factor (p. 396).

The stability criterion, in Terman's statement of the Nyquist rule
("Feedback without Oscillations", p. 396): plot the real and imaginary
parts of the feedback factor Aβ for frequencies from zero to infinity;
"the resulting curve must not inclose the point X = 1, Y = 0" (Fig. 32).
In the mid-frequency range Aβ is negative (opposing); oscillation
threatens where accumulated phase shift turns it positive — at the band
edges, where stage phase shifts add toward 180° while |Aβ| is still
≥ 1 (pp. 396–398, Fig. 33). The design discipline follows: control the
rate at which the loop transmission falls off at high and low
frequencies (one flatter stage, Eq. 39's bound on Aβ for three stages,
equalization networks outside the loop, pp. 398–402, Figs. 38–39), and
the same loop also sets the amplifier's effective output impedance
(Eq. 40, p. 402).

## Source records

- OCR text, PDF pp. 409–416 (printed 395–402), Sec. 5 Par. 11:
  definition and gain relation (p. 395), distortion/SNR effects and the
  no-oscillation criterion with Fig. 32 (p. 396), phase-shift
  accumulation and Fig. 33 (p. 397), three-stage bound Eq. 39 (p. 398),
  voltage vs current feedback circuits, Figs. 34–35 (p. 399), Fig. 36
  and frequency-response effects (p. 400), response peaking Fig. 38
  (p. 401), equalization and output-impedance control, Eq. 40 (p. 402).
- Figures cited as artefacts of record: Fig. 31 (feedback amplifier
  arrangement), Fig. 32 (Aβ plotted on the complex plane — the
  stability diagram itself), Figs. 34–37 (feedback circuit forms),
  Fig. 38 (response peaking), Fig. 39 (equalization).

## Witnessed pair

- state_a: the loop closed and opposing in band — output-derived
  correction superimposed against the input; gain set by the feedback
  network (1/β), distortion suppressed by (1 − Aβ); the verdict of the
  loop is *stable correction*.
- state_b: the same loop at a frequency where phase shift has rotated
  Aβ positive with |Aβ| ≥ 1 — the correction reinforces instead of
  opposing; the loop's verdict is *oscillation*.
- The hardware is identical in the two states. What differs is the
  loop's phase history — the state is a property of the loop's whole
  frequency trajectory, not of any single reading.

## Typed delta

The feedback factor Aβ is a complex, frequency-typed delta: magnitude
and phase together. The stability boundary is the typed point (1, 0) on
the Aβ plane, and the delta that matters is the trajectory's relation
to that point (encloses / does not enclose) — a topological fact about
the whole curve, not a threshold on any one sample.

## Typed-zero behaviour

The dangerous zero here is the *phase* zero-crossing at the band edges:
the point where opposition silently becomes reinforcement. Terman's
discipline never treats mid-band behaviour as evidence about the
edges; the loop must be witnessed over the whole frequency range,
zero to infinity, before the stability verdict is issued. A verdict
read only in-band is an untyped zero — the absence of observed
oscillation mistaken for the presence of stability.

## Verdict

PRESENT-BUT-UNNAMED

Basis: WCAS-AV-LOOPAUDIT already names the practice of auditing a
verifier-around-producer loop for stability (composite-loop grounding,
Dec 28, 2026), but the lab has no signature document grounding the
audit in the primary source: the (1, 0) enclosure criterion, the
band-edge phase discipline, and the rule that the loop's verdict is a
property of its whole trajectory. This document is that grounding.

## WCAS analogue candidate

The loop-audit signature: any WCAS feedback structure (verifier around
a producer, retry/correction loops, gate re-evaluation) is audited by
(1) naming its feedback factor — what fraction of the output is
superimposed on the input, and with what sign; (2) witnessing the loop
at its band edges — the extreme regimes, not only the normal range —
for the phase flip that turns correction into reinforcement (verdict
chatter is the observed WCAS form of the oscillation state); (3)
recording the verdict as a property of the whole trajectory, with the
equalization expedient available: damp the loop's response at the
edges (rate-limit the correction, flatten one stage) rather than
reducing in-band correction.

## Cheapest verification

Re-read the criterion passage in the OCR text of PDF p. 410 (printed
396) — quoted verbatim above — and confirm Fig. 32's caption region on
the same page ("Aβ curves plotted on complex plane… the two cases
shown do not oscillate… the curves do not inclose the point"). Done at
extraction for this document.

## Present-day status

still-load-bearing — the Nyquist criterion and loop-shaping discipline
are the foundation of modern control and amplifier design, unchanged
in substance from Terman's 1943 statement; the specific tube circuits
of Figs. 34–37 are foundational-but-dropped as hardware, while the
loop mathematics they carry is not.
