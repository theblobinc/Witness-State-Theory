# Proper-support residue — completion record (Dec 31, 2026)

Work identity: `hodge-prop-support-residue-20261231`. This record restates the
proper-support residue exactly as it stands after U15, U16 and the F114
degree-free cylinder-split review, adds a cross-node exact probe receipt, and
records the typed outcome for the cheapest remaining open point. No finite
check in this record is presented as the universal theorem. Leaf 92 and
obligation (b)'s universal form remain OPEN.

Sources (in-tree, verified by read):
- `docs/U16-PROPER-SUPPORT-HYPOTHESES-20261231.md` (§§2–5 and summary table §7)
- `docs/U15-DIAGONAL-DISCHARGE-20261231.md` (§§0–6, esp. Part 1 and §6)
- `docs/REVIEW-F114-DEGREE-FREE-CYLINDER-SPLIT-20261231.md` (§§C–D)

## 1. The residue, restated

### GAP-PS-1 (host scope) — NARROWED
Named hosts are determined by the falsification precheck:
- Fermat-114 eightfold: excluded at every r < 8, since
  h^{8,0} = 5,970,054,457,290 ≠ 0.
- Degree-114 fourfold in P^5 and Fermat sextic fourfold: excluded at r ≤ 3.
- Non-existence of an r ≤ 3 full-diagonal certificate for the degree-114
  fourfold is proved in-tree.
Remaining content: the universal quantifier itself, plus the named unsupplied
projector-form variant N·E = A + B for the fourfold.

### GAP-PS-2 (degree scope at r ≥ 4) — NARROWED
After the classical Lefschetz reduction, the residue is exactly algebraicity
of primitive (j,j) classes. The first case (s,j) = (4,2) is equivalent to
primitive (2,2) algebraicity on a smooth projective fourfold — a case of the
Hodge conjecture itself. Latent while no chain host carries a decomposition
at r ≥ 4.

### GAP-PS-3 (host certificates) — sole-blocker host class: quotient threefolds
- Host Ũ_{α1} (α1 = (1,25,43,57,102)): DISCHARGED at r = 2 (U15).
- Host U_(39,63,68,80,92) (join character b): covered at existence level
  r = 2 by the F114 review, for both join quotient resolutions. U15 §6's
  OBSTRUCTED verdict for this host is superseded at paper level.
- Cheapest remaining open point: the bridge quotient Ũ_(39,57,63,80,103).
  It is precheck-clean (see §2), and the F114 review states explicitly
  (REVIEW §D, and the upstream document it reviews, §1) that the r = 2
  certificate is NOT supplied for the bridge character — no domination
  input exists for it. Missing input, named in U15 §6: a dominant rational
  map to the quotient (or a resolution) from Z × P^1 with dim Z ≤ 2, or any
  explicit CH_0-support bound of dimension ≤ 2.

### GAP-PS-4 (formal port) — DISCHARGED as a specification
Discharged as a specification in U16 §5; the port itself is obligation
(c) / L20 work and remains unattempted there.

## 2. Probe protocol and cross-node verdicts

Driver: independent stdlib-only exact driver `psr_driver.py`
(sha256 ef3b683debf04508379db916763dffa056b90e8af1e4025e71a532c7d016b17f),
staged on the recurrence share under `prop-support-residue-20261231/` and run
detached on prod3 (tbi-production-3) and vm1 — never on prod4. The first
pass's attempted launches (tags psr-prod3 / psr-vm1) were verified by effect
to have left no output files anywhere on the recurrence share; they never
executed, and the probes were run in this pass. A first detached attempt in
this pass also exited without output (empty stdout/stderr on both nodes);
the relaunch under a new session (setsid, unbuffered) produced the receipts
below.

