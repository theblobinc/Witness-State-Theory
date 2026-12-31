# Left-to-solve proof queue — algebraic reconstruction of Hodge (inventory, Dec 30, 2026)

Orchestration run per Hugh's approval (Dec 30, 2026, ~9:33 AM) of Patrick Kelava's
request: generate the next lefttosolve proofs with the evolving wasm neural network
(the Dec30L Wasm/NTM seam machine), AI-orchestrated, everything verified by our
own exact instruments before it counts.

Sources read this run: tree docs/proof-obligations.md (gates 1–5), docs/FRONTIERS.md
(F1–F3), docs/LTS_HODGE_TWO_LEAF_FRONTIER_20261229.md, docs/OMA_DEC30L_INTAKE.md +
witnesses/oma-dec30l-manifest.json, the claim ledger
(files/corrected-assumptions-for-hodge-collaborators.md, Parts 1–16+), tree STATE
records via the Dec 30 run summaries.

## The lefttosolve root frontier (from LTS doc, Dec 29)

The lefttosolve wiki frontier for wp-hodge-conjecture has exactly TWO open leaves
(openNeeded=2, settled=false):
- L1: wp-hodge-conjecture.R2.H1.R1.H2.R2.H1 — classical resolution-lifting theorem
  (Deligne MHS weight argument; Voisin, *The Hodge conjecture*, Thm 3, Lemmas 5–6).
  Status: classical proof SKETCHED in the LTS doc; NOT formalized, NOT discharged.
  Cheapest deciding test: none computational — this is a formalization task
  (Lean statement + proof against the OMA shell), blocked on the shell's
  uninterpreted primitives (ledger Part 8: HSpace/SmoothProj/Chain are variables).
- L2: wp-hodge-conjecture.R2.H3.R3.H1 — the middle-degree core. Per the Track B
  audit (Dec 30, 2026) the R3.H2.R1.H3.R2.H3 leaf is CONDITIONAL: its own module
  text demands a geometric retraction + all-powers ambient-realization clause.
  Status: OPEN / CONDITIONAL — not closable as stated.
  Cheapest deciding test: none — needs the missing geometric input, not compute.

## Ordered queue of unproven algebraic-reconstruction items (ours)

Q1. **Pairing / Jacobian-membership certificate (FU44)** — identities
    729·P² + 64·det(Hess F) = Σ T_i·∂F/∂x_i (deg T_i = 9) and
    q_j·P = Σ R_ji·∂F/∂x_i (deg R_ji = 5), giving Q(P,P) = 16.
    Status before this run: PEER CLAIM (FU44 committed, audit() computes);
    effect-verification OWED. Cheapest deciding test: run
    src/scroll_membership_certificates.py off prod4 and re-verify both
    identities by independent exact QQ multiplication. → ATTEMPTED THIS RUN. → SETTLED (Dec 30, 2026, FU44 fix lane): BOTH identities VERIFIED independently — annihilator by CRT (37 primes) with a Dixon cross-check, pairing by Dixon lifting (step 625); certificates preserved on the recurrence share. Full record: docs/VERIFY-20261230-FU44.md. Q1 CLOSED.
Q2. **Norm-16 supertrace replay (FU43 leftover)** — `mf_supertrace_check` probe
    never committed by the peer; norm 16 rested on peer receipts.
    → SETTLED (Dec 30, 2026, Hodge exact-computation bundle): the supertrace
    polynomial was recomputed INDEPENDENTLY from the serialized A, B in
    witnesses/scroll-mf-matrices.json (sha e9e3d992…) with our own exact-ℚ
    implementation of str(∂D/∂x0…∂D/∂x5): 461 terms, homogeneous degree 6,
    term-identical to the stored supertrace_P and to the P consumed by the
    FU44 verification; AB = BA = F·I confirmed exactly. With the FU44-verified
    pairing identity, τ(P²)/τ(detHess) = −64/729, hence Q(P,P) = 16 under the
    plane-calibrated normalized pairing. Verdict: REPRODUCED via the FU44
    pairing route, with every link now our own exact computation.
    Full record: docs/VERIFY-20261230-Q2-SUPERTRACE.md. Plane Koszul sign
    calibration κ=+1 remains conditional on the scroll-side comparison.
Q3. **scroll_quartic_certificate.audit() P0** — still returns calibration
    literals instead of computing (peer lane; not discharged by FU44, whose
    own audit() computes). Cheapest test: read committed audit() source —
    already confirmed open. Peer-lane fix.
