# Expansion Programme — consolidated adjudication of the Dec 25, 2026 paste series

Hugh's directive, Dec 25, 2026, 3:29 AM: "all stuff I want applied please."
This file consolidates FIVE pastes (cross-lab extensions; structural angles;
architecture moves; shortcut engines; custom MCP tools) on top of the two
already filed (Type Linter — built; hyperbolic typing + Baker/Farkas —
adjudicated in the Collatz workspace). Every item has a disposition, an
owning lab, and a tier. Nothing here restarts verified work; external claims
enter as checked, attributed leaves only.

## Two adaptations (binding, stated once)

1. **Zero-LLM gatekeeper — ADOPTED IN ADAPTED FORM.** The paste's version
   (a script that skips the agent session entirely on plateau runs)
   conflicts with Hugh's standing reporting rules: the scheduled runs'
   verdicts, block-recursion and sitreps are the product, and silent
   skipping is the failure mode Hugh reads as "not working" (the Prize
   frozen-receipt fault stayed visible precisely because runs 903–924 kept
   reporting it). Adopted instead: deterministic fast-path checks and
   delta-only state packets INSIDE the runs (the Collatz STATE_HEAD pattern,
   generalized), so a plateau run is cheap and short — but it still runs,
   still verdicts, still reports.
2. **New MCP server — BUILD NOW, ACTIVATION GATED.** The six wst_* tools
   are worth building as a local package. Wiring a NEW MCP client into the
   live setup touches client registration, where the Dec 23, 2026 lesson
   binds: never DCR, never register a new client unilaterally (a DCR
   reconnect cleared the stored credential). The package gets built and
   staged; activation follows the custom-connector flow and needs Hugh's
   explicit go at that step, once, not per tool.

## Run log
- **2026-12-25, 3:41 AM PCT (first run):** Tier 0 advanced in
  `expansion/` — (a) Stale-Carrier SPEC + detector BUILT
  (`expansion/stale_carrier.py`, self-test PASS: synthetic Prize-style
  freeze 903→924 detected rc 2, fresh rc 0, malformed rc 3); rollout to
  lab receipt writers is the next step, per-lab at their next receipt
  write. (b) KILL_REGISTRY pre-flight BUILT (`expansion/kill_check.py`,
  self-test PASS, 11 seeded entries; no new verified verdicts surfaced
  this run). (c) Farkas: certificate-FORMAT spec supplied by this
  programme (`expansion/SPECS-2026-12-25.md`); the emitter itself stays
  Collatz queue item (a) — not duplicated. (d) Delta-state packets BUILT
  (`expansion/delta_packet.py`, self-test PASS). Full specs:
  `expansion/SPECS-2026-12-25.md`. No Stale-Carrier Fault raised this run
  (no live lab receipts were re-checked; the two named live faults remain
  in their own lanes).

- **2026-12-25, 3:56 AM PCT (second run):** Tier 0 ROLLOUT advanced.
  (a) Receipt-writer BUILT (`expansion/receipt_writer.py`, self-test PASS):
  drop-in writer that hash-stamps inputs, appends to a per-lab JSONL ledger,
  and stale-checks against the previous entry. Rollout fix found by its own
  self-test: second-resolution timestamps false-triggered the fault on fast
  consecutive writes — `stale_carrier.py` stamps now carry millisecond
  resolution (frozen-replay detection unchanged, self-tests PASS).
  (d) Delta packets generated for the locally mirrored STATE files
  (`expansion/packets/rev-campaign.json`, `expansion/packets/xavi-music.json`).
  (b) KILL_REGISTRY: +2 verified entries from Collatz run 659 (band-9
  elaboration-fault hypothesis KILLED; simple word-shape separator KILLED) —
  registry now 13 entries, kill_check self-test PASS. No Stale-Carrier Fault
  on live lab receipts (none were re-checked; the two named live faults stay
  in their own lanes). Remaining Tier 0 rollout: labs adopt receipt_writer
  at their next receipt write (their lanes, not duplicated here).

- **2026-12-25, 4:11 AM PCT (third run):** Tier 1 advanced (Tier 0
  rollout remains with the labs at their next receipt writes).
  (1) **Obstruction Signature Schema BUILT** (`expansion/obstruction_schema.py`,
  self-test PASS): required fields carrier_type, collapse_mode,
  min_witness_fields, falsity_boundary + signature/provenance/verdict;
  WCAS cross-lab mining hook (`mine`) reports exact matches (pre-flight),
  partial matches naming the supplementary witness owed (symmetric-
  difference object set), and cross-lab same-family candidates. Seeded
  from the registry: 13/13 records valid, 13/13 exact mining matches.
  Schema fix found by its own seed test: registry signatures may omit
  `objects` — validator now requires `family` only, `objects` optional.
  (2) **SYMBOL_TABLE BUILT** (`expansion/symbol_table.py` +
  `expansion/SYMBOL_TABLE.json`, self-test PASS, 47 entries): canonical
  IDs for linter rules R1–R12+G, all tag families, 7 carriers, and all
  13 registry obstruction signatures; append-only, IDs never reused.
  (3) **Fiber-Completion Obligations BUILT** in the linter
  (`type-linter/type_lint.py`): every flag now prints its exact
  missing-field list (`FIBER_FIELDS` per rule) and `fiber_obligation()`
  returns still-missing fields for a partial witness; linter self-test
  still PASS. (b) KILL_REGISTRY: no new verified verdicts this run —
  Collatz runs 677–684 and WCAS run 60/61 checked (PROMOTEs only; the
  WCAS 4→3 KILL was already registered); registry stays 13 entries.
  No Stale-Carrier Fault raised (no live lab receipts re-checked).

- **2026-12-25, 4:26 AM PCT (fourth run):** Tier 1 completed.
  (1) **Supply-Remainder Cascade DAG BUILT** (`expansion/supply_dag.py`,
  self-test PASS): parses FRONTIER_PASS fence entries into nodes/edges,
  ranks by downstream discharge count. Run on the real Rev 58 frontier
  (`expansion/supply_dag_rev58.json`): **14 fence nodes, 4 supply
  remainders** — the true count for Rev 58; the paste's "23 nodes in
  Rev 57" remains unverified and is not used. Top-ranked: F58.11 and
  F58.4 (downstream 1 each). (2) **PincerRecord BUILT**
  (`expansion/pincer_record.py`, self-test PASS): (lower_witness,
  upper_obstruction, gap_metric) with gap computed exactly, gap 0 =
  CLOSED, crossed sides rejected as a fault; demo gap on the Prize
  incumbent 228,691 vs a 200,000 demo lower bound = 28,691 (demo bound
  only — the real per-puzzle lower-bound sum is the Prize lane's to
  supply). (3) **GAP_DIOPHANTINE verification support DELIVERED**
  (`expansion/GAP_DIOPHANTINE-VERIFICATION-2026-12-25.md`): Collatz runs
  685–687 did the verification — Rhin constant NOT in the 231,024-chunk
  corpus (all hits false positives), attribution corrected (5.125 =
  Salikhov 2007 mu(ln 3), not Rhin; applicability gap mu(ln 3) !=
  mu(log_2 3) named; Matveev two-log worksheet still owed by the lab).
  Constant remains UNVERIFIED and unused in any certificate.
  (b) KILL_REGISTRY: Collatz runs 684–687 checked — no new verified
  KILL/REFUTED/WITHDRAWN verdicts (CONVERGING verdicts only); registry
  stays 13 entries. No Stale-Carrier Fault raised (no live lab receipts
  re-checked). **Tier 1 is now fully BUILT/dispositioned; next run
  starts Tier 2 (wst_* MCP package, build-and-stage-locally only).**

- **2026-12-25, 4:41 AM PCT (fifth run):** Tier 2 STARTED.
  (1) **wst_* MCP tool package BUILT AND STAGED LOCALLY**
  (`expansion/wst_tools/`: core `wst_tools.py`, terse schemas
  `tools.json`, activation-ready stdio JSON-RPC server
  `server_stdio.py`, README). All six tools implemented:
  delta_state (wraps Tier 0d), verify_and_summarize (rc + tail, full
  log to file), ast_slice, kill_and_cache_lookup (registry pre-flight
  + obstruction mine), lean_emit_and_check (emits always; checks only
  when a lean binary exists — on this host: EMITTED_NOT_CHECKED,
  honest, never a faked pass), fleet_dispatch (wraps run-ext.sh;
  structured RUNNER_UNAVAILABLE off-cluster, wrapper path proven
  against a stub runner). Package standards enforced: 6,000-char
  result cap, full logs to file. Self-test ALL PASS (incl. stdio
  initialize + tools/list=6 + tools/call). **No MCP client
  registration created — activation gated on Hugh's explicit go
  (Adaptation 2).** (2) **Lean macro library STARTED:**
  `wst_tools/lean_lib/WstFarkas.lean` (wst_farkas replay macro +
  FarkasCert validity check mirroring the Tier 0c format, narrow
  imports) staged via wst_lean_emit_and_check; node-side compile
  check still owed before any lab imports it — NOT verified.
  (b) KILL_REGISTRY: Collatz run 688 (CONVERGING), WCAS run 62
  (PROMOTE only), Projection steps 594i–598 (EXTENDING) checked —
  no new verified KILL/REFUTED/WITHDRAWN verdicts; registry stays
  13 entries. **Stale-Carrier Fault — CARRIED, confirmed again from
  live lab records:** the Prize fleet receipt stamp 1798185049 /
  sha eaba45db… is identical across Prize runs 903–935 and the WCAS
  run 62/63 reads, while run ids advance — the known Tier 0 live
  fault, under repair in the Prize/WCAS lanes (126 WCAS verified
  saves still unmerged per WCAS run 62); this programme's detector
  remains the systemic watchdog, not a substitute repair. Next run:
  Tier 2 continues (trace-replay design stays behind the Collatz
  Farkas emitter proving out; CRT fingerprint filter is the next
  buildable item).

