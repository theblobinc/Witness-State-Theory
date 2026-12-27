# Xavi Memory — Detailed Concepts, Architecture, and Code Structure

> **Location:** `/var/www/xavi/wg-rnn/xavi-memory`
>
> **Purpose of this document:** provide a detailed developer/operator reference for the current Xavi Memory implementation: what the system means by memory, how authority and witnesses work, how recurrent state differs from durable memory, how evidence/trust/retention/learning are separated, how the code is divided, and how ingestion, graph memory, temporal reasoning, witness-chain pattern learning, and checkpoint promotion fit together.

---

## 1. Executive model

Xavi Memory is the **sole WG-RNN memory authority**. It is not merely a vector database, a recurrent tensor, a slot bank, or a conversation log. The implementation combines several different forms of memory under one witnessed authority boundary:

1. **Recurrent neural state** — the active learned context of the WG-RNN core.
2. **Durable memory records** — one-origin, variable-size, provenance-bearing records stored in PostgreSQL.
3. **Graph-native memory** — meta-objects, observations, edges, hyperedges, information compositions, and graph fragments.
4. **Temporal memory** — a temporal heterogeneous hypergraph plus temporal witness derivation and prediction.
5. **Base-object memory** — preserved source objects or immutable references to those sources.
6. **Retrieval memory** — Qdrant acceleration over durable vectors; rebuildable and explicitly non-authoritative.
7. **Learning memory** — witnessed training samples, eligibility/credit signals, holdout evidence, candidate checkpoints, promotion receipts, and rollback artifacts.
8. **Pattern memory** — witness-chain sequences, repeated n-grams, similar historical chains, and next-step hypotheses.
9. **Corpus memory** — indexed files and external source registrations used for autonomous ingestion/training.
10. **Investigation memory** — queued research/investigation work with leases and completion/failure state.

The most important architectural principle is:

> **The recurrent vector is active context, not the storage-capacity ceiling.**

A single recurrent state cannot preserve all exact events, provenance, contradictions, temporal structure, source identity, or historical evidence. Xavi Memory therefore uses the recurrent core as the current learned state while durable records and graph structures preserve the history required to reconstruct, verify, retrieve, retrain, and reason.

---

## 2. Authority boundaries

### 2.1 Xavi Memory owns memory truth and state lineage

Xavi Memory owns:

- recurrent state;
- witnessed state-transition records;
- durable memory records;
- trust/retention state;
- graph memory and graph-root state;
- temporal graph evidence;
- witness-chain patterns;
- learning reservoirs;
- checkpoint evaluation/promotion state;
- memory-facing retrieval context;
- source ingestion receipts that become memory evidence.

Exactly one Xavi Memory authority is allowed to advance permanent recurrent or graph-linked state at a time.

Other nodes/services may compute observations, embeddings, candidate graph fragments, model outputs, training examples, candidate transitions, or candidate checkpoints, but those are **proposals/evidence** until admitted by Xavi Memory.

### 2.2 Runtime is not the memory authority

Xavi Runtime owns service/process orchestration, hosting, execution, and the authority-lease transport around Memory. Runtime does not become memory truth merely because it executed an action.

### 2.3 Router is not the memory authority

The Router owns routing, placement, expert selection, model/service/node discovery, fanout, and route-outcome telemetry. Router results can become evidence, but route selection is not itself proof that the selected model was correct.

This distinction appears throughout the code:

- model agreement is not truth;
- retrieval is not trust;
- a neural transition cannot authorize itself;
- a candidate checkpoint cannot promote itself;
- Qdrant cannot become authority merely because it retrieves a nearest vector.

---

## 3. The four memory tiers

The witness-gated design defines four conceptual tiers.

### 3.1 Reference

Reference memory contains intentionally persistent invariants and protected definitions, for example:

- identity/task contracts;
- semantic/theorem registries;
- witness contracts;
- active profiles;
- stable reference knowledge explicitly admitted into durable trusted memory.

Reference memory must not be overwritten casually by new approximate observations.

### 3.2 Recent

Recent memory is a high-fidelity event/record window. It preserves exact details that the recurrent state can blur or compress.

Recent records commonly include:

- raw or normalized content;
- modality;
- provenance;
- evidence assessment;
- state/graph/checkpoint digests;
- witness references;
- temporal context;
- retrieval vector;
- trust and epistemic status.

### 3.3 Recurrent

The recurrent tier is the live learned WG-RNN state:

```text
h_t ∈ R^d
```

The default implementation starts at `d = 256`, but dimension is configurable. The old fixed 32-dimensional design is not a supported runtime schema.

The recurrent state is a learned working summary. It is fast and contextual, but deliberately not expected to preserve all exact historical details.

### 3.4 Historical

Historical memory contains selected audited anchors and durable semantic records.

A historical anchor may bind:

- source memory/event ID;
- source commit ID;
- recurrent vector;
- state digest;
- checkpoint digest;
- graph-root digest;
- state-health receipts;
- provenance/evidence/freshness/dependencies;
- visibility/profile state;
- witness digest;
- reason for anchor creation.

Historical retrieval is a residual branch that supplements the current recurrent state rather than replacing it.

---

## 4. Three independent gates

One of the most important design choices is that Xavi Memory does **not** use a single ambiguous “memory gate.” There are three independent decisions.

## 4.1 Gate A — State gate

Question:

> May this event advance the live recurrent state?

The candidate neural transition can be represented as:

```text
(h_t_candidate, neural_receipt) = Fθ(h_(t-1), x_t, retrieved_context)
```