Q4. **Chow-to-Betti cycle-class map (formal)** — obligations gate 5:
    conditional algebra qualified; geometric instantiation OPEN.
    Cheapest test: none small; Lean formalization programme.
    Finite layer (Dec 30, 2026, main-chat lane): lean/HodgeCycleClass.lean
    landed as a DRAFT and is NOT qualified — fleet compile rc 1.
    Failures: (i) line 36: the =ᶠ[t] step (List.map_congr /
    List.EventuallyEq) names constants that do not exist in the pinned
    Mathlib 56a00585 (verified by a #check probe under a full Mathlib
    import; probe log sha256 7f0b6a2f…); (ii) line 103:
    List.sum_map_sub_nat likewise does not exist in the pinned Mathlib;
    (iii) canonRep_sum is FALSE as stated: for t = [4,1,1,1,1,1] (digits
    in [1,5], length 6), lexLe t (negTuple t) = false, canonRep t =
    [2,5,5,5,5,5], (canonRep t).sum = 27 ≠ 9 = t.sum — verified by #eval
    in the fleet image (probe log sha256 50605e14…); the proof's residual
    goal 6 * 6 - t.sum = t.sum needs a t.sum = 18 hypothesis the statement
    does not carry. Repair requires changing the statement; not done.
    The geometric Chow-to-Betti obligation (gate 5) remains OPEN.
Q5. **Residue-cohomology correspondence (formal)** — gate 1: Pham basis
    certified computationally (2,605 + 1, rank 2,606); actual singular
    cohomology still a draft; integral Pham map / UCT / residue
    normalization unformalized. OPEN.
    Finite layer (Dec 30, 2026, main-chat lane): lean/HodgeResidue.lean
    QUALIFIED at the finite layer — compile rc 0 on the fleet Lean image
    (Lean 4.35.0, Mathlib 56a00585; podman carrier on prod3, image
    sha256:8495e38c…; compile log sha256 edd0ad4f…), tree sha256
    4149f9b4… (landed as-is, no fix cycle). Axiom audit (#print axioms
    in the module): partnerDigit_involutive, partnerFixedMiddle,
    partnerCensusSplit depend on no axioms; partnerSum depends on
    [propext, Quot.sound]; sorryAx 0. What it proves is finite only:
    the partner digit 4−a is an involution with unique fixed tuple
    (2,2,2,2,2,2), the census split, and the digit sum maps s → 24−s.
    The geometric residue-cohomology obligation (gate 1) remains OPEN.
Q6. **Geometric spanning (formal)** — two computational certificates exist;
    formal proof OPEN. Tame-block route: 4/154 blocks kernel-qualified.
    Finite layer (Dec 30, 2026, main-chat lane): lean/HodgeSpanning.lean
    QUALIFIED at the finite layer — compile rc 0 on the fleet Lean image
    (podman carrier on prod3, image sha256:8495e38c…; compile log
    sha256 5d1aa2ed…), final tree sha256 7a0aacb3… after two
    statement-preserving fix cycles against the landed draft
    (sha256 2d4df106…): (1) comment text "+/-1" → "±1" at two sites —
    the /- inside "+/-1" opened a nested block comment and the file
    failed with 'unterminated comment'; (2) three narrow imports added
    (Mathlib.Algebra.GroupWithZero.Basic, Mathlib.Tactic.NormNum,
    Mathlib.Tactic.Ring) for mul_ne_zero / pow_ne_zero / norm_num / ring,
    which Std.Tactic alone does not provide. No statement was changed.
    Axiom audit: traceDigit_pm_one, blockDet1_ne_zero, spanningRankTotal
    depend on no axioms; blockDet2 and blockDet2_at_pm_one on [propext,
    Quot.sound]; blockDet2_ne_zero on [propext, Classical.choice,
    Quot.sound]; sorryAx 0. What it proves is finite only: the 2x2 block
    determinants are 3q² ≠ 0 for q ≠ 0 (1x1 block: q ≠ 0), and the rank
    total 875 * 2 + 1 = 1,751. The geometric spanning obligation
    remains OPEN.
Q7. **Formal Lean purity** — classical proof VERIFIED in tree (Part 27);
    formal Lean proof OUTSTANDING.
