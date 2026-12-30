# WCAS CORPUS-WIDE WITNESS-STATE + SIGNATURE PROGRAMME — DESIGN (Dec 30, 2026)

Directive (Hugh, Dec 30, 2026, 10:46 AM): the port + witness-state + signature-computation
pipeline now running for the Langlands material (gln-main + langlands-handbook) "has to be
done with all of the materials in our corpus, not just langlands. langlands is just the most
recent and complete addition we have... That is the most useful for the rest of our cross
domain research." Langlands is the PILOT (Priority 1, in flight under Mandate A6). This note
is the programme design for everything else, executable in priority order without further
design work. Status of this note: DESIGN + INVENTORY, verified by light reads Dec 30, 2026;
no ingest run was made, no lock touched, nothing in the corpus was modified.

## 1. THE PATTERN BEING GENERALIZED (from the Langlands pilot)

Per collection, in order: (1) INVENTORY (location, size, licence, ingest state);
(2) CENSUS — cheap statement-level extraction, stdlib-only, carrier-side on prod3/vm1,
landing per-unit JSONL records {path, size, sha256, declarations/statements, imports,
sorry/axiom or quality flags} under recursive-state/<collection>-census/;
(3) SIGNATURE EXTRACTION — typed signatures (typed-zero behaviour, domain/codomain typing,
bijective correspondence data: what the object is in bijection with and what the bijection
preserves) staged as crosslab-evidence notes with provenance;
(4) WITNESS-STATE COMPUTATION — the class-specific verification step (Section 3) that moves
an item from LEAD to a qualified state, always by OUR instruments, never by the source's
say-so; (5) TRAINING LOOP — notes enter wg-faiss via the standing 2-hour ingest cycle and
are retrieval-verified by positive controls (Section 5). Claims enter as LEADs; promotion
only on a bridge witness / compile receipt / exact verifier receipt.

## 2. COLLECTION INVENTORY (light reads, Dec 30, 2026; census-era figures marked *)