But the neural core has no authority to install `h_t_candidate` itself.

The external state gate considers:

- valid schema;
- correct configured dimension;
- finite state values;
- state-health receipt;
- expected parent-state digest;
- active witness/authority context;
- precommit witness;
- CAS / commit-lineage conditions;
- atomic durable persistence.

`src/xavi_memory/witness_gate.py` implements the deterministic numerical portion through `WitnessGate.assess_candidate_state()`.

It checks state dimension and finite values using `memory_health.state_health()` and emits a receipt with:

- `admissible`;
- `reasons`;
- numerical health;
- `authority = external-witness-lease-cas`;
- `neural_self_authority = false`.

A committed state transition proves that the transition was accepted by the authority protocol. It does **not** prove every semantic claim contained in the event is true.

## 4.2 Gate B — Retention/trust gate

Question:

> May a claim or observation be promoted into durable trusted/reference/historical memory?

Retention is independent from state transition. A state may have legitimately observed a report without the report itself becoming trusted truth.

`WitnessGate.assess_retention()` separates several contracts:

- **addressable** — stable memory identity exists;
- **evidence-bounded** — support/contradiction/direct-observation evidence exists;
- **provenance-valid** — source/observer/witness lineage exists;
- **freshness-declared** — a time/policy/TTL context is present;
- **dependencies-complete** — required dependencies are not explicitly unresolved.

Even when all contracts pass, the result is only **promotion eligible**. Promotion remains a separate operation.

The implementation explicitly records:

```text
automatic_promotion = false
retrieval_implies_trust = false
```

Trust states are manipulated by `XaviMemoryAuthority.promote()`, `reject()`, and `quarantine()` through the internal `_set_trust()` commit path.

## 4.3 Gate C — Learning gate

Question:

> May an experience change trainable parameters or a promoted checkpoint?

Learning may require:

- witnessed outcome;
- temporal credit;
- dependency-graph credit;
- validation passing;
- acceptable update magnitude;
- acceptable interference;
- independent holdout evidence.

`WitnessGate.learning_candidate()` provides the minimal explicit eligibility contract. Full candidate evaluation and promotion are handled by the distillation and `LearningPromotionAuthority` layers.

This distinction prevents a failure mode where a model sees its own output, treats it as truth, trains on it, and then self-promotes the resulting checkpoint.

---

## 5. Core authority: `memory_core.py`

The central class is:

```python
class XaviMemoryAuthority
```

This is the primary state/record authority.

### 5.1 Important collaborators

`XaviMemoryAuthority` combines:

- `RecurrentBackend` — protocol/interface for the recurrent core;
- `LearnedWGRNNCore` — default learned recurrent implementation;
- `WitnessGate` — deterministic gate assessment;
- `PostgresMemoryStore` — authoritative durable state/records/commit lineage;
- `QdrantVectorStore` — rebuildable similarity retrieval;
- graph generation (`build_information_graph`);
- record normalization (`normalise_record`);
- external witness context provider;
- external authority commit callback.

### 5.2 Namespace model

Memory state is namespaced using:

```text
user_id / agent_id / thread_id
```

with defaults such as `system/default-agent/default-thread`.

A namespace has its own authoritative recurrent state and commit lineage.

### 5.3 Unity and one-origin semantics

`_unity_state_payload()` creates the initial numerical state using a numerical zero-filled vector, but semantic sequencing is explicitly converted to one-origin DUO-MATH ordinals.

Important distinction:

- numerical zero may exist as a codec/storage/math value;
- semantic IDs and persistent addresses must remain one-origin.

This is why the state has both compatibility/storage count fields and semantic ordinal/label fields.

### 5.4 Signed-zero normalization

`_storage_stable_json()` is critical. PostgreSQL JSONB canonicalizes IEEE `-0.0` to `0.0`, which can otherwise change a digest after persistence.

Before hashing/persistence, Xavi Memory therefore normalizes JSON-safe floating values so:

```text
-0.0 → 0.0
```

and rejects non-finite values.

The runtime-state digest scheme is explicitly versioned:

```text
xavi-memory-jsonb-stable-shake256-512/v1
```

This is important for replay correctness and for historical reconstruction of older state rows.

### 5.5 State loading and reconstruction

`_load_namespace()`:

- loads the authoritative PostgreSQL state;
- rejects unsupported schemas;
- checks configured state dimension;
- restores the recurrent vector/runtime state;
- consults recent records and commit lineage;
- understands trust-only commits that do not imply a recurrent transition;
- validates migration receipts where necessary.

The purpose is to make the current state derivable from durable, witnessed data rather than from a hidden in-process variable.

### 5.6 `step()`

`XaviMemoryAuthority.step()` is the primary state-transition path.

Conceptually it performs:

1. resolve namespace;
2. load/activate current namespace state;
3. collect event/input data;
4. build or accept an embedding/context vector;
5. run the recurrent backend to obtain a candidate next state;
6. compute state-health and witness-gate assessment;
7. build graph fragment and record content;
8. create a pending commit row;
9. invoke witness/authority callbacks;
10. atomically finalize state + record + graph + commit lineage;
11. update retrieval acceleration;
12. return a witnessed transition result.

The important point is that candidate computation and authority commit are distinct stages.

### 5.7 Introspection/retrieval/trust methods

Major public methods include:

- `snapshot()` — current state/status;
- `inspect_records()` — durable record inspection;
- `retrieve()` — vector-assisted retrieval;
- `promote()` — trust promotion;
- `reject()` — mark rejected;
- `quarantine()` — quarantine evidence/memory;
- `ledger_tail()` — recent commits;
- `verify_replay()` — replay/lineage verification.

