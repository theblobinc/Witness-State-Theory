# Leaf 92 obligation (b): extraction and verification of the peer proper-support theorem

Date: Dec 31, 2026. Work id: `hodge-proper-support-extract-20261231`.
Lane: Muse main-chat extraction/verification lane.
Source document: `docs/R3-LEAF92-DIAGONAL-CORRESPONDENCE-SUPPORT-20261231.md`
(8,713 bytes, sha256 `94f9e904202c59084bd53650aca62326a75281f2f38647167e61b359e51401e3`),
titled "Leaf 92 H1: proper-support certificate from a decomposed diagonal",
authored by the peer session's independent mathematical lane and landed in
this tree on Dec 31, 2026.

## 1. Where the claim came from, and where the theorem actually is

Hugh relayed the peer session's Dec 31, 2026 progress report, whose
proper-support line reads: "New conditional theorem covering all interior
degrees for qualifying varieties — Partial proof." The relay was cut off
before its detailed section, and the peer conversation export Hugh uploaded
(`chatgpt-conversation-export-complete-2026.12.31-02h27m01s.html`) contains
no fuller statement: its only mentions are two status lines (Dec 31, 2026,
2:23 AM: "a certified diagonal decomposition supported on a subvariety of
dimension at most three suffices for all interior Hodge degrees. The
universal claim remains open"; 2:25 AM: "The proper-support theorem is now
landed on prod4 and recorded with Muse and WCAS"). The theorem itself is
therefore taken from the landed tree document named above, not from the
relay. That document is the record of the theorem, and everything in §2
below is quoted or closely paraphrased from it.

One bookkeeping discrepancy is recorded for accuracy: the peer's 2:25 AM
line says the theorem was "recorded with Muse", but before this record
there was no pointer to the source document anywhere in this lab's
STATE.md (grep count 0 for its filename). The landing existed; the pointer
did not. The STATE pointer appended with this record is the first.

A second bookkeeping note, so nobody chases it later: during a service
restart in this lane, one recovered directory listing showed two further
filenames, `PROPER-SUPPORT-DIAGONAL-THEOREM-20261231.md` and
`PROPER-SUPPORT-DIAGONAL-EXTRACT-20261231.md`. Three subsequent verified
reads (a find across all labs, a full docs listing, and a STATE grep)
found no such files anywhere in the tree and no reference to them. They
are treated as a listing artifact of the restart, not as landed files.

## 2. The theorem as found

**Theorem (proper support via diagonal correspondence).** Let X be a
smooth projective connected complex variety of complex dimension d, and
fix 1 ≤ k < d with j = d − k. Let N be a nonzero rational number. Suppose
there is a diagonal identity

    N[Δ_X] = [A] + [B]   in H^{2d}(X × X, ℚ),

where A and B are rational algebraic d-cycles, the support of A is
contained in X × D for a proper closed algebraic subset D of X, and the
support of B is contained in Z × X with dim Z ≤ r. (The same equality in
the rational Chow group CH_d(X × X)_ℚ is a stronger, equally valid
certificate.) For every irreducible component W of B, let S_W be a smooth
projective resolution of the first-projection image of W, with its map
f_W : S_W → X. Assume that for each such W, either j > dim S_W, or the
rational Hodge conjecture holds in codimension j for S_W. Then every
rational Hodge homology class c in H_{2k}(X, ℚ) comes from
H_{2k}(T, ℚ) for some proper closed algebraic subset T of X.

The hypotheses, enumerated:

- **(H1-decomp)** The diagonal decomposition above exists for X, with
  first-factor support bound r. This is a hypothesis on the host, not a
  conclusion: the document supplies no host-specific certificate.
- **(H2-source)** For each B-component, the codimension-j rational Hodge
  conjecture on the auxiliary source S_W, needed only when
  j ≤ dim S_W.
- The ambient classical machinery the proof uses by name: Poincaré
  duality, the projection formula for correspondences, strict transforms
  under resolution of singularities, and compatibility of cycle classes
  with products and proper pushforward.

**What "qualifying varieties" means.** The document's dimension-only
discharge of (H2-source) is the content of its step (4): the rational
Hodge conjecture on a smooth projective s-fold is classical in
codimensions 0, 1, s−1 and s (codimension 1 is the Lefschetz (1,1)
theorem; codimension s−1 follows from it by hard Lefschetz). Hence
(H2-source) is free of conjectural input whenever j > s, or j = 1, or
j ≥ r−1 (given 1 ≤ j ≤ d−1), and in particular **whenever r ≤ 3 every
interior degree j is covered with no conjectural Hodge statement on any
source**. A "qualifying variety" in the relayed report's sense is
therefore a smooth projective X admitting the decomposition with
r ≤ 3. By the classical Bloch–Srinivas theorem (Bloch–Srinivas, Amer.
J. Math. 105 (1983), 1235–1253, cited in the document), such a
decomposition exists whenever CH_0(X) is supported on a closed algebraic
subset of dimension ≤ r, so the qualifying class is equivalently: X
whose CH_0 is supported in dimension at most three. The document also
records an independently sufficient generic-fibre certificate (N times
the generic point of X_{ℂ(X)} lying in the image of CH_0 of a
correspondingly bounded Z, spread out and localized; a finite-extension
version holds after a norm pushforward).

**Proof structure (four steps, complete at the classical level).**
(1) Each A-component factors, via a strict transform and the projection
formula, through its second-projection image inside D, hence through D
itself; no Hodge input is used, and the degree count 2j − 2(d−s) =
2(s−k) makes the contribution vanish when the resolved image has
dimension s < k. (2) Each B-component factors through its source S_W;
the pulled-back class f_W^*α is Hodge of type (j,j), vanishes when
j > dim S_W, and otherwise is represented by an algebraic cycle exactly
under (H2-source); the representing cycle's support is proper in X
because j ≥ 1. (3) Summing over components and dividing by N gives c as
a pushforward from T = D together with the finitely many supports from
step (2), a finite union, proper because X is connected, hence
irreducible. (4) The classical codimension cases above discharge
(H2-source) in the stated ranges.

**What the document itself says it does not do.** Its status line reads
"classical partial theorem, NOT a Lean proof, NOT universal closure",
and its Nonclosure section states: it is "a new sufficient
certificate/range for the proper-support theorem, not a proof of the
universal Hodge conjecture, not an algebraic join seed for Fermat-114,
and not a new frontier discharge. Missing for general X: a geometric
certificate of this type or another proper-support construction under
the full H1 hypotheses. No Lean code or kernel qualification is
claimed. … host-specific certificate not yet supplied." It also states
explicitly that it "does not assert such a support for the actual
Fermat-114 carrier or transferred half-defect host", and it records a
falsification precheck: a nonzero H^{p,0}(X) for some p > r is
impossible under the diagonal certificate, so a nonzero holomorphic top
form with d > r excludes this route — "useful to avoid attempting
low-dimensional CH_0 support on many Calabi-Yau/Fermat hosts."

## 3. Independent verification performed by this lane

The document contains no numerical certificate, matrix, or finite data
set; its content is a classical proof. The only exactly checkable finite
content is the combinatorial skeleton of steps (1) and (4): the degree
identity and the codimension-coverage ranges. That skeleton was
recomputed independently, by an exact integer script written for this
lane (sha256 `93e72f7f83772ee059f457702692c956d93e79cc17bdd7fe4e1c82bc4bf8ac51`),
run on prod3 (invocation `5dfe0d7d7641fd8f2c415364683c4589`, rc 0) and on
vm1 (invocation `406a69ee79cd18abe06781297366825f`, rc 0), with
byte-identical output on the two nodes:

- The degree identity 2j − 2(d−s) = 2(s−k) under j = d − k: 73,750
  exact checks over d ≤ 60, all k, all s — zero failures.
- Coverage for r ≤ 3: 7,800 checks (every r ≤ 3, every component
  dimension s ≤ r, every d ≤ 40, every interior j) — every case is
  decided by dimension alone (j > s or j ∈ {0, 1, s−1, s}), zero
  failures. The document's headline range is arithmetically correct.
- Coverage for general r at j = 1 or j ≥ r−1: 3,175 checks over
  r ≤ 12 — zero failures.
- Sharpness: at r = 4 the dimension-only argument has exactly one
  undecided shape in range, (s, j) = (4, 2). So r ≤ 3 is the exact
  threshold of the dimension-only discharge, and the first genuinely
  conjectural case is codimension 2 on a four-dimensional source —
  precisely where the document's hypothesis (H2-source) takes over.

Verdict on this part: **CONFIRMED** — the finite skeleton of the proof
is exactly as stated, including where it stops. Everything above that
skeleton (the correspondence calculus, the strict-transform step, the
Bloch–Srinivas input, the classical codimension cases) is standard
published algebraic geometry invoked by name; its correctness as a
paper proof is recorded as a **PEER CLAIM** resting on those named
inputs, not as a machine-checked result. No part of the document was
found to be misstated.

## 4. Scope check against what leaf 92 actually needs

Leaf 92's placeholder is the universal proposition H1 of reduction
`wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1`, quantified over every smooth
projective variety in the reduction's scope (assembly record
`docs/LEAF92-SUBMISSION-ASSEMBLY-20261231.md` §9). Obligation (b) is "a
universal proper-support theorem, carrying the seed-level construction
to the arbitrary smooth projective varieties that the universal
proposition ranges over." The companion equivalence
(`docs/R3-LEAF92-PROPER-SUPPORT-EQUIVALENCE-20261230.md`, Dec 30, 2026)
fixes the exact classical content needed: for fixed admissible H1 data,
the all-accuracy conclusion holds if and only if there is a proper
closed algebraic Z ⊊ X and a class in H_{2k}(Z, ℚ) whose image has
nonzero η-period — under the intended classical comparisons (shell
singular chains computing ordinary rational homology, periods as de
Rham pairings, and the shell's SmoothProj/HolLiftInto constructions
matching their classical counterparts), which that document states
explicitly are not claimed to be formalized.

