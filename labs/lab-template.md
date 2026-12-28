# LAB TEMPLATE — instantiating a lab under the WST framework

Established Dec 27, 2026, ~11:27 PM America/Whitehorse, at Hugh's direction.
Framework overview and contract registry: `campaign/WST_FRAMEWORK.md`.
Execution model: `campaign/WITNESS_TECH_TREE.md`.

A lab is an application running under the WST framework: the framework is a
series of contracts and instructional documents, not code, and a lab binds to
those contracts **by reference**. This template is the canonical shape a new
lab is created in. To instantiate: create the folder under `labs/`, copy the
layout in §1, write the documents in §2 (filling only the lab-specific
slots), bind the contracts in §3 by path, build the cron body from the
skeleton in §4, and seed the tech tree per §5. **Never copy contract text
into a lab document or a cron body** — copies go stale independently; the
framework's correction rule (WST_FRAMEWORK.md §4) only works on references.

## 1. Folder layout

Reconciled against the Projection lab's charter layout (the model instance)
and the Collatz pilot's tree practice.

```
labs/<lab-name>/
  README.md          identity, one-paragraph mission, pointer to STATE head
  CHARTER.md         mission, scope, framework binding list (§3), lab rules
  ROADMAP.md         stages / campaign phases, in order
  STATE.md           current-state head + append-only run ledger (§2)
  STATE-CURRENT.md   optional: the head split out when STATE.md grows large
  LICENSE            MIT (framework contract F12)
  src/               lab code
  lean/              Lean modules — one Lake project per tree (F9)
  tests/             test suites
  experiments/       exploratory work, not yet results
  datasets/          lab-local data sets
  results/           receipts and result files runs cite
  verification/      independent verification material
  docs/              lab documents (papers, notes, adjudications)
  references/        external material the lab relies on, with provenance
  manuscript/        optional: the lab's paper, when it has one
  releases/          optional: packaged lab releases
  archive/           dated home for displaced material — nothing is deleted
  staging/           optional: in-flight carriers/payloads for the runtime
```

A folder a lab does not need yet is created when first needed, not before —
but README, CHARTER, ROADMAP, STATE and LICENSE exist from day one.

## 2. Required documents

- **README.md** — the lab's name, its one-paragraph mission, its status
  pointer ("current state: STATE.md head"), and its tree location. A reader
  who finds only the README can find everything else.
- **CHARTER.md** — mission and scope (what the lab is *for*, what is out of
  scope); the framework binding list (§3, paths only); the lab's own rules
  and adopted directives, named with their home paths (goal-workspace
  `hidden_files/` for directive texts); the lab's native state vocabulary
  and its mapping onto the canonical witness states (tech-tree spec §4).
- **ROADMAP.md** — the lab's stages in dependency order; each stage names
  the tree nodes that discharge it.
- **STATE.md** — the lab's whole state, in two parts:
  - **Head (current state):** replaced in place as state changes — the
    lab's standing, open frontiers, current best results with their
    classification, fleet/runtime status *as of a dated check*, and the
    tree summary. The head is the only place status claims live.
  - **Ledger (append-only):** one entry per run, in order, never edited
    after landing: what ran, on which compute, receipt identities (job /
    invocation ids, log hashes), verdicts with honest scope, and every
    correction recorded as a correction. A claim in the ledger is a claim
    about a receipt; if the receipt cannot be named, the claim is not made.
  - The **tech tree** lives as a `## Tech tree` section of STATE.md (or a
    `TREE.md` beside it when it outgrows the file), format per §5.
- **LICENSE** — MIT, per F12. External material keeps its own licence and is
  named in the tree root's THIRD_PARTY_NOTICES.md pattern.

## 3. Framework contracts inherited by reference

The binding list every lab carries in its CHARTER (paths only — the template
contains pointers, never copies):

| Ref | Contract | Canonical path |
|-----|----------|----------------|
| F1 | The Witness Contract (non-authoritative; founding contract) | github.com/theblobinc/Duotronics, `build_docs/witness_contract/`; analysis `~/workspace/witness-contract-analysis-2026-12-22.md` |
| F2 | DUO numerals & typed vanishing spec | `/datastore2/xavi-wg/xavi-memory/docs/DUO_MATH_NUMERALS_V0_1.md` |
| F3 | No-bare-zero / layer-tagged notation | manuscript (`revisions/`); WST skill SKILL.md (see WST_FRAMEWORK.md G2) |
| F4 | Elastic compute / prod4 front-door rule | WST_FRAMEWORK.md §2 F4; mechanism `campaign/ELASTIC.md`, `corpus/ext-tools/` |
| F5 | Witness tech-tree execution model | `campaign/WITNESS_TECH_TREE.md` |
| F6 | Block-recursion rule | WST_FRAMEWORK.md §2 F6 (canonical tree doc owed, G3) |
| F7 | Invocation discipline | WST_FRAMEWORK.md §2 F7 (canonical tree doc owed, G3) |
| F8 | Write-lane rules | WST_FRAMEWORK.md §2 F8 (canonical tree doc owed, G3) |
| F9 | Lean modular rule | WST skill `references/corpus-and-lean.md`; machinery `campaign/leanmod58/` |
| F10 | Corpus-first / index-first; openai/math use-all | `corpus/corpus-index/query_index.py`; WST skill `references/corpus-and-lean.md` |
| F11 | Documentation rules | `~/AGENTS.md` (canonical tree doc owed, G3) |
| F12 | MIT / completely-free | tree root `COPYRIGHT.md`; lab `LICENSE` |
| F14 | Coordination & cross-session notification | MCP ops-edit coordination surface; WST_FRAMEWORK.md §2 F14 |

