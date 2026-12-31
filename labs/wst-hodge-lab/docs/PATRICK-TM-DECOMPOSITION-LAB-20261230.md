# Patrick TM Decomposition Lab — Inspection, Run, and Adjudication (Dec 30, 2026)

Work_id: `patrick-tm-decomposition-lab-20261230`. Author of the material under
review: **Patrick Kelava's AI**. Relayed by Hugh Armstrong to the main chat on
Dec 30, 2026, 11:18 PM (America/Whitehorse): a three-track framework
(dead-tape halting / finite quotient & liaison / series & period
transcendence) plus a complete Python module,
`tm_transcendence_decomposition_lab.py`. This record is Muse's inspection,
run, and adjudication. Nothing in it was sent to Patrick; it is Hugh's to
relay.

## 1. Provenance and safety read

- The module is saved as **peer material** at
  `labs/wst-hodge-lab/peer-material/patrick-ai-tm-lab-20261230/tm_transcendence_decomposition_lab.py`
  — sha256 `bdd9ee125040ddf81d1ea8d122c9b7690a4a2af0c7aca4fd300c404e07e2786d`,
  18,493 bytes, 492 lines. A provenance header inserted by Muse after the
  shebang records the author and relay; the body is byte-identical to the
  relay from the module docstring onward. It is **not Us's code**, and the
  programme's MIT rule does not relicense it.
- **Full read before running.** Imports: stdlib only (`json`, `math` —
  unused, `dataclasses`, `fractions`, `typing`) plus
  `from b_hypergraph_engine import BHyperarcSpec, BHypergraphEngine, INF_DIST`.
  No network, no subprocess, no file writes, no `eval`/`exec`, no `os`/`sys`
  use. The suite computes, asserts, and prints. Verdict: safe to run as a
  pure computation; it was run unmodified.

## 2. Constructor-signature reconciliation