- **2026-12-25, 4:56 AM PCT (sixth run):** Tier 2 continued.
  (1) **CRT multi-prime fingerprint filter BUILT** (`expansion/
  crt_fingerprint.py`, self-test PASS): residues + base-B rolling hash
  over 4 primes near 2^31 for ints and integer vectors (p2enumk-class
  sweep candidates); fingerprint equality PROPOSES only, exact
  verification DECIDES — self-test exercises a constructed
  product-of-primes full collision that the filter proposes and the
  exact check rejects, plus a 10k-candidate batch sweep with one true
  hit. Consumer integration (C kernels) stays with the owning labs at
  their next kernel touch, not duplicated here. Trace-replay design
  remains behind the Collatz Farkas emitter proving out (unchanged).
  (b) KILL_REGISTRY: Collatz run 688 (already checked), WCAS run 63
  (3→2 PROMOTE, cumulative 160 wins; 4→3 stays KILL — already
  registered), Prize runs 936–941 (monitoring only) checked — no new
  verified KILL/REFUTED/WITHDRAWN verdicts; registry stays 13 entries,
  kill_check selftest PASS. **Stale-Carrier Fault — CARRIED:**
  Prize fleet receipt stamp 1798185049 / sha eaba45db… still identical
  through Prize run 941, WCAS pending verified saves now 144 unmerged
  (expected 228,547 if all accepted); disk 49,882 MB on prod4 (under
  the 100 GB cap, ~118 MB under the labs' 50 GB alert level — the
  labs' alert, carried here). Next run: Tier 2 continues (PSLQ/Padé
  conjecture miner, CEGIS-gated candidates only, is the next
  buildable item).