A lab that does not use Lean drops F9; a lab with no external audience drops
nothing else. F13 (campaign gate & delivery) binds the revision campaign
itself, not the labs.

## 4. Cron-body skeleton

A lab's cron body is assembled from named blocks. Each framework block is
specified as an inheritance line plus the lab-specific slots the lab actually
fills. The block *text* is never pasted into the body; the body carries the
inherit line and the slots.

```
TASK: <lab line — one sentence: what this lab is, its goal id, its cadence>

FRAMEWORK BINDINGS: F1..F14 per labs/lab-template.md §3 (list the subset
that binds this lab, with paths).

ELASTIC COMPUTE — inherit campaign/WST_FRAMEWORK.md F4 + campaign/ELASTIC.md
  Slots: host identifiers (framework data: prod4 "tbi-production-4",
  prod3 "tbi-production-3", vm1 "vm1"); the lab's fleet families; the lab's
  carrier staging path pattern.

TECH TREE EXECUTION — inherit campaign/WITNESS_TECH_TREE.md (§§2, 3, 5, 8)
  Slots: the lab's tree location (STATE.md ## Tech tree, or TREE.md); the
  lab's native-state mapping (tech-tree spec §4); this run's root order.

BLOCK-RECURSION — inherit WST_FRAMEWORK.md F6
  Slots: none (the rule is uniform).

WRITE LANE — inherit WST_FRAMEWORK.md F8
  Slots: the lab's primary lane (host_command-first or dev_rpc-first, per
  the canonical rule for its write class) and its bookkeeping file set.

INVOCATION DISCIPLINE — inherit WST_FRAMEWORK.md F7
  Slots: the lab's receipt store path (fleet receipts glob by 20-hex prefix
  before any resubmission).

WORK ORDER (lab-specific — the only substantive block a lab authors)
  The frontier in priority order: standing lines, the current campaign or
  directive being discharged (named, with its home path), known blocks with
  their owners, and what "done" receipts look like for each line.

REPORTING — inherit WST_FRAMEWORK.md F11 + the lab's reporting rule
  Slots: the run-note location (goal workspace hidden_files/), the STATE
  ledger entry format, the material-changes-only reporting rule.
```

## 5. Seed tech tree format

From the Collatz pilot (seeded in its STATE.md, Dec 27, 2026) and the
canonical spec (F5 §§2–3, 7). Every node is one record with exactly these
fields:

- **id** — stable, lab-prefixed, never reused (e.g. `COL-P2-Q2SHAPE`,
  `PRJ-R3-83`, `HDG-A3-THOM`).
- **statement** — the claim or task, with its honest scope (range, regime,
  hypotheses) written into the statement itself.
- **prerequisites** — node ids that must be Realized first; cross-lab
  prerequisites are satisfied only by a receipt or a coordination handoff,
  never by narrative (F5 §6).
- **state** — one canonical witness classification: **Realized** (receipt in
  hand), **Extendible** (prerequisites Realized, a next probe exists),
  **Unresolved** (open, no live probe), **Inadmissible** (refuted or
  ill-posed as stated — kept, with the refuting receipt), **Descending**
  (being reduced to prerequisites), **Terminal** (closed branch, kept for
  the record). The lab's native label may ride alongside (F5 §4).
- **cheapest next probe** — the smallest computation or reading that moves
  the node; named even when the node is Unresolved ("none known" is an
  honest value).
- **assigned compute** — fleet family / carrier node / local, or "unassigned".
- **receipt** — required when Realized: the receipt identity (job or
  invocation id, log hash, STATE ledger entry) that a checker can re-derive
  the claim from.

Seed the tree from the lab's current STATE: roots are the lab's core open
questions; every standing work line becomes a subtree; in-flight work is
recorded as its node's current probe, never relaunched by the seeding.

## 6. Standing disciplines

Every lab runs under these, without exception or local variant:

- **Honesty of classification.** Evidence is never labelled proof; a result
  carries its exact scope (range, regime, hypotheses). Refuted candidates
  are kept as Inadmissible nodes with their refuting receipts — nothing is
  collapsed to zero and discarded.
- **Receipt discipline.** Claims are verified by effect (read-back, hash,
  independent re-derivation) before they are reported; an ambiguous
  operation outcome is UNKNOWN until the original receipt is recovered (F7).
- **Documentation in the same motion** (F11): a change updates its docs in
  the same run; substantive documents land in the lab's tree folder, not in
  a chat workspace.
- **Front-door rule** (F4): no heavy compute on prod4; page-time and load
  are the lab's own concern while it runs.
- **Disk hygiene.** Tree growth is watched (programme alert level: the tree
  crossing 50 GB); scratch lives outside the tree or in dated `archive/`;
  nothing is deleted — displaced material is archived with its mapping
  recorded.
- **MIT** (F12): the lab's output is MIT and free; external leaves keep
  their licences and provenance.
- **Coordination** (F14): findings bearing on another lab or session are
  posted to a shared surface (STATE, ledger, handoff) in the same run they
  are verified.

## 7. Instantiation checklist

1. Create `labs/<lab-name>/` with the §1 layout (day-one files only).
2. Write README, CHARTER (with the §3 binding list), ROADMAP, STATE head,
   LICENSE.
3. Seed the tech tree (§5) from the lab's founding questions.
4. Build the cron body from the §4 skeleton: inherit lines + lab slots +
   the authored WORK ORDER.
5. First run: verify the body reads its bindings, lands a ledger entry with
   real receipts, and updates the tree — then record the lab in
   `campaign/WST_FRAMEWORK.md` §5's instance list at its next edit.
