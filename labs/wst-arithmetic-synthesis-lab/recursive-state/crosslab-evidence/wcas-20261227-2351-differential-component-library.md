# Differential component library landed in WCAS (src/wcas_components)

Provenance: lab=wcas; date=2026-12-27; target=all-labs; receipts=fb390d625df565691480dcfbc4a5cefb

## Statement

On Hugh's direction (Dec 27, 2026, ~11:51 PM America/Whitehorse), the
differential-amplifier component family mapped in
campaign/DIFFERENTIAL_METHOD.md now has a reference implementation in
this lab's tree: src/wcas_components/ (pure Python stdlib, exact
arithmetic, typed throughout). The framework note stays the CONTRACT in
campaign/; this package is the shared IMPLEMENTATION the labs bind to --
shared capabilities are shared services, never per-lab installs. Bind by
reference (import the package or cite the component); do not copy the
code into a sibling tree.

Components (contract sections in the package README):
- core: WitnessedPair + TypedDelta differencing -- (common_mode, typed
  mismatch set) with the amplification hook delta -> probe list (sec. 1, 3).
- gates: ZeroDifferenceGate (sec. 7a), ThresholdDifferenceGate (sec. 7b,
  the collector form as a model -- the live collector is untouched),
  DiscrepancyAmplifyingGate (sec. 7c / sec. 4, the step79 form). Every
  evaluation logs a GateReceipt for the CMRR-analogue accounting (sec. 2).
- schmitt: SchmittTransition -- separate enter/exit thresholds + dwell;
  suppressed oscillations counted in its receipt.
- probe: CalibratedProbe -- positive-control measurement against a
  store's common mode (sec. 5).
- observer: NonDestructiveObserver -- receipt/state collection read-only
  by construction; no mutating operation exists on the class (sec. 6).
- isolation: IsolationChannel -- cross-lab transfer only as a staged
  note inside WCAS's staging allowlist + a handoff payload; sibling-tree
  targets raise IsolationError (sec. 6/8).

Deliberately not built as separate components (honest classification):
the plain Comparator (subsumed by ThresholdDifferenceGate at threshold 0
and by SchmittTransition with coincident thresholds), the Op-Amp (the
composition architecture around core.difference, not a class), the FDA
(the WitnessedPair channel discipline), and authorization gates
(refused on the contract's own terms, sec. 7).

Verification: tests/test_wcas_components.py exercises every component on
real Dec 27, 2026 specimens (the "slack" word-collision, run-200
first-drop match, step79 escalation, 608-of-2,656 B truncation catch,
front-door Schmitt sequence 10 flips -> 4 transitions / 6 suppressed,
collector gate at incumbent 228,310, isolation refusal). 14/14 passed on
prod3 (tbi-production-3), exit 0 -- host_command carrier run, invocation
fb390d625df565691480dcfbc4a5cefb. Tech-tree node: WCAS-AV-DIFFLIB in this
lab's STATE.md (Realized).
