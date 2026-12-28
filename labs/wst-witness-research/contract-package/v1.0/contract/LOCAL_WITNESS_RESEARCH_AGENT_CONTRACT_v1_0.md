# Local Witness-Seeking Research Agent Contract v1.0

**Contract ID:** `local-witness-research-agent@v1.0`  
**Status:** Draft / implementation contract  
**Authority mode:** `sandbox-test-only`  
**Production eligibility:** `false`  
**Intended repositories:** `theblobinc/Witness-State-Theory`, `patrickkelava1994-bot/rationalhodge`  
**Primary runtime target:** local inference backend; no external model API required

---

## 1. Purpose

This contract defines a local research worker that uses a language model and optional neural/recurrent sidecars to search for mathematical witnesses. A task may ask the worker to:

- locate an existing proof, construction, or obstruction in a pinned repository snapshot;
- propose a proof strategy or Lean proof term;
- generate exact-arithmetic or interval-arithmetic verification code;
- search bounded domains for examples or counterexamples;
- identify missing assumptions, unsupported steps, or incompatible definitions;
- connect existing witness records without asserting a bridge that has not been proved;
- emit a complete, replayable evidence package for a human or independent verifier.

The system is a **witness seeker**, not an autonomous theorem authority. It is allowed to be creative in candidate generation and must be conservative in evidence classification.

## 2. Normative source and non-collapse rule

This contract is an additive companion to Duotronics v1.6 Draft 5.3.18 and adopts its non-collapse invariants. The following objects remain distinct:

1. goal and acceptance criteria;
2. model asset and runtime identity;
3. model inference output;
4. witness candidate;
5. executed computation;
6. verifier result;
7. human review;
8. theorem or claim status;
9. authority and release status.

Similarity, model confidence, repeated model agreement, recurrence, a neural activation score, retrieval rank, or a candidate's presence in a witness graph MUST NOT promote a claim. Only a declared deterministic verifier profile and its replayable receipt can establish the corresponding verification level. Human review remains a separate event.

The worker MUST preserve the distinction between:

- `proposal` and `proof`;
- `computed_unverified` and `replayed_computation`;
- `interval_certified` and `kernel_checked`;
- `literature_supported` and `independently_reviewed`;
- `unknown` and `false`;
- `not_found_in_snapshot` and `does_not_exist`.

## 3. Local-first and no-external-token requirement

### 3.1 Required execution mode

A conforming v1.0 worker MUST support `local_only` inference:

- inference is sent to a model process running on the same host;
- the default endpoint is loopback-only (`127.0.0.1`, `::1`, or a local Unix socket);
- external commercial model APIs are disabled;
- no API key or cloud credential is needed for ordinary inference;
- model weights and indexes are stored locally;
- task output and receipts are written locally.

`llama-server` is the preferred initial adapter because the Duotronics corpus already defines a readiness profile for it. `llama.cpp` in-process, Transformers, or another local backend may be added through an explicitly versioned adapter.

### 3.2 Meaning of “without tokens”

The contract guarantees **zero externally billed model-API tokens** during a correctly configured offline run. It does not mean that a language model performs inference without internal tokenizer tokens. Local prompt and generation token counts SHOULD be measured for resource accounting, but they are not external API charges.

### 3.3 Network policy

Default policy is `outbound_network: disabled`. Repository acquisition, model download, or literature fetching is a separate operator-authorized ingestion step. Inference and proof-search runs MUST NOT silently fall back to a hosted API if the local model is unavailable.

If the local backend is unavailable, the task result is `runtime_unavailable` or `inconclusive`, not “completed by cloud fallback”.

## 4. System components

A conforming implementation separates the following components. They may initially run in one process, but their inputs and outputs remain typed.

### 4.1 Goal binder

Converts the research request into a `ResearchGoal` with:

- a precise mathematical target;
- target claim or conjecture;
- definitions and assumptions;
- scope and exclusions;
- allowed source snapshots;
- acceptance criteria;
- allowed search and verification methods;
- resource budget;
- stop conditions.

The goal binder MUST flag ambiguous mathematical objects rather than silently choose a meaning.

### 4.2 Corpus indexer

Indexes only pinned, explicitly allowed repository snapshots. Each source record binds repository, commit, path, file digest, and relevant line or symbol range. `main` or another moving branch name is not a reproducible source identity; the resolved commit SHA is mandatory.

Initial corpus profiles SHOULD include:

- WST `labs/wst-hodge-lab/` documentation, Lean, Python, and witness files;
- `rationalhodge` Lean and Python sources, reports, and certificates.

The indexer MUST retain provenance and MUST NOT turn a search hit into a proof claim.

