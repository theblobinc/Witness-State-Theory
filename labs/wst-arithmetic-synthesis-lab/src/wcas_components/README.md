# WCAS differential component library

The reference implementation of the differential-amplifier component
family for the WST stack. The **contract** is
`campaign/DIFFERENTIAL_METHOD.md` in the prod4 tree (canonical; labs bind
to it by reference — the component family is classified there in §9, the
addendum of Dec 27, 2026). This package is the shared **implementation**
the labs bind to — shared capabilities are shared services, never per-lab
installs (Hugh, Dec 24, 2026). Directed by Hugh, Dec 27, 2026, ~11:51 PM
America/Whitehorse: "lets add those functionalities to wcas if thats
where the others reside. I like the idea that we can semantically and
software define stuff like that."

Pure Python stdlib. Exact arithmetic (int / Fraction; float evidence is
rejected where a transition record is produced). Typed throughout: a
difference here is a typed record, never a bare scalar, and the component
layer has no bare-zero semantics — an empty difference is a TypedDelta
whose mismatch set is empty, a different thing from a zero.

## Components

| Module | Component | Contract binding | Status |
|---|---|---|---|
| `core.py` | `WitnessedPair`, `TypedDelta`, `difference`, `typed_match` | DIFFERENTIAL_METHOD.md §1 (the pair, Δ, the common mode), §3 (Application A: mismatch set = the next probe); the op-amp core of §9.1 and the fully-differential pair discipline of §9.3 | built |
| `gates.py` | `ZeroDifferenceGate` | §7(a) — sha-match landing gate; Lean axiom-diff gate; a comparator against an exact reference (§9.6, §10) | built |
| `gates.py` | `ThresholdDifferenceGate` | §7(b) — Prize collector form (strictly shorter AND verified); §9.6 comparator with a calibrated reference (§9.4) | built (model; the live collector is untouched) |
| `gates.py` | `DiscrepancyAmplifyingGate` | §7(c), §4 — paired-route adjudication (step79 form) | built |
| `schmitt.py` | `SchmittTransition` | §9.7 — the family's one GENUINE GAP; implements the §9.8 hysteresis rule (adopted as Amendment 1 of campaign/WITNESS_TECH_TREE.md, Dec 28, 2026): separate enter/exit thresholds + dwell, band evidence held, suppressed oscillations counted in the receipt | built |
| `probe.py` | `CalibratedProbe` | §5 and §9.4 (current-sense: PRESENT-BUT-UNNAMED) — a planted positive control measured against the store's common mode; carries the top-k near-duplicate fraction (retrieval CMRR analogue) | built |
| `observer.py` | `NonDestructiveObserver` | §6 and §9.2 (instrumentation form: PRESENT-BUT-UNNAMED) — receipt/state collection read-only by construction; no mutating operation exists on the class | built |
| `isolation.py` | `IsolationChannel` | §6/§8 and §9.5 (isolation: ALREADY PRESENT as practice) — cross-lab transfer only as a staged note in WCAS's staging allowlist + a handoff payload; sibling-tree targets raise `IsolationError` | built |

Every gate evaluation returns a `GateReceipt` (gate class, gate id, the
pair's ids, a delta summary, the decision, detail) — the records the
CMRR-analogue accounting of §2 is counted from, per gate, per window.
There is no global CMRR, here or anywhere (§1, rule 3). §9.6's comparator
discipline is the same rule seen from the other side: a decision is a
decision *with a receipt* — the evidence pair and the threshold recorded
with the flip.

## Family members NOT built as separate components

Per §9's classifications — none of these is a missing build; each is
present in the stack in the form the contract names:

- **Comparator** — ALREADY PRESENT (§9.6): every verdict and gate flip in
  the stack is one. In this package the role is played by the gate
  classes themselves (`ThresholdDifferenceGate` at any threshold,
  `ZeroDifferenceGate` against an exact reference); a separate
  `Comparator` class would duplicate them.
- **Op-amp** — ALREADY PRESENT (§9.1) as the architecture: one typed-Δ
  core whose function is set by the contracts wired around it (the
  framework's inheritance-by-reference). There is no `OpAmp` class
  because the role is played by the composition, not by an object.
- **Fully differential amplifier** — ALREADY PRESENT (§9.3): the
  witnessed projection itself. `WitnessedPair`'s rule — value and witness
  channels carried together, never collapsed to the value alone — is the
  discipline, implemented in `core.py`.
- **Authorization gates** — not components at all (§7; §10: the absolute
  gates are isolation barriers — what crosses them is an authorization,
  not a signal). Approvals, external submission, anything under Hugh's
  handle stay absolute; no class here models them and none should be
  added.

## Tests

`tests/test_wcas_components.py` (lab tree `tests/`) exercises every
component on real specimens from Dec 27, 2026: the "slack" word-collision
(false pairing refused), the WCAS run-200 first-drop delta matching the
Collatz last-jump node, the step79 discrepancy escalation, the
608-of-2,656-byte truncation catch, the front-door Schmitt sequence
(10 naive flips → 4 transitions, 6 suppressed), the collector gate at
incumbent 228,310, the positive-control probe, the observer's read-only
API surface, and the isolation channel's refusal of a sibling-tree path.

MIT — Us's standing rule for our own work.