| # | Collection | Location | Size / count | Formats | Licence | Ingest state today | Extractability |
|---|---|---|---|---|---|---|---|
| C1 | Langlands: gln-main + handbook | tree corpus/ext-tools/gln-main; corpus/langlands-handbook | 1.24 GB / 129,497 Lean files; handbook 4.95 MB / 352 files | Lean; Markdown | Apache-2.0; CC BY 4.0 / MIT builder | Handbook REGISTERED + retrievable (positive control passed); gln-main deliberately NOT bulk-ingested (statement route) | FORMAL — census COMPLETE (1,561,108 decls); signatures in A6 rotation |
| C2 | openai/math manuscripts | tree corpus/openai-math (4.6 GB on prod4, verified) | 756 manuscripts, 381 families* | Markdown/TeX + Lean snippets + reasoning traces | Apache-2.0 (use-all directive, Dec 24: theory only, never their code/Lean; provenance per family/manuscript) | In wg-faiss as the openai-math corpus space (queried by Mandate A step 2a) | PROSE-FORMAL — theorem-style statements; extraction = manuscript statement census + typed signatures |
| C3 | Our own Lean trees | labs/wst-hodge-lab/lean (+drafts), wst-collatz-lab modular tree, wst-duo-projection-lab/lean, campaign machinery | Hodge 244 modules / drafts 221+ (unqualified); Collatz modular tree; Projection lean/ | Lean 4.35.0 | MIT (ours) | Lab trees are walked by ingest (lab_files) as text; compile state varies per module | FORMAL — same census + fleet qualification as gln; highest trust when QUALIFIED |
| C4 | Witness Contract shelf + DUO specs | WCAS corpus/witness_contract (Duotronics v1.6 Draft 5.3.18 + 168 earlier files); xavi-memory tree (REGISTERED source, incl. DUO_MATH_NUMERALS spec) | small (MBs) | Markdown/PDF + .py/.json | Ours / first-party | xavi-memory REGISTERED in ingest EXTRA_TREES; witness_contract shelf placed + sha-verified Dec 28 | FOUNDATIONAL PROSE — defines the typed-zero vocabulary every other signature is expressed in; extract once, reference everywhere |
| C5 | Books — mathematics subset | prod3 store wg-rnn/training/books (BOOKS_ROOT in ingest, manifest-admitted); tree corpus books_* workfiles (books_mathdirs.tsv etc.) | store books tree 265 GB total incl. non-math; math subset ≈6,100 items / 119.9 GB* | PDF/EPUB/MOBI/TXT (+ audio/fiction present in the wider store — excluded, see C11) | Mixed editions — internal research use; attribution per volume | REGISTERED via BOOKS_ROOT + manifest admission (keyword filter retired Dec 28; full-intake directive); chunking in progress via the 2h cycle | TEXTBOOK PROSE — highest statement density per page after C2; extraction in reading order (Section 4) |
| C6 | WCAS corpus: Internet Archive analogue/mechanical + radio-era | labs/wst-arithmetic-synthesis-lab/corpus/ (31.46 GB, quota-separate); internet_archive/ 29 GB verified (bitsavers/DTIC/TNM analogue-computer manuals, Tesla, fluidics) + Radiotron/Terman/RCA handbooks at corpus root | ~35 item dirs in internet_archive/ + ~30 handbook PDFs | Scanned PDF (OCR text layer varies) | IA/borrowed scans — provenance per item; internal use | Radio handbooks already in wg-faiss (Terman pilot done); IA items staged to prod3, ingest via books pipeline partially | SCANNED PROSE — constructions (analogue circuits, differential analyzers) signature-extractable where OCR tier allows; feeds WCAS's own analogue programme directly |
| C7 | ext-tools code corpus | tree corpus/ext-tools (3.1 GB verified): 15 mirrored repos (Dec 25, licences kept) + bend, egg, egglog, DualNumbers, TaylorSeries.jl, HyperDualNumbers.jl, symbolic, tpt-*, bilt, unitpy, py-dimensional-analysis, rerum, torch-jet, runtimes/ | ~20 codebases | Python/Julia/Rust/Lean code | Per-repo licences preserved in-tree (LICENSES/) | Mirrored on prod4; fleet images built from this tree (ext-tools pods); NOT statement-ingested | CODE — census = API/entry-point map; witness = smoke qualification in fleet images; several are already WCAS instruments in waiting (egg/egglog e-graphs, symbolic, dual numbers) |
| C8 | Prize programs corpus | labs/wst-prize-lab/ submissions + ingest_prize_programs.py space | 1,000 scored puzzles; incumbent total 228,310 | Program text (calculator DSL) | Ours | Ingested as prize-programs space; Mandate B works it continuously | DATA/PROGRAM — witness state = exact verifier receipt per program; signature = construction-family typing (already partially built in Mandate B) |
| C9 | Imported papers + search finds (rolling) | WCAS corpus/imported-papers-20261228, imported-papers-20261230 (D4RT arXiv:2512.08924, staged + assessed); Mandate A5 xavi-search finds | small, growing per run | PDF | Per-paper (arXiv etc.); provenance recorded per item | Staged into ingest source areas by A5/A3 duty; D4RT staged both in prod3 books area + WCAS corpus | PAPER PROSE — same pipeline as C2 at single-paper scale; each arrives with its assessment note |
| C10 | The Pile (chunk-ready markdown) | prod3 /mnt/store/xavi-storage/wg-rnn/training/the-pile (83 GB verified) | 1,264,405 .md files* | Markdown | Pile aggregate — mixed upstream licences; internal research only | On prod3 training store; NOT a registered ingest source; consume in place on prod3 | BULK PROSE, low math density — sample-and-cluster extraction only (Section 3e); never bulk-ingest blind |
| C11 | stackv2 edu-filtered + legacy-cognition + general books | prod3 training/: stackv2_edu_filtered 78 GB (unextracted), legacy-cognition 71 GB; books store remainder (fiction/audio, e.g. the 18,780-file / 270 GB raw scan in corpus/books_summary.json) | 10^5–10^6 files | Mixed (code Q&A dumps, general text, MP3/JPG) | Mixed | Not registered; hands-off per census notes | LOW/NONE for signature extraction — typed EXCLUSION for audio/fiction/imagery; stackv2 edu is a deferred candidate (code+math Q&A) behind C10's method proof |

