# R3 leaves outside the R3.H2 chain — verdicts (Dec 30, 2026)

Main-chat agent, Dec 30, 2026 (America/Whitehorse), under Hugh's directive of
Dec 30, 2026, 6:31 PM to get the R3 route of the Open Math Agents
wp-hodge-conjecture tree finished. Territory assigned to this agent: every R3
frontier leaf that is NOT in the R3.H2 descendant line — the R3.H1 and R3.H3
subtrees and any R3 leaf outside that line. The R3.H2 period-duality chain
belongs to a sibling agent and was not worked here.

## Headline finding: the assigned territory is empty, verified three ways

There are no R3 frontier leaves outside the R3.H2 descendant line. All 28 R3
frontier leaves in the ledger descend from the single node
wp-hodge-conjecture.R3.H2. The R3 root reduction has exactly two hypotheses,
H1 and H2; H1 is already proved upstream, and no H3 hypothesis exists at the
R3 level at all. The three independent verifications:

1. **Ledger parse.** The R3 branch of
   `labs/wst-lefttosolve-lab/challenges/hodge/REMAINING-20261230.md` contains
   exactly 28 leaf entries (matching the ledger's own count for R3), and every
   one of the 28 leaf names begins `wp-hodge-conjecture.R3.H2.`. The full
   name list is in the run record
   `labs/wst-hodge-lab/results/r3-nonh2-20261230/leaves.json` (extraction
   script `results/r3nonh2_extract.py`).

2. **Tree listing.** In the imported copy at
   `labs/wst-hodge-lab/upstream/open-math-agents/` (HEAD
   5a5887fc46e7df78fc997c898e0e174e1ba30b28): `proofs/` holds 233 files,
   of which the only depth-1 R3 file is
   `proofs/wp-hodge-conjecture.R3.H1.lean` (8,509 bytes) — the R3.H1 node is
   proved in main. There is no `wp-hodge-conjecture.R3.H3.lean` in `proofs/`
   or in `reductions/`, and no depth-2 proof files anywhere under R3.

3. **The R3 root reduction itself.** `reductions/wp-hodge-conjecture.R3.lean`
   (8,629 bytes, sha256 eb6b93f6…) defines exactly two hypotheses, `def H1`
   (line 24) and `def H2` (line 34), and its main theorem has the signature
   `theorem main : H1 → H2 → type_of% @OMA.S_wp_hodge_conjecture.main`. There
   is no third hypothesis for an "R3.H3 subtree" to hang from. H3 labels occur
   only deeper inside the R3.H2 descendant line (for example
   R3.H2.R1.H3.…), which is the sibling agent's territory.

Consequence for the route: R3 closes exactly when its H1 and H2 children
close. H1 is closed upstream (and is qualified by us below). Everything still
open in R3 is the H2 period-duality chain — all 28 leaves — which the sibling
agent owns. Nothing in R3 is left unassigned or unexamined.

## Per-leaf verdict table (this agent's territory)

| Leaf | Verdict | Basis |
|---|---|---|
| (none) | — | No R3 frontier leaf exists outside the R3.H2 descendant line; see the three verifications above. 0 leaves assigned, 0 leaves closed by this agent, because there was nothing in the territory to close. |

For the record, the boundary nodes that delimit the territory:

| Node | Status | Basis |
|---|---|---|
| wp-hodge-conjecture.R3.H1 | DISCHARGED — proved upstream by @vavo and QUALIFIED by us on the fleet toolchain (details below) | `proofs/wp-hodge-conjecture.R3.H1.lean` (8,509 B, sha256 de841c6e…), `theorem OMA.solution`, zero sorry in text; fleet build + axiom audit below |
| wp-hodge-conjecture.R3.H3 | DOES NOT EXIST | No def, no proof file, no reduction file; the R3 root reduction defines only H1 and H2 |
| The 28 leaves R3.H2.* | Sibling territory — not worked here | All descend from R3.H2 (period-duality core); owned by the sibling agent's R3.H2 chain work |

## The one substantive item in scope: qualifying R3.H1

Because R3.H1 is the only R3 child outside the H2 line, and because "proved
in main" is the upstream registry's claim until we compile it ourselves, this
agent ran the fleet-Lean qualification of the R3.H1 proof and its complete
import closure. R3's H1 is the generic-avoidance hypothesis of the R3 root
reduction (file `reductions/wp-hodge-conjecture.R3.lean`, lines 24–29):

> For every n, k and every small-support set Y in HSpace n, there is a nonzero
> multivariate polynomial p in the coefficients of a (k+1)-tuple of
> hyperplanes such that, for every coefficient tuple L with p(L) ≠ 0, every
> nonzero point z whose projective point lies in Y is missed by at least one
> of the hyperplanes defined by L (some row sum ∑ᵢ L(j,i)·zᵢ is nonzero).

Classification: genuine geometric content (class (ii) shape) — a
Nullstellensatz-flavoured genericity assertion — but it arrives with a
complete upstream proof, so the deciding instrument is compilation, not new
mathematics. The proof (credit @vavo) goes through a support-certificate
argument: an ideal of MvPolynomial whose zero locus is {0} contains every
homogeneous polynomial of some sufficiently large degree.

**Closure.** The proof file imports exactly one module,
`OMAReductions.R_wp_hodge_conjecture_R3`, which imports the statement module
`OMAStatements.S_wp_hodge_conjecture` and Mathlib. The complete closure is
three files, staged verbatim (no statement or import edits) on the recurrence
share at `r3h1qual-20261230/` with a sha256 manifest:

- `statements/wp-hodge-conjecture.lean` → `OMAStatements/S_wp_hodge_conjecture.lean`, sha256 6954a057…
- `reductions/wp-hodge-conjecture.R3.lean` → `OMAReductions/R_wp_hodge_conjecture_R3.lean`, sha256 eb6b93f6…
- `proofs/wp-hodge-conjecture.R3.H1.lean` → `wp-hodge-conjecture.R3.H1.lean`, sha256 de841c6e…

**Builds** (prod3, podman, image `docker.io/library/wst-lean:v4.35.0`, Lean
4.35.0, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679; the same mechanism
as the Dec 30, 2026 hodgequal drivers; driver and logs in the staging area):

- Statement module: rc 0, 2.7 s.
- R3 root reduction module (verbatim, including its blanket `import Mathlib`):
  rc 0, 28.2 s.
- R3.H1 proof module: rc 0, 15.3 s.

**Axiom audit.** An appended copy of the proof file carrying
`#print axioms OMA.solution` was compiled the same way (rc 0, 9.7 s). The
audit output is exactly:

> 'OMA.solution' depends on axioms: [propext, Classical.choice, Quot.sound]

sorryAx is absent. Because `#print axioms` reports the full transitive
dependency cone, this also covers the proof's internal lemmas (the
SupportCertificate namespace argument): had any of them used `sorry`,
sorryAx would appear here. The statement module's own build log carries the
expected warning that the statement file's `main` declaration uses `sorry` —
that is the problem statement itself, by design, and it is not in
OMA.solution's dependency cone. Full receipts: `results.json`, `driver.log`
and the per-module logs in the staging area.

