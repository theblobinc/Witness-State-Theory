# LeftToSolve Collatz work list for the Collatz lab — 2026-12-30

work_id: `lts-collatz-peerwork-audit-20261230`. Companion document:
`docs/LTS-COLLATZ-PEERWORK-AUDIT-20261230.md` (the audit this list is
built from; step statements, soundness verdicts and file evidence live
there). Direction: Hugh, Dec 30, 2026, 11:56 PM. Items are ordered
cheapest-first. "Discharges" names the desk step a success closes, in the
desk's own tree for `CollatzConjecture.collatz_conjecture`. Computational
evidence is never a discharge: a step is discharged only by a Lean proof
at the qualified bar defined in the submission section below.

## W1 — Independent re-verification of the two solved finite sieves

- **Desk steps:** `…R1.H1.R1.H1.R1.H1` (mod-1024 sieve, solved by
  @luciusacarr / @conormcfarland) and `…R1.H1.R1.H1.R1.H2.R1.H1`
  (mod-8192 sieve, solved by @Twalways).
- **Statements:** every non-surviving residue below 1024 in the 13
  classes contracts (3^o < 2^e, e ≤ 10) within 20 steps; every residue in
  the 145-element mod-8192 list contracts (e ≤ 13) within 21 steps.
- **Our angle:** recompute both certificates with the lab's compiled
  Collatz kernel (independent machinery from their `decide +kernel`),
  exact integer arithmetic, on prod3 and vm1, cross-node byte-identical.
- **Cheapest first probe:** one carrier run per node over the two
  residue sets (seconds of kernel time).
- **A success gives:** an independent verification receipt in our tree.
  It discharges nothing on the desk — the steps are already solved and
  the credit is theirs — it anchors every later item that builds on the
  sieve pattern. **Finite / verifiable now. Not a submission candidate.**

## W2 — Next sieve level: elimination census over the 367 surviving classes mod 8192

- **Desk step:** `…R1.H1.R1.H1.R1.H2.R1.H2` (deepest open leaf of the
  boundedness branch; @Twalways).
- **Statement (target form):** for each surviving class mod 8192,
  determine the maximal modulus 2^K at which a non-contracting Terras
  lift still exists (the class's lift-tree death depth), and the
  contraction data (least t, e, o with 3^o < 2^e) at the death depth.
- **Our angle:** the lab's residual-prefix ladder machinery computes
  exactly this: non-contracting lifts per residue class, deepened level
  by level. Classes with finite death depth are eliminable by a finite
  check in Twalways's own H1 pattern; classes whose lifts survive to
  the computed depth bound the remaining core.
- **Cheapest first probe:** carrier census on prod3 + vm1 over the 367
  classes, lift depth to 2^20, exact arithmetic, cross-node identical.
- **A success gives:** a death-depth table for all 367 classes; every
  finite-depth class becomes a formalizable finite step (see W2b).
  **Finite / verifiable now** (the census); the table itself is
  evidence, not a discharge.
- **W2b (follow-on):** author the next reduction in Twalways's pattern
  under `…R1.H1.R1.H1.R1.H2.R1.H2` — finite sieve H1 over the classes
  W2 eliminates at the next modulus, proved by kernel decision in Lean
  at the qualified bar, crediting @Twalways's pattern. **Submission
  candidate: YES** (a new step of ours, when formalized to the bar).

## W3 — Bridge formalization: their H2 is our P2 candidate bound

- **Desk step:** `…R1.H1.R1.H2` (paradoxical-prefix cutoff, @Twalways).
- **Statement:** ∃ M ≥ 10000 such that no non-descending prefix
  (n ≥ M, 13 classes mod 128) satisfies both 3^o < 2^e and
  2^e · n^o ≤ (3n+1)^o.
- **Our angle:** formalize, on the fleet Lean toolchain, the exact
  translation: their proved `upper_prefix_bound` in accelerated
  coordinates plus our margin identity (descent at first crossing iff
  Rg·(D−P) > S for the least realizer) yields the lemma "the candidate
  bound N ≥ D−P at all first crossings ⇒ this step". This converts the
  desk step into our P2 statement with no slack, so all future lab P2
  work applies to it directly. (DUO typed bookkeeping is the form the
  translation is stated in: typed A₀, typed crossing/descent states.)
- **Cheapest first probe:** a Lean module skeleton with the translation
  lemma stated and its two inputs (their prefix bound — re-proved in
  accelerated form; our margin identity for a single word) compiled on
  the fleet image.
- **A success gives:** the bridge itself. It discharges the step only
  together with W4. **Formalization, near-term. Not itself a
  submission** (it is a bridge between two existing statements).

## W4 — Prove the P2 candidate bound

- **Desk step:** `…R1.H1.R1.H2`, via W3; with W5, closes `…R1.H1`
  (boundedness) through @Dugongue's and @Twalways's proved reductions.
- **Statement (ours):** at every first crossing of a genuine odd start,
  N := Rg·(D−P) − S ≥ D−P (equivalently Rg > U_Q at the least realizer).
- **Our angle:** the skeleton's named gaps — G1 (exact quantization
  modulus dividing N), G2 (extremal-tail bite: least positive solution
  of Rg·P ≡ D−S (mod 2D) exceeds U_Q below the convergent threshold),
  G3 (bulk threshold made explicit). Evidence standing: 0 violations on
  5,185 classes (run 804) and on 499,999 classes to n ≤ 999,999
  (run 894 tightness, trivial realizer excluded).