Store context: wg-faiss store at 807,413 chunks (Dec 30, 2026); ingest sources verified in
ingest_cycle.py: BOOKS_ROOT (manifest-admitted), all lab trees (lab_files walk, ≤3 MB/file),
EXTRA_TREES = langlands-handbook, xavi-memory, enrich (selective). Anything not in a
registered source reaches WCAS only by being staged into a scanned area (crosslab-evidence
notes are the universal adapter: any collection's signatures become retrievable through them
without registering new sources).

## 3. PIPELINE PER COLLECTION CLASS

(a) FORMAL / LEAN (C1 gln pattern; applies to C3, and the Lean parts of C2):
extractor = stdlib line-census (the gln_extract.py pattern: per-file sha, decl kinds,
statement first lines, intra/external imports, sorry + axiom census) run carrier-side on
prod3/vm1 against per-collection tarballs on the recurrence share; results land as JSONL +
summary under recursive-state/<collection>-census/. Witness-state computation = the
qualification ladder: EXTRACTED → PORTED (compiles in a fleet Lake project, narrowed
imports, no blanket `import Mathlib`) → QUALIFIED (clean build rc 0 + axiom audit +
sorryAx 0) → or SORRY-BOUND / LEAD. Instrument: k3s_dispatch.py lean family on prod3/vm1.
Signatures are extracted from QUALIFIED statements first; uncompiled statements carry
their census state as their witness state and are never cited as results.

(b) THEOREM PROSE (C2, C5, C9; the handbook pattern): signature extraction passes in
reading order — per work: numbered statements, constructions, and bounds transcribed as
typed signature records (hypotheses / conclusion / typed-zero behaviour / bijection data /
domain-codomain) into crosslab-evidence notes, one note per work or per chapter cluster,
each claim a LEAD with provenance (work, edition/version, page/section, retrieval date).
Witness-state computation = BRIDGE-WITNESS PROBES: the cheapest exact finite instance of
the statement checked by our own instruments (fleet python exact arithmetic, or a fleet
Lean lemma) → states: LEAD → BRIDGE-PROBED (instance verified) → TRANSPORT-VERIFIED
(instance class covered) / REFUTED-WITH-REASON. Instrument: fleet python family +
xavi-router for candidate generation only (candidates are hypotheses until probed).

(c) CODE (C7): census = per-repo manifest (language, entry points, public API surface,
test suite presence, licence file sha) by the same carrier-side extractor pattern.
Witness-state computation = SMOKE QUALIFICATION: the repo's own tests / a canonical
example run inside the matching fleet image (python/julia/rust) on prod3/vm1, exit code
recorded → states: MIRRORED → SMOKE-QUALIFIED → INSTRUMENT-ADOPTED (wrapped with typed
I/O as a WCAS instrument, the differential-library pattern in src/wcas_components/).
Signatures = typed I/O contracts of the adopted instruments.

(d) DATA / PROGRAM (C8, datasets generally): witness state = the exact verifier receipt
per item (Prize: verifier outcome + cost vector per program); signature = family typing
(construction motif, typed-zero behaviour of the construction); computation is the
standing Mandate B machinery — this programme only adds the census/coverage bookkeeping.

(e) SCANNED / BULK PROSE (C6, C10, C11-deferred): two gates before any extraction —
text-layer state (native text / OCR tier / image-only) recorded per item in the census;
extraction only from items at usable tier, the rest stay IMAGE-LEAD. For C10-scale bulk:
stratified sampling by directory cluster → density estimate (math-statement hits per
1,000 files) → extraction only into clusters above threshold; the density census itself
is the deliverable for the rest. Witness states for scanned constructions = the same
bridge-probe ladder as (b), with the source cited by scan + page image reference.

## 4. PRIORITIZED QUEUE (cross-domain usefulness to the live labs)

P1. LANGLANDS (C1) — IN FLIGHT (Mandate A6). Most useful for cross-domain research per
Hugh: LLC/Satake/Tate/trace signatures bridge Hodge (descent, zeta lines), Projection
(Cartan/Satake), Collatz (Tate-type functional equations), and the campaign. No new work
in this programme; the queue below assumes A6 continues.

