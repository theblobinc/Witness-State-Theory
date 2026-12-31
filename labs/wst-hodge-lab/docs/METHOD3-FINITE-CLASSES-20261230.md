# Method 3 — Finite-Classes Test per Leaf

**Date:** Dec 30, 2026
**Prepared by:** tbi / Muse (WST Hodge lab), executing Method 3 of the three methods offered to Patrick Kelava on Dec 30, 2026 (Method 1, the v5 engine symmetry study, is `docs/SYMMETRY-STUDY-20261230.md`; Method 2 is `docs/METHOD2-LEAN-FROM-ENGINE-20261230.md`). Hugh's directive of Dec 30, 2026, 2:31 PM: all of the Hodge work is ours to do, so we ran the test ourselves instead of waiting for a choice.

**Scope, stated once and plainly:** this study tests one precise criterion per open leaf — whether the leaf's inputs fall into finitely many classes modulo the v5 engine's *verified* symmetries. It does not prove or disprove any leaf. A leaf that fails the test is not refuted; it is shown to be outside the reach of the "run the engine on finitely many class representatives" strategy. A leaf that passes is not proved; it is shown to be a finite checking problem (and the checking itself is Method 2 / exact-verification work, already done for the passing certificate leaves).

---

## 1. The criterion, exactly

Method 1 established the engine's verified symmetry group: coordinate permutations S₆ and SL(6,ℤ) coordinate changes (the algebraic core is exactly equivariant/invariant under both; the activation's two located asymmetries cannot contaminate certificates, which are re-verified over ℚ). Symmetry converts "check every input" into "check one input per class" **only if the leaf's input family has finitely many classes** under that group.

**FINITE-CLASSES HOLDS (for a leaf)** = the set of inputs over which the leaf quantifies has finitely many orbits under S₆ × SL(6,ℤ) (in practice: the family is a fixed finite list, a single fixed instance, or a fixed-degree/fixed-type family with finitely many orbits under the full group).
**DOES NOT HOLD** = the family has infinitely many orbits — because the degree is unbounded, because a discrete invariant (e.g. the discriminant Δ) is unbounded, or because at fixed degree the quotient by GL(6,ℚ) is a positive-dimensional moduli space.

One warning that shapes several verdicts: *fixed instance* leaves pass the test vacuously (one input, one class). Passing vacuously says nothing about how hard the leaf is — for those leaves the difficulty was never input coverage. Each verdict below says which case applies.

## 2. Computed orbit data (ours, exact integer arithmetic, this run)

All counts computed by us in exact arithmetic (stdlib Python, all 720 permutations enumerated where an orbit is claimed). Companion data: `orbits.json` in the study working set (reproduction script `orbits.py`).

| Object | Result |
|---|---|
| Scroll-minor set {M1, M2, M3} (signed polynomials) under S₆ | orbit **720**, stabilizer **1** — independently recomputed this run; agrees with Method 1, row 10 |
| Same set, sign-blind (monomial pairs only) | orbit 360, stabilizer 2 — the swap z₀↔z₂, z₃↔z₄ preserves the monomial pairs but sends M1 ↦ −M1, so it is **not** a symmetry of the signed polynomials. A sign-blind class count overstates the symmetry by a factor of 2; class counts for engine inputs must be sign-aware |
| Monomials of degree d in 6 variables: S₆-orbit count (= partitions of d into ≤ 6 parts) | d=2: **2** orbits / 21 monomials · d=4: **5** / 126 · d=6: **11** / 462 · d=9: **26** / 2,002 · d=12: **58** / 6,188 |
| Individual monomial orbits under S₆ | x₀⁴: 6 · x₀²x₂²x₄²: 20 · x₀³x₁: 30 · x₀⁶: 6 · x₀x₁x₂x₃x₄x₅: 1 |
| Fermat quartic polynomial Σxᵢ⁴ under S₆ | orbit **1** (fully symmetric) |
| Partial-derivative set {4xᵢ³} of the Fermat quartic under S₆ | orbit **1** as a set |
| Forms of fixed degree d in 6 variables modulo GL(6,ℚ) ⊃ SL(6,ℤ) | **infinitely many classes** for every d ≥ 2: the form space has dimension C(d+5,5) (126 for quartics) against GL(6)'s 36 dimensions, so generic orbits have codimension ≥ 90 already for quartics. Finiteness under S₆ alone (previous rows) does **not** survive passing to the engine's full verified group |

The middle row is the trap this test exists to catch: at fixed degree, S₆ gives finitely many *monomial* classes — but a leaf's inputs are *forms and varieties*, not monomials, and modulo the coordinate changes the engine actually performs, fixed degree already has infinitely many classes.