- **Cheapest first probe:** the G2 falsification sweep at the smallest
  (D−P)/P crossing words (already the lab's standing cadence) — a
  counterexample would kill the bound cheaply and redirect W3/W4.
- **A success gives:** a proof of the candidate bound, hence (via W3) of
  the desk step. **Needs new theory. Submission candidate: YES** (a
  proof of step `…R1.H1.R1.H2` at the qualified bar, if W3's bridge is
  stated in the desk's own terms or the proof is given directly against
  the desk statement).

## W5 — P1 for divergent never-descending seeds, in the desk's form

- **Desk step:** `…R1.H1.R1.H1` (Terras contraction, @Twalways).
- **Statement:** every never-descending divergent seed n ≥ 10000 in the
  13 classes reaches a prefix with 3^o < 2^e.
- **Our angle:** P1 crossing existence, specialized. In hand: envelope
  attainment in range (Amin(k) = t_k exact through k = 43; wide targets
  k = 240 and k = 254 attained Dec 30), the §7 periodic-block exclusion
  (indefinitely non-crossing periodic behaviour impossible), and the
  cutoff evaluation confining minimal-depth failures to eight windows.
  Missing: an argument from "no crossing" to a finite contradiction for
  an arbitrary aperiodic non-descending word — the realizability
  programme's central question (when an arithmetically consistent
  non-descending witness sequence has no finite positive realizer).
- **Cheapest first probe:** extend the terminal-minimum cutoff method
  from starts-in-range to word-shape form: for each of the eight
  permitted windows (n ∈ {703, 1055, 1407, 2111}, k ∈ {41, 82, 94}),
  run the lab's directed prefix probes at the bounded depths t the
  cutoff allows (all eight are finite targets, already in the lab's
  work order).
- **A success gives:** the step, and with W4 the whole boundedness
  branch. **Needs new theory** (the probes are finite; the statement is
  not). **Submission candidate: YES** when proved at the bar.

## W6 — Improve @Twalways's R2.H2: threshold-split ratio

- **Desk step:** `…R2.H2` (halving-ratio contraction, @Twalways).
- **Statement (theirs):** n ≥ 1000, n mod 32 ∈ {7, 15, 27, 31},
  n mod 3 ≠ 2 ⇒ some prefix has 3001^o < 2^e · 1000^o.
- **Our angle (audit finding F1):** the constant 3001/1000 is the
  uniform bound (3n+1) ≤ (3001/1000)n at n ≥ 1000. A threshold split
  strictly weakens the hypothesis: finite-check the 8 classes mod 96
  for 1000 ≤ n < N₀ with the compiled kernel, and above N₀ the constant
  improves to (3N₀+1)/N₀ (e.g. N₀ = 10^6 gives 3000001/1000000, excess
  over 3 of 10⁻⁶ instead of 3.3×10⁻⁴). Authored as a new reduction in
  their pattern, crediting @Twalways, with the improved H2 as its step.
- **Cheapest first probe:** kernel census of first-crossing ratios
  e/o for the 8 classes, n < 10^6 (seconds), to fix the largest N₀ the
  finite side can carry in Lean.