P2. openai/math (C2) — 756 manuscripts of working theory under a standing use-all
directive, already retrievable, cheapest extraction per statement in the corpus (born-
digital text). Its families map onto every lab's blanks (Collatz stopping-time/envelope
material, Hodge AG constructions, Projection dimension/witness theory, Prize synthesis
motifs). Census first (one carrier pass), then signature extraction family-by-family in
blank-relevance order. Expected yield per compute: highest after Langlands.

P3. OUR OWN LEAN TREES (C3) + FOUNDATIONAL SPECS (C4) — one combined quick-win bundle.
C4 is tiny and defines the vocabulary; extract its reference signatures FIRST (one pass).
C3's census is one carrier pass over three small trees; the qualification queue then
converts our own drafts (Hodge 221+ unqualified drafts are the single largest pool of
almost-results in the programme) into QUALIFIED signatures the atlas can actually cite.
Directly discharges HODGE-LEAN-UNCONDITIONAL queue items as a by-product.

P4. BOOKS, MATHEMATICS SUBSET (C5) — the textbook-first standing priority and the known
algebraic-geometry literature gap on the Hodge side make this the largest unlock for
Hodge (AG texts), Collatz (analytic number theory), and Projection (linear algebra /
geometry). Extraction in relevance order: (i) algebraic geometry + Hodge theory,
(ii) number theory / zeta / L-functions (also feeds P1's Tate line), (iii) Lie theory +
representation theory (Projection witnessed-Lie track, WCAS Cartan ladder),
(iv) combinatorics / algorithms (Prize, Collatz), (v) analysis/probability as blanks name
them. Census = the existing books manifest + mathdirs classification; per-volume
signature passes as the books fan-out already stages volumes.

P5. ANALOGUE / IA + RADIO HANDBOOKS (C6) — WCAS's own foundations: the differential
library and the analogue programme (Hugh, Dec 28: the corpus is "basically the logical
brain for WCAS"; software-defined analogue circuits are the construct's roots). Radio
handbooks are already ingested — remaining work is signature extraction from them
(circuit constructions as typed signatures), plus OCR-tier census + extraction over the
~35 IA item dirs. Also feeds Projection (analogue projection/reconstruction devices).

P6. EXT-TOOLS CODE (C7) — bounded (3.1 GB, ~20 repos), and the witness computation is
mechanical (smoke qualification). Unlocks instruments, not just signatures: egg/egglog
for Prize synthesis + WCAS e-graph avenues, symbolic/Taylor/dual-number packages for the
differencing library and Projection. Ranked below the prose queues only because Mandate
B already exploits part of this value through the fleet runtimes.

P7. PRIZE PROGRAMS (C8) — already worked by Mandate B; this programme adds only the
formal census + coverage bookkeeping so its signature space is measured like the rest.

P8. IMPORTED PAPERS + SEARCH FINDS (C9) — rolling, per-item, handled by Mandates A5/A3
as they arrive; the programme's role is the standing rule: no paper counts as worked
until its signature note + assessment are staged (the D4RT pattern).

P9. THE PILE (C10) — density census + cluster extraction only, after P2's extractor has
proven itself at scale; bulk prose is the lowest statement density in the corpus and the
most expensive per verified signature.

P10. stackv2 edu (C11a) — deferred behind P9's method; legacy-cognition + general
fiction/audio (C11b) — EXCLUDED from signature extraction by type (no statements to
extract); they remain ordinary wg-faiss text if the ingest owner registers them, which
is not a WCAS programme decision.

## 5. TRAINING LOOP + COVERAGE MEASUREMENT

Loop (unchanged mechanics, now corpus-wide): signatures/witness records are staged as
notes in recursive-state/crosslab-evidence/ (and census JSONL under
recursive-state/<collection>-census/) → the standing 2-hour ingest cycle embeds them →
each A7 rotation runs POSITIVE CONTROLS (query_index.py, one query per active collection,
rotating) and records hits; a staged item not retrievable after one full cycle is a
defect, reported, never a silent drop (the wcas-crosslab IndexError caveat: a crashed
control is blocked-by-defect, not a no-hit — and as of Dec 30, 2026 a self-correcting fix
for that defect is in flight in the main chat's lane).

Coverage ledger (one file, updated per rotation):
recursive-state/corpuswide-coverage.md with one row per collection:
units_total | units_censused | signatures_extracted | witness_computed
(qualified/probed/classified, by state) | notes_staged | retrieval_controls_passed/total.
Programme-level numbers: % of P2–P6 units at witness-computed state; store chunk count;
notes staged this week. A collection is DONE at a tier, not absolutely: Tier-C (censused),
Tier-S (signatures extracted), Tier-W (witness states computed for the extracted set) —
the queue advances tier by tier in priority order.

Per-run rotation shape (for Mandate A7, drafted below): each WCAS run advances the
highest-priority unfinished tier by one bounded unit (one family / one volume / one repo
/ one cluster), runs one witness-computation batch from the extracted backlog, runs the
rotating positive controls, updates the coverage ledger, and hands signature matches to
owning labs the same run (Mandate A3/A4 mechanics unchanged).

## 6. DRAFT MANDATE A7 BLOCK (for the main chat to splice; DO NOT splice from this note)

--- BEGIN MANDATE A7 BLOCK ---
MANDATE A7 — CORPUS-WIDE WITNESS-STATE + SIGNATURE PROGRAMME (Dec 30, 2026 — Hugh:
the Langlands pipeline "has to be done with all of the materials in our corpus";
design + inventory: recursive-state/crosslab-evidence/
wcas-crosslab-20261230-corpuswide-programme.md).
- THE QUEUE (priority order; Langlands = P1 runs under Mandate A6, not here):
  P2 openai/math manuscripts; P3 our own Lean trees + witness-contract/DUO reference
  signatures; P4 books mathematics subset (subject order: AG/Hodge, number theory/zeta,
  Lie/representation, combinatorics/algorithms, then as blanks name); P5 WCAS analogue
  IA + radio-handbook signature extraction; P6 ext-tools code smoke qualification;
  P7 prize-program census bookkeeping; P8 imported papers (per-item, with A5/A3);
  P9 Pile density census + above-threshold clusters; P10 stackv2-edu deferred;
  fiction/audio/imagery EXCLUDED by type.
- PER RUN, advance the highest-priority unfinished tier by ONE bounded unit and run ONE
  witness-computation batch from the extracted backlog, in parallel where compute
  allows: Tier-C census (stdlib extractor, carrier-side prod3/vm1, JSONL under
  recursive-state/<collection>-census/); Tier-S signature extraction (typed signatures
  into crosslab-evidence notes, provenance on every record, every claim a LEAD);
  Tier-W witness computation by class — Lean: fleet qualification ladder (rc 0 + axiom
  audit + sorryAx 0 = QUALIFIED); prose: bridge-witness probes (exact finite instances,
  fleet python) → BRIDGE-PROBED / TRANSPORT-VERIFIED / REFUTED-WITH-REASON; code:
  smoke qualification in fleet images → SMOKE-QUALIFIED / INSTRUMENT-ADOPTED; data:
  exact verifier receipts. NEVER run ingest_cycle.py; never touch a live store lock;
  never copy a source's code or Lean into a lab tree as ours (openai/math: theory only,
  provenance per family/manuscript).
- TRAINING LOOP: update recursive-state/corpuswide-coverage.md every run (per
  collection: units total/censused/extracted/witness-computed, notes staged, control
  results); run rotating positive controls (one per active collection per rotation,
  query_index.py); a staged item unretrievable after one full ingest cycle is a defect
  to report; a crashed control is blocked-by-defect, never a no-hit. Signature matches
  against live blanks are handed to the owning lab the same run (A3/A4 mechanics).
- REPORT in the sitrep, one line unless something changed tier: unit advanced
  (collection, tier, count), witness batch verdicts, coverage deltas, controls.
--- END MANDATE A7 BLOCK ---

## 7. BOUNDARIES

Read-only toward the corpus: no ingest runs, no lock touches, no bulk copies (census
extractors read in place or from per-collection tarballs on the recurrence share, the
gln pattern). Heavy compute on prod3/vm1 only. Third-party material keeps its licences
and attribution in every record (Apache-2.0 for gln + openai/math; CC BY 4.0 handbook
text; per-repo licences in ext-tools; per-item provenance for IA/books). Nothing here
authorizes registering new ingest sources — that stays the ingest owner's lane; this
programme reaches wg-faiss through staged notes, which are already a scanned source.