- **2026-12-25, 5:11 AM PCT (seventh run):** Tier 2 continued.
  (1) **PSLQ/Padé conjecture miner BUILT** (`expansion/pslq_miner.py`,
  self-test PASS): PSLQ via mpmath with a higher-precision re-check —
  a relation whose residual does not shrink at 1.5x mining precision
  is rejected here as spurious, coefficients capped at 10^6; Padé
  approximants computed in exact rational arithmetic (Fraction
  Toeplitz solve). Every output is a `CANDIDATE_UNVERIFIED` record
  carrying the CEGIS gate (exact verifier acceptance + higher-precision
  counterexample search required before any record use) — nothing is
  promoted by the miner itself. Self-test: PSLQ recovered
  pi^2 = 6*zeta(2) as a candidate; Padé [2/2] of exp exact. Bug found
  by the self-test and fixed in-run: a residual of exactly 0 at
  working precision (relation holds below precision) was initially
  rejected — now treated as censored at that precision.
  (b) KILL_REGISTRY: Collatz run 688, WCAS run 63, Prize runs
  941–945 (monitoring only) checked — no new verified
  KILL/REFUTED/WITHDRAWN verdicts; registry stays 13 entries,
  kill_check pre-flight verified live (known KILLED signature matched,
  rc 2). **Stale-Carrier Fault — CARRIED:** Prize fleet receipt stamp
  1798185049 / sha eaba45db… still identical through Prize run 945
  (~4.3 h frozen), WCAS 144 verified saves + joint handoff (8 rows,
  10 saved) still unmerged; disk 49,899 MB on prod4 (~101 MB under
  the labs' 50 GB alert level, under the 100 GB cap). Next run:
  Tier 2 continues (typed quotient/orbit pre-filter — one workstream,
  egglog from corpus/ext-tools — or the hash-consed result cache;
  trace-replay design stays behind the Collatz Farkas emitter).

- **2026-12-25, 5:26 AM PCT (eighth run):** Tier 2 continued.
  (1) **Hash-consed result cache BUILT** (`expansion/hashcons_cache.py`,
  self-test PASS): certified-result lookup keyed by canonical AST hash
  (sorted-key typed canonical serialization); hash-consing interner —
  structurally equal subterms share one node id, so surface-spelling
  variants hit the same entry. **Design decision at build time, as the
  Tier 2 item required: per-node SQLite caches (WAL mode) with merge —
  NO shared LMDB on NFS.** Merge dedupes identical records; same hash
  with a different value or verifier is a preserved CONFLICT row,
  never a silent overwrite; a stored value whose hash no longer
  re-verifies reads back as FAULT_TAMPERED, not a hit. Self-test
  exercises all of: STORED/DEDUP/HIT/MISS, conflict preservation,
  tamper detection, cross-node merge (stored=1 dedup=1 conflict=0).
  Count-expectation bug in the first self-test draft (list nodes
  omitted from the expected consed count, 6 vs true 8) fixed in the
  test, not the interner. (b) KILL_REGISTRY: Collatz run 689
  (CONVERGING — universal (ii) discharged modulo LMN, P1/P2 OPEN),
  Projection steps 600–602 (EXTENDING), Prize runs 947–948
  (monitoring) checked — no new verified KILL/REFUTED/WITHDRAWN
  verdicts; registry stays 13 entries, kill_check self-test PASS.
  **Stale-Carrier Fault — CARRIED:** Prize fleet receipt stamp
  1798185049 / sha eaba45db… still identical through Prize run 948
  (~4.6 h frozen); WCAS joint handoff + verified saves still
  unmerged; disk 49,916 MB on prod4 (~84 MB under the labs' 50 GB
  alert level, under the 100 GB cap). Next run: Tier 2 continues
  (typed quotient/orbit pre-filter — one workstream, egglog from
  corpus/ext-tools — is the last unbuilt Tier 2 item besides the
  Farkas-gated trace-replay design and the Lean macro library's
  node-side compile check).

- **2026-12-25, 5:41 AM PCT (ninth run):** Tier 2 continued.
  (1) **Typed quotient / orbit-stabilizer pre-filter BUILT**
  (`expansion/quotient_prefilter.py`, self-test PASS 9/9): congruence
  closure over typed ground terms (union-find + parent congruence) —
  cross-type rules rejected at load, types never merged; orbit part
  enumerates full group orbits (BFS over generators) with the least
  canon() string as canonical representative and |Stab| = |G|/|Orbit|.
  Discipline enforced in the statuses: EQUIVALENT_PROPOSED only (exact
  check decides), DISTINCT_WITHIN_BOUND only on complete enumeration,
  UNKNOWN_TRUNCATED on any cap hit — a capped search never issues
  "distinct". `emit_egglog()` renders the same ground rule set as an
  egglog program for node-side use; the egglog engine itself
  (corpus/ext-tools/egglog, Rust) is not built on this host, so the
  core is a dependency-free Python engine kept to the ground-rule
  semantics both decide identically. First consumers (Prize register
  reassignment, Projection isomorphism checks) integrate at their next
  touch in their own lanes. (b) KILL_REGISTRY: **+2 verified REFUTED
  entries from Collatz runs 690/692** — naive full-prefix P2 assembly
  REFUTED (run 690; primed-C1 route named instead) and the penultimate
  hdual instantiation REFUTED (run 692; tautological failure when
  R_g=n0, primed-suffix instantiation remains live) — registry now
  **15 entries**, kill_check pre-flight verified live against both new
  entries (rc 2 MATCH); SYMBOL_TABLE rebuilt from the registry,
  49 entries, self-test PASS. **Stale-Carrier Fault — CARRIED:**
  Prize fleet receipt stamp 1798185049 / sha eaba45db… still identical
  through Prize run 948 (last live check, eighth run); not re-checked
  this run; disk evidence from Collatz run 692 (5:35 AM): 49,916 MB
  on prod4 (under the 100 GB cap). **Tier 2 status: all items BUILT
  except the trace-replay certificate design (still gated on the
  Collatz Farkas emitter proving out, unchanged) and the Lean macro
  library's node-side compile check (still owed). Next run: Tier 3
  candidates begin (corrected carry automaton first) unless the
  Farkas gate clears.**

- **2026-12-25, 5:56 AM PCT (tenth run):** Tier 3 STARTED (Farkas
  gate still not cleared — Collatz run 693 is CONDITIONAL with work
  in flight, no Farkas emitter receipt; trace-replay design stays
  gated, Lean macro node-side compile check still owed).
  (1) **Corrected carry automaton BUILT** (`expansion/
  carry_automaton.py`, self-test PASS): bit-serial transducer for one
  Collatz odd step with carry in {0,1,2} (carry_0 = 1, total <= 5),
  RESET per step — the standard bounded-carry formulation; the
  paste's composed {0..3^k} state space is explicitly not built.
  All three addendum corrections enforced in code: densities
  P(a=1) = 2 − log2(3) ≈ 0.4150 / P(a=2) ≈ 0.5850 (the 63/37 split
  and 1.7095 = log2/log(3/2) rejected); NO blanket growth claim —
  growth returns CONDITIONING_REQUIRED without a genuine
  first-crossing realizer record, MEASURED_CONDITIONED with one;
  a_j ≥ 3 reports OUT_OF_SCOPE_BOUNDED_FORM, never a failed word.
  Self-test: transducer vs exact arithmetic on all odd x < 4000, a
  length-25 {1,2}-word replayed end to end, small genuine realizers
  R_g(2,1) = 9 and R_g(1) = 3 (the concrete shape behind the
  no-blanket-growth correction). First test draft caught by its own
  self-test: (2,1) from 9 ends at 11, not a first crossing — the
  expectation was fixed, not the automaton. (b) KILL_REGISTRY:
  Collatz run 693 (CONDITIONAL), Prize runs 950–954 (monitoring),
  WCAS run 67 (no new verdict surfaced) checked — no new verified
  KILL/REFUTED/WITHDRAWN verdicts; registry stays 15 entries.
  **Stale-Carrier Fault — CARRIED:** Prize fleet receipt stamp
  1798185049 / sha eaba45db… still identical through Prize run 954
  (~5.1 h frozen); WCAS pending verified saves (182 + joint handoff
  10 per run 953) still unmerged; disk 49,934 MB on prod4 (~66 MB
  under the labs' 50 GB alert level, under the 100 GB cap). Next run:
  Tier 3 continues (Gröbner filter next) unless the Farkas gate
  clears.

- **2026-12-25, 6:11 AM PCT (eleventh run):** Tier 3 continued (Farkas
  gate still not cleared — no Collatz Farkas emitter receipt; trace-replay
  design stays gated, Lean macro node-side compile check still owed).
  (1) **Gröbner filter BUILT** (`expansion/groebner_filter.py`,
  self-test PASS): exact sympy Gröbner bases over QQ / GF(p) (prime
  checked; composite modulus = INVALID_FIELD); 1 in the basis =
  INCONSISTENT_CLASS_F, otherwise NO_CONTRADICTION_FOUND only — never
  an existence/consistency claim (self-test includes x²+1 over Q:
  no rational root, no contradiction); caps on vars/polys/terms return
  UNKNOWN_OVER_CAP, never a truncated verdict. Field-sensitivity case
  exercised: 2x−1 is INCONSISTENT over GF(2), unremarkable over QQ.
  (b) KILL_REGISTRY: **+1 verified REFUTED entry from Collatz run 694**
  — the full-level hdual form (E·R_g > S) REFUTED as a universal
  sufficient form (21/2,202 violations, all in the exact branch;
  nonexact 1,703/1,703 clean; P2 itself not refuted) — registry now
  **16 entries**, kill_check pre-flight verified live against the new
  entry (rc 2 MATCH); SYMBOL_TABLE rebuilt, 50 entries, self-test PASS.
  Run 693's work jobs were diagnosed FAILED-DEFECTIVE by run 694
  (wrong sign on E) — recorded in the new entry's provenance, not a
  separate verdict. **Stale-Carrier Fault — CARRIED:** Prize fleet
  receipt stamp 1798185049 / sha eaba45db… still identical through
  Prize run 955 per the standing record; not re-checked live this run;
  disk evidence from Collatz run 694: 49,934 MB on prod4 (under the
  100 GB cap). Next run: Tier 3 continues (scoped WL canonicalization
  next) unless the Farkas gate clears.

- **2026-12-25, 6:26 AM PCT (twelfth run):** Tier 3 continued (Farkas
  gate still not cleared — Collatz runs 695/696 CONDITIONAL, no Farkas
  emitter receipt; trace-replay design stays gated, Lean macro
  node-side compile check still owed).
  (1) **Scoped Weisfeiler–Leman canonicalization BUILT**
  (`expansion/wl_canonical.py`, self-test PASS): graph-shaped states
  ONLY (Prize register graphs, DAG states) — Projection's exact Aut
  work is explicitly not a WL problem. Two layers kept distinct:
  1-WL fingerprint (node + edge labels, directed in/out) whose stable
  histogram difference is a sound NON_ISOMORPHIC_CERTIFIED; and an
  exact canonical form (refinement-guided, permutations only within
  stable color classes, capped) deciding ISOMORPHIC_EXACT /
  NON_ISOMORPHIC_EXACT within caps. The classic WL failure is
  exercised in the self-test: C6 vs two triangles share a fingerprint
  and are decided only by the canonical layer — a fingerprint match
  alone is never reported as isomorphism. Two self-test catches
  fixed in-run: color ranks discarded label values (red vs blue edge
  compared equal) — colors now ARE the signature tuples; and one
  test graph pair was genuinely isomorphic (both C4), expectation
  fixed, not the engine. Caps return UNKNOWN_OVER_CAP.
  (b) KILL_REGISTRY: Collatz runs 695/696 (CONDITIONAL — run 695's
  26 hdual violations all post-descent/exact-branch, outside the
  R_nd domain; run 696 full-U R_nd test CLEAN, no new verdict),
  WCAS runs 68/69 (3→2 PROMOTE only), Prize runs 957–959
  (monitoring) checked — no new verified KILL/REFUTED/WITHDRAWN
  verdicts; registry stays 16 entries. **Stale-Carrier Fault —
  CARRIED:** Prize fleet receipt stamp 1798185049 / sha eaba45db…
  still identical through Prize run 959 (~5.9 h frozen); WCAS
  pending verified saves now 241 + joint handoff 10, still
  unmerged; disk 49,951 MB on prod4 (~49 MB under the labs' 50 GB
  alert level, under the 100 GB cap). Next run: Tier 3 continues
  (tropical/Newton pre-filter, heuristic only, next) unless the
  Farkas gate clears.

- **2026-12-25, 6:41 AM PCT (thirteenth run):** Tier 3 continued (Farkas
  gate still not cleared — Collatz runs 695–699 CONDITIONAL, no Farkas
  emitter receipt; trace-replay design stays gated, Lean macro
  node-side compile check still owed).
  (1) **Tropical/Newton pre-filter BUILT** (`expansion/
  tropical_prefilter.py`, self-test PASS): exact rational upper
  envelope of a tropical (max-plus) polynomial (segments + Fraction
  breakpoints; dominated same-slope and never-dominant lines pruned;
  single surviving line = NO_SWITCH_IN_RANGE); Newton polygon under
  v_p (classical segments/widths/root-valuations — x²−2 over v_2:
  width 2, valuation 1/2); 2-D support hull. **Heuristic only, as the
  Tier 3 discount requires:** every record carries
  epistemic=HEURISTIC_ONLY_NOT_A_RESULT and gate=exact-verifier-
  required; the paste's "discovers hyperbolic pivots automatically"
  claim is explicitly not built — no status claims a pivot, proof, or
  result. Caps/invalid input are named statuses, never truncated
  verdicts. (b) KILL_REGISTRY: Collatz runs 695–699 (CONDITIONAL —
  finite-range verifications only, incl. run 698's correction of run
  697's interpretation, which is a correction not a new verdict),
  Projection steps 603–607 (EXTENDING), Prize run 960 (monitoring)
  checked — no new verified KILL/REFUTED/WITHDRAWN verdicts; registry
  stays 16 entries, kill_check pre-flight verified live (known
  REFUTED signature matched, rc 2). **Stale-Carrier Fault — CARRIED:**
  Prize fleet receipt stamp 1798185049 / sha eaba45db… still identical
  through Prize run 960 (~6.0 h frozen); WCAS 241 pending verified
  saves + joint handoff 10 still unmerged; disk 49,952 MB on prod4
  (~48 MB under the labs' 50 GB alert level, under the 100 GB cap).
  Next run: Tier 3 continues (SAT/SMT backbone extraction next)
  unless the Farkas gate clears.

- **2026-12-25, 6:56 AM PCT (fourteenth run):** Tier 3 continued (Farkas
  gate still not cleared — Collatz runs 695–701 CONDITIONAL, no Farkas
  emitter receipt; trace-replay design stays gated, Lean macro
  node-side compile check still owed).
  (1) **SAT backbone extraction BUILT** (`expansion/sat_backbone.py`,
  self-test PASS 6/6): exact dependency-free DPLL (unit propagation +
  backtracking) — neither Z3 nor CaDiCaL is installed on this host, so
  no external solver is claimed; a literal is in the backbone only
  when CNF + its negation is UNSAT-proved by the recorded solver run.
  UNSAT input = UNSAT_NO_BACKBONE; caps (200 vars / 2,000 clauses /
  200k nodes) return UNKNOWN_OVER_CAP, never a partial backbone.
  Intended consumer: corrected carry-automaton / word constraints —
  which variables are forced across all realizers. Node-side solver
  integration stays with the owning labs. (b) KILL_REGISTRY: Collatz
  runs 695–701 (all CONDITIONAL — finite-range verifications and Lean
  prefix/pinning receipts only, incl. run 698's correction of run 697,
  a correction not a verdict) checked — no new verified
  KILL/REFUTED/WITHDRAWN verdicts; registry stays 16 entries,
  kill_check self-test PASS. **Stale-Carrier Fault — CARRIED:** Prize
  fleet receipt stamp 1798185049 / sha eaba45db… still identical
  through Prize run 960 per the standing record (last live check,
  thirteenth run); not re-checked live this run; disk evidence from
  Collatz run 701: 49,969 MB on prod4 (under the 100 GB cap). Next
  run: Tier 3 continues (mutation fragility metric next) unless the
  Farkas gate clears.

- **2026-12-25, 7:11 AM PCT (fifteenth run):** Tier 3 continued (Farkas
  gate still not cleared — no Collatz Farkas emitter receipt in the
  standing record; trace-replay design stays gated, Lean macro
  node-side compile check still owed).
  (1) **Mutation fragility metric BUILT** (`expansion/
  mutation_fragility.py`, self-test PASS 6/6): per-lemma score over a
  bounded integer domain — systematic mutants (DROP / NEGATE /
  FLIP_OP / PERTURB_CONST ±1 / SWAP_VARS per conjunct) are KILLED when
  their truth set differs from the original's under exhaustive
  enumeration, SURVIVE when indistinguishable within the bound.
  kill_rate = discriminating power, fragility = survivor rate;
  DROP survivors flag redundant conjuncts within the bound, PERTURB
  survivors flag non-tight bounds. VACUOUS / UNSAT within bound are
  named statuses, caps return UNKNOWN_OVER_CAP — scores are
  WITHIN_BOUND only, never extrapolated, and score statements, not
  proofs. Self-test covers a sharp band claim, a redundant conjunct,
  vacuous and non-tight bounds, an UNSAT claim, an asymmetric vs
  symmetric variable swap, and the domain cap. (b) KILL_REGISTRY:
  standing lab record checked — no new verified KILL/REFUTED/
  WITHDRAWN verdicts surfaced since run 694's entry; registry stays
  16 entries, kill_check self-test PASS. **Stale-Carrier Fault —
  CARRIED:** Prize fleet receipt stamp 1798185049 / sha eaba45db…
  still identical per the standing record (frozen since run 903,
  ~6.6 h at last programme check); not re-checked live this run;
  disk evidence unchanged from the fourteenth run (49,969 MB on
  prod4, under the 100 GB cap). Next run: Tier 3 continues
  (falsity-boundary generators last — its paste class names
  C_reg…C_tridecimix remain UNVERIFIED against the manuscript and
  must be checked before any use) unless the Farkas gate clears.
  **Remaining programme-wide: falsity-boundary generators (Tier 3),
  trace-replay design + Lean macro compile check (both gated/owed).**

- **2026-12-25, 7:26 AM PCT (sixteenth run):** Tier 3 COMPLETED (Farkas
  gate still not cleared — no Collatz Farkas emitter receipt in the
  standing record; trace-replay design stays gated, Lean macro
  node-side compile check still owed).
  (1) **Falsity-boundary generators BUILT** (`expansion/
  falsity_boundary.py`, self-test PASS 6/6). Pre-build verification,
  as the item required: the paste's class names are now VERIFIED
  against the Rev 58 manuscript — C_reg/C_shift/C_mix (d=2) through
  C_tridecimix (d=13) in §11.6 (Prop. 11.6af) and the periodic baths
  C_alt/C_per3–C_per13 in §8.7 (ix), generalized by the period-n
  theorem §8.7 (xii). Only those verified families are generated;
  anything else returns UNVERIFIED_FAMILY, never an invented class.
  Tower generator: boundary object (k+1)^(d+1), det' = (2π)^((d+1)/2),
  ζ_O(0) = −1/2 at every degree (so ζ_O(0) alone cannot see the
  boundary), separation checked against all 83 mixed configurations
  on the registered shift grid — at d=13 it reproduces the
  manuscript's own values exactly ((2π)^7 = 386597.533155…, min grid
  distance 32030.37…). Bath generator: anchor tuple extended to
  length n+1, cycle computed in exact Fractions at θ=1/2, L=2 —
  the period-3 boundary cycle is exactly (48/43, 30/43, 51/43) and
  the period-14 boundary at the C_per13 edge has 14 pairwise-distinct
  exact cycle entries, cycle sum = half the tuple sum. Scope named
  on every receipt: the tower boundary is a boundary of the
  integral-degree mixed classes as registered (§11.6's C_param
  separately absorbs all pure-power degrees). Receipts are
  CLASS_F_RECEIPT_CANDIDATEs — lab suite adoption is the gate, not
  manuscript text. Caps return UNKNOWN_OVER_CAP.
  (b) KILL_REGISTRY: standing lab record checked (Collatz runs
  695–702 CONDITIONAL — finite-range verifications and Lean
  prefix/pinning receipts only) — no new verified KILL/REFUTED/
  WITHDRAWN verdicts; registry stays 16 entries, kill_check
  self-test PASS. **Stale-Carrier Fault — CARRIED:** Prize fleet
  receipt stamp 1798185049 / sha eaba45db… still identical per the
  standing record (frozen since run 903, ~6.6 h at last programme
  check); not re-checked live this run; disk evidence unchanged
  (49,969 MB on prod4, under the 100 GB cap). **Programme status:
  every Tier 0–3 item is now BUILT or explicitly dispositioned
  except the two gated/owed remainders — trace-replay certificate
  design (gated on the Collatz Farkas emitter proving out) and the
  Lean macro library's node-side compile check (owed). Next run:
  re-check the Farkas gate and the compile-check lane; if neither
  has cleared, report changes only.**

- **2026-12-25, 7:41 AM PCT (seventeenth run):** Changes-only check,
  as directed by the sixteenth run. **Farkas gate STILL NOT CLEARED:**
  Collatz runs 703–706 (all CONDITIONAL — a₁=1 prefix-residual Lean
  closures through prefix-9, residual down to 3,954 starts, pinning
  to m=31, P1/P2 OPEN) contain no Farkas emitter receipt and no
  Farkas mention at all; trace-replay certificate design stays
  gated. **Lean macro compile check STILL OWED:** no lean/lake
  binary on this host (`WstFarkas.lean` remains staged, 2,972 B,
  EMITTED_NOT_CHECKED); the node-side lane is currently degraded
  in a neighbouring lane (Projection step 605 blocked-reconciliation,
  fresh read-only registrations returning "not replayed" — 605a ids
  held by that lab, not touched here), so no compile attempt was
  submitted through it this run. (b) KILL_REGISTRY: Collatz runs
  703–706, Projection steps 610/611 (EXTENDING), WCAS run 73
  (PROMOTE), Prize runs 969–974 (monitoring) checked — no new
  verified KILL/REFUTED/WITHDRAWN verdicts; registry stays
  **16 entries**, kill_check pre-flight verified live (known
  REFUTED hdual full-level signature MATCH, rc 2). **Stale-Carrier
  Fault — CARRIED:** Prize fleet receipt stamp 1798185049 /
  sha eaba45db… still identical through Prize run 974 (~7.1 h
  frozen since run 903); WCAS pending verified saves 241 + joint
  handoff 10 still unmerged; disk on prod4 43,143 MB (alert
  relieved, under the 100 GB cap). **Programme status unchanged:
  every Tier 0–3 item BUILT or dispositioned except trace-replay
  design (Farkas-gated) and the Lean macro node-side compile check
  (owed). Next run: re-check both gates; report changes only if
  neither clears.**

- **2026-12-25, 7:56 AM PCT (eighteenth run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 707 (CONDITIONAL —
  a₁=1 prefix-10 Lean closure, residual 3,954→3,230, pinning m=32,
  P1/P2 OPEN) contains no Farkas emitter receipt; the only Farkas
  file in the Collatz workspace remains the Dec 25 adjudication
  addendum. Trace-replay design stays gated. **Lean macro compile
  check STILL OWED:** no lean/lake binary on this host;
  `WstFarkas.lean` remains staged (2,972 B, EMITTED_NOT_CHECKED);
  the node-side lane remains degraded (Projection step 605
  blocked-reconciliation stands per step 611; 605a ids held by that
  lab, not touched here), so no compile attempt was submitted.
  (b) KILL_REGISTRY: Collatz run 707, WCAS run 74 (3→2 PROMOTE,
  cumulative 316 wins; run-73 import recovered and shipped by that
  lane), Prize run 976 (monitoring), Projection step 611
  (EXTENDING) checked — no new verified KILL/REFUTED/WITHDRAWN
  verdicts; registry stays **16 entries**, kill_check self-test PASS
  and pre-flight verified live (hdual full-level REFUTED signature
  MATCH, rc 2). **Stale-Carrier Fault — CARRIED:** Prize fleet
  receipt stamp 1798185049 / sha eaba45db… still identical through
  Prize run 976 (~7.3 h frozen since run 903); WCAS pending verified
  saves now 300 (expected 228,391; 228,381 incl. joint handoff),
  still unmerged; disk on prod4 48,684 MB (re-escalated, +4,849 MB
  vs run 975, approaching the 50 GB alert level, under the 100 GB
  cap). **Programme status unchanged: every Tier 0–3 item BUILT or
  dispositioned except trace-replay design (Farkas-gated) and the
  Lean macro node-side compile check (owed). Next run: re-check
  both gates; report changes only if neither clears.**

- **2026-12-25, 8:11 AM PCT (nineteenth run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 708 (CONDITIONAL —
  a₁=1 prefix-11 Lean closure, residual 3,230→2,856, pinning m=33,
  P1/P2 OPEN) contains no Farkas emitter receipt; the only Farkas
  file in the Collatz workspace remains the Dec 25 adjudication
  addendum. Trace-replay design stays gated. **Lean macro compile
  check STILL OWED, blocker changed:** no lean/lake binary on this
  host; `WstFarkas.lean` remains staged (2,972 B,
  EMITTED_NOT_CHECKED). The node-side lane has RECOVERED in the
  Projection lane (step 612, ~8:12 AM): a fresh read-only check
  proved step 605 never executed, the burned-id exception was
  applied there (605a retired, fresh 605b pair deployed, job
  20261225T144423Z-7389a815bd still running at that run's end,
  terminal receipt pending) — so the previous degraded-lane
  rationale no longer stands, but no compile attempt was submitted
  this run while the 605b terminal receipt is pending, to avoid
  colliding with that lab's in-flight deploy. Next run: attempt the
  compile check through the recovered lane if it stays clear.
  (b) KILL_REGISTRY: Collatz run 708, WCAS run 75 (3→2 PROMOTE,
  cumulative 323 wins), Prize runs 978/979 (monitoring), Projection
  step 612 (EXTENDING) checked — no new verified KILL/REFUTED/
  WITHDRAWN verdicts; registry stays **16 entries**, kill_check
  selftest PASS and pre-flight verified live (hdual full-level
  REFUTED signature MATCH, rc 2). **Stale-Carrier Fault — CARRIED:**
  Prize fleet receipt stamp 1798185049 / sha eaba45db… still
  identical through Prize run 979 (~7.6 h frozen since run 903);
  WCAS pending verified saves now 307 (expected 228,384; 228,374
  incl. joint-hub handoff), still unmerged; disk on prod4
  50,349 MB (above the labs' 50 GB alert level, under the 100 GB
  cap). **Programme status unchanged: every Tier 0–3 item BUILT or
  dispositioned except trace-replay design (Farkas-gated) and the
  Lean macro node-side compile check (owed, lane now recovered).
  Next run: re-check the Farkas gate; attempt the compile check if
  the recovered lane stays clear and 605b is terminal.**

- **2026-12-25, 8:26 AM PCT (twentieth run):** **Lean macro library
  node-side compile check DONE — the last owed Tier 2 item.**
  605b was terminal (FAILED rc 1, nothing installed, that lab's lane
  to diagnose), so the compile check ran via the host_command lane
  in three recorded operations: compile20 (inv c7fd0f19…) FAILED
  LEAN_RC 1, "unknown module prefix 'Mathlib'" under the Collatz
  modular env; compile21 (inv 34d7a83a…) surveyed every candidate
  Lake project in the WST tree — **no `.lake/packages/mathlib`
  exists anywhere; the labs' modular trees are Mathlib-free by
  design** (Collatz modular files import only sibling modules +
  Lean core). Fix at the layer the signature named: the library's
  imports were the defect — `WstFarkas.lean` now imports core
  `Lean` only (List core API, `decide`, `omega`, tactic macros are
  all core); compile22 (inv d1ce11ad…, staged prod4
  `campaign/WstFarkas22.lean` sha 8cea2729…) **LEAN_RC 0, clean** —
  receipt at `expansion/wst_tools/lean_lib/WstFarkas.COMPILE-
  RECEIPT-2026-12-25.md`. Labs may now import it; first real
  consumer use stays with the Collatz Farkas-emitter lane.
  **Farkas gate STILL NOT CLEARED:** Collatz run 709 (CONDITIONAL —
  prefix-12 Lean closure, residual 2,856→2,569, pinning m=34,
  P1/P2 OPEN) has no Farkas emitter receipt; the only Farkas file
  in the Collatz workspace remains the adjudication addendum —
  trace-replay certificate design stays gated, now the programme's
  ONLY remaining item. (b) KILL_REGISTRY: Collatz run 709, WCAS
  run 76 (3→2 PROMOTE, cumulative 331 wins), Projection step 613
  (EXTENDING; 605b failure is a deploy fault in that lab's lane,
  not a verdict), Prize runs 982/983 (monitoring) checked — no new
  verified KILL/REFUTED/WITHDRAWN verdicts; registry stays
  **16 entries**, kill_check self-test PASS. **Stale-Carrier
  Fault — CARRIED:** Prize fleet receipt stamp 1798185049 /
  sha eaba45db… still identical through Prize run 983 (~7.9 h
  frozen since run 903); WCAS pending verified saves now 315 +
  joint handoff 10, still unmerged; disk on prod4 50,376 MB
  (above the labs' 50 GB alert level, under the 100 GB cap).
  **Programme status: every Tier 0–3 item is BUILT or explicitly
  dispositioned except the trace-replay certificate design
  (Farkas-gated). Next run: re-check the Farkas gate only; report
  changes only if it has not cleared.**

- **2026-12-25, 8:46 AM PCT (twenty-first run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 710 (CONDITIONAL —
  a₁=1 prefix-13 Lean closure, residual 2,569→2,186, pinning m=35,
  P1/P2 OPEN) has no Farkas emitter receipt; a workspace-wide search
  confirms the only Farkas file in the Collatz workspace remains the
  Dec 25 adjudication addendum. Trace-replay certificate design
  stays gated — the programme's ONLY remaining item. Run 711
  (prefix-14) is in flight in that lab's lane (staging711 present),
  not duplicated here. (b) KILL_REGISTRY: Collatz run 710, WCAS
  run 76 (already checked; run 77 in flight, no verdict yet), Prize
  runs 984–987 (monitoring) checked — no new verified
  KILL/REFUTED/WITHDRAWN verdicts; registry stays **16 entries**,
  kill_check self-test PASS and pre-flight verified live (hdual
  full-level REFUTED signature matched). **Stale-Carrier Fault —
  CARRIED:** Prize fleet receipt stamp 1798185049 / sha eaba45db…
  still identical through Prize run 987 (~8.3 h frozen since
  run 903); WCAS pending verified saves 315 + joint handoff 10
  still unmerged; disk on prod4 50,398 MB at last measure (Prize
  run 986; run 987's read job returned job_id None — outcome
  UNKNOWN in that lane, not resubmitted — above the labs' 50 GB
  alert level, under the 100 GB cap). **Programme status
  unchanged: every Tier 0–3 item BUILT or dispositioned except
  trace-replay design (Farkas-gated). Next run: re-check the
  Farkas gate only; report changes only if it has not cleared.**

- **2026-12-25, 8:56 AM PCT (twenty-second run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 711 (prefix-14) is
  in flight in that lab's lane (staging711 present, local prefix-14
  result present, no run note yet) and contains no Farkas emitter
  receipt; a workspace-wide search again finds the only Farkas file
  in the Collatz workspace is the Dec 25 adjudication addendum.
  Trace-replay certificate design stays gated — the programme's
  ONLY remaining item. (b) KILL_REGISTRY: Collatz run 711 (in
  flight, no verdict), WCAS run 77 (3→2 PROMOTE, cumulative 339
  wins), Prize run 988 (monitoring) checked — no new verified
  KILL/REFUTED/WITHDRAWN verdicts; registry stays **16 entries**,
  kill_check self-test PASS and pre-flight verified live (hdual
  penultimate REFUTED signature matched). **Stale-Carrier Fault —
  CARRIED:** Prize fleet receipt stamp 1798185049 / sha eaba45db…
  still identical through Prize run 988 (~8.4 h frozen since
  run 903); WCAS pending verified saves now 323 (expected 228,368;
  228,358 incl. joint handoff), still unmerged; disk on prod4
  50,378 MB at WCAS run 77 (above the labs' 50 GB alert level,
  under the 100 GB cap). **Programme status unchanged: every
  Tier 0–3 item BUILT or dispositioned except trace-replay design
  (Farkas-gated). Next run: re-check the Farkas gate only; report
  changes only if it has not cleared.**

- **2026-12-25, 9:11 AM PCT (twenty-third run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 711 is now terminal
  (CONDITIONAL — a₁=1 prefix-14 Lean closure, residual 2,186→1,977
  starts in 1,970 prefixes, pinning m=36, Lean rc 0 / no sorryAx,
  P1/P2 OPEN) and run 712 (prefix-15) is in flight in that lab's lane
  (staging712 present, local prefix-15 result present, no run note
  yet); neither contains a Farkas emitter receipt, and a targeted
  search again finds the only Farkas file in the Collatz workspace
  is the Dec 25 adjudication addendum. Trace-replay certificate
  design stays gated — the programme's ONLY remaining item.
  (b) KILL_REGISTRY: Collatz run 711 (CONDITIONAL), Projection
  step 614 notes (EXTENDING — step 614 locally verified, Aut p=397;
  605b diagnosed as a driver timeout, 605c ids burned under the
  exception after verified non-execution, 605d deploy RUNNING in
  that lab's lane, terminal receipt pending — a deploy fault, not
  a verdict), Prize runs 989–991 (monitoring) checked — no new
  verified KILL/REFUTED/WITHDRAWN verdicts; registry stays
  **16 entries**, kill_check selftest PASS (16 entries; known KILL
  matched, novel family clear). **Stale-Carrier Fault — CARRIED:**
  Prize fleet receipt stamp 1798185049 / sha eaba45db… still
  identical through Prize run 991 (~9.0 h frozen since run 903);
  WCAS pending verified saves 323 + joint handoff 10 still
  unmerged; **disk on prod4 relieved: 50,419 → 43,001 MB at Prize
  run 990 (WST Rev 59 gatefix lake removal) — back under the labs'
  50 GB alert level, under the 100 GB cap.** **Programme status
  unchanged: every Tier 0–3 item BUILT or dispositioned except
  trace-replay design (Farkas-gated). Next run: re-check the
  Farkas gate only; report changes only if it has not cleared.**

- **2026-12-25, 9:26 AM PCT (twenty-fourth run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 712 is now terminal
  (CONDITIONAL — a₁=1 prefix-15 Lean closure, residual 1,977→1,681
  in 1,681 singleton length-15 prefixes, tau_W=tau_D 1,977/1,977,
  Lean rc 0 / no sorryAx, pinning m=37, P1/P2 OPEN) and run 713
  (prefix-16) is in flight in that lab's lane (staging713 present,
  local prefix-16 result present: 160 excluded, residual 1,681→1,521,
  no run note yet); neither contains a Farkas emitter receipt, and a
  workspace-wide search again finds the only Farkas file in the
  Collatz workspace is the Dec 25 adjudication addendum.
  Trace-replay certificate design stays gated — the programme's
  ONLY remaining item. (b) KILL_REGISTRY: Collatz run 712
  (CONDITIONAL), WCAS run 78 (3→2 PROMOTE, cumulative 343 wins),
  Prize runs 993/994 (monitoring) checked — no new verified
  KILL/REFUTED/WITHDRAWN verdicts; registry stays **16 entries**,
  kill_check selftest PASS (16 entries; known KILL matched, novel
  family clear). **Stale-Carrier Fault — CARRIED:** Prize fleet
  receipt stamp 1798185049 / sha eaba45db… still identical through
  Prize run 994 (~9.2 h frozen since run 903); WCAS pending verified
  saves now 327 + joint handoff 10, still unmerged; disk on prod4
  50,438 MB at Prize run 994 (above the labs' 50 GB alert level,
  under the 100 GB cap). **Programme status unchanged: every
  Tier 0–3 item BUILT or dispositioned except trace-replay design
  (Farkas-gated). Next run: re-check the Farkas gate only; report
  changes only if it has not cleared.**

- **2026-12-25, 9:56 AM PCT (twenty-sixth run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 714 is now terminal
  (CONDITIONAL — a₁=1 prefix-17 Lean closure, residual 1,521→1,287
  in 1,287 singleton length-17 prefixes, tau_W=tau_D 1,521/1,521,
  Lean rc 0 / no sorryAx, pinning m=39, P1/P2 OPEN; run 714 notes a
  possible redirect to the exact-branch hdual P2 core alongside the
  prefix ladder) and run 715 (prefix-18) staging is present in that
  lab's lane; neither contains a Farkas emitter receipt, and a
  targeted search again finds the only Farkas file in the Collatz
  workspace is the Dec 25 adjudication addendum. Trace-replay
  certificate design stays gated — the programme's ONLY remaining
  item. (b) KILL_REGISTRY: Collatz run 714 (CONDITIONAL), WCAS
  run 82 (3→2 PROMOTE stands, 346 cumulative wins through run 79;
  run 80b still running/unreconciled in that lane — not touched
  here), Prize runs 999/1001 (monitoring), Projection step 606
  checks (in flight in that lane) checked — no new verified
  KILL/REFUTED/WITHDRAWN verdicts; registry stays **16 entries**,
  kill_check selftest PASS and pre-flight verified live (hdual
  full-level REFUTED signature MATCH). **Stale-Carrier Fault —
  CARRIED:** Prize fleet receipt stamp 1798185049 / sha eaba45db…
  still identical through Prize run 1001 (~9.9 h frozen since
  run 903; WCAS run 82 reads it as ~11 h by its own clock); WCAS
  pending verified saves 330 + joint handoff 10 still unmerged;
  disk on prod4 50,689 MB (above the labs' 50 GB alert level,
  under the 100 GB cap). **Programme status unchanged: every
  Tier 0–3 item BUILT or dispositioned except trace-replay design
  (Farkas-gated). Next run: re-check the Farkas gate only; report
  changes only if it has not cleared.**

- **2026-12-25, 10:26 AM PCT (twenty-seventh run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 715 (prefix-18,
  residual 1,287→1,168, pinning m=40) and run 716 (headline redirect
  executed — exact-branch hdual core characterized to n0≤100,001:
  10,788 crossings, exact branch 2,171 with exactly 26 violations,
  all lift_t=1 and R_g=n0; named remaining P2 core is now the
  analytic statement "exactness forces descent before the first
  P>D crossing"; prefix-19 secondary, residual 1,168→1,083, pinning
  m=41, Lean rc 0 / no sorryAx, P1/P2 OPEN) contain no Farkas
  emitter receipt; a targeted search again finds the only Farkas
  file in the Collatz workspace is the Dec 25 adjudication addendum.
  Trace-replay certificate design stays gated — the programme's
  ONLY remaining item. (b) KILL_REGISTRY: Collatz runs 715/716
  (CONDITIONAL — characterizations and finite-range verifications,
  no new KILL/REFUTED/WITHDRAWN verdict; run 716's 26 violations
  refine run 694's already-registered hdual REFUTED entry, not a
  new verdict) checked — registry stays **16 entries**, kill_check
  selftest PASS. **Stale-Carrier Fault — CARRIED:** Prize fleet
  receipt stamp 1798185049 / sha eaba45db… still identical per the
  standing record (frozen since run 903, ~10.0 h at last programme
  check); WCAS pending verified saves 330 + joint handoff 10 still
  unmerged; disk on prod4 43,534 MB at Collatz run 716 (under the
  labs' 50 GB alert level, under the 100 GB cap). **Programme status
  unchanged: every Tier 0–3 item BUILT or dispositioned except
  trace-replay design (Farkas-gated). Next run: re-check the Farkas
  gate only; report changes only if it has not cleared.**

- **2026-12-25, 9:41 AM PCT (twenty-fifth run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 713 is now terminal
  (CONDITIONAL — a₁=1 prefix-16 Lean closure, residual 1,681→1,521
  in 1,521 singleton length-16 prefixes, tau_W=tau_D 1,681/1,681,
  Lean rc 0 / no sorryAx, pinning m=38, P1/P2 OPEN) and contains no
  Farkas emitter receipt; a workspace-wide search again finds the
  only Farkas file in the Collatz workspace is the Dec 25
  adjudication addendum. Trace-replay certificate design stays
  gated — the programme's ONLY remaining item. (b) KILL_REGISTRY:
  Collatz run 713 (CONDITIONAL), WCAS run 80 (3→2 PROMOTE,
  cumulative 346 wins; run 80 launched, outcome UNKNOWN in that
  lane — not touched here), Prize runs 996–998 (monitoring)
  checked — no new verified KILL/REFUTED/WITHDRAWN verdicts;
  registry stays **16 entries**, kill_check selftest PASS and
  pre-flight verified live (hdual full-level REFUTED signature
  MATCH). **Stale-Carrier Fault — CARRIED:** Prize fleet receipt
  stamp 1798185049 / sha eaba45db… still identical through Prize
  run 998 (~9.7 h frozen since run 903); WCAS pending verified
  saves now 330 + joint handoff 10, still unmerged; disk on prod4
  50,474 MB (above the labs' 50 GB alert level, under the 100 GB
  cap). **Programme status unchanged: every Tier 0–3 item BUILT
  or dispositioned except trace-replay design (Farkas-gated).
  Next run: re-check the Farkas gate only; report changes only
  if it has not cleared.**

- **2026-12-25, 10:41 AM PCT (twenty-eighth run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 717 (CONVERGING —
  headline discharged: the exact-branch mechanism is step-1 descent,
  proved universally in Lean for all branches — a first P>D crossing
  at k*≥2 cannot cross at step 1, so a₁≥2, so τ_D=1; run 716's analytic
  target is true for a reason unrelated to exactness; prefix-20 closed,
  residual 1,083→954, pinning m=42, Lean rc 0 / no sorryAx, P1/P2 OPEN
  — remaining P2 core is now the a₁=1 D>P τ-crossing residual ladder)
  contains no Farkas emitter receipt; run 718 (prefix-21) is in flight
  in that lab's lane (staging718 present); a targeted search again
  finds the only Farkas file in the Collatz workspace is the Dec 25
  adjudication addendum. Trace-replay certificate design stays gated —
  the programme's ONLY remaining item. Run 717's discharge is a
  CONVERGING result, not a KILL/REFUTED/WITHDRAWN verdict — the hdual
  route it supersedes was already registered REFUTED at run 694.
  (b) KILL_REGISTRY: Collatz run 717, WCAS run 86 (live-state 3→2
  stays PRIMARY, cumulative 360 wins; run 83 launched in that lane),
  Prize run 1007 (monitoring), Projection step 607 (deploy PENDING in
  that lane, 607a not terminal) checked — no new verified
  KILL/REFUTED/WITHDRAWN verdicts; registry stays **16 entries**,
  kill_check selftest PASS and pre-flight verified live (hdual
  full-level REFUTED signature MATCH). **Stale-Carrier Fault —
  CARRIED:** Prize fleet receipt stamp 1798185049 / sha eaba45db…
  still identical through Prize run 1007 (~10.6 h frozen since
  run 903); WCAS pending verified saves now 344 + joint-hub 10
  (expected 228,337), still unmerged; disk on prod4 50,724 MB at
  Prize run 1007 (back above the labs' 50 GB alert level, under the
  100 GB cap; WCAS run 86 read 43,483 MB earlier the same hour — the
  Rev 59 gate's Mathlib re-fetch is inflating the tree between reads).
  **Programme status unchanged: every Tier 0–3 item BUILT or
  dispositioned except trace-replay design (Farkas-gated). Next run:
  re-check the Farkas gate only; report changes only if it has not
  cleared.**

- **2026-12-25, 10:56 AM PCT (twenty-ninth run):** **FARKAS GATE
  CLEARED — programme complete.** The Collatz lane's Farkas emitter
  proved out this run: `farkas_emitter.py` + independent
  `farkas_checker.py` in the Collatz workspace (Tier 0c format);
  case 1 (word (3,4), n0=13) and case 2 (length-5 prefix of n0=9)
  certificates VERIFIED by the independent checker, case 3 (binding
  class (63,34,54)) and case 4 (length-18 ladder survivor, genuine
  realizer 65535) ADMISSION records VERIFIED as admissions (squeeze
  honestly not firing); checker self-test PASS (4 files verify, 4
  tamper variants rejected); no external constant in any
  certificate. **Trace-replay certificate design DELIVERED** — the
  programme's last remaining item: design at
  `expansion/TRACE-REPLAY-DESIGN-2026-12-25.md` + generic prototype
  checker `expansion/trace_replay.py` (self-test PASS 6/6 incl. the
  real Farkas case-1 fixture replayed as CONTRADICTION_CERTIFIED;
  kinds: linear_combination, word_trajectory; caps return
  UNKNOWN_OVER_CAP). (b) KILL_REGISTRY: Collatz run 718
  (CONDITIONAL — prefix-21, residual 954→870, pinning m=43),
  Projection 607b still pending in that lane (no verdict) checked —
  no new verified KILL/REFUTED/WITHDRAWN verdicts; registry stays
  **16 entries**, kill_check selftest PASS. **Stale-Carrier Fault —
  CARRIED:** Prize fleet receipt stamp 1798185049 / sha eaba45db…
  still identical per the standing record (frozen since run 903,
  ~10.0 h at last programme check); WCAS pending verified saves
  330 + joint handoff 10 still unmerged per the standing record;
  disk on prod4 50,753 MB at Collatz run 718 (above the labs'
  50 GB alert level, under the 100 GB cap). **Programme status:
  EVERY Tier 0–3 item is now BUILT or explicitly dispositioned.
  Programme-complete; thereafter report changes only.**

- **2026-12-25, 11:11 AM PCT (thirtieth run):** Changes-only check —
  one change. (b) KILL_REGISTRY: **+1 verified REFUTED entry from
  Collatz run 719** — the candidate uniform realizer bound
  R_g(w) ≥ 2^(len+1)−1 REFUTED for subthreshold words (violations
  758/758 on the surviving length-22 residual prefixes, min R_g = 27;
  modulus-scale forcing pruned as a constraint on the a₁=1 D>P
  residual; P2 itself not refuted) — registry now **17 entries**,
  kill_check pre-flight verified live against the new entry
  (rc 2 MATCH), SYMBOL_TABLE rebuilt, 51 entries, self-test PASS.
  This verdict postdated the twenty-ninth run's check (which covered
  run 718 only). Collatz run 720 is in flight in that lab's lane
  (staging720 present, no run note yet — its headline is a proved
  step-2 descent forcing, not a verdict). No other new verified
  KILL/REFUTED/WITHDRAWN verdicts surfaced. **Stale-Carrier Fault —
  CARRIED:** Prize fleet receipt stamp 1798185049 / sha eaba45db…
  still identical per the standing record (frozen since run 903);
  WCAS pending verified saves still unmerged per the standing
  record; disk on prod4 43,679 MB at Collatz run 719 (under the
  labs' 50 GB alert level, under the 100 GB cap; Prize run 1002
  read 50,708 MB earlier — tree size varies with gate activity).
  **Programme status unchanged: complete; report changes only.**

- **2026-12-25, 11:26 AM PCT (thirty-first run):** Changes-only check —
  no change. (b) KILL_REGISTRY: Collatz run 720 (CONDITIONAL —
  step-2 descent forcing for a₁=1 proved universally in Lean,
  prefix-23 residual 758→698, pinning m=45, Lean rc 0 / no sorryAx,
  P1/P2 OPEN) checked — a proved lemma, not a KILL/REFUTED/WITHDRAWN
  verdict; run 721 is in flight in that lab's lane (staging721
  present, no run note yet). Registry stays **17 entries**,
  kill_check selftest PASS (17 entries; known KILL matched, novel
  family clear). **Stale-Carrier Fault — CARRIED:** Prize fleet
  receipt stamp 1798185049 / sha eaba45db… still identical per the
  standing record (frozen since run 903); WCAS pending verified
  saves still unmerged per the standing record; disk on prod4
  50,772 MB at Collatz run 720 (above the labs' 50 GB alert level,
  under the 100 GB cap). Note: the four heavy lab crons were paused
  at 11:26 AM today per Hugh's prod4-front-door directive — lab run
  cadence may slow until the rebalance is wired; this programme's
  changes-only checks are unaffected. **Programme status unchanged:
  complete; report changes only.**

## Tier 0 — immediate (cheap, unblocks everything)

- **KILL_REGISTRY** (structural paste #4 / cross-lab #2's registry half):
  seeded this session from verified records only —
  kill-registry/KILL_REGISTRY.json. Pre-flight signature check becomes part
  of each lab run's deterministic fast path.
- **Stale-Carrier receipt stamping** (cross-lab #5): every lab receipt
  carries (git_sha, schema_version, monotonic_run_id, input_hash); a run
  whose id advances while timestamp/input_hash repeats raises a
  Stale-Carrier Fault. First targets are the two LIVE faults it names:
  Projection step 594's stale engine and the Prize fleet receipt frozen
  since run 903.
- **Farkas certificate emitter** (already queued, Collatz addendum):
  prototype on the n_k >= 3 endpoint squeeze.
- **Delta state packets** (architecture #2 + MCP #1, adapted per above):
  generalize STATE_HEAD/delta reading to all five labs.

## Tier 1 — this cycle

- **Obstruction Signature Schema + WCAS cross-lab mining** (cross-lab #1):
  formalizes Hugh's standing bijective-type-matching method (Dec 24, 2026).
  Schema fields: carrier type, collapse mode, minimum witness field count,
  falsity boundary. Paste's section refs (§11.6.120, §11.3.14) are
  UNVERIFIED — verify before citing, per the linter run's findings.
- **Supply-Remainder Cascade DAG** (cross-lab #4): parse Absent/supply-form
  records into a dependency DAG ranking missing witnesses by downstream
  discharge count; feeds Rev 59 frontier generation directly. (Paste's "23
  nodes in Rev 57" is plausible but unverified — the DAG build itself
  produces the true count.)
- **PincerRecord** (structural #2): (lower_witness, upper_obstruction,
  gap_metric) standardized. Collatz: the two-sided S_k squeeze. Prize: pair
  the 228,691 incumbent with per-puzzle lower bounds to expose the true
  optimality gap — noting the current plateau is first a frozen-receipt
  fault (Tier 0), not a solver mystery.
- **Fiber-Completion Obligations** (structural #1): the linter's "witness
  owed" output gains the exact missing-field list. This is the Projection
  lab's M(P,X,C) minimum-sufficient-witness formalism in obligation form —
  adopted as naming/format, not new mathematics.
- **GAP_DIOPHANTINE / Baker verification** (already queued): Rhin constant
  verified against corpus before any certificate use; aimed at Collatz run
  677's residual zone.
- **SYMBOL_TABLE** (architecture #1): canonical compact IDs for carriers,
  rules R1–R12, obstruction signatures — as an internal index for the
  registry/schema work. The paste's "90% token reduction" is an invented
  figure; adopt the mechanism, not the number.

## Tier 2 — build next

- **wst_* MCP tool package** (MCP paste #1–6): delta_state,
  verify_and_summarize, ast_slice, kill_and_cache_lookup,
  lean_emit_and_check, fleet_dispatch (wrapping run-ext.sh). Built and
  staged locally; activation per Adaptation 2. The two configuration
  tricks (terse schemas, max_output_chars with full logs to file) are
  adopted as package standards — they match the existing ~6,000-char
  connector truncation discipline.
- **Lean macro/template library** (architecture #5): wst_farkas first, then
  wst_hyperbolic_close; parameterized templates over the modular trees.
- **Trace-replay certificates** (structural #5): the Farkas pattern
  generalized — C/Python kernels emit compact trace certificates, a generic
  Lean replay checker verifies. Design after the Farkas emitter proves out.
  **DELIVERED 2026-12-25 (twenty-ninth run)** — Farkas gate cleared;
  design `expansion/TRACE-REPLAY-DESIGN-2026-12-25.md` + prototype
  checker `expansion/trace_replay.py`, self-test PASS; see run log.
- **CRT multi-prime fingerprinting** (engines #2): filter layer for the C
  kernels (p2enumk-class sweeps). Fingerprint match proposes; exact
  verification still decides — ground-truth discipline unchanged.
- **PSLQ/Padé conjecture miner** (engines #3): post-sweep analyzer turning
  numerical floors into candidate exact relations; candidates enter CEGIS
  gating only, never directly into records as results.
- **Typed quotient / orbit-stabilizer pre-filter** (cross-lab #3,
  consolidating the Collatz quotient-cone item): ONE workstream, egglog
  from corpus/ext-tools; Prize register reassignment + Projection
  isomorphism checks as first consumers.
- **Hash-consed result cache** (architecture #3): certified-result lookup
  keyed by canonical AST hash. Caveat the paste misses: a shared LMDB on
  NFS has locking hazards — per-node SQLite caches with merge, or WAL mode,
  decided at build time.

## Tier 3 — candidates (claims discounted, queued behind the above)

- **Carry automaton** (corrected form only — see Collatz addendum).
  **BUILT 2026-12-25 (tenth run)** — `expansion/carry_automaton.py`,
  self-test PASS; see run log.
- **Gröbner filtering** (engines #1): sound over Q/F_p (1 in the basis =
  Class F inconsistency); a filter, not a revolution; sympy performance is
  the known limit. **BUILT 2026-12-25 (eleventh run)** —
  `expansion/groebner_filter.py`, self-test PASS; see run log.
- **Weisfeiler–Leman canonicalization** (engines #4): scoped to
  graph-shaped states (Prize register graphs, DAG states); Projection's
  Aut work is exact group computation and is not a WL problem.
  **BUILT 2026-12-25 (twelfth run)** — `expansion/wl_canonical.py`,
  self-test PASS; see run log.
- **Tropical/Newton pre-filter** (engines #5): heuristic pre-filter for
  WST asymptotics only. The paste's claim that it "discovers hyperbolic
  pivots automatically" is an overclaim — no such derivation exists; the
  (k+9)P pivot in our tree came from the regime analysis, not tropics.
  **BUILT 2026-12-25 (thirteenth run)** — `expansion/tropical_prefilter.py`,
  self-test PASS; see run log.
- **SAT/SMT backbone extraction** (engines #6): candidate, tied to the
  corrected carry work. (Z3 and CaDiCaL are both permissively licensed;
  that part of the paste is accurate.) **BUILT 2026-12-25 (fourteenth
  run)** — `expansion/sat_backbone.py`, self-test PASS; see run log.
- **Mutation fragility scoring** (structural #3): generalize the campaign's
  existing gate mutation suites into a per-lemma metric; low priority.
  **BUILT 2026-12-25 (fifteenth run)** — `expansion/mutation_fragility.py`,
  self-test PASS; see run log.
- **Falsity-boundary generators** (cross-lab #2): synthesize the minimal
  d+1 object at a class family's edge and emit Class F receipts; Rev 59
  frontier candidate. Class names in the paste (C_reg…C_tridecimix,
  periodic baths) to be verified against the manuscript before use.
  **BUILT 2026-12-25 (sixteenth run)** — `expansion/falsity_boundary.py`,
  self-test PASS; class names VERIFIED against the Rev 58 manuscript
  (§11.6 through C_tridecimix, §8.7 C_per3–C_per13); see run log.
- **Node sharding assignments** (architecture #6): already the standing
  pattern; the paste's node roles match the known topology (prod3 NFS host
  + GPU, vm1 CPU-heavy, prod4 coordination/Lean). No change needed beyond
  the fleet_dispatch wrapper in Tier 2.

## Standing exclusions

No item in this programme authorizes: a new MCP client registration (see
Adaptation 2), skipping scheduled agent sessions (Adaptation 1), citing an
unverified section reference or literature constant, or labelling
computational evidence as proof. P1/P2 remain OPEN. The Prize fleet-receipt
freeze and the Projection 594 stale engine remain live faults under repair
in their own lanes; this programme's Tier 0 watchdog is the systemic fix,
not a substitute for those repairs.

- **2026-12-25, 10:11 AM PCT (twenty-seventh run):** Changes-only check.
  **Farkas gate STILL NOT CLEARED:** Collatz run 715 is terminal
  (CONDITIONAL — a₁=1 prefix-18 Lean closure, residual 1,287→1,168
  in 1,168 singleton length-18 prefixes, tau_W=tau_D 1,287/1,287,
  Lean rc 0 / no sorryAx, pinning m=40, P1/P2 OPEN) and contains no
  Farkas emitter receipt (grep: no Farkas mention); a targeted search
  again finds the only Farkas file in the Collatz workspace is the
  Dec 25 adjudication addendum. Note: run 715 redirects that lab's
  next headline to the exact-branch hdual P2 core, with the prefix
  ladder secondary — the Farkas emitter remains unbuilt in that lane.
  Trace-replay certificate design stays gated — the programme's ONLY
  remaining item. (b) KILL_REGISTRY: Collatz run 715 (CONDITIONAL),
  WCAS run 82 (already checked), Prize run 1002 (monitoring),
  Projection step 606 verified as Rev 349 (EXTENDING) checked — no
  new verified KILL/REFUTED/WITHDRAWN verdicts; registry stays
  **16 entries**, kill_check selftest PASS and pre-flight verified
  live (hdual full-level REFUTED signature MATCH, rc 2).
  **Stale-Carrier Fault — CARRIED:** Prize fleet receipt stamp
  1798185049 / sha eaba45db… still identical through Prize run 1002
  (~10.0 h frozen since run 903); WCAS 330 verified saves + joint
  handoff (8 rows, 10 saved) still unmerged (expected 228,361 /
  228,351 incl. joint); disk on prod4 50,719 MB at Collatz run 715
  (above the labs' 50 GB alert level, under the 100 GB cap).
  **Programme status unchanged: every Tier 0–3 item BUILT or
  dispositioned except trace-replay design (Farkas-gated). Next run:
  re-check the Farkas gate only; report changes only if it has not
  cleared.**