---

## 6. Recurrent backend abstraction

`src/xavi_memory/recurrent_backend.py` defines the expected backend contract.

A recurrent backend must expose concepts such as:

- `authority_profile()`;
- `backend_profile()`;
- `observe()`;
- `get_state()` / `set_state()`;
- `get_runtime_state()` / `set_runtime_state()`;
- `runtime_state_digest()`;
- `parameter_digest()`;
- reset/state restoration behavior.

This is important because Xavi Memory owns authority independently from one particular recurrent-cell implementation.

---

## 7. Learned WG-RNN core: `learned_core.py`

`LearnedWGRNNCore` is the default learned recurrent implementation.

Key structures include:

### 7.1 `ModalityAdapter`

Projects modality-specific/raw input vectors into the recurrent latent space.

Adapters are keyed by modality and input dimension, allowing different media or expert-produced vectors to enter the same memory core without assuming one universal upstream embedding format.

### 7.2 `AssociativeDeltaMemory`

Provides an associative learned memory component around recurrent state. It exposes reading, next-matrix computation, and parameter arrays used by checkpointing/training.

### 7.3 Temporal dynamics and eligibility

The core contains explicit temporal state/trace machinery and eligibility updates. Important methods include:

- `_temporal_dynamics()`;
- `_history()`;
- `_next_eligibility()`;
- `_prediction_receipt()`;
- representation receipts.

This allows temporal credit and prediction state to be represented within the learned recurrent backend while authority remains external.

### 7.4 Runtime state

The learned core persists more than just `h`.

`get_runtime_state()` / `set_runtime_state()` allow the authority layer to persist the full state needed for correct continuation rather than only an exposed vector.

### 7.5 Training

Training paths include:

- `loss()`;
- gradient clipping;
- `train_step()`;
- `apply_witnessed_trace_credit()`;
- `train_samples()`.

The model can produce trained candidate parameters but cannot grant itself authority.

### 7.6 Checkpoints

The core provides:

- `parameter_digest()`;
- `checkpoint_metadata()`;
- `save_checkpoint()`;
- `load_checkpoint()`.

Checkpoint identity is digest-bound and later evaluated by the non-neural promotion layer.

---

## 8. Full operational memory cell: `memory_cell.py`

`FullMemoryCell` composes the broader multimodal memory system around `XaviMemoryAuthority`.

It owns or wires:

- `BaseObjectArchive`;
- `ObserverFaculty`;
- `ContinualDistillationRuntime`;
- `TemporalHypergraphStore`;
- `TemporalWitnessEngine`;
- `WitnessChainPatternIndex`;
- `InvestigationQueue`;
- `LearningPromotionAuthority`.

The class is designed as the operational memory cell above the lower-level state authority.

## 8.1 Base-object preservation

`BaseObjectArchive` preserves original information or a durable reference to it.

A base object can be created from:

- `content_b64`;
- text;
- structured `data`;
- a source reference and digest.

Raw content is stored content-addressably under `base-objects/blobs`, while manifests are immutable and keyed by a stable digest.

The base-object model is intentionally separate from derived meta-objects. This prevents the system from losing the original source when later models generate interpretations.

## 8.2 Evidence assessment

`assess_evidence()` explicitly avoids counting correlated model outputs as independent truth.

Observer results are grouped using provenance/group/source-family information. Within a correlated group, the strongest evidence is used rather than blindly summing every model response.

The assessment produces normalized:

- support;
- refute;
- uncertain;
- disagreement;
- evidence quality;
- epistemic status.

Possible epistemic statuses include:

- `supported`;
- `refuted`;
- `contested`;
- `uncertain`.

The assessment records:

```text
model_agreement_is_not_truth = true
correlated_observers_collapsed = true
```

This is a central anti-feedback-loop property.

## 8.3 `research_plan()`

The memory cell can plan which observer capabilities should examine a base object or existing evidence. This is where model/expert fanout becomes a memory-directed research operation rather than an unstructured collection of model calls.

## 8.4 `ingest()`

`FullMemoryCell.ingest()` is the major multimodal admission path.

At a high level:

```text
base object
    ↓
preserve immutable source/reference
    ↓
select observer faculty
    ↓
collect provenance-bearing observations
    ↓
collapse correlated evidence groups
    ↓
normalize/build meta objects
    ↓
derive temporal witness structures
    ↓
commit temporal graph fragment
    ↓
extract/ingest witness-chain patterns
    ↓
submit witnessed event to recurrent authority
    ↓
create learning/distillation samples when eligible
```

The system therefore keeps the source, the observations, the semantic graph, the temporal structure, and the learned recurrent state conceptually separate.

## 8.5 Prediction and training

`predict_temporal()` queries temporal/pattern machinery.

`train_candidate()` creates/evaluates a candidate checkpoint and may request promotion through the independent promotion authority.

`status()` exposes the composed cell state.

---

## 9. Meta-objects and graph-native memory

Graph-native memory is spread across:

- `meta_objects.py`;
- `meta_ingest.py`;
- `meta_graph.py`;
- `postgres_graph.py`;
- `temporal_hypergraph.py`.

## 9.1 `meta_objects.py`

This module defines builders for the canonical memory graph entities:

- observations;
- edges;
- hyperedges;
- meta-objects;
- autobiographical fragments.

IDs are stable digests of canonical identity material rather than incidental database row positions.

## 9.2 `meta_ingest.py`

This is the normalization layer for heterogeneous observer/source records.

It normalizes:

