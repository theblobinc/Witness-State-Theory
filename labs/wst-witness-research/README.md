# WST Witness Research Lab

**Tree:** `/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-witness-research/`
**Status:** current state — see the head of `STATE.md`.
**Created:** Dec 28, 2026 (America/Whitehorse), at Hugh's direction.

This lab tests the **Local Witness-Seeking Research Agent Contract v1.0**
(`local-witness-research-agent@v1.0`, authority mode `sandbox-test-only`,
`production_eligible: false`). The contract package — supplied by Hugh on
Dec 28, 2026, originating with his associate — is vendored verbatim under
`contract-package/v1.0/`; the lab implements the contract's §17 first
milestone incrementally and runs its conformance suite (tests A–O) against
that implementation.

The lab's core question: does a local-only, witness-seeking research worker
actually conform to the contract it claims to implement — the non-collapse
rule (a model proposal is not a proof; only deterministic verifier receipts
promote), the §7 runtime readiness ladder, commit-pinned source snapshots,
failure retention, and the promotion guards?

This is a **separate lab** with its own question set. It is related to the
Hodge lab (its first test goal, `goals/kalmar-boundary-audit-001.json`, audits
the Kalmár boundary coefficient identity whose sources live in the Hodge lab's
tree) but it never edits sibling labs' trees; cross-lab links go through
coordination handoffs only.

Layout: `README.md`, `CHARTER.md`, `ROADMAP.md`, `STATE.md`, `CHANGELOG.md`,
`LICENSE` at the root; `src/` (implementation), `tests/` (conformance suite
as executable tests), `results/` (receipts), `witnesses/` (witness records),
`docs/`, `references/`, `goals/` (ResearchGoal/v1 instances), `store/`
(JSONL witness/receipt store), `contract-package/` (the vendored contract).
Framework contracts are bound by reference in `CHARTER.md`, per
`labs/lab-template.md` — never copied into lab documents.
