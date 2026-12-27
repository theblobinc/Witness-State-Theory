# Infinitesimal Type Matching (ITM) — concept note, Hugh, Dec 25, 2026

Hugh introduced this concept in the main chat Dec 25, 2026 (~1:53 AM) as a type-matching
extension to WST logic, intended to speed up the main project and all labs. The pasted
development text came from another AI session; its chapter cross-references (§11.1.4,
§11.6.133, §10.6) and the (2g)! growth figure are UNVERIFIED against our tree — verify
before citing anywhere. The concept itself is adopted as a candidate extension, subject to
the programme's standing rule: reconcile with existing DUO/WST definitions (S54.1 five-axis
typed vanishing; layer-tagged notation; Class B/D/C/F audit labels) BEFORE adopting
terminology — never redefine under incompatible names.

## The idea

WST's zero-type / non-collapse discipline classifies vanishings AFTER collapse (typed
zeros). ITM is the mirror image: classify vanishing germs BEFORE collapse — infinitesimals
carry witness types, and any step that equates, cancels, divides, or dualizes across
incompatible types is a static red flag (a branch point: metadata was dropped, and the
dropped metadata is exactly the parameter that splits the theory into branches).

Candidate tags (from Hugh's pasted text):
- INF_NILPOTENT(k): epsilon^{k+1} = 0; truncated jet ring. Grassmann theta^2 = 0,
  first-order deformations.
- INF_ASYMPTOTIC(s): g_s -> 0; divergent Gevrey/Borel series, non-perturbative sectors
  e^{-1/g_s} invisible to the series.
- INF_REGULATOR(Lambda): cutoff / pole-shifter (delta, i-epsilon prescription).
- INF_MODULI(q): q = e^{2 pi i tau} -> 0; boundary degeneration, carries winding/momentum data.
- INF_SCALE(alpha'): alpha' -> 0; spectrum-collapsing limit, massive tower sent to infinity.
- INF_COHOMOLOGY(Q): BRST-exact states; vanish in physical inner products, nonzero
  pre-quotient.

Red flags (candidate rules):
1. INF_NILPOTENT equated to INF_ASYMPTOTIC (finite jet ring vs trans-series: no bijection).
2. INF_REGULATOR cancelled against INF_COHOMOLOGY (cutoff vs pre-quotient gauge artifact;
   zero-mode insertion dropped).
3. INF_SCALE treated as a bijection (alpha' -> 0 is a many-to-one lossy step — our Class D;
   inverting it without the massive-tower witness is a false lift).
4. Unannotated 0/0 via mixed orders (INF_MODULI vs INF_SCALE double limits swapped without
   a vanishing-commutator witness — Class F/C conditional).

## Adjudication (tbi, Dec 25, 2026)

- FITS the existing machinery at three points: (a) the campaign's step audit classes —
  flag 3 IS a Class D step inverted without a witness; (b) the DUO Projection lab's core
  formalism — a limit is a projection, a false lift is reconstruction D(P(x)) attempted
  without the supplementary witness, i.e. an M(P,X,C) shortfall; (c) the standing
  bijective type-matching method (Dec 24, operated by WCAS): typed signatures, mismatch =
  fast named disproof, partial match names the supplementary witness owed.
- EPISTEMIC STATUS of a flag: "witness owed", NOT "step disproved". A flagged cancellation
  can be legitimate once the dropped metadata (zero-mode insertion, subtraction constant,
  boundary term) is supplied and tracked. The linter rejects cheaply and statically; it
  does not evaluate.
- SPEED MECHANISM (why this can actually speed the labs): static rejection of dead-end
  derivations before compute is spent, and — once tags are in the wg-faiss signature
  schema — a programme-wide scan over derivations/steps in the corpus and lab records.
  Same shape as the signature atlas: the check is syntactic, the saving is real search time.

## Integration queue

1. WST campaign: Rev 59 frontier item (Tier 49) — reconcile the tag set with the S54.1
   five-axis formalization and the zero-type sections; express the red-flag rules in the
   Class B/D/C/F audit vocabulary; draft as a linter section, not new foundations.
2. wg-faiss / WCAS: extend the typed-signature schema with infinitesimal-type fields so the
   type-matching pass flags mixed-type steps in lab records and corpus derivations.
3. DUO Projection lab: register INF_SCALE-style limits as a named example class of
   projections whose reconstruction requires the massive-tower witness (existing M(P,X,C)
   machinery; no new formalism unless a gap shows).
4. Collatz/Prize: their typed-zero states already distinguish vanishing kinds; check
   whether germ-side tags add pruning power before adopting there (evidence first).

Status: FILED as a frontier candidate. Not yet in the manuscript, not yet in any lab's
machinery. Next motion: item 1 drafting in the Rev 59 frontier pass. Linter v0 built
Dec 25, 2026 (scanner + self-test + one chapter run) — see the verification and
implementation-status section at the end of this note.

## Extension — the full Type Linter (Hugh, Dec 25, 2026, ~1:54 AM)

Hugh extended the concept the same night from infinitesimals to a complete static
"type-checker": the same non-collapse tagging applied to every place standard math
compresses distinct structures into one bare symbol. Six more families:

1. **Infinity types** — INF_UV_CUTOFF, INF_IR_VOLUME, INF_SUM_ZETA, INF_MODULI_BOUNDARY.
   Flag: UV cancelled against IR (∞−∞) without a duality bijection.
2. **Equality types** — EQ_IDENTICAL, EQ_ISO, EQ_COHOMOLOGY, EQ_ASYMPTOTIC, EQ_ON_SHELL.
   Flag: on-shell/cohomology results chained and substituted off-shell.
3. **Unity/measure types** — ONE_DIMENSIONLESS, ONE_UNIT_CHOICE, ONE_GAUGE_VOLUME,
   ONE_PROJECTOR. Flag: projector treated as scalar 1; gauge volume divided without the
   Faddeev–Popov witness.
4. **Branch/phase types** — BRANCH_PRINCIPAL, BRANCH_MONODROMY(k), PHASE_GAUGE.
   Flag: log(ab) split or squaring without the sheet index.
5. **Index/carrier types** — IDX_FINITE(D), IDX_TOWER(∞), IDX_GAUGE_ORBIT.
   Flag: sum-order swap across a tower index without a convergence witness (Fubini).
6. **Context/epistemic types** — CTX_BOUNDARY_TERM, CTX_COMMUTATOR_ORDER,
   CTX_EXISTENCE_ONLY vs CTX_CONSTRUCTIVE. Flag: boundary term assumed zero on open
   spaces; existence used where a construction is consumed.

Composition rule: any tag change across an `=` or `↔` without an explicit transport map
is a branch point; the dropped metadata is the branch parameter. Together with zero types
and infinitesimal types this is a complete non-computational audit grammar: vanishing/
scaling errors, divergence/normalization errors, and logic/lifting errors are all caught
syntactically.

Adjudication additions (tbi): the extension is consistent with the ITM adjudication above
— same epistemic status (witness owed, not disproof), same three fit points (audit
classes, Projection-lab projections, WCAS type matching), same reconciliation requirement
(S54.1 + existing DUO definitions first). The cheat-sheet mapping of every mismatch to
Class B/D/C/F + the witness owed is built: `type-linter-cheat-sheet-2026-12-25.md` in
this folder (v0.1; class semantics marked as a working mapping until the Rev 59 pass pins
them against the manuscript). First live test (a specific derivation scanned end-to-end)
should follow the reconciliation, not precede it — otherwise we test with unpinned labels.

**Positive direction (Hugh, Dec 25, 2026, 1:59 AM):** the tags are bidirectional. A
mismatch disqualifies; a MATCH between two domains' typed signatures proposes a
functional bijection in DUO-math — a transport to be verified exactly, then reused in
both domains. The tag set doubles as the signature vocabulary for atlas mining (WCAS
EXPLOIT/EXTRAPOLATE): congruence is where new connections come from, not just where bad
steps die. Recorded in the cheat sheet's closing section.

**Permutation matching for bijection testing (Hugh, Dec 25, 2026, 2:00 AM):** when a
function produces a claimed bijection, congruent zero-type matching prunes the
permutation test. Typed-zero behaviour partitions both sides into classes; any realizing
permutation must map class to class, so the search collapses from n! to the product of
within-class factorials — and a class-size mismatch kills the claimed bijection
statically, before any permutation is tried. First hooks: (a) Prize Solver 10 register
reassignment — typed register states (undefined / exact-zero / target-covered) partition
the 48 registers, so program transports only test permutations respecting the partition;
(b) Projection lab structure-isomorphism checks — zero-type partition refinement as an
invariant alongside the existing Aut computations; (c) Collatz witness-word matching —
words matched up to typed-class-preserving permutation before realizability is run.

## Verification of the pasted text's cross-references (Dec 25, 2026)

The pasted development text came from another AI session; its references were
UNVERIFIED when filed. Each was checked against the Rev 58 working copy
(`~/workspace/witness-review/rev58/work/`). Verdicts:

1. **§11.1.4 — CONFIRMED.** Chapter 11, line 65: "## 11.1.4 The no-collapse
   criterion and the audit of the composition rules". This is exactly the
   section the paste pointed at: it contains Definition 11.4 (typed lift;
   classes of steps, line 69) and the detection procedure ("The detection
   content of Section 11.1.4 is a procedure, not only a warning", line 90).
2. **§11.6.133 — WRONG as characterized.** The section exists (Chapter 11,
   line 1346) but its heading is "## 11.6.133 The D0 joint delivery, eighth
   pass: a spectral identification at Laurent-pair strength does not identify
   a spectrum, and the G1 discharge equivalence delivers no genuine field".
   It is a D0 spectral-identification result about Laurent pairs, not a note
   on germ fibres or zero types. Only the broad theme — a collapsed datum
   does not determine the object — is shared with §11.1.4. Do not cite
   §11.6.133 for the collapse-fibre point.
3. **§10.6 — CONFIRMED.** Chapter 10, line 258: "# 10.6 Joint moduli: an
   explicit restricted obstruction" — verbatim the "joint moduli restricted
   obstruction" the paste named (its §10.6.1 is "Genus scaling and a
   necessary competing-source condition").
4. **§1.8.5–9 — CONFIRMED.** All five subsections exist in Chapter 1:
   §1.8.5 "The phase carrier the current formalism does not have (M-MEAS-2,
   sharpened)" (line 810); §1.8.6 "A primitive branch-phase record, defined
   but not registered (M-MEAS-1, attempted)" (line 826); §1.8.7 "Why (R1),
   (R2) and (R3) cannot be supplied from inside the current formalism"
   (line 840); §1.8.8 "The fifth field and the named interaction" (line 854);
   §1.8.9 "The registry record and the mixing dichotomy" (line 868). These
   are the manuscript's actual branch/phase-type material — the natural home
   of cheat-sheet family 6 (branch/phase types).
5. **The (2g)! growth figure — ABSENT.** No occurrence of "(2g)!", "Gevrey",
   or "Borel" exists in any Rev 58 chapter source (checked Ch. 1–11; also
   absent from the Rev 57 release). Factorial occurrences in the tree are
   combinatorial (fibre counts, rising/falling factorials). The manuscript
   treats the neighbouring phenomena without the figure: flat terms
   $e^{-c/g}$ with identically zero series (§11.6.1) and formal-series
   neutrality vs nonperturbative completion (Chapter 1). The (2g)! claim is
   the other session's, not ours — do not cite it as a manuscript fact.
6. **Class B/D/C/F audit labels — CONFIRMED, with two corrections.**
   Definition 11.4 (Chapter 11, line 69) classifies a step by its lift, and
   line 76 states the soundness criterion: a graph is no-collapse sound iff
   every node is class B, or class D with its loss declared, or class C with
   its side condition verified, and no node is class F. The manuscript's
   meanings: **B** = bijective lift; **D** = deterministic many-to-one with
   declared loss (the discarded datum is named — e.g. un-attributed
   multiplication, square losing the sign); **C** = conditional (the type
   map exists only under a verified side condition — addition under
   non-cancellation); **F** = failing: no lift exists and the step is
   rejected (scale by zero, transport by a bare record bijection, analytic
   continuation). Correction 1: cheat-sheet v0.1's gloss "F = fenced: valid
   only inside a stated boundary/supply context" does NOT match the
   manuscript — F is failure, not a context fence. Correction 2: §11.1.7
   separately defines "Class 1–5" bridge classes (proof-checking, transport
   validity, collapse detection, obstruction fencing, value-level composed
   exclusion) — different objects from the audit classes B/D/C/F, and a
   naming collision the reconciliation must keep distinct ("obstruction
   fencing" as Class 4's name is the likely source of the cheat sheet's
   F gloss).

## Implementation status — integration queue updated (Dec 25, 2026)

**BUILT (Dec 25, 2026): linter v0.** `type-linter/type_lint.py` in this
folder's `type-linter/` directory: a static scanner implementing the cheat
sheet's tag families and red-flag rules R1–R12 plus the composition rule, as
far as lexical pattern-matching honestly allows. Calibration enforced in its
output header: a flag means "witness owed", NOT "step disproved"; rules it
cannot check statically are printed as an UNCHECKED list in every run's
header, not silently skipped. Self-test fixture
(`type-linter/self_test_fixture.md`, 8 planted violations + 7 known-clean
steps): PASS — every planted violation flagged with the expected rule, no
clean step flagged. First live run: Rev 58 Chapter 11 (2,039 lines),
raw output at `type-linter/lint-run-2026-12-25.txt` — 14 lines flagged
(R8 ×7, composition-rule G ×5, R1 ×1, R6 ×1). These are scanner-output
counts only, not findings about the mathematics; per-flag adjudication
belongs to the Rev 59 pass, after class semantics are pinned.

**Queue, item by item:**
1. **Rev 59 frontier item (Tier 49) — QUEUED, and its FIRST step is the
   S54.1 reconciliation.** Pin the tag set and class semantics against the
   S54.1 five-axis formalization and the manuscript (including the two
   corrections in item 6 of the verification above: the F gloss, and the
   Class 1–5 / B-D-C-F collision; cheat-sheet v0.2 follows from that pass).
   Tags are NOT adopted into any lab until this reconciliation lands.
2. **wg-faiss / WCAS signature-schema extension — QUEUED** (not started;
   waits on item 1's pinned vocabulary).
3. **DUO Projection lab INF_SCALE example class — QUEUED** (existing
   M(P,X,C) machinery; waits on item 1).
4. **Collatz/Prize typed-register checks — QUEUED** (evidence first, per
   the original queue; waits on item 1).