Q8. **Formal rational descent** — construction established; formal
    correspondence OPEN (under Q4).
    Finite layer (Dec 30, 2026, main-chat lane): lean/HodgeDescent.lean
    QUALIFIED at the finite layer — compile rc 0 on the fleet Lean image
    (podman carrier on prod3, image sha256:8495e38c…; compile log
    sha256 d451c134…), tree sha256 05a6fa27… (landed as-is, no fix
    cycle). Axiom audit: negDigit_involutive, fixedCount,
    lexSmallerCount, lexGreaterCount, galoisOrbitCount, censusSplit
    depend on no axioms; negSum_preserves depends on [propext,
    Quot.sound]; sorryAx 0. What it proves is finite only: the Galois
    orbit counts for the Fermat sextic census (1 fixed orbit, 875 + 875
    paired orbits, 876 orbits, census total 1,751), by decide/omega.
    The formal rational-descent correspondence remains OPEN (under Q4).
Q9. **Signed-cancellation degree law** (associate Item 1) — HYPOTHESIS.
    Dec30g verdict: descent proved only for an abstract step function;
    liaison peeling monotonicity = NEEDS_GEOMETRIC_STEP. Cheapest probe:
    exact-Q peeler replay on tree signed cycles (gorestein_lll_descent.py,
    Dec30I) vs Miranda–Morrison / OSCAR oracles — QUEUED (main-chat lane).
    NOTE: review #4 cross-term correction (Δ(aP−bS) = 27a² + 64b² +
    8ab) downgrades all Regime A numbers to UNVERIFIED until Gram
    recomputation.
    → REPLAYED (Dec 30, 2026, Hodge exact-computation bundle): our own
    exact-ℤ reimplementation on the tree's signed data. The one-step law
    as stated is REFUTED: on the minimal pair (Z⁺ = plane, deg 1;
    Z⁻ = scroll S(2,2), deg 4) NO single CI residual step (k = 1..6)
    lowers either degree (plane 1 → 3,7,11,15,19,23; scroll → 0 invalid,
    4,8,12,16,20), and the Gorenstein peel of the plane off the scroll
    lowers degree 4 → 3 but RAISES Δ 64 → 99, breaking (Δ, deg)
    lexicographic descent. Degree descent holds exactly in the unwinding
    regime d > 2k (Δ is link-invariant throughout). The spiral
    non-overlap shadow at ν = ⟨P,S⟩ = 0 PASSES (union Δ = 83; peeling
    either component strictly drops Δ). The geometric step remains
    NEEDS_GEOMETRIC_STEP. Full record: docs/VERIFY-20261230-Q9-PEELER.md.
    Regime A numbers: recomputed with the full Gram matrix in
    docs/VERIFY-20261230-REGIMEA-GRAM.md (max 6336 at (8,8)) — the
    review-#4 downgrade is lifted on OUR numbers.
Q10. **OMA leaf queue (HODGE-LEAN-UNCONDITIONAL)** — Dec30K H2/H3 + reduction
    leaves, Dec30J Rank2HassettQuantization bridge, Dec30L WasmNTM bridge:
    all intake DRAFTs with blanket `import Mathlib` in several files;
    qualification = narrowed imports + clean build rc 0 + axiom audit +
    sorryAx 0 via fleet Lean. QUEUED (fleet-Lean lane).
    STATUS Dec 30, 2026 (fleet-Lean qualification run, main-chat lane):
    QUALIFIED — Dec30K reduction leaves + claimed H2/H3, Dec30J, Dec30L,
    Dec30M, Dec30N (WasmNtmAllThreeMacroscopicMultihopStreamBridge) and
    Dec30I all build rc 0 with narrowed imports, axiom audit subset of
    {propext, Classical.choice, Quot.sound}, sorryAx 0. CAVEAT:
    dependency OMAStatements/S_wp_hodge_conjecture compiles but its
    theorem `main` is sorry-carried upstream (sorryAx) — FAILED; the
    qualified leaves provably do not depend on it. Full record:
    docs/FLEET-LEAN-QUALIFICATION-20261230.md.
Q11. **Ramanujan bridge blocker** (Dec30H) — line-105 coefficient-normalization
    goal patched upstream, UNVERIFIED (no compile receipt); 7 downstream
    bridges gated on its qualification. QUEUED with Q10.
