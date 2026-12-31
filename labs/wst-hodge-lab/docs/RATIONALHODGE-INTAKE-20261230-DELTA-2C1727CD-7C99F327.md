# rationalhodge intake — delta 2c1727cd → 7c99f327 (Dec 30, 2026)

Upstream watch, Hodge lab. This record discharges the intake diff
owed since Hodge run 1658: the tree's Dec30f intake target was
rationalhodge HEAD `2c1727cd7ccd7d247d30966a431c9a1e7ee8942a`; the
current upstream HEAD is `7c99f3271a8a3dae45af507dd55a696fa7d9be26`
(re-verified by `git ls-remote` from prod3 this run; HEAD and
refs/heads/main agree). Method: fresh read-only clone
(`--filter=blob:none --no-checkout`) into a scratch area on prod3;
nothing pushed, no contact. Upstream material is Patrick Kelava's;
it is staged as reading/intake material with provenance, never as
the lab's own work, and every claim below is a LEAD until verified
by our recomputation or fleet-Lean qualification.

## The delta

8 commits, all on main, in order:

1. `430114c` — "Close OMA Wave-1 leaf R2.H3.R2.H1 +
   signed-cancellation liaison degree descent (Lean 4 110/110,
   47/47 Argon-10, 4/4 cluster)" — the substantive commit (below).
2. `2e58979` — sync, +174 new / ~11 updated.
3. `8d5f449` — sync, +14 new / ~7 updated.
4. `8f539e8` — sync, +7 new / ~6 updated.
5. `9769f36` — sync, +6 new / ~1 updated.
6. `fe9d1d8` — sync, +11 new / ~2 updated.
7. `84740f7` — sync, +11 new / ~0 updated.
8. `7c99f32` — sync, +11 new / ~0 updated.

Totals (`git diff --shortstat 2c1727cd 7c99f327`): **258 files
changed, 241 added / 17 modified, 102,032 insertions, 432
deletions.**

## What bears on the Hodge frontier

**(a) A claimed proof of OMA leaf R2.H3.R2.H1 (commit 430114c).**
New file `oma_proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean`
(81,012 B, 1,551 lines), containing at line 1353
`theorem OMA.solution : OMA.R_wp_hodge_conjecture_R2_H3_R2.H1 := by`
with zero occurrences of `sorry` in the file (grep-verified on the
staged copy). Upstream's commit message claims the leaf closed
with full cluster verification. Status here: **LEAD, unverified** —
the file is written against upstream's own module layout, has not
been compiled in our tree or against our imported OMA statements,
and the node name `R2.H3.R2.H1` does **not** occur in our
REMAINING-20261230 ledger (grep count 0 this run), so its position
against our 92-leaf frontier at OMA HEAD `5a5887fc` is unconfirmed:
it may be a leaf of a newer OMA revision or an internal node in
ours. Qualification path (not run here): compile the file against
the imported statements in our layout, then audit axioms.

**(b) Signed-cancellation liaison degree descent (commit 430114c).**
New: `SignedLiaisonCancellationAndDiscriminantDescentBridge.lean`
(10,650 B; a second copy under `argon10_neural_manifold/lean/`),
`signed_liaison_descent.py` (22,405 B), plus cluster lab scripts
and reports. The bridge's header claims five formal theorems
attacking the signed-cancellation degree law directly, including:
exact quartic-fourfold liaison discriminant invariance
(`4⟨S′,S′⟩ − (d_S′)² = 4⟨S,S⟩ − d_S²` across complete-intersection
links); greedy residual liaison strictly descending to a minimal
Rao floor; **a √|Δ| degree lower bound, stated by upstream as
refuting any Δ-independent universal degree floor across
minimal-liaison classes**; and a canonical discriminant ladder
CI K3 Δ=0, ℙ²/linked cubic Δ=27, Q₂ Δ=36, S(1,2) Δ=51, S(2,2) Δ=64.
The header claims zero sorry / sorryAx / native_decide. Status:
**LEADs, unverified.** Two bearings to flag: (i) the √|Δ|
lower-bound claim cuts directly against the bounded-floor
hypothesis of associate-frontier Item 1 (HODGE-SIGNED-CANCELLATION)
— if it verifies, the floor half of that hypothesis is refuted as
stated; (ii) the ladder values 27/36/51/64 are exactly the Hodge
lab's discriminant anchors (the WCAS half-of-d probe set), so the
ladder is checkable against our own verified scroll data
(S(2,2): Δ=64 side already reproduced exactly in our tree).
Verification is the Hodge cron's / WCAS's lane via handoff, not
done in this intake.