- temporal extents;
- spatial extents;
- provenance;
- modality;
- object class;
- confidence;
- observer identity;
- observation values;
- edges/hyperedges;
- temporal witnesses;
- motion tracks;
- re-identification records.

A primary goal is to allow many different observers and modalities to produce graph-compatible records without requiring every observer to emit the exact same raw schema.

## 9.3 `meta_graph.py`

This module builds information graphs and compositional structures.

Important functions include:

- `build_information_graph()`;
- `meta_object_content_id()`;
- `compare_information_compositions()`;
- `build_information_chain()`;
- `reconstruct_information_description()`;
- `build_chat_turn_graph()`.

The implementation can flatten structural measurements, generate feature content IDs, construct recursive object trees, compare two information compositions recursively, and detect recurrence/periodic structures.

## 9.4 PostgreSQL graph persistence

`postgres_graph.py` provides SQL graph DDL and atomic graph-fragment insertion used inside PostgreSQL memory commits.

`upsert_fragment_cursor()` is intentionally cursor-based so graph insertion can participate in the same database transaction as memory record/state commit.

This avoids a split-brain situation where the recurrent state says one thing but the graph write failed separately.

---

## 10. Temporal heterogeneous hypergraph

`temporal_hypergraph.py` implements `TemporalHypergraphStore` using SQLite for the operational temporal-analysis store.

It stores/query structures such as:

- temporal objects;
- observations;
- edges;
- hyperedges;
- source-bound records.

It supports relation-trial generation and scoring of selectors/relations/hyperrelations. That allows the temporal layer to ask not only “what happened?” but “does relation R repeatedly hold between classes of events matching these selectors?”

Key methods include:

- `upsert_fragment()`;
- `get_object()`;
- `get_observations()`;
- `get_hyperedge()`;
- `query_objects()`;
- `source_records()`;
- `relation_trials()`;
- `score_selector_relation()`;
- `score_selector_relations()`;
- `score_selector_hyperrelation()`;
- `stats()`.

---

## 11. Temporal witness reasoning

`temporal_reasoning.py` defines `TemporalWitnessEngine`.

The engine:

- derives temporal witness information from a graph fragment;
- commits derived fragments;
- creates prediction features;
- performs temporal prediction.

`event_signature()` gives temporal events a repeatable structural identity suitable for comparison and pattern learning.

The temporal engine is evidence-oriented: derived temporal relationships are still witnesses/hypotheses, not automatic semantic truth.

---

## 12. Witness-chain patterns

Two modules implement this subsystem:

- `witness_chain_bridge.py`;
- `witness_chain_patterns.py`.

### 12.1 Bridge

`chains_from_temporal_fragment()` translates temporal graph structures into ordered witness chains.

`ingest_temporal_fragment_patterns()` then admits those chains into the pattern index.

This is the bridge between rich graph events and sequence-oriented pattern learning.

### 12.2 Pattern index

`WitnessChainPatternIndex` stores normalized witness chains and n-grams.

It supports:

- ingesting a chain;
- retrieving a chain;
- finding similar historical chains;
- predicting the next witness step;
- statistics.

`normalise_witness_step()` and `normalise_witness_chain()` standardize semantic roles, relations, optional timing, and unobserved values.

`assess_pattern_hypothesis()` compares a predicted step with an observed step and produces evidence about the hypothesis.

This creates a useful loop:

```text
observed temporal graph
      ↓
witness chain
      ↓
pattern index
      ↓
next-step hypothesis
      ↓
future observed step
      ↓
hypothesis assessment / learning evidence
```

---

## 13. Storage authority

## 13.1 PostgreSQL is authoritative

`storage.py` explicitly states PostgreSQL is canonical structured storage.

Important tables include:

### `xavi_memory_state`

Stores one authoritative state per namespace:

- schema version;
- state dimension;
- state vector;
- state digest;
- checkpoint digest;
- graph-root digest;
- step count;
- update timestamp.

### `xavi_memory_records`

Variable-size durable memory sequence using `BIGSERIAL` one-origin IDs.

Important columns include:

- `memory_id`;
- namespace;
- modality;
- trust status;
- confidence;
- content;
- vector;
- graph fragment;
- provenance;
- witness digest;
- state/checkpoint digests;
- memory tier;
- epistemic status;
- evidence;
- freshness;
- dependencies;
- claim contract;
- health receipt.

The record store therefore preserves much more than a vector and text blob.

### `xavi_memory_commits`

This is the state/authority lineage.

A commit stores:

- operation;
- status;
- parent state digest;
- proposed/new state digest;
- checkpoint digest;
- graph-root digest;
- related memory ID;
- precommit witness ID;
- authority context;
- payload;
- timestamps.

The normal pattern is:

```text
create pending commit
        ↓
perform witness/authority checks
        ↓
atomic finalize
        ↓
commit state + record + graph + lineage
```

Trust-only commits have their own finalize path so changing retention status does not masquerade as a recurrent observation step.

## 13.2 Qdrant is acceleration only

`QdrantVectorStore` provides:

- collection setup;
- upsert;
- similarity search.

Qdrant is explicitly rebuildable from PostgreSQL-held vectors and must never become memory authority.

If Qdrant disappears, retrieval performance can degrade, but memory truth and lineage remain in PostgreSQL.

---

## 14. Container witness authority

`container_authority.py` defines `ContainerWitnessAuthority`.

It creates local witnessed authority context and commit receipts for the containerized memory service.

Important responsibilities:

- construct an authority/witness context;
- provide precommit identity;
- atomically write JSON witness/commit artifacts;
- confirm authority commits.

