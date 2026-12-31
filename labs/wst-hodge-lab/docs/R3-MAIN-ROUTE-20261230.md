# R3 main route — Hodge lab research priority (Dec 30, 2026)

## Decision

Hugh Armstrong, Dec 30, 2026, 4:55 PM America/Whitehorse (main chat, options
widget widget-efb66c1bec8e plus confirming message): **"Adopt R3 as the main
Hodge research route."**

This record enacts that decision in the lab tree. The Hodge cron body
(job `wst-hodge-lab`) was updated the same day with a binding
"R3 MAIN ROUTE" section prepended (body content_sha256 after update:
7199f36b1a7cc6a6b5d63902c82bc9239190f6932ded317ee5a7de6b428890c5;
schedule unchanged — interval 5m, America/Whitehorse, enabled).

## What R3 is

The Open Math Agents `wp-hodge-conjecture` tree (imported HEAD `5a5887fc`)
carries three alternative reduction routes to the root statement. The
frontier at that HEAD is 442 nodes with 92 open leaves — R1 26 / R2 38 /
R3 28 — and the root remains open (canonical ledger:
`labs/wst-lefttosolve-lab/challenges/hodge/REMAINING-20261230.md`).

R3 is the finite-rational-linear-system obstruction route: establish
failure of exactness in finite rational linear systems at arbitrary
accuracy with uniform polynomial bounds. Its core is **R3.H2
(period-duality)**. The R3 cheapest-path leaf is
`…R3.H2.R3.H1.R1.H1.R1.H1` — finite-system exactness, class (ii) genuine
geometric content. WCAS avenue context: HODGE-JACOBIAN-MEMBERSHIP, and the
R3.H2 period-duality motif relation recorded in the L2S signature note
(`labs/wst-arithmetic-synthesis-lab/recursive-state/crosslab-evidence/wcas-crosslab-20261230-l2s-signatures.md`).

## What main-route priority means operationally

- Each Hodge run's "advance the highest open item" step targets an exact
  open R3 hypothesis FIRST: the R3.H2 core and its descendant leaves, in
  the order of the REMAINING-20261230 ledger.
- Per item, the run produces one of: a proof, a verified partial result, a
  counterexample, or a precise obstruction — recorded with receipts.
- R3 progress, verdicts, and frontier changes are recorded in this file's
  lab records (STATE.md and run receipts) as they land.

## Supporting lanes (continue — R3 is the main route, not the only route)

- Standing obligations: formal Lean purity, Chow-to-Betti cycle-class map,
  residue-cohomology correspondence, formal rational descent, formal
  geometric spanning.
- The scroll / pairing verification lane (including the pairing finish and
  the FU43 effect-verification queue under its original ids).
- Associate-frontier items: the signed-cancellation degree law
  (HODGE-SIGNED-CANCELLATION / HODGE-LIAISON-PEEL) and
  HODGE-LEAN-UNCONDITIONAL.
- Corpus readback, the upstream watch (formal-research + rationalhodge),
  and tree currency.

## Honesty caveat

Finite examples or larger searches do NOT establish R3's universal
existence assertion and must never be labelled as doing so. Computational
evidence is never labelled proof; the root Hodge statement remains open.

## Cross-lab notification

WCAS was notified the same day via coordination.handoff, work_id
`wcas-hodge-r3-main-route-20261230`, so its Hodge avenues reprioritize
toward R3.H2 / finite-system signature matching.

— Record landed Dec 30, 2026 by the main-chat subagent lane, sha-verified
on read-back. All of Us's own output is MIT, completely free.

**Handoff status (Dec 30, 2026):** the WCAS handoff under work_id `wcas-hodge-r3-main-route-20261230` was attempted twice the same day; both attempts returned empty responses from the coordination lane and no recording could be confirmed in the truncated sync/history previews. Status: QUEUED under that work_id (never re-minted). WCAS can pick the decision up from this tree record.

## Frontier work — run 2026-12-30 4:58 PM America/Whitehorse (cron wst-hodge-lab)

- First R3 item worked under main-route priority: cheapest-path leaf
  `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1` (leaf 92, class (ii),
  finite-system exactness).
- Verified partial result (statement integrity): the parent reduction
  `reductions/wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.lean` is present in
  BOTH imported copies (lean/imported/open-math-agents/ and
  upstream/open-math-agents/), byte-identical, 12,618 bytes, sha256
  10645925cbe00c8bcfe0667c5627d7f208ffde6febab72e35edfe868c994f1fc,
  containing `def H1`, `OffDiagonalTest` and `simplexPeriod` — the ledger's
  extracted H1 statement matches the imported source.