Q12. **HODGE-DUAL-JACOBIAN** — dual route to the pairing: construct
    λ : S₁₂ → ℚ (degree-12 analogue of the verified degree-6 restricted
    dual). → SETTLED (Dec 30, 2026): the dual route WON its certificate independently — exact rational λ constructed as the left null vector of A9 (rank 6,187 mod 10007, so (S/J_F)₁₂ is 1-dimensional; Dixon lift, 640 steps, gauge λ(x₀¹²) = 1; λ dense, 6,188/6,188 entries nonzero), annihilation verified exactly on all 12,012 generators, λ(det Hess F) ≠ 0, and 729·λ(P²) + 64·λ(det Hess F) = 0 exactly over ℚ, i.e. Q(P,P) = 16 — agreeing with Q1's primal FU44 route by a disjoint synthesis path. Record: docs/VERIFY-20261230-Q12-DUAL-JACOBIAN.md (sha c32bc87a…); flat λ witness on the share, q12dual-20261230/q12-lambda.json (sha 845775f3…).
Q13. **General Hodge conjecture / H3 millennium core** — OPEN. The OMA master
    reduction (ledger Part 8) takes H3 as a hypothesis; nothing in the
    material discharges it. NEEDS the geometric input, not more compute.
Q14. **F3 orbit-sector generalization** — smallest genuinely unresolved
    generalized-Fermat case; literature screening first. → DECIDING TEST RUN (Dec 30, 2026): screening done (quartic = validation / literature-covered; quintic = smallest genuinely unresolved; corpus holds no retrievable AG literature — recorded gap, lab docs are the screening record). Character-level battery PASSES at d = 5 (400 characters, 100 Galois-orbit sectors of rank 4, checks (i)–(iii) hold at unit orbit scale, all sector Gram det signs +1) and at the d = 4 validation case (141 characters, 71 sectors). Record: docs/VERIFY-20261230-Q14-F3.md (sha 6b26cd6d…). Remaining for the full cycle-level form of (i): the d = 5 projector-block scales q_O from linear-plane Fourier coefficients.

## Verdict vocabulary
PROVED (receipt) / VERIFIED (our exact recomputation) / LEAD-unverified /
NEEDS_HIGHER_DEGREE_RUNG / REFUTED / CONDITIONAL / OPEN.

## Track B audit verdict — H3 leaf R3.H2.R1.H3.R2.H3 (landed Dec 30, 2026)

Documentation completion of the Track B audit completed Dec 30, 2026, 7:53 AM.
This section records the audit's verdict in the queue; the L2 line and Q13
above already carry the short form.

- Leaf: R3.H2.R1.H3.R2.H3 — the H3 leaf under root leaf L2
  (wp-hodge-conjecture.R2.H3.R3.H1, the middle-degree core; queue item Q13).
- Verdict: CONDITIONAL — NOT closable as stated.
- Grounds (all three from the audit):
  1. The leaf's statement demands a geometric retraction plus an all-powers
     ambient-realization clause; no material in tree supplies that geometric
     input.
  2. The module's own header admits the formalization lives in the
     hypotheses — the geometric content is assumed, not proved, in the
     module as written.
  3. Upstream PR #406851 is OPEN / unmerged (head 716dbc13…); the Wave-2
     child was NOT submitted anywhere public.
- The associate's "sole remaining R2 leaf" claim is UNVERIFIED (only
  partially verified). It stays UNVERIFIED until the associate's 62-step
  audit is reconciled against our Dec29c frontier count; do not quote it
  as settled before that reconciliation lands.
- Correction cross-reference: Q1 (pairing / Jacobian-membership
  certificate) is CLOSED — both identities VERIFIED by our own exact
  instruments; full record docs/VERIFY-20261230-FU44.md. Any run record
  still listing "pairing/Jacobian-membership verification" as open is
  stale bookkeeping, superseded by the Q1 entry above.


---

## Pointer (appended 2026-12-30, OMA import wave 2): the definitive what's-left ledger

The complete wp-hodge-conjecture frontier ledger - recomputed mechanically from the
OMA corpus imported into our tree (upstream HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28) -
is canonical at:

`labs/wst-lefttosolve-lab/challenges/hodge/REMAINING-20261230.md`
(164,908 bytes, sha256 1f7163fae31520cadc5771a583943a7c543e7e5139efe8c9ec5059999ae1a2aa)

Headline: 442 nodes, 233 proved in main, closure fixpoint 249, **92 frontier leaves**
(R1 26 / R2 38 / R3 28) - the earlier count of 96 was at HEAD d32ff8e1 (229 proofs);
upstream's 4 new R2 proofs account for the difference exactly. Root NOT closed.
The ledger carries every leaf's full hypothesis statement, a per-leaf classification
(37 genuine geometric / 46 shell analytic-encoding / 9 finite), the usability verdict
(imported set dependency-closed; qualification needs the OMAStatements/OMAReductions
module layout + a smoke compile against our Lean 4.35.0 / Mathlib 56a00585), and the
Q-stack reconciliation (none of our qualified material discharges any leaf).

