# Electric Motion circuits explainer — WCAS analogue assessment

- Source: https://www.youtube.com/watch?v=XNd9CbxFl4w
- Channel: Electric Motion
- Supplied by: Hugh, Dec 28, 2026, 12:29 AM (America/Whitehorse)
- Scope: source material for WCAS's logical semantic systems (analogue assessment). Library grounding: `src/wcas_components/` + `campaign/DIFFERENTIAL_METHOD.md` §9. Classifications: ALREADY PRESENT / PRESENT-BUT-UNNAMED / BUILDABLE GAP / ANALOGY-ONLY.

## Chapter inventory

1. The same circuits are in everything
2. The simplest circuit and Ohm's law
3. Why an LED burns out (and the resistor that saves it)
4. Voltage dividers and sensors
5. From AC to DC: diodes, bridge rectifiers and capacitors
6. Linear regulators and the 42% problem
7. Transistors and MOSFETs as switches
8. PWM, H-bridges and buck converters
9. How a phone charger works
10. RC timers and the 555
11. Quartz crystals and why 32,768
12. Amplifiers and negative feedback
13. Op-amps and comparators
14. Digital logic: inverters, NAND gates and adders
15. How a circuit remembers

## Classification

| Circuit family | Classification | Basis |
|---|---|---|
| Ohm's law / current-limiting resistor | ANALOGY-ONLY | No typed flow dropped across a dissipative element in WCAS. |
| Voltage divider (+ LDR sensor) | PRESENT-BUT-UNNAMED (weak) | CalibratedProbe is a divider in structure: planted sentinel = fixed leg, store response = variable leg, reading = the ratio. |
| Diode (one-way valve) | ALREADY PRESENT | IsolationChannel (writes flow one way, staging allowlist); invocation discipline's no-resubmit is the same one-way shape. |
| Bridge rectifier (sign-folding) | PRESENT-BUT-UNNAMED | Magnitude-of-Δ tests fold sign, unnamed, and deliberately not general: sign is a witness channel in WCAS (signed residue evaluations); blanket rectification would violate type discipline. |
| Capacitor smoothing | ANALOGY-ONLY | WCAS state-holding is evidence-count based (Schmitt), not charge based. |
| Linear regulator 7805 (~42%) | ANALOGY-ONLY | Design moral only: dissipative holding is wasteful. |
| MOSFET switch | PRESENT-BUT-UNNAMED | Control-plane/data-plane separation (small watchdog steers large lanes; small gate decision controls a large import) exists everywhere, typed nowhere. |
| Flyback diode | BUILDABLE GAP → WCAS-AV-FLYBACK | A killed lane's stored energy (in-flight units) needs a typed safe dissipation path; see STATE node. |
| PWM | ANALOGY-ONLY | Duty-cycle value encoding is not WCAS's; its one real contact — duty = evidence fraction — already lives in SchmittTransition's dwell counts. |
| H-bridge | ANALOGY-ONLY | WCAS transports are one-directional by signature. |
| Buck converter | ANALOGY-ONLY | Moral recorded: switch-and-store beats burn-off, cf. receipt reuse vs re-derivation. |
| RC timer (τ = RC) | PRESENT-BUT-UNNAMED | Schmitt dwell counts and thresholds ARE WCAS's chosen time constants, in evidence units. |
| 555 timer | PRESENT-BUT-UNNAMED | The 5-minute cadences are 555s in software: threshold watch + state flip + reset, free-running. |
| Quartz 32,768 = 2^15 divider chain | PRESENT-BUT-UNNAMED (weakest call) | The arithmetic contact is exact: the chain counts halvings, and v2 / the a_i, A_k are WCAS–Collatz's central halving counts; what's missing is the staged-counter view (each stage's output clocks the next). Caveat recorded: WCAS computes v2 directly. |
| Amplifier + negative feedback (Black 1927) | ALREADY PRESENT | DIFFERENTIAL_METHOD §9.1: the adjudication/correction loop is the feedback network; positive feedback = a lane citing its own output as its verification (named failure mode). |
| Op-amp | ALREADY PRESENT | §9.1. |
| Comparator | ALREADY PRESENT | §9.6 — every verdict/gate flip; the gate classes play the role. |
| Inverter | ALREADY PRESENT | Gate polarity. |
| NAND universality | BUILDABLE GAP → WCAS-AV-GATEUNIV | Is the three-class gate family complete for the verdicts WCAS actually issues? See STATE node. |
| Adders | ANALOGY-ONLY | Positional carry arithmetic is stdlib. |
| Memory (odd loop oscillates, even loop latches; SRAM cell) | ALREADY PRESENT | Identity, not analogy: a latch IS a bistable loop; Amendment 1's "between thresholds the state is held" is latch behaviour specified for tech-tree nodes; oscillation is the named failure mode (verdict chatter) SchmittTransition exists to suppress, with suppressed oscillations counted in its receipts. |
| Flip-flop (clocked latch) | PRESENT-BUT-UNNAMED | Tick-gated state transition is the cron discipline (ticks collect receipts, then flip node states once; the Dec 27 "ticks monitor receipts instead of advancing steps" rule is clocked-latch discipline). |
| Successive-approximation ADC | BUILDABLE GAP → WCAS-AV-SARPROBE | Comparator bisection as a probe driver over a monotone typed predicate; see STATE node. |
