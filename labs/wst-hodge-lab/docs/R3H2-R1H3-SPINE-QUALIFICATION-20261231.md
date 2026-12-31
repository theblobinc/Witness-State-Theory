# Spine qualification check for the shared node R3.H2.R1.H3

Work_id: `hodge-r3h2-r1h3-spine-qual-20261231`. Date: Dec 31, 2026.
Lab: `labs/wst-hodge-lab`. Tree: Open Math Agents `wp-hodge-conjecture`
import at HEAD `5a5887fc`, held under
`labs/wst-hodge-lab/upstream/open-math-agents/`.

Scope: this record performs the spine qualification check named as
cheapest next step 1 in section 6 of
`docs/R3H2-R1H3-SHARED-NODE-20261231.md`. It verifies, from compile and
axiom-audit receipts rather than from ledger prose, every artifact on
the implication spine that runs from the root statement through the
R3 route reduction and the parent reduction of hypothesis H2 of R3 to
the shared node `wp-hodge-conjecture.R3.H2.R1.H3` and through the
node's own three reductions. It also verifies by name the recorded
thirteen-artifact kernel-verified spine (the twelve qualified modules
of the R3 cheapest-path chain qualification plus the R2.H3.R2.H1 node)
against the staging receipts those qualifications produced. Nothing
in this record discharges the shared node, any hypothesis of any
reduction, any leaf, R3.H2, or the root. No compilation ran on prod4.

## 1. The recorded thirteen-artifact spine, verified by name

The record that the reduction spine is kernel-verified end to end
rests on twelve modules qualified in
`docs/R3-CHAIN-QUALIFICATION-20261230.md` plus the node
`wp-hodge-conjecture.R2.H3.R2.H1` qualified in
`docs/R2H3R2H1-QUALIFICATION-20261230.md`. Each of the twelve chain
modules was checked by name against the merged staging receipts at
`r3chainqual-20261230/results.json`, `results2.json` and
`results3.json` on the recurrence share. Every one of the twelve
carries compile rc 0, audit rc 0, the axiom set exactly
[propext, Classical.choice, Quot.sound], and sorryAx absent:

| # | Artifact | Receipt verdict |
|---|---|---|
| 1 | `OMAReductions/R_wp_hodge_conjecture_R3.lean` | QUALIFIED |
| 2 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R3.lean` (patched copy) | QUALIFIED |
| 3 | `wp-hodge-conjecture.R3.H1.lean` | QUALIFIED |
| 4 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R3_H1_R1.lean` | QUALIFIED |
| 5 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H2_R1.lean` | QUALIFIED |
| 6 | `wp-hodge-conjecture.R3.H2.R3.H1.R1.H2.R1.H2.lean` | QUALIFIED |
| 7 | `wp-hodge-conjecture.R3.H2.R3.H1.R1.H2.R1.H3.lean` | QUALIFIED |
| 8 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.lean` | QUALIFIED |
| 9 | `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H4.lean` | QUALIFIED |
| 10 | `OMAReductions/R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1_H3_R1.lean` | QUALIFIED |
| 11 | `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H3.R1.H1.lean` (patched copy) | QUALIFIED |
| 12 | `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H3.R1.H2.lean` | QUALIFIED |

The thirteenth artifact is the node `wp-hodge-conjecture.R2.H3.R2.H1`.
Its qualification record shows the proposition qualified as proved
through the import proof `OMAProofs/OmaProof.lean`, which compiled
rc 0 against its three-module closure (the statement module, the R2
reduction, and the R2.H3.R2 reduction, each rc 0), with the axiom
audit of its 39 declarations showing `OMA.solution` depending only on
[propext, Classical.choice, Quot.sound] and sorryAx absent from every
audited declaration. The newer delta proof of the same node failed on
our toolchain for the recorded coefficient-API reason and is not the
artifact this qualification rests on. The thirteen-artifact list is
therefore confirmed by name and by receipt, with no substitutions.

For completeness, the remaining six modules of the nineteen-module
chain set are not part of the qualified spine: five proof files failed
in the chain qualification (the R3.H2.R3.H2 and R3.H2.R3.H3 reductions'
proof files and three further proof files, classes A, B and C of that
record), and the statement module is treated in section 2 below.

## 2. The implication spine through R3.H2.R1.H3

The shared-node record's step 1 names four files: the parent reduction
`reductions/wp-hodge-conjecture.R3.H2.R1.lean`, whose hypothesis H3 is
the shared node, and the node's own three reductions. Two further
artifacts complete the implication chain from the root: the statement
module and the R3 route reduction, whose hypothesis H2 the parent
reduction discharges. All six were checked against the wave-1 staging
receipts at `r3qual-wave1-20261230/results/` and the chain staging
receipts above, and all six then received a fresh axiom-audit re-run
in this lane (section 3), because the check's standard is receipts
produced or reproduced under this work_id, not ledger prose.