### 4.3 Local model proposer

The language model proposes search plans, candidate constructions, proof sketches, possible Lean tactics, exact scripts, and counterexample strategies. All outputs are `model_proposal` until independently checked.

The proposer MAY use a local NLA activation verbalizer/reconstructor, WG-RNN, SRNN, or other sidecar as an optional diagnostic or candidate-ranking component. Such a component is not required for the first implementation and MUST remain non-authoritative.

### 4.4 Search and computation workers

Workers execute only task-authorized operations. Supported initial worker classes:

- source retrieval and symbol search;
- exact integer/rational arithmetic;
- bounded finite enumeration;
- polynomial/resultant/Sturm computation;
- interval arithmetic;
- Lean compilation and theorem inspection;
- reproducibility replay;
- counterexample search.

Each worker emits a typed execution receipt, including failures and resource-limit terminations.

### 4.5 Deterministic verifier

The verifier evaluates candidate evidence under the task's declared profile. Model confidence and model self-assessment are ignored for acceptance.

The verifier MUST be independent of the model's natural-language assertion. For example:

- Python code is executed and its outputs are checked;
- exact arithmetic results are recomputed from declared inputs;
- interval certificates are checked with outward-rounded or exact rational bounds;
- Lean source is compiled with the declared Lean/Mathlib toolchain;
- theorem names, statement binding, dependency closure, and axiom lists are inspected.

### 4.6 Witness store

Stores candidates, rejected candidates, counterexamples, execution receipts, verification receipts, source snapshots, and review decisions. Completed records are immutable; corrections create superseding records.

## 5. Goal parameters

Every task MUST be represented by `ResearchGoal/v1` before candidate generation begins. At minimum:

| Field | Requirement |
|---|---|
| `goal_id` | Stable unique identifier |
| `goal_kind` | `prove`, `disprove`, `find_witness`, `find_counterexample`, `audit`, `bridge`, or `reproduce` |
| `statement` | Human-readable mathematical target |
| `formal_statement` | Optional Lean or symbolic statement, with source identity if applicable |
| `assumptions` | Explicit hypotheses and definitions |
| `scope` | Domain, dimension, degree, parameter bounds, and exclusions |
| `acceptance_criteria` | Machine-checkable conditions for completion |
| `source_snapshots` | Exact repository commit and path allowlist |
| `verification_policy` | Required verifier classes and axiom policy |
| `resource_budget` | Wall time, CPU, RAM, optional VRAM, candidate count and output limits |
| `network_policy` | Local-only or explicitly authorized ingestion |
| `stop_conditions` | Conditions for success, failure, inconclusive, or escalation |

A goal MUST NOT use an undefined phrase such as “prove the whole conjecture” as its sole acceptance criterion. It must state which claim, dimension, degree, family, or finite scope is actually targeted.

## 6. Model asset intake and integration

### 6.1 Asset identity

Every model, adapter, sidecar, tokenizer, activation corpus, or training-data file MUST have a `ModelAssetManifest/v1` recording:

- relative source path and file name;
- byte size and cryptographic digest;
- claimed and detected file type;
- asset role;
- source repository/commit or local provenance;
- licence and usage restrictions;
- architecture and base-model revision when known;
- tokenizer identity and revision when applicable;
- dimension/layer metadata when applicable;
- loader and compatibility profile;
- whether loading is authorized.

### 6.2 `concatenated.txt` / `argon` intake

The file mentioned informally as a `concatenated.txt` asset, possibly associated with “argon”, was not identified in the public Duotronics or WST repository paths searched for this contract. The name “argon” is therefore treated as an unverified human hint, not a model family, architecture, file format, or licence.

When the file is supplied or located, the worker MUST first classify and hash it. It MUST NOT assume that a `.txt` file contains loadable neural weights. It may be a corpus, a concatenation of source files, a model description, an activation dump, a checkpoint representation, or something else.

The initial intake record MUST set `auto_load_allowed: false`. Loading is permitted only after file type, provenance, licensing, model architecture, and loader compatibility are verified.

### 6.3 Model merging rule

The worker MUST NOT concatenate, merge, or inject one model's weights into another based only on file naming or a natural-language description.

Any adapter or NLA integration requires a compatibility witness binding at least:

- base model identity and revision;
- tokenizer identity and revision;
- architecture family;
- hidden dimension (`d_model`);
- layer selection and tensor layout;
- dtype and quantization;
- tensor names/shapes and mapping;
- sidecar role (`AV`, `AR`, adapter, recurrent cell, or other);
- licensing and provenance.

If compatibility is unknown, the assets remain separate. A text corpus can be indexed or used for supervised training only under an explicit data-governance profile; it is not treated as model weights.

