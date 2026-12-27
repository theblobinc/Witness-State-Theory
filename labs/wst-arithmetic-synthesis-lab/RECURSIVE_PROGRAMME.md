# WCAS recursive research programme — 2026-12-24

Production-4 rootless xavi-wcas-recursive.timer runs each minute (CPUQuota 150%, MemoryMax 768M).
Reuses pilot.py, synthesis_v2.py, joint_hub_pilot.py, audit_v2.py::replay, Prize collector and existing corpus index. Jobs keyed by puzzle corpus digest, puzzle ID, current program digest, lane and revision. SQLite WAL on local ext4 is lab-local only; no Valkey credentials, shared queue change or second index. Leases expire, attempts capped, stale jobs superseded. Changed incumbents automatically trigger work; unchanged completed jobs are not repeated. For new algorithm revisions, advance REV after qualification. No arbitrary code self-modification or external submission.

Shared synthesis reuses joint-hub kernel and fallback window synthesis; do not attribute all savings to hubs. Guarded symbolic search is a bounded exact-value e-class prototype, not full general congruence closure. Guards cover positivity, exact division, value limits; extraction respects live registers and shares expression nodes conservatively. Both candidate lanes independently replay the whole program and call the Prize verifier. Strictly shorter candidate only enters workers/import-wcas-recursive-*.csv. Collector alone promotes. No incumbent writes.

Pair bound relaxes other targets as free and drops register constraints. If pair cannot be reached without an auxiliary, one non-target instruction is necessary; in small free sets exhaustively enumerate possible single auxiliary results, proving a second necessary when none works. Combine by max across pairs, never sum. Add count of distinct missing targets. Diagnostic only — no pruning. Initial two bounds 32/554 and 33/541 are too weak.

Existing corpus-index/ingest_cycle.py ingests verified incumbent CSV under prize-programs and scans lab Markdown separately. Prior 40 motif witnesses exposed via MOTIF_WITNESSES.md and existing meta.jsonl + sketch.npy, preserving provenance. New candidates emit provenance markdown. No second index, no candidate relabeling as winner. Actual shared-index refresh/visibility needs separate receipt. Scoped retrieval ranks only; Muse handoff recorded.

## Witness Contract + Langlands research bridge

Local exact draft Duotronics Witness Contract v1.6 Draft 5.3.18, canonical descriptor and primary contract reviewed. Descriptor: 1,968 retained historical files; authority disabled default; production eligibility false. Semantic content, envelope, attestation, original measurement, fresh revalidation, typed relation, gate, aggregate and chronology must remain separate. Similarity, recurrence, tensor adjacency and confidence propose relations only. Deterministic registered verifier establishes evidence; volatile timing differs from semantic failure. Preserve candidate and collector receipt as separate objects. Present lab uses SHA-256 metadata, not normative authority SHAKE256-512/ML-DSA profile; no claim of full contract conformance or authority. Integrate existing DUO registry rather than new authority graph. GitHub reauth pending; local draft matches requested version name but upstream byte-equivalence unverified.

Langlands Handbook local checkout README and selected sections/indexes reviewed (local/global fields, representations/characters, trace formula, formal checks); chapters distinguish drafted, checked and formal proof status. These suggest precise research hypotheses, not new theorems:
- Local quotient and p-adic/valuation projections of exact arithmetic circuits. Model division as relaxed relation b*z=a mod m, not unconditional inverse. Prove every exact execution simulates in quotient. Joint target reachability and shared auxiliaries as a lower bound; across projections combine by max unless disjoint-cost proof exists.
- Symmetry/orbit canonicalization under register renaming and DAG isomorphism respecting live boundary, target coverage, direction. Character/trace-like fingerprints rank only; collisions require actual isomorphism and independent replay.
- Trace-formula-inspired dual counting: exact finite-state enumeration versus motif-orbit enumeration; prove equality on finite benchmark, not a claim of Langlands correspondence.
- Pair/shared multi-output lower bounds beyond free-target relaxation: certified overlapping dependency packing with explicit shared auxiliary variables and counterexamples.
- Reuse existing DUO proof registry, WST, Collatz, memory and corpus interfaces; do not duplicate them. The targeted handbook read is not end-to-end coverage of all volumes.

## Qualification

First manual tick 3 completed/2997 ready; independent timer tick 6 completed/2994 ready; service exit 0. Guarded factor rewrite smoke passed. First two puzzles zero saved, bounds 32/554 and 33/541. Observed collector incumbent 229795/1000 valid from prior inspection; no new promotion claimed. Inspect recursive-state/status.json and jobs.sqlite3, neither is a collector receipt.
