# Local Witness-Seeking Research Agent — Contract Package v1.0

**Status:** implementation contract / draft; not an installed agent or production authority.

This package specifies a local-first research worker that can search pinned mathematical repositories, propose proof and counterexample candidates, run bounded verification jobs, and emit replayable witnesses for Witness-State-Theory (WST) and `rationalhodge`.

It is designed as a companion package for the Duotronics v1.6 Draft 5.3.18 witness-contract corpus. It preserves that corpus's central rule: neural, recurrent, heuristic, and model-generated outputs may propose evidence but cannot promote claims or create proof authority.

## Contents

- `contract/LOCAL_WITNESS_RESEARCH_AGENT_CONTRACT_v1_0.md` — normative contract.
- `schemas/` — JSON Schema 2020-12 contracts for goals, assets, runtime readiness, candidates, and verification receipts.
- `examples/` — a sample research goal and a deliberately untrusted model-asset intake record.
- `tests/CONFORMANCE_SUITE_v1_0.md` — acceptance and failure tests.
- `MANIFEST.sha256` — SHA-256 hashes for the files in this package (excluding the manifest itself).

## Important boundary

This package does **not** contain an LLM, weights, an NLA network, a running worker, or a compiler. It specifies how a future local worker must behave and what evidence it must emit. The actual file described informally as a `concatenated.txt` / `argon` neural-network asset was not identified in the public Duotronics or WST trees inspected for this draft. It is therefore represented as an unverified asset-intake placeholder and is not assumed to be model weights.

## Intended placement

The package can be copied into the Duotronics repository under:

`build_docs/local_witness_agent/v1.0/`

Keep it separate from the frozen `build_docs/witness_contract/v1.6 - Draft 5.3.18/` corpus until its schemas and validators have been registered and the corpus manifest has been regenerated.