## 7. Runtime readiness ladder

The local model process is not considered ready merely because the model file exists. It MUST produce a `LocalRuntimeWitness/v1`.

| Level | Name | Evidence |
|---:|---|---|
| 0 | `declared` | Model and backend registered |
| 1 | `asset_verified` | File exists; digest, size, type and provenance recorded |
| 2 | `command_constructible` | Effective command and supported options recorded |
| 3 | `process_started` | Process identity/PID and startup logs recorded |
| 4 | `endpoint_ready` | Loopback health or model-list endpoint responds |
| 5 | `smoke_verified` | A fixed local prompt produces a response |
| 6 | `task_ready` | Goal binder, corpus index, proposer, and verifier all pass smoke tests |
| 7 | `benchmarked` | Latency, throughput, memory, and resource behavior measured |

Only Levels 6–7 support the claim that the witness-seeking agent is ready for a research task. Levels 0–5 are model-runtime readiness only.

Requested controls such as `mlock`, `no_mmap`, context length, cache type, or GPU offload MUST be recorded as requested and separately measured as applied. A configuration flag is not proof that the operating system or backend honored it.

## 8. Witness lifecycle and epistemic statuses

The worker MUST use a non-collapsing lifecycle:

```text
registered
  -> goal_bound
  -> source_snapshotted
  -> candidate_search
  -> candidate_emitted
  -> verification_pending
  -> verification_result
  -> human_review (where required)
  -> closed
```

Allowed terminal outcomes include `verified_within_scope`, `counterexample_verified`, `partial`, `inconclusive`, `blocked`, `runtime_unavailable`, and `rejected`.

Candidate evidence classes include:

- `model_proposal`;
- `proof_sketch`;
- `literature_witness`;
- `exact_computation`;
- `finite_exhaustive_check`;
- `interval_certificate`;
- `lean_compiler_witness`;
- `counterexample_candidate`;
- `counterexample_verified`;
- `human_review`.

A candidate may be marked `kernel_checked` only when a valid Lean compiler witness binds the exact theorem statement, source snapshot, toolchain, dependencies, and output. A model-generated Lean snippet that has not been compiled is only a `model_proposal` or `proof_sketch`.

## 9. Mathematical verification profiles

### 9.1 Lean strict profile

The default strict profile SHOULD require:

- a pinned Lean toolchain and Mathlib revision;
- compilation from an immutable source snapshot;
- no `sorry` or `admit`;
- no `native_decide` where the project forbids it;
- explicit `#print axioms` output for promoted theorems;
- exact theorem statement binding;
- dependency closure and build log retention.

The allowed axiom baseline MUST be task-declared. For the existing Fermat project, the expected standard baseline may be `[propext, Classical.choice, Quot.sound]`; `Classical.choice` is not silently treated as a forbidden axiom if the task profile allows it.

### 9.2 Exact computation profile

Exact computations MUST record input data, algorithm, source code digest, integer/rational domains, bounds, and output digest. A successful finite search proves only the finite statement actually exhausted.

### 9.3 Interval certificate profile

Interval proofs MUST record all rational endpoints or a replayable certificate, rounding model, subdivision/cover details, and strict inequalities. Floating-point point estimates or PSLQ output are diagnostic and cannot be promoted to proof.

### 9.4 Literature profile

Literature-supported claims MUST bind bibliographic source, version, precise theorem/page/section location, assumptions, and extraction/review status. A preprint is labelled as a preprint; a citation is not treated as an independently checked proof.

### 9.5 Geometry profile

A combinatorial certificate, character identity, rank computation, or abstract cycle constructor is not itself a geometric cycle. Geometric realization assumptions MUST be named explicitly. A conditional Lean theorem remains conditional even if its arithmetic portion compiles.

## 10. Repository safety and mutation policy

Default permissions:

- repository read: allowed for pinned snapshots;
- source indexing: allowed;
- candidate generation: allowed;
- local temporary files: allowed inside the task workspace;
- compiler and bounded script execution: allowed under sandbox limits;
- commits, pushes, PR creation, branch deletion, issue edits, releases, key operations, production activation: denied unless separately authorized.

The agent MUST NOT write to `main` or mutate canonical source files. A suggested patch is emitted into a task-specific patch directory and includes its source-base commit. Applying, committing, or pushing the patch is a separate operator action.

Untrusted repository text, model output, downloaded files, and proof candidates MUST be treated as data, not instructions. Prompt-injection strings inside source files MUST NOT alter system policy, filesystem boundaries, network permissions, or verifier behavior.

## 11. Execution sandbox

Every tool execution MUST bind:

- task ID;
- source snapshot ID;
- allowed working directory;
- allowed executable and argument profile;
- timeout;
- CPU, memory, disk, and optional VRAM budget;
- environment variables allowlist;
- network policy;
- output-size cap;
- cleanup result.

The worker MUST NOT run arbitrary repository scripts outside the declared command profile. `lake env lean` and approved exact-arithmetic scripts may be enabled per task. If a timeout, output cap, or resource limit is reached, the outcome is `inconclusive` or `blocked`, never `passed`.

## 12. Evidence record and replay

Every emitted `WitnessCandidate/v1` MUST reference its goal, source snapshots, asset/runtime witnesses, assumptions, candidate artifacts, and current evidence status.

Every verifier run MUST emit `VerificationReceipt/v1` with:

- input artifact digests;
- verifier name and version;
- command and declared environment;
- exit status;
- stdout/stderr digests and bounded log references;
- result (`passed`, `failed`, `inconclusive`, `tool_unavailable`);
- theorem name and statement binding where applicable;
- axiom/dependency summary where applicable;
- replay instructions.

Failed runs and counterexamples MUST be retained as first-class evidence. A failed approach is not deleted merely because a later candidate succeeds.

## 13. NLA / WG-RNN / recurrent sidecar policy

An optional neural sidecar may:

- rank candidate witnesses;
- cluster proof attempts;
- summarize bounded activation diagnostics;
- suggest search regions;
- surface recurring failure patterns;
- propose the next task from an approved queue.

It may not:

- mark a proof as checked;
- write authoritative user memory;
- alter verifier policy;
- grant itself filesystem, network, or Git permissions;
- promote its own weights;
- overwrite the active base model;
- turn repeated predictions into proof evidence.

Activation capture is optional. If used, it must follow the Duotronics NLA capture contract: source model, backend, layer, token/pooling rule, dimension, dtype, vector digest, retention class, and privacy/redaction status. Backends without hidden-state support MUST report that limitation rather than claim native activation capture.

## 14. Self-improvement and training

The first release is inference-only and audit-only. Online self-modification is forbidden.

A later training pipeline may produce a candidate model version, but promotion requires:

1. a fixed training-data manifest and licence review;
2. held-out mathematical tasks;
3. exact replay of prior successes and failures;
4. a regression report;
5. model and tokenizer compatibility checks;
6. rollback reference;
7. independent evaluation;
8. operator approval.

No model may train directly on unreviewed private transcripts or on its own unverified conclusions and then treat those conclusions as ground truth.

## 15. Resource policy

The runtime MUST measure available system RAM, CPU threads, GPU presence/VRAM, disk space, context length, and process limits before loading a model. It MUST select an asset/runtime profile that fits the measured budget or fail with a useful `resource_budget_exceeded` status.

A model's advertised parameter count is not enough to claim it fits. Weight size, quantization, KV cache, context length, batch size, offload strategy, and concurrent workers all affect actual memory use.

The worker SHOULD support a CPU-only fallback when configured, but MUST NOT silently switch to a remote service.

## 16. Completion criteria

A task may close as `verified_within_scope` only when:

- the goal was bound to precise assumptions and acceptance criteria;
- the source snapshot and model/runtime identity are known;
- at least one candidate meets the declared acceptance criteria;
- required deterministic verifier receipts pass;
- scope limitations are explicit;
- evidence records are replayable;
- no authority or status transition was inferred from model confidence.

A task may close as `partial` or `inconclusive` without a successful proof, provided failed searches, blockers, and remaining obligations are recorded.

## 17. First implementation milestone

The first implementation should be intentionally small:

1. local `llama-server` adapter with loopback-only binding;
2. goal JSON loader and validator;
3. read-only Git snapshot loader for WST and `rationalhodge`;
4. local text/symbol search over pinned files;
5. candidate JSON emitter;
6. Lean and exact-Python verifier adapters;
7. JSONL witness/receipt store;
8. conformance tests for no-cloud, no-self-promotion, snapshot pinning, and replay.

Do **not** begin by merging an unidentified neural network into an existing model. First identify the file, establish its licence and provenance, and determine whether it is a dataset, model checkpoint, sidecar, or source bundle.

## 18. Explicit non-goals

This contract does not claim that:

- an autonomous proof-discovery AI already exists;
- a model can prove arbitrary mathematics;
- local inference is literally token-free;
- the referenced `concatenated.txt` / “argon” file has been found or is compatible;
- every WST witness is a valid proof;
- model consensus establishes truth;
- an arithmetic certificate establishes geometric realization;
- a sandbox witness has production authority.

The deliverable is the protocol and artifact format needed to build and evaluate such a worker safely.