The driver computes:
(a) h^{dim,0} monomial counts for the four named Fermat hosts by two
independent methods — bounded-composition DP and inclusion–exclusion;
(b) K_v-invariant H^{3,0} counts for the characters α1 = (1,25,43,57,102),
A = (51,21,86,14,56), join-b = (39,63,68,80,92), bridge = (39,57,63,80,103),
by the (s,t)-residue parametrization of U15 Part 1 (residues
e_i = (s + t·v_i) mod 114, e_i ≤ 112, sum e_i = 109);
(c) a degree-222 (2,1)-profile extension of the same invariant count
(sum e_i = 222);
(d) controls: C(113,4), C(113,5), and the s-only degree-110 control.

Results (both nodes; outputs byte-identical, sha256
c22cdfda22291007437fa9f7a4d986245f0e7b192dc8a8d0e48a966d8597fbd4, matching the
local reference run of the same driver):
- Host counts, DP = inclusion–exclusion in all four cases: eightfold
  (P^9, deg 104) 5,970,054,457,290; fourfold (P^5, deg 108) 140,364,532;
  threefold (P^4, deg 109) 6,438,740; Fermat sextic fourfold 1. All agree
  exactly with the tree records.
- Invariant H^{3,0} count = 0 for all four characters, including the bridge
  character (39,57,63,80,103): the bridge quotient is precheck-clean at
  r = 2, confirming U15 Part 1.
- Degree-222 invariant counts: α1 = 48, A = 46, join-b = 46, bridge = 52.
- All four characters have order 114.
- Controls exact: C(113,4) = 6,438,740; C(113,5) = 140,364,532; s-only
  degree-110 control = 1.

Receipts on the recurrence share, folder `prop-support-residue-20261231/`:
`psr_driver.py`, `out-prod3.json`, `out-vm1.json`, `err-prod3.txt`,
`err-vm1.txt`, `pid-prod3.txt`, `pid-vm1.txt`.

## 3. Tree-wide search for a bridge domination / CH_0-support input

Searched the Hodge tree's `docs/` and `witnesses/` for the bridge character
tuple (39,57,63,80,103) under its namings (bridge character, F07's control A,
U13's Q_a) and for domination / cylinder / ruled-source records for it.
Findings:
- Every occurrence of the tuple outside U15 and the F114 review is a
  character listing or finite check for a different purpose (F07 quotient
  lattice normalization, the Fermat-114 bridge/CM/Fano documents, U13's
  finite checks) — none supplies a dominant rational map, a ruled source, a
  covering family, or a CH_0-support bound for the bridge quotient.
- The two records that address supply directly both state the absence:
  U15 §6 ("No ruled source, cylinder, covering family, or any CH_0-support
  input for this quotient exists in-tree") and the F114 review §D ("NOT
  supplied for the bridge character (39,57,63,80,103) — no domination input
  exists for it").
Conclusion: no domination / CH_0-support input for the bridge character
exists in the Hodge tree under any naming.

## 4. Typed outcome

- The r = 2 Bloch–Srinivas pattern does NOT extend to the bridge quotient
  Ũ_(39,57,63,80,103) by any in-tree input. The obstruction is a named
  absence — no domination / CH_0-support datum — not a failed computation:
  the host is precheck-clean (invariant H^{3,0} count 0, cross-node receipt
  in §2), so the missing witness is exactly the geometric input named in
  U15 §6. Typed: **OBSTRUCTED at GAP-PS-3, bridge host**, missing witness =
  dominant rational map from Z × P^1 (dim Z ≤ 2) to the quotient (or a
  resolution), or an explicit CH_0-support bound of dimension ≤ 2.
- Also recorded, unchanged: GAP-PS-1's projector-form variant
  N·E = A + B for the degree-114 fourfold remains named and unsupplied, and
  GAP-PS-2's residue is primitive (2,2) algebraicity on a smooth projective
  fourfold — a Hodge-conjecture case, latent at present.
- GAP-PS-4 stands discharged as a specification only; the formal port is
  obligation (c) / L20 work.
- Leaf 92 and the universal form of obligation (b) remain OPEN. Nothing in
  this record is a proof of, or evidence presented as, the universal
  proper-support theorem.
