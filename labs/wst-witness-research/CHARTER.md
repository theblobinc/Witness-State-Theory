# CHARTER — WST Witness Research Lab

Established Dec 28, 2026 (America/Whitehorse) at Hugh's direction.

## Mission

Test the Local Witness-Seeking Research Agent Contract v1.0
(`contract-package/v1.0/contract/LOCAL_WITNESS_RESEARCH_AGENT_CONTRACT_v1_0.md`)
by implementing its §17 first milestone incrementally and running its
conformance suite (`contract-package/v1.0/tests/CONFORMANCE_SUITE_v1_0.md`,
tests A–O) against the implementation, with receipts for every claim.

## Scope

In scope:

- The §17 milestone components: local `llama-server` adapter (loopback-only),
  ResearchGoal/v1 loader/validator, read-only commit-pinned snapshot loader,
  local text/symbol search, WitnessCandidate/v1 emitter with promotion guard,
  exact-Python and Lean-strict verifier adapters, JSONL witness/receipt store.
- The conformance suite A–O as executable tests against that implementation.
- One test goal: `WR-GOAL-001`, the Kalmár boundary audit
  (`goals/kalmar-boundary-audit-001.json`) — an audit of the all-orders
  z = −1 Kalmár boundary coefficient identity, arithmetic identity only;
  geometric transport is explicitly excluded by the goal itself.
- One asset-intake record: `WR-ASSET-001`, the `concatenated.txt` / "argon"
  intake (`goals/asset-intake-concatenated-argon.json`). The file has NOT
  been located. `auto_load_allowed: false`. Nothing about it is assumed.

Out of scope:

- Any production use of the worker this lab builds. The contract's own
  boundary binds: authority mode `sandbox-test-only`,
  `production_eligible: false`.
- Repository mutation by the worker: no commits, pushes, PRs, or edits to
  canonical sources. Suggested patches go to a task patch directory only.
- External model APIs, cloud fallback, or any non-local inference.
- Merging, loading, or injecting the unidentified `concatenated.txt` /
  "argon" asset (contract §6.2, §17).
- Editing sibling labs' trees. Cross-lab links are coordination handoffs.

## Authority boundary (the contract's, adopted verbatim as lab law)

- The worker built here has **no production authority**, **no repository
  mutation rights**, **local-only inference**, **no external model APIs**,
  **no cloud fallback**.
- Non-collapse rule: goal, asset, model output, candidate, computation,
  verifier result, human review, claim status, and authority status remain
  distinct objects. Model confidence, agreement, recurrence, or retrieval
  rank never promote a claim. Only a declared deterministic verifier profile
  and its replayable receipt establish a verification level.
- `unknown` is never reported as `false`; `not_found_in_snapshot` is never
  reported as `does_not_exist`.

## Framework binding (by reference, per labs/lab-template.md §3)

- Execution model: `campaign/WITNESS_TECH_TREE.md` (tech tree; node states
  are witness classifications; hysteresis Amendment 1 governs transitions).
- Framework overview and contract registry: `campaign/WST_FRAMEWORK.md`.
- Lab shape: `labs/lab-template.md`.
- Notation: witness layer typed (DUO/typed zero); bare-zero language is a
  defect outside the code layer.
- Licence: MIT (framework contract F12) — see `LICENSE`.

## Provenance

The contract package was supplied by Hugh on Dec 28, 2026, from his
associate — a separate question set from the Hodge lab's, housed in its own
lab for that reason. Source zip sha256:
`10f275754036d8a378872dc56d3ab432dc54205894449907314b8012b2488e9b`.
The package is vendored verbatim at `contract-package/v1.0/` and verified
against its own `MANIFEST.sha256` (see `STATE.md` build entry).