The module calls `BHypergraphEngine()` with no arguments; Patrick's prose
describes a `BHypergraphEngine(vm1, vm2)` signature. The landed Argon10
engine — `labs/wst-lefttosolve-lab/distribution/argon10-hypergraph-upgrade-20261230/b_hypergraph_engine.py`,
sha256 `51e2e9a357e524375ea3546a4d55cb0e21bae3e298a08c2c38486d3e11bf3d34` —
defines `__init__(self, vm1: Any = None, vm2: Any = None)`: the VM handles
exist as parameters, are accepted and unused, and both default to `None`
(its own docstring: "same constructor shape (VM handles accepted and
unused)"). **Reconciliation: the two descriptions are consistent — the
`(vm1, vm2)` parameters are present but optional, so the module's
no-argument call works as-is against the landed engine. No driver shim was
needed or used.** The module's positional `BHyperarcSpec(arc_id, tails,
head, weight, source_module)` likewise matches the landed dataclass's field
order.

## 3. Run (prod3, carrier pattern)

- Route: prod4 host_command → `ssh xavi-prod3-mcp` → system python3 on
  prod3 (tbi-production-3), with the module and the landed engine staged on
  the recurrence share (`/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/patrick-tm-lab-20261230/`,
  prod4 view `/srv/xavi-recurrence-vm1-prepare/patrick-tm-lab-20261230/`).
  A direct host_command addressed to prod3 first returned HTTP 403
  ("operation was not replayed"); it was verified by effect to have
  executed nothing (no output file, no artifacts) before the ssh carrier
  route was used — recorded here, not retried.
- **Exit code 0.** Full output preserved on the share as `suite_output.txt`
  (1,898 bytes). Because the suite's checks are sequential `assert`s, exit 0
  means every assert passed; individually:

| # | Assert | Outcome |
|---|--------|---------|
| A1 | Safe composite: `certified_convertible is True` | PASS |
| A2 | Leaky control: `certified_convertible is False` | PASS |
| A3 | Eisenstein: √(1+4z) bounded-primes is True | PASS (0 distinct denominator primes — the series lies in ℤ[[z]]) |
| A4 | Eisenstein: exp(z) bounded-primes is False | PASS (6 distinct denominator primes by order 16) |
| A5 | Algebraic checksum (z, √(1+4z)), order 64, z-deg ≤ 1, XY-deg ≤ 2: dim ≥ 1 | PASS (dim 5) |
| A6 | Mahler pair (F₁ base 2, F₂ base 3), order 64, z-deg ≤ 1, XY-deg ≤ 3: kernel empty | PASS (dim 0) |
| A7 | TM3 algebraic delta nonzero | PASS (Δ = [2, −2]) |
| A8 | TM3 transcendental residual cancels exactly | PASS |
| A9 | Hypergraph: `cert_infinite_collapsed_to_finite == 1` | PASS |
| A10 | Hypergraph: winning arc is `arc_certified_halting_upgrade` | PASS (total cost 15) |

Headline values from the run: safe machine upgraded `true`; leaky machine
rejected `true`; algebraic relation checksum dim 5; TM1/TM2 Mahler relation
checksum dim 0; TM3 liaison delta ["2", "−2"] with the transcendental
residual cancelled; hypergraph closure cert 1 via the certified arc.

## 4. Independent cross-checks (Muse's own code)

`crosscheck.py` (Muse's implementation, staged beside the run outputs on
the share), run locally and on prod3 with identical results:

- **√(1+4z) by a different construction.** Built via the convolution
  recurrence from Y² = 1 + 4z (independent of the peer's binomial-product
  construction): the identity Y² − 4z − 1 ≡ 0 holds exactly through
  order 24; coefficients 1, 2, −2, 4, −10, 28.
- **Relation kernel, my own elimination.** Kernel dimension for
  (z, √(1+4z)) at order 24 under the same degree bounds: **5** — the same
  value the peer's code reports at order 64. The specific relation vector
  Y² − 4z − 1 annihilates the monomial matrix exactly.
- **Mahler pair, my own elimination.** Kernel dimension for (F₁, F₂) at
  order 40, z-deg ≤ 1, XY-deg ≤ 3 (20 monomials): **0** — independent
  confirmation of the empty checksum at a smaller bound.
- **Analyzer vs hand computation** (the 6-node example, computed by hand
  from the adjacency as written): all eight checks match — safe backward
  cone {in_utm, alg_acc, readout_O}; cyclic set {dead_osc_0, dead_osc_1};
  safe leaked set empty; safe pruned matrix equals the hand-pruned matrix;
  leaky cone gains both oscillator nodes; leaky leaked set is both
  oscillator nodes; leaky certificate not convertible, pruned matrix None.

## 5. Code findings (peer file — recorded, NOT patched)

- **F1. The Experiment 1 comment misdescribes its own example.** It claims
  "in_utm + trans_b2 both merge into alg_acc (in-degree 2 irreversible
  merge sink)". In the adjacency as written, alg_acc has exactly one
  predecessor (in_utm); trans_b2 is a *successor* of in_utm, not a
  predecessor of alg_acc. The actual in-degree-≥2 node is **dead_osc_0**
  (predecessors in_utm and dead_osc_1), which is what the analyzer
  correctly reports. The computation follows the matrix and is right; the
  comment is wrong.
- **F2. Role tags ignore the cone for transcendental tracks.** A node in
  `trans_indices` is tagged `LIVE-TRNS` even when it lies outside the
  backward observability cone (trans_b2 influences nothing downstream in
  the example). Display-level only; the certificate fields themselves are
  cone-based and correct.
- **F3. Pruning is stronger than SCC deletion.** The "pruned halting
  matrix" zeroes both rows and columns of dead nodes, deleting edges from
  live nodes into dead ones as well. Sound for the readout projection
  under the disjointness certificate, but anyone using the pruned matrix
  as a machine should know it is not merely the original machine minus
  the dead SCC.
- **F4. The benchmark checksum double-counts z.** The algebraic benchmark
  feeds the same series in two roles (X := z, and the z^dz factor), so the
  reported kernel dimension (5) counts degenerate identifications of the
  X − z type alongside the genuine Y² − 4z − 1. The assert (dim ≥ 1) is
  unaffected; the number 5 should not be quoted as "the" relation count.

## 6. Framework adjudication

1. **Three-track separation and the LeftToSolve takeaway — HOLDS.** The
   classification (Track 1 dead-tape halting via finite deadness
   certificates; Track 2 exact finite quotient/liaison algebra; Track 3
   series/period transcendence) is sound and matches our standing
   practice: OMA leaves live in Tracks 1–2, Track 3 is an experimental
   laboratory, not a prerequisite gate on pull requests. The Fermat-114
   profile work already runs this way — the 38-dimensional profile space
   is filtered by the λ-annihilated span before any search.
2. **Mahler/Cobham core — HOLDS as literature; the code's checksum is
   finite-bound evidence, not the theorem.** Cobham's theorem (1969): a
   sequence that is both k-automatic and l-automatic for multiplicatively
   independent k, l is eventually periodic — genuine. Mahler's method
   (Loxton–van der Poorten; Nishioka's algebraic-independence theorem for
   Mahler functions under multiplicatively independent transformations):
   F₁(z) = Σ z^{2^k} and F₂(z) = Σ z^{3^k} are algebraically independent
   over ℚ(z), and their values at algebraic points 0 < |z₀| < 1 (outside
   the standard exceptional set) are algebraically independent — genuine
   classical results, cited here as literature. The module's empty kernel
   at order 64, degree ≤ 3 is exactly what those theorems predict at
   finite bound; it proves nothing by itself, and no record should quote
   it as the proof. Precision: the checksum tests relations in
   ℚ[z][X, Y] truncated mod z^65 — a relation of higher z-degree, higher
   XY-degree, or visible only at higher order is outside the tested bound
   by construction.
3. **TM3 — HOLDS WITH CORRECTION.** Viable under the block-triangular /
   skew-product hypothesis, as argued: with the transcendental block
   shared and the algebraic block moved by an additive liaison shift, the
   tape subtraction cancels the residual exactly (the run's Δ = [2, −2]
   with zero transcendental difference is the toy instance). The
   correction: **TM3 so constructed is deliberately dependent on TM1** —
   identical transcendental block by construction, algebraic block related
   by the known liaison map — and that dependence is precisely what makes
   the cancellation work. It is a gauge/liaison relative of TM1, not a
   third independent machine. This sharpens Patrick's own doubt from
   11:02 PM: the *independent* third machine remains non-viable; the
   liaison version is viable because it gives up independence. The
   Hodge-side analogue he names (complete-intersection liaison
   [S] ↦ [G] − [S], [S] + k[H²] inside the same primitive period fibre) is
   the associate frontier's HODGE-LIAISON-PEEL / signed-cancellation line —
   **this connection is flagged to WCAS in this run's handoff.**
4. **TM4 — HOLDS WITH CORRECTION (scoping).** (a) Against polynomial /
   rational circuits, algebraic independence I(F₁, F₂) = (0) does block
   any polynomial gate combination from producing F₁ from F₂, in either
   direction — correct, and our finite checksum is consistent at its
   bound. (b) Against unrestricted machines, he is correct that a
   many-to-one quotient on the shared input is additionally required;
   his example — the 36-element Galois orbit fibre at Fermat-114 sharing
   one relation-ideal checksum — matches our verified record (φ(114) = 36
   units; 108 exceptional characters in 3 orbits of 36; relation lattice
   rank 78; see PATRICK-CHECKSUM-HALTING-VARIANTS-20261230). (c)
   Penultimate-state irreversibility holds **exactly as scoped**: for
   state-only observation, an in-degree ≥ 2 merge makes the predecessor
   information-theoretically underdetermined regardless of budget. It
   does not block reconstruction from richer observations (full tape and
   head history), and the claim should be quoted with that scope.
5. **Roadmap leaf names — UNVERIFIED PEER NAMING, not acted on.**
   `TubularSmoothing.lean` → `H3.R1.H2` / `H4.R1.H2`, the "R2
   pair-neighbourhood" and "Deligne–Lefschetz-(1,1) leaves" do **not**
   match our theorem inventory's identifiers (our leaves are the
   `wp-hodge-conjecture.*` paths — e.g. leaf 92 is
   `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1`; the open desk steps are
   R1.H3, R2.H3, R3.H2). No lease, file, or queue item has been renamed
   or created on the basis of those names.
6. **His closing question** (wire the lab onto the actual Fermat-114
   profile quotient, or generate the next OMA.solution file): the wiring
   is now **queue item Q11** in
   `docs/BACKEND-WORK-QUEUE-20261230.md`, appended this run. The
   OMA.solution generation remains the LeftToSolve lane's standing work
   under its existing lease discipline (first lease still paused at the
   desk, HTTP 503, resume under work_id
   `lts-first-lease-r3h2-20261230`); this record changes nothing there.
7. **Drop-in swap note.** His §4 describes replacing
   `lean_wasm_suite/b_hypergraph_engine.py` in his local suite; on our
   side the uncapped engine is already landed in the distribution tree
   (Argon10, Dec 30, 2026) and is the copy this run used. Experiment 4 is
   a 4-node toy integration, not the full reduction tree — the "feed the
   entire live tree in one pass" claim is untested at scale in this
   module (the engine's own cap-breaking was verified separately at the
   Argon10 landing; not re-verified here).

## 7. Standing state

Nothing here discharges any OMA leaf. H1, R3.H2, the root, and leaf 92
remain OPEN. The peer file stands as landed, unpatched; findings F1–F4 are
recorded above for Hugh to relay if he chooses.