- Precise obstruction (typed outcome, not a proof attempt): H1 quantifies
  over ALL smooth projective X, cycles c, and pure-type test forms; its
  conclusion is the non-existence of a rational matrix A reproducing the
  L-values of simplex periods from finitely many period data, under
  hypotheses (off-diagonal annihilation, rational periods on all test
  cycles, positivity on c, vanishing on all lower-dimensional smooth
  subvarieties) that encode period-duality itself. Discharging it requires
  the R3.H2 period-duality core, not finite computation: no finite example
  or search can establish this universal assertion (honesty rule). Status:
  OPEN, obstruction named = R3.H2 period-duality. Next R3 step: state the
  period-duality core as a standalone exact hypothesis and test it against
  the lab's verified sextic period data (finite evidence only, never
  labelled proof).
- Upstream watch this run: formal-research HEAD f754de19ebc834293e01751b6f713ae862372244
  (unchanged); rationalhodge HEAD 7c99f3271a8a3dae45af507dd55a696fa7d9be26
  (unchanged from the Dec 30 late snapshot in memory; the Dec30f intake
  target 2c1727cd is superseded upstream — intake diff for 2c1727cd..7c99f327
  remains owed by the intake lane, recorded here, not fabricated).

## Handoff status — CORRECTED (Dec 30, 2026, 5:21 PM America/Whitehorse)

The QUEUED status recorded above is SUPERSEDED. Hugh directed a fix on Dec 30, 2026, 5:09 PM. Findings: the original two handoff attempts, and two re-post attempts in the same call shape (project_key + work_id + subject), were rejected by the coordination server — the client surfaced this as empty responses and as "operation was not replayed", a masked server error; a control attempt with a fresh work_id in the same shape failed identically, proving the failure was the call shape, not this work_id. The handoff was therefore NOT recorded by those attempts. Re-posted Dec 30, 2026, 5:21 PM in the topic+summary shape the lab crons use successfully, under the same work_id wcas-hodge-r3-main-route-20261230 (named in the summary text): RECORDED, coordination event_id 225691, event_uuid 7c5b790d-0be2-49f6-9541-66e3dbed56ff, recorded_at 2026-12-31T00:21:05Z, topic wst-arithmetic-synthesis-lab; a continuation handoff carrying the frontier state, honesty rule, and WCAS avenue context (part 1 hit the server summary cap) was also recorded (recorded: true, same topic, minutes later). WCAS reads this topic via coordination.sync each run.

**Frontier note (Dec 30, 2026, later):** the R3.H2 period-duality core is now stated standalone and exactly, with the full cheapest-path chain to leaf 92 (each level's file, line anchors, and sibling-hypothesis caveat) and the finite-evidence test outcome (NOT DECIDABLE from available data — the core's finite instance is not expressible in the lab's residue-model data; the precise obstruction and the chain-level bridge that would be needed are recorded), in `docs/R3-H2-PERIOD-DUALITY-CORE-20261230.md` (16,603 B, sha256 edb5726f330f85e9af5d7fb814624b5a356567bf6e2853562f98111a38564f1d). The core and leaf 92 remain OPEN.


## Leaf-92 re-scope (Dec 31, 2026 — work_id leaf92-rescope-20261231)

Amendment 2 to the Fermat-114 bridge obligation (docs/FERMAT-114-BRIDGE-AMENDMENT-2-20261231.md) records that step 1 is DISCHARGED at the profile/Betti level (iii): the Pham seed test answered the gamma-lambda span question YES, with witness profile(c_O) pairing to -72 gamma against z_lambda for all three exceptional orbits and quotient coefficient -81 gamma/5. Step 2 is restated as the explicit realization obligation: exhibit an algebraic cycle on X^4_114 whose signed profile equals profile(c_O) (or a named nonzero multiple / Galois conjugate with the stated z_lambda-component), under acceptance checks A1-A4 in Amendment 2. Three realization lanes are attacking it (join construction, carrier reconstruction, literature identification). Leaf 92, R3.H2, and the root remain OPEN; nothing at level (iv).

## Dec 31, 2026 — shared node R3.H2.R1.H3 attacked (work_id `lts-r3h2-r1h3-shared-node-20261231`)

The dominant shared obstruction on this route — hypothesis H3 of
reduction R3.H2.R1, sitting on 22 of the 28 R3 leaf chains — now has a
full record at `docs/R3H2-R1H3-SHARED-NODE-20261231.md`: the exact
statement verbatim, its three upstream reductions (R1/R2/R3, all by
@William7743), the decomposition into finite gate arithmetic (draft
`lean/drafts/H3GateMargin.lean`, fleet-compiled, standard axioms) and
the named remaining datum — a smooth projective 4-fold in the Segre
ninth power of the Fermat cubic with its (2,2)-lattice and support
filtration (reduction R2's H1 at t = 2; queue item Q7's missing
datum). The 22-of-28 count was independently recounted cross-node.