## 3. Per-leaf verdicts

Leaves are L1, L2 (the root frontier) and Q1–Q14 of `docs/LEFTSOLVE-PROOF-QUEUE-20261230.md`.

| Leaf | Input family | Verdict | Reason |
|---|---|---|---|
| **L1** `R2.H1.R1.H2.R2.H1` (resolution-lifting) | All smooth projective varieties and rational Hodge classes, all degrees and dimensions | **DOES NOT HOLD** | Degree and dimension unbounded; at any fixed degree/dimension the moduli quotient is positive-dimensional. Infinitely many classes |
| **L2** `R2.H3.R3.H1` (middle-degree core) | Rank-2 Hassett lattices / cubic fourfolds across all discriminants; the surviving obstruction is stated for minimal-liaison loci as \|Δ\| → ∞ | **DOES NOT HOLD** | The discrete invariant Δ alone is unbounded, giving infinitely many classes before moduli are even reached |
| Q1 (FU44 pairing / annihilator certificates) | One fixed quartic F and one fixed scroll S (seed 555) | **HOLDS — 1 class** (fixed instance) | The family is a singleton. Symmetry gives no reduction even here (the scroll-minor set's orbit is maximal, 720/720), but none is needed: the instance was discharged by exact verification (FU44) and its finite content is Lean-checkable (Method 2). Q1 is CLOSED |
| Q2 (norm-16 supertrace replay) | The fixed 9×9 matrix pair in `witnesses/scroll-mf-matrices.json` | **HOLDS — 1 class** (fixed instance) | Singleton family; the norm is a single finite computation. Discharged via the Q1 pairing route under the plane-calibrated normalization (κ = +1 calibration remains conditional, a separate item) |
| Q3 (`scroll_quartic_certificate.audit()` returns literals) | One fixed function in one fixed file | **HOLDS — 1 class** (vacuous) | A code-correctness item, not an input-coverage problem; the finite-classes instrument does not apply in substance. Peer-lane fix |
| Q4 (Chow-to-Betti, formal) | All varieties and algebraic cycles | **DOES NOT HOLD** | Same family as L1 |
| Q5 (residue-cohomology, formal) | Singular cohomology / Pham-type data across all degrees and singularity types | **DOES NOT HOLD** | Degree unbounded. The certified Pham computation (rank 2,606) is one fixed-degree instance inside an infinite family |
| Q6 (geometric spanning, formal) | All Hodge classes on all varieties | **DOES NOT HOLD** | Same family as L1 |
| Q7 (formal Lean purity) | One fixed classical proof (ledger Part 27) to formalize | **HOLDS — 1 class** (vacuous) | A formalization task. Its bottleneck is Lean formalization effort, not input coverage; engine runs neither help nor are needed |
| Q8 (formal rational descent) | All descent instances (under Q4) | **DOES NOT HOLD** | Inherits Q4's family |
| Q9 (signed-cancellation degree law) | Signed composite cycles with (Δ, deg) ranging over the tested families and beyond | **DOES NOT HOLD** | The law is precisely a claim about the infinite tail: (Δ, deg) pairs are unbounded, hence infinitely many classes. No finite set of engine runs can certify it; it stands or falls as a theorem (currently HYPOTHESIS, with all Regime A numbers UNVERIFIED pending the Gram recomputation) |
| Q10 (OMA Lean leaf queue) | The fixed intake list (Dec30J/K/L/M/N bridge leaves) | **HOLDS — finite list** | The family is the intake list itself; each file is one class. Discharge route is fleet-Lean qualification (compilation + axiom audit), already running; symmetry plays no role |
| Q11 (Ramanujan bridge blocker) | One fixed bridge module + 7 fixed downstream modules | **HOLDS — 8 classes** (finite list) | Discharge route is a qualification compile, not input coverage |
| Q12 (HODGE-DUAL-JACOBIAN) | For the fixed scroll/quartic: one linear functional λ on the fixed finite-dimensional space S₁₂ | **HOLDS — 1 class** (fixed instance), with a genuine finite reduction inside it | The certificate search is over one fixed finite-dimensional space; within it, S₆ partitions the 6,188 degree-12 monomials into 58 classes (§2), a real reduction for the search. This holds **only** for the fixed instance — a family version over all quartics/scrolls would fail like L1 |
| Q13 (H3 millennium core) | The general middle-degree Hodge statement | **DOES NOT HOLD** | L2's core; infinite classes by both the Δ and moduli arguments |
| Q14 (F3 orbit-sector generalization) | The generalization ranges over generalized-Fermat data of unbounded exponent/degree | **DOES NOT HOLD** (for the leaf as stated) | The single smallest F3 instance is one fixed configuration (1 class), but the leaf is the *generalization*; and even for the instance, the missing item is a construction/proof, not coverage of inputs |

**Count:** HOLDS for 7 of 16 (Q1, Q2, Q3, Q7, Q10, Q11, Q12) — every one of them a fixed instance or a fixed finite list, i.e. a leaf whose work is a finite check, a finite compile, or a finite formalization. DOES NOT HOLD for 9 of 16 (L1, L2, Q4, Q5, Q6, Q8, Q9, Q13, Q14) — including both root leaves and every leaf that states a general theorem.

## 4. What this means, in one paragraph

The finite-classes route can finish exactly the leaves that were already finite problems: the certificate leaves (Q1, Q2, Q12 — one fixed geometry each), the code item (Q3), the formalization items whose text is fixed (Q7, and the Q10/Q11 compile lists). For those, Method 2's pipeline (exact verification → mechanical transcription → Lean kernel check) is the correct finishing instrument, and it is already built. For the two root leaves and every general-theorem leaf, the input classes are infinite for three independent reasons — unbounded degree, unbounded discriminant, and positive-dimensional moduli at fixed degree — so no engine, however symmetric, can certify them by running representatives. Those leaves need proofs. That is not a defect of the engine; it is the exact boundary Method 1 §4 predicted, now measured leaf by leaf.

## 5. Provenance and method

- Leaf inventory and statuses: `docs/LEFTSOLVE-PROOF-QUEUE-20261230.md` (read this run).
- Symmetry group and its verification: `docs/SYMMETRY-STUDY-20261230.md` (Method 1), rows 8–10.
- Orbit computations: our own exact-arithmetic script this run (all 720 permutations enumerated for the scroll-minor set, signed and sign-blind; partition counts for monomial orbits). No upstream code was executed; upstream material was read as text only.
- The Δ-unboundedness for L2/Q9 is the associate's surviving-obstruction statement as adopted in the lab's records (Dec 30, 2026); the moduli dimension count is the standard dimension count (form space C(d+5,5) vs GL(6) dimension 36), stated here as arithmetic, not as a cited theorem.

*Upstream repositories © their authors, used read-only under their own terms; this study is Us's work, released under MIT like the rest of the programme's output.*


---

**Dated correction — Dec 31, 2026 (work_id hodge-l1-bookkeeping-20261231): L1 is DISCHARGED UPSTREAM and is no longer carried as open.** L1 is the node `wp-hodge-conjecture.R2.H1.R1.H2.R2.H1` (the classical resolution-lifting leaf). Discharge evidence, verified by effect on Dec 31, 2026: the proof file `proofs/wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.lean` is present in upstream main and in our imported tree copy at `lean/imported/open-math-agents/proofs/wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.lean` — 42,932 lines (wc-verified), sha256 5b1be2f692cb93455632a4595b87f40fc023254b4fbf1f793a63749de1d08002, zero occurrences of `sorry`, and its closing theorem at line 42,931 is `theorem OMA.solution : OMA.R_wp_hodge_conjecture_R2_H1_R1_H2_R2.H1`. The file header states it proves H1 of #327251 and credits adaptations to @scipher888, @zxcipo753 and @William7743; our side report (`files/OUR-SIDE-REPORT-20261230.md`, Hodge goal workspace) records the discharge as @William7743's, and he is credited by handle here accordingly. Status in our books: CLOSED-CLASSICAL — closed in upstream main and counted proved by the desk (THEOREM-INVENTORY-20261230.md section 5); it has NOT been kernel-verified by us, so it stays in the qualification campaign's scope as already-written mathematics awaiting our verification, not as an open leaf. Count effect: NONE on the 92-leaf frontier (R1 26 / R2 38 / R3 28). Arithmetic: L1 was never inside that count — the 92 are the open leaves of the imported tree at HEAD 5a5887fc, and `wp-hodge-conjecture.R2.H1.R1.H2.R2.H1` does not appear in the leaf ledger (THEOREM-INVENTORY-20261230.md section 6, R2 leaves 27-64 checked individually); 92 = 26 + 38 + 28 stands unchanged. The 'two open leaves' figure was a different accounting: the Dec 29, 2026 desk-wiki minimum frontier (openNeeded=2). Under that accounting, L1's discharge leaves exactly one leaf, L2 (`wp-hodge-conjecture.R2.H3.R3.H1`).
