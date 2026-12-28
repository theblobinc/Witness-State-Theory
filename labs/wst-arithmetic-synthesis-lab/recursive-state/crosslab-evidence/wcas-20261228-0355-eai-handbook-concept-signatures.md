record_id: analog-sigset-eai-handbook-20261228
record_kind: signature-set
volume_id: eai-handbook-analog-computation-1967
book_title: Handbook of Analog Computation, Second Edition
author_or_series: Electronic Associates, Inc. (EAI), Education and Training Department; edited by Alan Carlson, George Hannauer, Thomas Carey, Peter J. Holsberg
publisher: Electronic Associates, Inc., Princeton, New Jersey, 1967 (Publ. No. 00800.0001-3, July 1967)
pages: 396
page_classes: native-text 368, scanned 28, mixed 0, blank 0
ocr: tesseract (300 dpi PyMuPDF renders) on the 28 textless pages; mean word confidence 71.7; OCR-failed pages (<50 chars recovered): 1, 56, 75, 81, 83
diagram_records: 396 page-render records emitted (density rule fired on every page — see anomaly note in the volume manifest); 90 pages carry a matched figure caption
manifest: analogue-mechanical-computers/.mm-work/manifest-eai-handbook-analog-computation-1967.json (sha256 043581c3cdcc670346f036313cda743815738f0b870f041defb8f939c41cfde5)
framing: The authors wrote with no knowledge of witness state theory or bijective (DUO) numeration. The WST/DUO differencing layer below is the value-add applied by this lab, not a claim about the source. Verdicts: ALREADY PRESENT / PRESENT-BUT-UNNAMED / ANALOGY-ONLY / BUILDABLE GAP.
provenance: supplied_by: Hugh (Internet Archive intake, Dec 2026); extraction: PyMuPDF + tesseract, node: prod3, date: 2026-12-28; github: excluded (corpus folder)

# EAI Handbook of Analog Computation (1967) — concept signatures under WST/DUO differencing

Chapter map (verified from the table of contents, p. 8): I The Analog
Computer and Its Role in Engineering Analysis (1); II The General Purpose
Analog Computer (16); III Analog Computer Programming and Checking
Procedures (84); IV Analysis of Linear and Non-Linear Systems (135);
V Techniques in Function Generation (163); VI Transfer Function Simulation
(191); VII Transport Delay Simulation (220); VIII Repetitive Operation
(241); IX Analog Memory (248); X Problem Preparation Procedure (260);
XI Analog Computer Solution of Partial Differential Equations (279);
XII Accuracy of Analog Computer Solutions (289); XIII Examples of Efficient
Programming (296); XIV Factors in Planning and Operating an Analog
Laboratory (354); Appendices A Laplace Transforms, B Transfer Function
Circuits, C Diode and Relay Circuits, D Selected Applications Bibliography.

---

## eai-sig-handbook-001 — The integrator as state carrier; drift as typed zero
- location: Ch. II (computing components); accuracy consequences in Ch. XII.
- construction: an integrator's output is the accumulated integral of its
  inputs from a set initial condition (IC). The IC is an explicit typed
  initial state, loaded before the run.
- typed_zero_behaviour: with zero input an ideal integrator holds its IC;
  a real one DRIFTS — amplifier offset and capacitor leakage move the
  output off zero at a measurable rate. The handbook's accuracy chapter
  budgets this: "zero" on an analog machine is a drifting state with an
  error class, never a bare nothing. This is the hardware original of the
  DUO typed zero.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: WCAS differential component library (typed components,
  Dec 2026); DUO additive identity as a typed empty-magnitude record.
- cheapest_verification: textual — set Ch. XII's drift/error budget beside
  the DUO typed-zero definition.
- present_day_status: foundational-but-dropped as hardware practice;
  still-load-bearing as a discipline (integrator drift budgeting survives
  in precision analog design and in numerical ODE error control).

## eai-sig-handbook-002 — Amplitude scaling: every variable gets a typed range
- location: Ch. III, scaling sections (digest headings at pp. 98–126):
  problem-variable / maximum-value / computer-variable tables; scaled
  variables written in bracket notation, e.g. [X/25], [−Z/25] (p. 105).
- construction: before patching, every problem variable is assigned a
  scale factor mapping its expected range onto the machine's ±100 V unit.
  A variable that exceeds its scaled range overloads an amplifier — a
  typed, detectable failure, not a silent wrong value.
- typed_zero_behaviour: zero is the centre of a symmetric typed range;
  scaling records are meaningless without the range they assume.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: WCAS signature records (typed ranges on quantities);
  Collatz scaled envelopes.
- cheapest_verification: textual.
- present_day_status: still-load-bearing — range/scale analysis is fixed-
  point design, ADC full-scale discipline, and ML quantisation today.

## eai-sig-handbook-003 — Time scaling and repetitive operation
- location: Ch. III (time-scale programming) and Ch. VIII Repetitive
  Operation (p. 241): problem time is mapped to machine time by a time-
  scale factor; repetitive operation runs the solution fast and repeatedly
  for display and parameter sweeps.
- typed_zero_behaviour: n/a.
- wst_duo_differencing: a declared, recorded change of time variable —
  the run's results are only interpretable with the scale factor attached,
  i.e. time itself is carried as typed metadata.
- verdict: ANALOGY-ONLY
- candidate_matches: lab run records (every run carries its parameters as
  provenance — the same discipline).
- cheapest_verification: textual.
- present_day_status: foundational-but-dropped as a patch-panel practice;
  the concept is load-bearing (accelerated simulation, HIL testing).