`service.py` wires this into `XaviMemoryAuthority` through:

```python
authority.set_authority_context_provider(witness.context)
authority.set_authority_commit_callback(witness.commit)
```

The recurrent core therefore never directly owns its commit authority.

---

## 15. Cryptographic/content identities

`crypto_primitives.py` centralizes canonical and SHAKE256-based identity functions.

Important primitives include:

- canonical JSON;
- `shake256_hex()`;
- `shake256_ref()`;
- contract canonicalization;
- framed SHAKE256 digests;
- DUO IDs;
- semantic content IDs.

SHAKE256-512 style references are widely used for:

- content identity;
- source identity;
- witness receipts;
- graph/meta-object identity;
- checkpoint/promotion receipts;
- canonical digests.

Identity is intended to be semantic/content-derived where possible rather than merely a database-generated opaque number.

---

## 16. DUO-Math Numerals v0.1 and one-origin semantics

`duo_math.py` and `docs/DUO_MATH_NUMERALS_V0_1.md` implement the active backend and witness-gate numeral contract, profile `xavi-duo-math/numerals-v0.1`.

The canonical grammar has two deliberately separate bounded alphabets:

- raw/left realized counts use `1..9` plus recursive uppercase `A..J` continuation;
- adjustable-mod right identities use recursive lowercase `a..j` only;
- for `M>1`, `N=c(M-1)+r` with `1<=r<=M-1`, encoded as `H(r)R(c)`;
- for `M=1`, the stream is `1R(N)`.

Memory witness state binds `step_ordinal` to a complete modulus-bound `step_numeral` context (`external_count`, `modulus`, `span`, `cycle`, `remainder`, `left`, `right`, `numeral`) and records the profile/modulus explicitly. `step_label` is only a compatibility/display alias of the context's `numeral`, never standalone numeric authority. Memory step witnesses use explicit Mod 1 absolute-count transport; other views must project the same external count under their requested modulus. The deterministic witness gate recomputes the complete context and rejects any mismatch before persistence.

A major implementation rule is:

> Host-language/numerical zero may exist internally as an explicit storage/codec boundary value, but semantic DUO ordinals and witness labels are one-origin.

This prevents accidental use of `0` as a meaningful first semantic memory identity while keeping conventional storage counters interoperable.

---

## 17. Observer faculty

`faculty.py` defines:

```python
ObserverProfile
ObserverFaculty
```

An observer profile describes an available expert/model observer and its capabilities.

The faculty can:

- load from environment/config;
- publish safe profile metadata;
- compute a generation digest;
- select observers for a requested modality/capability;
- invoke one observer;
- invoke many observers.

`service.py` hot-reloads faculty generations on a configurable interval. Promotion is an atomic object-reference swap so active calls can complete on their selected generation while new calls use the newly discovered faculty.

The faculty is model-agnostic: observers are evidence producers, not intrinsic truth authorities.

---

## 18. Observer adapters

`observer_adapters.py` translates Xavi Memory requests into observer/model protocols and normalizes their replies.

It contains:

- prompt construction;
- completion prompt construction;
- bounded base-object extraction;
- JSON-from-text parsing;
- normalization of generated evidence;
- protocol dispatch.

The adapter layer is intentionally separate from evidence assessment so transport/model-specific details cannot silently define memory truth policy.

---

## 19. Training corpus

`corpus.py` implements `TrainingCorpus`.

The corpus scans a canonical training root, currently designed around:

```text
/mnt/store/xavi-storage/wg-rnn/training
```

with container-visible roots mapped by deployment configuration.

The corpus:

- classifies files by modality/type;
- content-hashes manageable files;
- uses reference digests where appropriate;
- catalogs sources in SQLite;
- avoids repeatedly ingesting unchanged sources;
- supports explicitly allowed external roots;
- claims pending sources;
- processes source units;
- marks distributed ingestion state;
- exposes source/status views.

The corpus treats raw data as **evidence**, not truth.

---

## 20. Content extraction

`content_extract.py` turns source files into bounded `SourceUnit` objects.

Supported logic includes:

- plain text;
- HTML text extraction;
- EPUB;
- DOCX;
- PDF with bounded/degraded fallback;
- images as source units;
- ZIP traversal with path-safety and member-size bounds;
- text chunking.

The PDF implementation contains explicit bounded traversal/fallback behavior so malformed or adversarial PDF structures do not create unbounded graph walking.

This module is a source-normalization layer. Extracted content still must pass through memory observation/evidence gates.

---

## 21. Distributed corpus ingestion

`distributed_corpus.py` defines:

- `RouterTransport`;
- `DistributedCorpusCoordinator`.

The coordinator uses Router/cluster resources to distribute source processing across worker capabilities.

Its responsibilities include:

- mapping modality to required capability;
- dispatching source jobs;
- tracking source version/capability jobs;
- reconciling completed worker receipts;
- deriving records from worker results;
- admitting completed distributed work back into Xavi Memory;
- maintaining distributed ingestion ledger/status.

This keeps distributed compute separate from final memory admission.

A remote worker can process a file, but Xavi Memory still decides how that result is preserved and admitted.

---

## 22. Ingest workers

`ingest_worker.py` implements an `IngestWorker` designed to process leased jobs.

Important operations include:

- validate job shape;
- ensure source path lies inside allowed roots;
- verify source identity/version;
- build a bounded receipt;
- heartbeat a lease while processing;
- confirm job completion;
- process one job;
- lease/run once;
- run continuously.

The worker model supports cluster ingestion without giving arbitrary workers permanent memory authority.

---

