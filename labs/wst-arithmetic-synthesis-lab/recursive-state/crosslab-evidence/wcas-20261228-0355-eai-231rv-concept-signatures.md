record_id: analog-sigset-eai-231rv-20261228
record_kind: signature-set
volume_id: eai-231rv-analog-computer-manual
book_title: Information Manual for the EAI 231R-V Analog Computing System (PACE 231R-V)
author_or_series: Electronic Associates, Inc. (EAI)
pages: 60
page_classes: native-text 51, scanned 9, mixed 0, blank 0
ocr: tesseract (300 dpi PyMuPDF renders) on the 9 textless pages; mean word confidence 70.7; OCR-failed pages (<50 chars recovered): 1, 45
diagram_records: 60 page-render records emitted (density rule fired on every page — see anomaly note in the volume manifest); 39 pages carry a matched figure caption
manifest: analogue-mechanical-computers/.mm-work/manifest-eai-231rv-analog-computer-manual.json (sha256 d0872b747fd4ddacd4c3dd7013181900488bb318f0f322c891dcd5bf3f6e4fc7)
framing: The authors wrote with no knowledge of witness state theory or bijective (DUO) numeration. The WST/DUO differencing layer below is the value-add applied by this lab, not a claim about the source. Verdicts: ALREADY PRESENT / PRESENT-BUT-UNNAMED / ANALOGY-ONLY / BUILDABLE GAP.
provenance: supplied_by: Hugh (Internet Archive intake, Dec 2026); extraction: PyMuPDF + tesseract, node: prod3, date: 2026-12-28; github: excluded (corpus folder)

# EAI 231R-V Analog Computing System — concept signatures under WST/DUO differencing

Manual structure (verified from the contents, p. 3): Introduction (1);
Control Console (5) — Program Patching System (6), Automatic Extended
Read Out / AERO (6), Digital Attenuator System / DAS (9), Problem Check
System (10), Overload Indicator System (11); Mode Control (13) —
Integrator Mode Control (13), Real-Time (Relay) Mode Control (15),
High-Speed (Electronic) Mode Control (16), Mode Logic Programming (16),
Logic Conversion (18), Time-Scale Programming (18); Computing Components
(21) — Operational Amplifiers (21), Amplifier Networks (22),
Summer-Integrators (23), Summers (23), Analog Memory Units (23), Passive
Elements (24), Coefficient Attenuators (25), Servo Multipliers and
Resolvers (26), Electronic Multipliers and Resolvers (31), Diode
Function Generators (35), Diode Limiters (38), Switching Devices (38) —
Electronic Comparators (39), Function Relays (39), Digital-to-Analog
Switches (39), Function Switches (40), Noise Generators (40); Peripheral
Equipment (43) — ADIOS (43), Repetitive Operation Display Unit (44),
recorders and oscilloscopes (45–48); Computer Test Equipment (49).

The fully expanded machine (Table I, p. 7) is a typed inventory: 216
operational amplifiers in named roles (30 summer-integrators, 29 summers,
26 summers with track-and-store networks, 5 summer-inverters, 40 diode-
function-generator inverters, 30 electronic-multiplier inverters, 22
electronic-resolver inverters, plus multiplier/resolver auxiliaries),
170 coefficient potentiometers, 30 electronic multipliers, 20 diode
function generators, 25 diode limiters, 10 combination track-and-hold
units, 22 digital-analog switches, 20 electronic comparators with
function relays, mode-logic components (timers, function switches, relay
drivers, 22 logic gates), and HYDAC digital-operations interface
terminations.

---

## eai-sig-231rv-001 — Integrator mode control: state as a typed mode
- location: Mode Control, pp. 13–18 (Integrator Mode Control 13;
  Real-Time Relay 15; High-Speed Electronic 16; Mode Logic Programming
  16; Logic Conversion 18).
- construction: every integrator lives in a named mode — initial
  condition, operate (compute), or hold — and mode transitions are driven
  by a programmable logic system (mode logic patch panel, timers,
  function switches, relay drivers, logic gates). A value on the machine
  is meaningless without the mode of the component holding it.
- typed_zero_behaviour: in HOLD, an integrator's output is a stored
  value; in IC it is the loaded constant; neither is "no value". Mode is
  part of the record.
- wst_duo_differencing: the labs' records work the same way — every state
  in the tech tree carries its type/mode (Unresolved / Extendible /
  Realized), never a bare value. The 231R-V's mode logic is the hardware
  ancestor of typed state discipline.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: witness tech-tree node states; WCAS component modes.
- cheapest_verification: textual.
- present_day_status: foundational-but-dropped as console hardware; the
  pattern is still-load-bearing (solver state machines in every modern
  simulator).

## eai-sig-231rv-002 — Coefficient attenuators: parameters with read-back
- location: DAS — Digital Attenuator System (p. 9); AERO — Automatic
  Extended Read Out (p. 6); Coefficient Attenuators (p. 25): manual (25),
  servo-set (26).