## eai-sig-handbook-004 — The static check: calculated vs measured
- location: Ch. III checking procedures; TR-48 amplifier and potentiometer
  assignment sheets (p. 131) carry STATIC CHECK columns headed CALCULATED
  and MEASURED; "Detection of Errors" at p. 137 with worked discrepancy
  arithmetic at p. 138.
- construction: before any dynamic run, every patched coefficient and
  amplifier output is computed independently on paper and then measured on
  the machine; the pair must agree within tolerance or the setup is wrong.
- typed_zero_behaviour: a zero discrepancy is the certificate; a nonzero
  discrepancy is a typed record that localises the wiring/setting error.
- wst_duo_differencing: this is a WitnessedPair discipline in 1967 work
  clothes — no value is trusted from one source; the pair (calculated,
  measured) and their delta ARE the verification. The labs' sha-verified
  read-back rule is the same instinct, generalised.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: programme-wide verify-by-read-back discipline; WCAS
  static/dynamic check pairs.
- cheapest_verification: textual — the assignment-sheet columns are the
  evidence (digest p. 131).
- present_day_status: still-load-bearing (this is modern V&V and
  hardware-in-the-loop checkout).

## eai-sig-handbook-005 — Diode function generation: piecewise-linear synthesis
- location: Ch. V Techniques in Function Generation (pp. 163–190):
  biased-diode breakpoint segments approximate arbitrary functions
  (straight-line approximation of a cubic spring force, p. 166);
  exponential/sinusoidal/hyperbolic generation (p. 172); diode rounding
  near the limit voltage noted as the approximation's error source
  (p. 181); DFG setting tables V-I/V-II (pp. 188–189).
- typed_zero_behaviour: each segment is exact only at its breakpoints;
  between them the error is a typed, bounded quantity.
- wst_duo_differencing: a function is carried as a finite list of typed
  segments with an error budget — a finite witness for a continuous
  object. The modern descendant is the lookup table and the ReLU network:
  piecewise-linear functions are the native function class of both analog
  diode networks and today's neural hardware.
- verdict: ANALOGY-ONLY
- candidate_matches: WCAS function-generation motifs; diode/limiter
  families assessed in the Dec 2026 video-analogue pass (diode function
  generators appear there as a named family).
- cheapest_verification: textual.
- present_day_status: foundational-but-dropped as hardware; the
  piecewise-linear principle is still-load-bearing everywhere.

## eai-sig-handbook-006 — Transfer-function simulation from typed blocks
- location: Ch. VI (pp. 191–219): rational transfer functions realised
  from integrator/summer blocks; standard forms and high-frequency
  asymptotes (p. 202); the canonical second-order block MS² + DS + K
  (p. 203); circuit tables (Appendix B).
- typed_zero_behaviour: n/a.
- wst_duo_differencing: a system is its block diagram — composition of a
  small typed component vocabulary (integrate, sum, scale, multiply).
  WCAS is this programme restated for arithmetic: a small typed component
  library whose compositions carry logical structure.
- verdict: ANALOGY-ONLY
- candidate_matches: WCAS differential component library (core/gates/
  schmitt/probe/observer/isolation modules).
- cheapest_verification: textual.
- present_day_status: still-load-bearing (control theory's core method).

## eai-sig-handbook-007 — Transport delay as a component
- location: Ch. VII (pp. 220–240): delay realised by magnetic-tape
  record/playback loops and — notably — by analog-to-digital storage
  (digest p. 230: a 1967 digital-storage delay line); packaged "delay
  box" units (p. 239).
- typed_zero_behaviour: a delay element outputs its input's past; at
  t < delay the output is the stored initial segment — the "empty" output
  is typed by what was loaded.
- verdict: ANALOGY-ONLY
- candidate_matches: WCAS isolation/delay motifs.
- cheapest_verification: textual.
- present_day_status: foundational-but-dropped as hardware; dead-time is
  still-load-bearing in control engineering.

## eai-sig-handbook-008 — Analog memory: track-and-store with mode logic
- location: Ch. IX Analog Memory (pp. 248–259): memory units track the
  input or store (hold) it under a logic mode signal (digest p. 259:
  "MODE CONTROL SIGNAL: 1 = OPERATE (REP-OP)"); stored final values are
  read out to the plotter after the run (pp. 259–260).
- typed_zero_behaviour: a stored zero is a HELD value, distinguishable
  from no-value: the mode signal says which.
- wst_duo_differencing: state retention is a typed component with an
  explicit mode — the value and its mode are one record. That is the
  witness pattern for state: never a bare number, always number + mode.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: WCAS observer/probe components; lab STATE files
  (value + status as one record).
- cheapest_verification: textual.
- present_day_status: foundational-but-dropped as a console component;
  sample-and-hold survives inside every ADC.

## eai-sig-handbook-009 — Accuracy accounting: the error budget as method
- location: Ch. XII Accuracy of Analog Computer Solutions (p. 289) and
  the static-check arithmetic of Ch. III.
- construction: every component contributes a named error class (offset,
  drift, scale-factor tolerance, multiplier error, function-generator
  breakpoint error); the solution's accuracy is the composition of the
  budget, computed in advance.
- typed_zero_behaviour: there is no exact zero anywhere in the book's
  practice — every nominal value carries its tolerance class.
- wst_duo_differencing: the whole volume computes with TypedDeltas. The
  differencing layer names what EAI practised: a number without its error
  type is an incomplete record.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: WCAS TypedDelta; the labs' receipt discipline
  (claims carry their verification class).
- cheapest_verification: textual.
- present_day_status: still-load-bearing (uncertainty budgeting is
  metrology law, e.g. GUM).