Against that need, the extracted theorem delivers the following. On a
qualifying host (r ≤ 3), it proves the stronger statement that *every*
rational Hodge class in H_{2k}(X, ℚ), in *every* interior degree, comes
from a proper closed T. H1's cycle c is algebraic, hence a rational
Hodge class, and η(c) > 0 is among H1's hypotheses, so on qualifying
hosts the proper-support input to the equivalence is supplied in full,
at the classical level. That is a genuine, correctly scoped partial
discharge of obligation (b). It is not the universal theorem, for four
named reasons:

- **GAP-PS-1 (host scope).** The universal proposition ranges over all
  smooth projective X. The theorem covers all interior degrees only for
  X admitting the decomposition with r ≤ 3. By the document's own
  falsification precheck, any X with H^{p,0}(X) ≠ 0 for some p > 3 is
  excluded — in particular Calabi–Yau-type hosts of dimension ≥ 4 —
  and the document expressly does not assert the certificate for the
  Fermat-114 carrier or the transferred half-defect host, the hosts the
  R3 chain actually runs on. For those hosts obligation (b) remains
  exactly as open as before this document.
- **GAP-PS-2 (degree scope at r ≥ 4).** On a host whose best
  decomposition has r ≥ 4, interior degrees 2 ≤ j ≤ r−2 are covered
  only under hypothesis (H2-source): the rational Hodge conjecture in
  codimension j on the auxiliary sources S_W. That is a genuine case of
  the same conjecture family, in lower dimension on auxiliary
  varieties — a conditional reduction, not a discharge.