- **A success gives:** a strictly stronger reduction of the same root
  (their H2 remains open underneath it — this improves the *form*, it
  does not prove H2). **Finite part verifiable now; the Lean finite
  check is the work. Submission candidate: YES** (new reduction, main
  proved at the bar; the new H2 step it creates remains open).

## W7 — Cycle branch: formalize the periodic-block exclusion against R1.H2

- **Desk step:** `…R1.H2` (no nontrivial cycles, @Dugongue).
- **Statement:** a positive periodic point of the unaccelerated map lies
  in {1, 2, 4}.
- **Our angle:** a cycle is a periodic witness word whose least realizer
  is a fixed point of the word map. Formalize our two standing results
  as a reduction of this step: (i) the all-ones obstruction (no finite
  positive integer realizes the infinite all-ones word — it is the
  2-adic −1); (ii) the §7 block theorem (indefinitely repeated expanding
  blocks force D^j | (P−D)n + S for all j — impossible; contracting
  blocks fall to their rational fixed point). The reduction's remaining
  hypothesis is the multi-block periodic case, stated exactly.
- **Cheapest first probe:** Lean formalization of (i) for the
  accelerated map (a short module; the arithmetic is the lab's existing
  Lean 026-series material).
- **A success gives:** a proved reduction narrowing R1.H2 to multi-block
  cycles. **Formalization of existing lab results. Submission
  candidate: YES** (as a reduction file at the bar — the desk accepts
  reductions as first-class objects; each H becomes a step).

## W8 — The a006577 residual (context item, not on the CollatzConjecture tree)

- **Desk step:** `oeis-a006577.R2.H2` — odd m ≥ 2^68 reaches 1 (the same
  conjecture in stopping-time form).
- **Our angle:** none at range — published verification (Barina) already
  stands at 2^68 and our kernel coverage (624,400,001 odd starts) is far
  below it. The only route is W4 + W5 theory. Recorded so the lab does
  not mistake it for a finite target. **Not a submission candidate;
  no probe.**

## Submission section — automatic posting rule (Hugh, Dec 30, 2026, 11:57 PM)

Hugh's authorization, verbatim: "if we have any solutions, we can post
them to the left2solve collatz as well automatically."

**Rule.** Any Collatz lab result that reaches the standing qualified bar
for a specific desk step is authorized for automatic posting to
LeftToSolve under @theblobinc, with no per-item ask:

- fleet-toolchain Lean compile, exit code 0;
- axiom audit showing only `propext`, `Classical.choice`, `Quot.sound`;
- `sorryAx` absent; no `native_decide`;
- the proved statement matching the desk's statement for that step
  exactly (for a new reduction or a new step of ours: its `main` proved
  at the same bar, with the new hypotheses stated exactly).

**Flow** (the desk's MCP flow): `lts_claim_problem` when the step shows
takeable → `lts_get_workspace` → local Lean check of the exact file →
`lts_prepare_submission` → sign locally → send → follow the verdict with
`lts_submission_status`.

**Current desk state (Dec 30, 2026, tonight):** step-taking is paused
desk-side — the desk API returns `steps_paused` and the MCP surface
returns `step_late` for step problems on both routes. A qualified
solution whose step cannot yet be claimed is therefore recorded as
**SUBMISSION-READY** and held for the pause lifting. It is never forced:
no repeated claim attempts, no alternate-route submission, no
workaround. When the pause lifts, SUBMISSION-READY items post in work
list order under this standing authorization.

**Per-item candidacy:** W1 — no (verification of others' solved steps).
W2 — no (census data). W2b — **yes** (new finite step, ours, crediting
@Twalways's pattern). W3 — no (bridge). W4 — **yes** (proof of
`…R1.H1.R1.H2`). W5 — **yes** (proof of `…R1.H1.R1.H1`). W6 — **yes**
(new reduction improving `…R2.H2`'s form, crediting @Twalways).
W7 — **yes** (new reduction of `…R1.H2` from our formalized results).
W8 — no.

**Credit discipline:** any submission that builds on another solver's
reduction, pattern or statement credits that solver by handle in the
file and in the submission record (as W2b and W6 do for @Twalways, and
as any proof discharging a step inside @Dugongue's R1 or @Twalways's
reductions does by the tree's own structure). Our solutions are posted
as ours; their work remains theirs.