**(c) Gorenstein biliaison + LLL Δ-descent (sync commits).**
New: `GorensteinBiliaisonAndHodgeLatticeLLLBridge.lean`
(14,582 B), `gorenstein_lll_descent.py` (33,974 B), cluster lab +
atlas. This is the Track A direction (Gorenstein biliaison
Δ-descent + LLL) already live in the lab's associate-frontier
picture. **LEAD** material for that track.

**(d) Hassett rank-2 bridge (sync commits).**
New: `Rank2HassettQuantizationAndModuliHopSeamBridge.lean`
(18,887 B). Bears on the Hassett / rank-2 non-K3 locus line (the
surviving obstruction region; WCAS HODGE avenues context).
**LEAD.**

**(e) OMAReductions/ — 29 added files.** Upstream's flat-named
copies of OMA reduction modules: the R2 route files and the
R3.H2.R1 subtree files (e.g. `R_wp_hodge_conjecture_R3.lean`,
`R_wp_hodge_conjecture_R3_H2_R1.lean` and descendants). These
duplicate, under Patrick's naming, reductions the lab already
holds in its OMA import; notably they contain **no R3.H2.R3
(cheapest-path) branch files**. Recorded here; copies not staged
(dedupe — the canonical copies are in
`upstream/open-math-agents/reductions/`).

**(f) The rest** — the bulk of the 241 added files — is upstream's
unrelated tooling syncing through the same repository
(argon10_wasm_dual_sandbox, auto_certs_sigmoid_nn, glove,
argon10_neural_manifold support code, misc Python). No Hodge
frontier bearing; not staged.

## Staged intake

Six frontier-bearing files extracted at `7c99f327` and landed in
`labs/wst-hodge-lab/upstream/rationalhodge-delta-20261230/`,
manifest at
`labs/wst-hodge-lab/upstream/rationalhodge-delta-20261230-MANIFEST.json`
(source path → staged name, bytes, sha256; tree copies
sha-verified against the manifest on landing):

- `oma_proofs/wp-hodge-conjecture.R2.H3.R2.H1.lean` — 81,012 B,
  sha256 `5ecf56f8ea8d72e280e12b0d785f1a6eb55100594436c3fb3a524d3fda714b4b`
- `SignedLiaisonCancellationAndDiscriminantDescentBridge.lean` —
  10,650 B, sha256 `0ef42c89c2c69351c5c5949543c1bf9b328e975477c87da495e65442c3fcfd7a`
- `signed_liaison_descent.py` — 22,405 B,
  sha256 `f6deec86ff424089a2b5e594089728b936d22af71745599a332bdf1d9ab33057`
- `GorensteinBiliaisonAndHodgeLatticeLLLBridge.lean` — 14,582 B,
  sha256 `50eaee3a397908c55f2df3be9086d49d8842441ce404f6101b3cd8bedea9b298`
- `gorenstein_lll_descent.py` — 33,974 B,
  sha256 `2e7146b3cf9b680d11f8bd8cf876cac10ac8116091a69878bdc2d7a35eb46fe8`
- `Rank2HassettQuantizationAndModuliHopSeamBridge.lean` —
  18,887 B, sha256 `f6f5fd0c5839c982f65b6cf656af7ff4ce007c01336dd409516a8229d2dea594`

## Verdict

The delta is **not empty and does bear on the frontier** — through
the signed-cancellation package (b) most sharply, the claimed leaf
proof (a), and the biliaison/Hassett bridges (c, d). It contains
nothing on the R3 cheapest-path branch (no R3.H2.R3 material), so
the R3 main route's frontier is unchanged by this delta. All
claims extracted above are LEADs pending our verification;
verification work belongs to the Hodge cron's signed-cancellation /
qualification lanes and to WCAS's HODGE avenues, via the normal
handoff surfaces. The Dec30f intake debt recorded in run 1658 is
discharged by this record: the tree's rationalhodge baseline is
now `7c99f3271a8a3dae45af507dd55a696fa7d9be26`.

— Landed Dec 30, 2026, main-chat subagent lane (R3 core work item).
Upstream material remains its author's; our own output is MIT,
completely free.