| Artifact | Role on the spine | Prior receipt | Fresh audit re-run (this lane) |
|---|---|---|---|
| `statements/wp-hodge-conjecture.lean` (as `OMAStatements/S_wp_hodge_conjecture.lean`) | The root statement; its `main` is the conjecture itself, proved by an explicit `sorry` in the upstream source | Chain qualification row 1: rc 0, axioms STD + sorryAx, NOT QUALIFIED (by design) | rc 0; `OMA.S_wp_hodge_conjecture.main` depends on [propext, sorryAx, Classical.choice, Quot.sound]; the sorry warning is present, exactly as designed |
| `OMAReductions/R_wp_hodge_conjecture_R3.lean` | The R3 route reduction; its H2 is discharged by the parent reduction below | Chain qualification row 2: QUALIFIED | rc 0; `OMA.R_wp_hodge_conjecture_R3.main` depends on [propext, Classical.choice, Quot.sound]; sorryAx absent |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1.lean` (7,894 bytes, sha256 `b4d825fd…`) | The parent reduction; its `main` proves H1 → H2 → H3 → R3.H2, and its H3 is the shared node | Wave-1 receipt: compile rc 0 (50.3 s), audit rc 0, QUALIFIED | rc 0; `OMA.R_wp_hodge_conjecture_R3_H2_R1.main` depends on [propext, Classical.choice, Quot.sound]; sorryAx absent |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R1.lean` (28,591 bytes, sha256 `2916c068…`) | The node's reduction R1 (majority certificate on a Segre power) | Wave-1 receipt: compile rc 0 (48.3 s), audit rc 0, QUALIFIED | rc 0; `…R3_H2_R1_H3_R1.main` depends on [propext, Classical.choice, Quot.sound]; sorryAx absent |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R2.lean` (31,405 bytes, sha256 `cc1d6634…`) | The node's reduction R2 (the Segre-power transfer whose H1 carries the gate) | Wave-1 receipt: compile rc 0 (48.2 s), audit rc 0, QUALIFIED | rc 0; `…R3_H2_R1_H3_R2.main` depends on [propext, Classical.choice, Quot.sound]; sorryAx absent |
| `OMAReductions/R_wp_hodge_conjecture_R3_H2_R1_H3_R3.lean` (35,788 bytes, sha256 `afbce442…`) | The node's reduction R3 | Wave-1 receipt: compile rc 0 (51.3 s), audit rc 0, QUALIFIED | rc 0; `…R3_H2_R1_H3_R3.main` depends on [propext, Classical.choice, Quot.sound]; sorryAx absent |

No file on this spine was missing from the wave-1 set, so the targeted
gap-closing batch anticipated by the shared-node record was not
needed; the four named files were all in the wave's set and all four
qualified there, as the table shows.

## 3. Method of the fresh audit re-runs

The re-runs were executed by one detached server-side driver
(staging `spinequal-20261231/` on the recurrence share; driver sha256
`acffa8ec…`) launched on prod3 (host tbi-production-3), which compiled,
in parallel podman containers in the fleet image
`wst-lean:v4.35.0` (Lean 4.35.0, Mathlib pin 56a00585), an appended
copy of each target source together with a `#print axioms` line for
its `main` declaration, resolving imports against the wave-1 and
chain build trees. The vm1 shard of this batch did not run: the vm1
host answers host commands, but its podman is unresponsive (every
podman invocation, including a bare image listing under an inner
30-second timeout, hung past the lane timeout, consistent with the
locked podman database another lane recorded on vm1 the same night),
so the vm1 Lean image could not be confirmed by effect and all six
audits ran in the single parallel batch on prod3 instead. The first
launch of the batch collided on a shared container name and returned
rc 125 for four of the six targets; that run's results are preserved
as `results-prod3-run1.json` (the two unaffected targets, the R2
reduction of the node and the statement module, completed there), the
driver's container naming was fixed to a per-target hash, and the four
affected targets were re-run to completion as
`results-prod3.json`. Both result files are the receipts for the
fresh-audit column of the table in section 2.

The gate-arithmetic draft that the shared-node lane landed,
`lean/drafts/H3GateMargin.lean` (3,929 bytes, sha256 `7affb98c…`), was
also re-checked against its staging receipts at
`h3gate-20261231/results.json`: compile rc 0 and audit rc 0, with its
four declarations (`margin_identity`, `gate_iff_margin`, `margin_one`,
`choose_half_le_pow`) each depending only on
[propext, Classical.choice, Quot.sound] and sorryAx absent. It remains
a DRAFT, as its header states: it is the arithmetic skeleton of the
gate inside reduction R2's first hypothesis and discharges no
hypothesis of any reduction.

## 4. The spine verdict

The longest fully-qualified prefix of the R3 spine through the shared
node is the entire implication spine. Ordered from the root, the
statement module is followed by the R3 route reduction, the parent
reduction of R3.H2, and the node's three reductions, and every
reduction artifact in that sequence is kernel-qualified, confirmed
twice over: once in the original chain and wave-1 receipts and once in
this lane's fresh audit re-runs, which reproduced the identical axiom
set for every `main` declaration.

The first artifact on the spine that is not qualified is the statement
module itself, at the base of the spine, and it is not qualified by
design rather than by failure: its sole theorem states the conjecture
and is proved by an explicit `sorry`, so its audit carries sorryAx.
Crucially, no qualified artifact on the spine depends on that sorry:
every reduction's audited `main` depends only on the three standard
axioms, so the by-design sorry at the base propagates nowhere. There
is no unqualified implication anywhere between the root and the shared
node, and no unexamined step left in the chain
(hypotheses ⇒ node) ⇒ R3.H2 ⇒ R3 route.

The sg(E, 9) datum block therefore sits strictly below the qualified
prefix, inside the hypotheses that the qualified reductions consume,
and not inside any implication. Precisely, it is the input that
reduction R2's first hypothesis quantifies over at t = 2: a smooth
projective 4-fold Y inside sg(E, 9), the Segre-embedded ninth power of
the Fermat cubic curve in HSpace (3^9 − 1), equipped with its rational
(2,2)-Hodge lattice and its support filtration; the same datum would
equivalently decide reduction R1's first hypothesis at level m ≥ 2
and the same-dimensional transfer in the node's third route. Until a
construction supplies a host with that data, the shared node stays
open on every route despite its implication spine being fully
kernel-verified, and the node's position on 22 of the 28 R3 chains
means that this one datum, and nothing in the spine above it, is the
shared obstruction for all 22 chains at once.