## 23. Continual distillation

`continual_distill.py` contains two core structures.

### 23.1 `DistillationReservoir`

SQLite-backed sample reservoir with deterministic split assignment.

It stores/admit samples with information needed for training and holdout evaluation and provides:

- training samples;
- holdout samples;
- specialty filtering;
- effective weighting;
- consumed-sample marking;
- status.

Separating train and holdout samples is central to preventing self-evaluation on identical evidence.

### 23.2 `ContinualDistillationRuntime`

Loads the incumbent core, trains candidate checkpoints, evaluates before/after metrics, and produces candidate artifacts.

It does **not** decide final promotion authority.

---

## 24. Learning promotion authority

`learning_authority.py` implements `LearningPromotionAuthority`, an explicitly **non-neural** policy layer.

`evaluate()` checks candidate properties including:

- candidate qualified for evaluation;
- checkpoint files exist and load;
- state dimension matches;
- training metrics exist;
- minimum training improvement policy;
- minimum holdout sample count;
- no prohibited holdout regression;
- minimum number of independent holdout groups;
- minimum independent holdout provenance count;
- holdout is actually a separate split.

The resulting promotion receipt records:

```text
model_self_authority = false
candidate_self_promotion = false
promotion_authority = xavi-memory-non-neural-policy
```

`promote()`:

1. requires an authorized receipt;
2. checks candidate identity;
3. reloads/validates the checkpoint;
4. snapshots existing incumbent files into rollback storage;
5. atomically replaces checkpoint and metadata;
6. writes a content-addressed promotion receipt.

This is the final guard against autonomous self-corruption of the learned memory core.

---

## 25. Multimodal distillation bridge

`multimodal_distill.py` extracts useful learned targets from media-analysis output.

It can derive:

- visual vectors;
- audio vectors;
- semantic text;
- embedding vectors.

`MultimodalDistillationBridge` admits text or media results into the distillation path, allowing specialized multimodal observers to teach the recurrent memory core without forcing the recurrent core to perform every modality-specific task directly.

---

## 26. Investigation queue

`investigation_queue.py` defines an SQLite-backed `InvestigationQueue` with:

- enqueue;
- fetch/list;
- claim with lease;
- complete;
- fail;
- status.

This gives Xavi Memory a durable way to request additional research where evidence is weak, contradictory, missing, or requires a specialized executor.

The queue is especially important for a witness architecture because “uncertain” should be able to trigger further evidence collection instead of being silently converted into a confident answer.

---

## 27. Service composition: `service.py`

`service.py` is the primary application assembly point.

At startup it builds:

```text
XaviMemoryAuthority
    + ContainerWitnessAuthority
    + ObserverFaculty
    + FullMemoryCell
    + TrainingCorpus
    + DistributedCorpusCoordinator
```

### 27.1 Startup retry

`_build_authority()` retries storage initialization so the memory container can come up cleanly while PostgreSQL/Qdrant dependencies become available.

### 27.2 Background faculty refresh

A background task periodically reloads observer faculty definitions and atomically swaps generations when their digest changes.

### 27.3 Background corpus loop

When enabled, a second background loop:

1. scans the corpus;
2. optionally auto-processes new sources;
3. uses distributed dispatch when enabled;
4. reconciles results;
5. records status/errors.

### 27.4 Offline-first defaults

Several defaults target private-LAN services rather than public Internet dependencies, including PostgreSQL/Qdrant and Router endpoints on the Xavi LAN.

The architecture therefore supports an offline-first cluster where inference/observation/ingestion can continue using local services.

---

## 28. HTTP/API structure

Canonical base prefix:

```text
/v1/xavi-memory
```

The low-level authority API is registered by `api.py` and includes surfaces for:

- health;
- status;
- inspection;
- retrieval;
- recurrent step;
- promote/reject/quarantine;
- ledger tail;
- replay verification;
- graph ingestion/query/object retrieval;
- training/checkpoint status as implemented.

`service.py` additionally exposes the composed operational cell under:

```text
/v1/xavi-memory/cell
```

Operational cell routes include areas for:

- cell status;
- observer faculty/status/refresh;
- ingest;
- corpus status/sources/scan/process;
- distributed corpus operation;
- temporal and witness-chain functionality;
- training/candidate promotion paths.

The root service metadata explicitly declares:

- multimodal;
- model agnostic;
- witness gated;
- autonomous training corpus;
- raw corpus is evidence, not truth;
- model observers are evidence, not truth.

---

## 29. Deployment/runtime structure

Important root files include:

- `Containerfile` — Xavi Memory image;
- `podman-run.sh` — main rootless Podman launch logic;
- `ingest-worker-run.sh` — worker launch logic;
- `requirements.txt` — Python dependencies;
- `storage.json` / `STORAGE.md` — storage layout/configuration;
- `observers.example.json` — observer faculty example;
- `MIGRATION.md` — migration notes;
- `CONSOLIDATION_PLAN.md` — consolidation plan;
- `WITNESS_GATED_MEMORY_V2.md` — gate design contract;
- `ARCHITECTURE.md` — short canonical architecture statement.

Xavi Memory is intended to be container-owned. It should not depend on random host Python libraries or a hidden host runtime state.

---

## 30. Current source-module responsibility map