**Verdict for R3.H1: QUALIFIED.** The upstream proof of the R3 root
reduction's H1 hypothesis compiles cleanly on our fleet toolchain
(Lean 4.35.0, Mathlib 56a00585) with the standard axiom set and no sorryAx.
Together with the upstream proof of record, R3.H1 is discharged at our own
bar, not merely on the registry's say-so. R3's remaining content is exactly
its H2 child.

Scope note: qualifying R3.H1 qualifies exactly that node — the H1 hypothesis
of the R3 root reduction, in the OMA shell formalism. It does not touch the
R3.H2 core or any of the 28 leaves under it, and it does not discharge any of
the Hodge lab's own geometric obligations (Chow-to-Betti, residue
correspondence, rational descent, geometric spanning), which are stated in a
different formalism and remain open.

## What this means for finishing R3

R3 = H1 ∧ H2 at the root. H1 is now closed twice over (upstream proof, our
qualification). The whole remaining content of the R3 route is the H2 chain:
the R3.H2 period-duality core and its 28 leaves, in the sibling agent's
hands. When the H2 chain closes, R3 closes, and with R1 and R2 that is the
whole imported tree. There is no third R3 subtree to parallelize into; any
further parallel help for R3 has to go into the H2 chain itself or into
qualifying the H2 chain's upstream-claimed material.

## Run records

- Extraction and verification scripts: `labs/wst-hodge-lab/results/r3nonh2_*.py`
  and `results/r3h1qual_*.py` in the prod4 tree.
- Leaf extraction output: `labs/wst-hodge-lab/results/r3-nonh2-20261230/leaves.json`
  and `summary.txt`.
- Qualification staging, driver, logs, manifest and results: recurrence share
  `r3h1qual-20261230/` (prod4 view `/srv/xavi-recurrence-vm1-prepare/r3h1qual-20261230/`,
  prod3 view `/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/r3h1qual-20261230/`).