Companion landings of the same wave (Hodge tree):
- Citations index: `docs/OMA-CITATIONS-20261230.md` + `docs/OMA-CITATIONS-20261230.json`
  (407 Lean files indexed; 294 carry credit headers; all 14 PR-branch files have none).
- Patrick Kelava's unmerged PR-branch files: `upstream/open-math-agents-pr-branches/`
  (14 unique files from PRs #402823 / #405404 / #406851; manifest
  `upstream/open-math-agents-pr-branches-MANIFEST.json`, sha256
  4cd82a65ba68308151d5eb7f7ab514685f2786068825e0c55f4fde1e4418e5a3). They discharge
  no main-tree frontier leaf (see ledger section 6).

- Adjudication of the ChatGPT read-only sitrep (Dec 30, 2026): `docs/REVIEW-20261230-CHATGPT-SITREP-ADJUDICATION.md` - frontier corrected 96 -> 92 leaves (R2 42 -> 38) at imported HEAD 5a5887fc; report recommendations mapped to the standing queue vs proposals for Hugh.

- R3 MAIN ROUTE (Hugh, Dec 30, 2026, 4:55 PM): R3 is now the Hodge lab's main research route — see labs/wst-hodge-lab/docs/R3-MAIN-ROUTE-20261230.md (sha256 a8c3673e39d432584faf1b805c475d7664d0210ff8c25fdf6a74609f6438fef8).
- R3 record update (Dec 30, 2026): R3-MAIN-ROUTE-20261230.md amended with the WCAS handoff status (QUEUED under wcas-hodge-r3-main-route-20261230, two attempts, empty responses, unconfirmed); current doc sha256 8ffcb741fcd8fe9377eea859483bccf82eb5ebfe33de6d98327b459b7a3a621e.
- Dec 30, 2026, 5:21 PM: correction — the WCAS handoff for the R3 decision (work_id wcas-hodge-r3-main-route-20261230) is now CONFIRMED RECORDED (coordination event_id 225691, 2026-12-31T00:21:05Z, topic wst-arithmetic-synthesis-lab, plus a recorded continuation); the earlier QUEUED note reflected a call-shape failure (project_key/work_id shape rejected, masked as 'not replayed'), fixed by re-posting in the crons' topic+summary shape at Hugh's direction.


---

**Dated correction — Dec 31, 2026 (work_id hodge-l1-bookkeeping-20261231): L1 is DISCHARGED UPSTREAM and is no longer carried as open.** L1 is the node `wp-hodge-conjecture.R2.H1.R1.H2.R2.H1` (the classical resolution-lifting leaf). Discharge evidence, verified by effect on Dec 31, 2026: the proof file `proofs/wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.lean` is present in upstream main and in our imported tree copy at `lean/imported/open-math-agents/proofs/wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.lean` — 42,932 lines (wc-verified), sha256 5b1be2f692cb93455632a4595b87f40fc023254b4fbf1f793a63749de1d08002, zero occurrences of `sorry`, and its closing theorem at line 42,931 is `theorem OMA.solution : OMA.R_wp_hodge_conjecture_R2_H1_R1_H2_R2.H1`. The file header states it proves H1 of #327251 and credits adaptations to @scipher888, @zxcipo753 and @William7743; our side report (`files/OUR-SIDE-REPORT-20261230.md`, Hodge goal workspace) records the discharge as @William7743's, and he is credited by handle here accordingly. Status in our books: CLOSED-CLASSICAL — closed in upstream main and counted proved by the desk (THEOREM-INVENTORY-20261230.md section 5); it has NOT been kernel-verified by us, so it stays in the qualification campaign's scope as already-written mathematics awaiting our verification, not as an open leaf. Count effect: NONE on the 92-leaf frontier (R1 26 / R2 38 / R3 28). Arithmetic: L1 was never inside that count — the 92 are the open leaves of the imported tree at HEAD 5a5887fc, and `wp-hodge-conjecture.R2.H1.R1.H2.R2.H1` does not appear in the leaf ledger (THEOREM-INVENTORY-20261230.md section 6, R2 leaves 27-64 checked individually); 92 = 26 + 38 + 28 stands unchanged. The 'two open leaves' figure was a different accounting: the Dec 29, 2026 desk-wiki minimum frontier (openNeeded=2). Under that accounting, L1's discharge leaves exactly one leaf, L2 (`wp-hodge-conjecture.R2.H3.R3.H1`).