| Module | Primary responsibility |
|---|---|
| `api.py` | canonical authority API routes |
| `container_authority.py` | local witness/authority context and commit receipts |
| `content_extract.py` | bounded multi-format source extraction |
| `continual_distill.py` | train/holdout reservoir and candidate distillation |
| `corpus.py` | canonical training-corpus catalog and processing |
| `crypto_primitives.py` | canonical SHAKE256/content identity primitives |
| `distributed_corpus.py` | Router-backed distributed ingestion coordination |
| `duo_math.py` | one-origin/zero-less semantic numbering codec |
| `faculty.py` | observer profiles, selection, invocation, generation digest |
| `ingest_worker.py` | leased worker processing for distributed ingestion |
| `internal_network.py` | internal URL/host validation and offline-first network contract |
| `investigation_queue.py` | durable research/investigation job queue |
| `learned_core.py` | learned WG-RNN recurrent backend and checkpoint I/O |
| `learned_status.py` | learned-core/reservoir/checkpoint status inspection |
| `learning_authority.py` | independent candidate checkpoint evaluation/promotion |
| `memory_cell.py` | full multimodal operational cell orchestration |
| `memory_core.py` | authoritative recurrent state + records + commit lineage |
| `memory_health.py` | numerical state-health receipts / radial neutralization |
| `meta_graph.py` | recursive information graphs/composition/pattern structure |
| `meta_ingest.py` | heterogeneous observation normalization |
| `meta_objects.py` | stable graph object/observation/edge/hyperedge constructors |
| `multimodal_distill.py` | convert media observations into distillation targets |
| `observer_adapters.py` | model/protocol observer transport and response normalization |
| `paths.py` | resolved runtime/training paths |
| `postgres_graph.py` | transactional PostgreSQL graph DDL/upsert/statistics |
| `recurrent_backend.py` | recurrent backend protocol |
| `service.py` | FastAPI service composition/background loops |
| `storage.py` | PostgreSQL authority store + Qdrant accelerator |
| `temporal_hypergraph.py` | temporal heterogeneous hypergraph store/query/scoring |
| `temporal_reasoning.py` | derive temporal witnesses and predictions |
| `witness_chain_bridge.py` | convert temporal fragments into witness chains |
| `witness_chain_patterns.py` | persistent witness sequence/pattern index and prediction |
| `witness_gate.py` | external state/retention/learning gate assessment |

---

## 31. End-to-end ingest lifecycle

A complete information flow can be understood as:

```text
SOURCE / EVENT
    │
    ├── file/text/media/object
    │
    ▼
Content extraction / base-object preservation
    │
    ▼
Immutable source digest + provenance
    │
    ▼
Observer faculty selection
    │
    ├── local text expert
    ├── image expert
    ├── audio expert
    ├── video expert
    └── specialist observer(s)
    │
    ▼
Observer outputs
    │
    ▼
Evidence grouping / correlation collapse
    │
    ▼
Epistemic assessment
    │
    ├── supported
    ├── refuted
    ├── contested
    └── uncertain
    │
    ▼
Meta-object / graph normalization
    │
    ▼
Temporal graph derivation
    │
    ▼
Witness-chain pattern extraction
    │
    ▼
Candidate recurrent transition
    │
    ▼
STATE GATE + authority witness/CAS
    │
    ├── reject/quarantine transition
    │   or
    ▼
Atomic PostgreSQL state + record + graph + commit
    │
    ├── Qdrant rebuildable vector upsert
    ├── retention/trust evaluation
    ├── temporal/pattern learning
    └── distillation-sample admission
```

This explains why Xavi Memory has many modules: each stage represents a different epistemic or authority responsibility that should not be collapsed into a single model call.

---

## 32. End-to-end learning lifecycle

```text
witnessed experiences
      │
      ▼
distillation reservoir
      │
      ├── deterministic training split
      └── independent holdout split
      │
      ▼
load incumbent WG-RNN core
      │
      ▼
train candidate
      │
      ▼
measure train-before/train-after
      │
      ▼
measure holdout-before/holdout-after
      │
      ▼
LearningPromotionAuthority.evaluate()
      │
      ├── reject candidate
      │   or
      ▼
authorized promotion receipt
      │
      ▼
rollback snapshot of incumbent
      │
      ▼
atomic candidate install
      │
      ▼
content-addressed promotion receipt
```

The candidate model is never the component that says “I am better, therefore install me.”

---

## 33. Important invariants

The following are core design invariants and should be preserved during refactors:

1. **One memory authority.** No competing database/service may independently advance permanent memory state.
2. **No fixed slot-bank capacity.** Durable storage is variable size.
3. **No old 32-D runtime schema.** Old data is migration/replay input only.
4. **No 32→256 zero-padding migration shortcut.** Reconstruct/learn rather than pretend dimensions are equivalent.
5. **No neural self-authority.** Candidate state and parameter changes require external gates.
6. **No retrieval-is-truth shortcut.** Similarity only finds candidates.
7. **No model-vote-is-truth shortcut.** Correlated observer evidence must be grouped.
8. **No Qdrant authority.** PostgreSQL remains reconstructable source of truth.
9. **No silent loss of source objects.** Preserve base objects/references where possible.
10. **No silent contradiction collapse.** Conflicting observations can coexist in graph/evidence memory.
11. **No checkpoint self-promotion.** Independent holdout/policy authority must approve.
12. **Persistent semantic addresses are one-origin.** Zero is not a semantic memory ID.
13. **Graph writes participate in authoritative memory commits.** Avoid state/graph split brain.
14. **Non-finite recurrent state fails closed.**
15. **Digest calculation must remain PostgreSQL JSONB-stable.** Signed zero must not alter replay identity.
16. **Raw corpus data is evidence, not truth.**
17. **Observer/model output is evidence, not truth.**
18. **Temporal/pattern predictions are hypotheses until witnessed by later evidence.**

