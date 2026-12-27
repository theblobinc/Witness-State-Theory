# Trace-Replay Certificates — design (Tier 2, Expansion Programme)

2026-12-25, twenty-ninth programme run. Gate cleared the same run:
the Collatz Farkas emitter proved out (see below), so this design —
the programme's last remaining item — is now delivered, with a
working prototype checker (`expansion/trace_replay.py`, self-test
PASS 6/6 including the real Farkas case-1 fixture).

## The pattern (generalized from Farkas)

A fast kernel (C/Python, node-side) does the search; it emits a
compact certificate that a slow, independent, exact checker replays
from the format spec alone. The checker shares no code with the
emitter, contains no search, and its verdict is the record. Three
disciplines are invariant across kinds:

1. **Exact arithmetic only** (int / Fraction); no floats in payloads.
2. **Stale-Carrier stamp on every certificate** (Tier 0a):
   (git_sha, schema_version, monotonic_run_id, input_hash).
3. **Named non-verdicts**: caps and malformed input return
   UNKNOWN_OVER_CAP / REJECTED(reason), never a truncated verdict;
   computational evidence is never labelled proof.

## Certificate kinds (v1)

- **linear_combination** — the Farkas shape, kernel-agnostic:
  system rows + non-negative multipliers + conclusion; validity is
  the exact combination equations; an all-zero-coeff, negative-rhs
  conclusion is CONTRADICTION_CERTIFIED. Already proven by the
  Collatz endpoint-squeeze emitter/checker pair.
- **word_trajectory** — a recorded step-exponent word replayed from
  its start; each recorded exponent must equal the true v2 at that
  step and the replay must land on the claimed endpoint. First
  consumer shape: Collatz prefix-ladder traces (the ladder currently
  re-derives these in Lean; a trace certificate is the cheap
  pre-filter, Lean remains the gate).

Future kinds enter by the same route: a format block in this design,
an independent checker branch, and a self-test with a tamper case —
never by extending an emitter's own word for itself.

## Gate evidence (Farkas emitter proving out)

Collatz workspace, 2026-12-25 10:56 AM PCT:
`farkas_emitter.py` (14,006 B) + independent `farkas_checker.py`
(9,522 B); case 1 (word (3,4), n0=13) and case 2 (length-5 prefix of
n0=9) certificates VERIFIED by the independent checker; case 3
(binding class (63,34,54)) and case 4 (length-18 ladder survivor,
genuine realizer 65535) are ADMISSION_NOT_A_CERTIFICATE records,
also VERIFIED as admissions (the squeeze honestly not firing).
Checker self-test PASS: 4 case files verify, 4 tamper variants
rejected. No external irrationality constant enters any certificate.

## Adoption

Per-lab, at their next kernel touch (not duplicated by this
programme): kernels emit, `trace_replay.py`-style independent
checkers verify, receipts carry the Tier 0a stamp. The generic
prototype here is the reference checker for the two v1 kinds.

MIT, (c) Us / TBI Contracting Inc.