- construction: coefficients are set three ways — by hand, by servo, or
  digitally (DAS) — and READ BACK automatically (AERO) and displayed on
  an electronic digital voltmeter. A coefficient is not trusted because
  it was set; it is trusted because it was read back.
- typed_zero_behaviour: a coefficient of zero is a set, displayed value —
  distinguishable from an unset potentiometer.
- wst_duo_differencing: set-then-read-back is this programme's own
  landing discipline (write, then verify by sha/read-back) in 1960s
  hardware form.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: programme-wide verify-by-effect rule.
- cheapest_verification: textual.
- present_day_status: still-load-bearing (digital potentiometers,
  calibration read-back, configuration verification).

## eai-sig-231rv-003 — Problem Check and Overload Indicator systems
- location: Problem Check System (p. 10); Overload Indicator System
  (p. 11).
- construction: the machine checks a patched problem statically before
  the run, and continuously INDICATES overloads during it. Failure is a
  first-class, displayed state of the system — never a silent wrong
  answer.
- typed_zero_behaviour: an amplifier at exactly zero and an amplifier
  railed in overload are both displayed states; the dangerous case the
  system is designed against is the plausible-but-wrong value in between.
- wst_duo_differencing: typed failure records instead of bare results —
  the same refusal that makes DUO replace bare zero with a typed record.
  A result without its check state is an incomplete record.
- verdict: PRESENT-BUT-UNNAMED
- candidate_matches: WCAS typed verdicts; fleet receipt discipline
  (results carry their verification state).
- cheapest_verification: textual.
- present_day_status: still-load-bearing (saturation flags, validity
  bits, and self-test are standard in modern conversion/DSP hardware).

## eai-sig-231rv-004 — Servo vs electronic multipliers: one function, typed implementations
- location: Servo Multipliers and Resolvers (pp. 26–30); Electronic
  Multipliers and Resolvers (pp. 31–32); potentiometer padding units
  (p. 31).
- construction: multiplication is offered by two component families with
  different typed profiles — servo multipliers (accurate, slow,
  mechanical follow-up cups and tapped pots) and electronic multipliers
  (fast, quarter-square class errors). The programmer chooses, and the
  choice is part of the problem's documentation (assignment sheets).
- typed_zero_behaviour: multiplier error near zero input is specified
  per family — the zero behaviour is an implementation property, not an
  abstraction.
- wst_duo_differencing: a WCAS signature likewise records WHICH
  realisation computes a function, because the typed error behaviour
  differs by realisation. Implementation is part of the signature.
- verdict: ANALOGY-ONLY
- candidate_matches: WCAS multiplier motifs; the Dec 2026 video-analogue
  pass (multiplier families).
- cheapest_verification: textual.
- present_day_status: foundational-but-dropped (both hardware families);
  the accuracy/speed trade-off taxonomy is still-load-bearing.

## eai-sig-231rv-005 — Diode function generators and limiters on the console
- location: Diode Function Generators (pp. 35–38): arbitrary (35) and
  fixed (36); Diode Limiters (38), bridge or feedback (Table I: 25).
- construction: arbitrary functions are patched as biased-diode
  breakpoint networks (20 DFG positions, manual or servo-set); limiters
  clamp variables to typed bounds.
- typed_zero_behaviour: a limiter's clamped output is a BOUND state,
  distinguishable from a naturally-equal value by the circuit that
  produced it.
- verdict: ANALOGY-ONLY
- candidate_matches: WCAS schmitt/limiter-class components; see
  eai-sig-handbook-005 for the method chapter.
- cheapest_verification: textual.
- present_day_status: foundational-but-dropped as hardware;
  piecewise-linear function synthesis is still-load-bearing (see
  Handbook record).

## eai-sig-231rv-006 — The hybrid interface: ADIOS and HYDAC
- location: Switching Devices (pp. 38–40) — electronic comparators with
  function relays, digital-to-analog switches, function switches;
  Peripheral Equipment — Automatic Digital-Input-Output System / ADIOS
  (p. 43); Table I lists HYDAC digital-operations interface
  terminations (26 comparators, 30 digital-analog switches, 8 mode
  relay drivers).
- construction: the analog machine is one half of a hybrid system. The
  boundary is engineered as named, typed conversion components:
  comparators digitise analog decisions, D-A switches inject digital
  control, and ADIOS moves data both ways under programme control.
- typed_zero_behaviour: a comparator's output at its threshold is a
  decision with hysteresis-class behaviour, not a zero crossing of a
  bare number.
- wst_duo_differencing: information fusion across substrates — analog
  state and digital logic exchanged through typed interfaces — is the
  direct ancestor of the programme's own construct (Hugh's name for it:
  an augmented intelligence construct and information fusion system).
  The differencing layer's contribution is to make every crossing carry
  its type with it.
- verdict: ANALOGY-ONLY
- candidate_matches: WCAS isolation components (typed boundary modules);
  xavi-router shared services as typed interfaces.
- cheapest_verification: textual.
- present_day_status: still-load-bearing — hybrid/heterogeneous
  computing (analog accelerators, neuromorphic interfaces, mixed-signal
  SoCs) has returned to the centre of the field.