---

## 34. Testing structure

The test suite documents many intended invariants:

- `test_memory_core.py` — core authority/state behavior;
- `test_memory_cell_gating_v2.py` — gate separation/admission behavior;
- `test_learned_core_v2.py` — learned recurrent core;
- `test_runtime_storage_stability.py` — persistence/digest stability including JSONB behavior;
- `test_unity_bijective_semantics.py` — unity/one-origin semantics;
- `test_duo_math_zero_free.py` — zero-less semantic numbering;
- `test_content_extract_meta.py` — extraction/meta integration;
- `test_pdf_bounded_fallback.py` — bounded PDF degradation behavior;
- `test_corpus.py` — corpus indexing/processing;
- `test_distributed_corpus.py` — distributed job lifecycle;
- `test_ingest_worker.py` — leased worker validation/receipts;
- `test_faculty_generation.py` / `test_router_faculty.py` — observer/faculty generation behavior;
- `test_observer_adapters.py` — protocol normalization;
- `test_operational_cell.py` — integrated cell behavior;
- `test_witness_chain_bridge.py` — temporal-fragment to witness-chain bridge;
- `test_witness_chain_patterns.py` — witness pattern indexing/prediction;
- `test_service_witness_chain_routes.py` — service route exposure;
- `test_service_training_root.py` — training-root service contract.

When changing architecture, these tests should be treated as executable parts of the design contract rather than merely regression checks.

---

## 35. Practical developer guidance

### Adding a new observer/model

Prefer:

1. define/discover an `ObserverProfile`;
2. describe capability/modality/protocol;
3. use `observer_adapters.py` for protocol-specific translation;
4. return provenance-bearing normalized evidence;
5. let `FullMemoryCell` and gate logic determine admission/trust.

Do **not** let an observer write trusted memory directly.

### Adding a new modality

Prefer:

1. add extraction/source-unit support if needed;
2. define observer capabilities;
3. normalize output through `meta_ingest`;
4. provide modality adapter/vector path for the recurrent backend;
5. preserve the base object;
6. add temporal/meta relations if meaningful;
7. add distillation extraction only when evidence supports it.

### Adding a new durable memory field

Consider whether it belongs in:

- record content;
- evidence;
- provenance;
- freshness;
- dependencies;
- claim contract;
- graph fragment;
- health receipt;
- commit payload.

If it affects replay identity, digest/versioning rules must be updated deliberately.

### Adding a new learning signal

Do not directly mutate incumbent parameters. Add the signal to sample/credit generation, train a candidate, and extend evaluation/promotion policy as needed.

### Changing digest logic

Treat this as a migration-sensitive change. Digests are used for state identity, witnesses, graph identity, promotion receipts, and replay verification. Version the scheme rather than silently changing canonicalization.

---

## 36. Architectural interpretation

Xavi Memory is best understood as a **witnessed cognitive state machine with graph-native durable evidence and learned recurrent context**.

It combines several ideas that are often incorrectly merged in simpler systems:

- state is not truth;
- observation is not belief;
- belief is not authority;
- retrieval is not retention;
- retention is not learning;
- learning is not promotion;
- execution is not evidence;
- model agreement is not independent corroboration;
- a prediction is not a witnessed outcome.

The code structure exists largely to maintain those separations.

The recurring pattern is:

```text
compute candidate
      ↓
produce evidence/receipt
      ↓
external gate/authority
      ↓
atomic durable commit
```

That pattern applies to recurrent state, semantic retention, temporal hypotheses, distributed ingestion, and checkpoint promotion.

---

## 37. Short reference: where to start reading code

For a developer new to this subsystem, a productive reading order is:

1. `WITNESS_GATED_MEMORY_V2.md`
2. `ARCHITECTURE.md`
3. `src/xavi_memory/memory_core.py`
4. `src/xavi_memory/witness_gate.py`
5. `src/xavi_memory/storage.py`
6. `src/xavi_memory/memory_cell.py`
7. `src/xavi_memory/meta_objects.py`
8. `src/xavi_memory/meta_ingest.py`
9. `src/xavi_memory/meta_graph.py`
10. `src/xavi_memory/temporal_hypergraph.py`
11. `src/xavi_memory/temporal_reasoning.py`
12. `src/xavi_memory/witness_chain_patterns.py`
13. `src/xavi_memory/learned_core.py`
14. `src/xavi_memory/continual_distill.py`
15. `src/xavi_memory/learning_authority.py`
16. `src/xavi_memory/corpus.py`
17. `src/xavi_memory/distributed_corpus.py`
18. `src/xavi_memory/ingest_worker.py`
19. `src/xavi_memory/service.py`
20. tests corresponding to the area being changed.

---

## 38. Summary

Xavi Memory is designed to provide long-lived autonomous memory without reducing memory to a single opaque state vector or allowing an AI model to grant authority to its own beliefs or parameter changes.

The durable system is built around:

- one authoritative memory writer;
- learned recurrent context;
- one-origin persistent records;
- PostgreSQL state/record/commit authority;
- rebuildable Qdrant retrieval;
- immutable source preservation;
- provenance-bearing meta-objects;
- temporal heterogeneous hypergraphs;
- witness-chain sequence learning;
- independent evidence grouping;
- explicit trust/retention states;
- autonomous but gated corpus ingestion;
- candidate-only continual learning;
- independent checkpoint promotion;
- replayable digests and witness receipts;
- offline-first cluster operation.

The implementation should continue to evolve by **adding evidence and learned capability without collapsing the authority boundaries that make that learning auditable and reversible**.