- **GAP-PS-3 (no host certificate supplied).** Even inside the
  qualifying class, the theorem is an implication whose antecedent is a
  geometric certificate. No specific host in the R3 chain has been
  supplied with one (the document: "host-specific certificate not yet
  supplied"). Until a host's CH_0-support bound (or the generic-fibre
  criterion) is actually certified, the theorem fires for no concrete
  instance.
- **GAP-PS-4 (classical level only; the formal port is untouched).**
  The theorem is a classical statement about classical homology. The
  desk's H1 is a formal statement in the shell formalism, and the
  bridge is exactly the comparison package the Dec-30 equivalence lists
  as assumed and unformalized. The source document itself closes with:
  "This statement does not identify the desk's formal singular homology
  with the classical theory, and we leave that formal port and
  universal leaf open." GAP-PS-4 therefore also bounds obligation (c):
  the formalized implication cannot be assembled from this document
  alone, even on qualifying hosts, until the comparisons are formalized
  or the theorem is re-proved inside the shell.

## 5. Per-part verdicts

| Part of the claim | Verdict |
|---|---|
| A landed theorem document exists in the tree | CONFIRMED (§1; sha in header) |
| Statement and hypotheses as relayed ("conditional, all interior degrees, qualifying varieties") | CONFIRMED as an accurate summary of the document, with "qualifying" = diagonal decomposition with r ≤ 3, equivalently CH_0 supported in dimension ≤ 3 |
| Degree identity and codimension-coverage ranges (steps 1 and 4) | CONFIRMED by independent exact recomputation on prod3 and vm1 (§3) |
| The classical proof itself (correspondence steps, Bloch–Srinivas input, Lefschetz (1,1) / hard Lefschetz cases) | PEER CLAIM — complete on its face, resting on the named published inputs; not machine-checked |
| Discharge of obligation (b) on qualifying hosts, classical level | CONFIRMED as the document's content, conditional on (H1-decomp) holding for the host and on the Dec-30 comparison package |
| Discharge of obligation (b) as the *universal* theorem leaf 92 needs | GAP — GAP-PS-1 through GAP-PS-4 above; the universal proper-support theorem remains OPEN |
| Any bearing on obligations (a) or (c) | None claimed by the document, and none found: it is not a join seed, and it supplies no formalized implication |

## 6. Bottom line for leaf 92

Obligation (b) has moved from "no theorem" to "a verified-skeleton
conditional classical theorem covering all interior degrees exactly on
the r ≤ 3 host class, with the boundary of that class sharply
identified (the first conjectural case is codimension 2 on a
four-dimensional source)". The universal proper-support theorem — over
arbitrary smooth projective hosts, including the Fermat-114 carrier and
the transferred half-defect host — remains open, as do the per-host
certificates and the formal port. Nothing in this record promotes the
peer theorem beyond what its own document claims.
