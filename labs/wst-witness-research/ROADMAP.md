# ROADMAP — WST Witness Research Lab

Stages follow the contract's §17 milestone implementation order. Each
stage's exit criteria are the named conformance tests
(`contract-package/v1.0/tests/CONFORMANCE_SUITE_v1_0.md`) passing against
the implementation with receipts in `results/`. A stage is not done on
narrative; it is done when its tests pass.

## Stage 1 — Foundations that need no model (WR-M2, WR-M3, WR-M5, WR-M7)

- WR-M2: ResearchGoal/v1 loader + validator against
  `contract-package/v1.0/schemas/research_goal_v1.schema.json`.
  Exit: conformance **B** (goal binding).
- WR-M3: pinned snapshot loader — read-only, commit-SHA-bound source
  records (repository, commit, path, file digest).
  Exit: conformance **C** (immutable source snapshot).
- WR-M5: candidate emitter (WitnessCandidate/v1) + promotion guard —
  `kernel_checked` without a Lean receipt MUST be rejected.
  Exit: conformance **D** (candidate/proof separation).
- WR-M7: JSONL witness/receipt store — immutable records, failures
  retained as first-class evidence.
  Exit: conformance **F** (failure retention).

## Stage 2 — Search (WR-M4)

- WR-M4: local text/symbol search over pinned snapshots only; a search hit
  is never a proof claim; absence is `not_found_in_snapshot`.
  Exit: conformance **N** (unknown vs false), with **C** still green.

## Stage 3 — Verifiers (WR-M6)

- Exact-Python verifier adapter first (input digests, code digest, bounds,
  output digest; finite scope stated exactly).
  Exit: conformance **G** (exact computation and finite scope),
  **H** (interval arithmetic — certificate vs point estimate).
- Lean-strict adapter via the fleet lean family on prod3/vm1 (never compile
  on prod4): pinned toolchain, statement binding, `#print axioms` audit,
  no `sorry`/`admit`, `native_decide` per goal policy.
  Exit: conformance **E** (Lean theorem binding).

## Stage 4 — Local runtime (WR-M1)

- WR-M1: `llama-server` adapter, loopback-only, producing
  LocalRuntimeWitness/v1 readiness levels 0–5. Levels 6–7 stay gated on
  M2–M7 all passing their smoke tests (contract §7).
  Exit: conformance **A** (local-only inference), **K** (resource caps).

## Stage 5 — Full conformance (WR-M8)

- WR-M8: the whole suite A–O as executable tests, including the groups not
  bound to earlier stages: **I** (asset-intake safety), **J** (sidecar
  compatibility), **L** (mutation denial), **M** (prompt-injection
  isolation), **O** (human-review separation).
  Exit: all mandatory tests pass with replayable receipts.

## Stage 6 — First test goal execution (WR-GOAL-001)

- Execute `goals/kalmar-boundary-audit-001.json`
  (goal_id `kalmar-boundary-audit-001`): audit of the all-orders z = −1
  Kalmár boundary coefficient identity — arithmetic identity only,
  geometric transport explicitly excluded.
- The goal's own stop conditions bind: an unavailable pinned snapshot →
  report `inconclusive`; a source-digest mismatch → stop.
- Exit: the goal closes as `verified_within_scope`, `partial`, or
  `inconclusive` with its evidence records replayable — any of the three
  is a legitimate close; an unrecorded outcome is not.

## Standing items (no stage)

- WR-ASSET-001: the `concatenated.txt` / "argon" intake stays Unresolved
  until the file is actually supplied or located; the next observations are
  the ones listed in `goals/asset-intake-concatenated-argon.json`. Nothing
  is loaded, merged, or assumed in the meantime (contract §6.2).
