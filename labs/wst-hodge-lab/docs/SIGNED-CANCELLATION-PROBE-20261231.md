# Signed-Cancellation Degree Law — Cheapest Probe (Associate Frontier Item 1)

**Work id:** `hodge-signed-cancellation-probe-20261231` · **Date:** Dec 31, 2026
**Avenues:** HODGE-SIGNED-CANCELLATION, HODGE-LIAISON-PEEL
**Scope:** the cheapest probe prescribed by `docs/ASSOCIATE-FRONTIER-20261230.md` §3(a),
run before any chain-mapping: exact ℚ measurement of (deg Z⁺, deg Z⁻) against
|⟨Σ_c, Σ_c⟩| on the signed composite cycles already in this tree, then ONE residual
liaison step where the tree's liaison material defines one, then re-measure.
The degree law, the monotonicity, and the Castelnuovo–Mumford floor are
**hypotheses under test, not claims**. Nothing in this record is a proof of any
part of the law.

**Verdict (typed, scoped to this probe): MEASUREMENT-ONLY** — the measurement
table landed (§2); the residual liaison step is defined in-tree only for
quartic-fourfold composites (the imported upstream definitions are X₄-specific),
so it could be executed on exactly one of the six measured composites — the
scroll composite — where its outcome is recorded in full in §3: at the minimal
admissible link the degrees **hold** at (4, 4), at every larger admissible link
they **rise**, and no admissible link lowers them. For the five sextic
composites the step is not definable from in-tree material; the blocker is
named in §3.3.

---

## 1. Inventory — signed composites available in-tree

A composite enters the table only if the tree records BOTH its exact positive
and negative degrees AND its exact self-pairing over ℚ, from the lab's own
certificates or instruments.

**Included (6):**

1. **Fermat sextic seed primitive classes** [Z]_prim = [Z] − (deg Z/6)·[H²],
   for the three seed families. Source: `docs/CYCLE_PURITY.md` — the classical
   purity proof verified in tree, whose table gives deg Z, [Z]², and the
   primitive square [Z]² − (deg Z)²/6 exactly; the same values are the lab's
   residue-based I1 seed pairings (independent cross-check recorded there).
   deg((deg Z/6)·[H²]) = (deg Z/6)·6 = deg Z since deg H² = 6 on X₆.
2. **Scroll primitive class** [S]_prim = [S] − [H²] on the seed-555 quartic
   fourfold. Source: `docs/SCROLL-PRIM-SQUARE-20261231.md` — [S]_prim² = 16
   certified by two independent exact routes. deg S = 4 (S(2,2) rational normal
   scroll), ⟨H², H²⟩ = deg X₄ = 4, so the primitive coefficient
   ⟨S, H²⟩/⟨H², H²⟩ = 4/4 = 1 and ⟨S, S⟩ = 16 + 4²/4 = 20. (The certificate's
   plane-calibrated normalization is the one in which this value is stated;
   the H² coefficient is exactly 1 in it by the pairing computation above.)
3. **Sat(L) 2-division witness, primitive form.** Source:
   `witnesses/division-witness.json` (produced by `src/division_witness.py`
   over the selected-lattice Gram; gram sha256 `b01e342f…`, matrix sha256
   `5bb62e07…`). The p = 2 record is a sum of 24 Aoki–Shioda cycles, all with
   coefficient +1, so its raw form has an empty negative part; the signed
   composite is the witness's own recorded primitive form, which subtracts
   24·[H²] (correction row 1751, coefficient 12, times p = 2). Degrees from the
   translate-basis generator order (Aoki–Shioda block, deg 6 each; H² deg 6);
   self-pairing 4·primitive_divided_square = 4·396. The driver's degree
   identity Σ sign·deg = p·divided_degree (144 = 2·72) and the square identity
   1584 + 144²/6 = 5040 = 4·1260 both verify exactly.
4. **Sat(L) 3-division witness, raw signed form.** Same source, p = 3 record:
   53 signed terms (18 positive, 35 negative) over linear planes (deg 1) and
   Aoki–Shioda cycles (deg 6), with degree sums deg Z⁺ = 38, deg Z⁻ = 35;
   Σ sign·deg = 3 = 3·divided_degree 1 ✓ (the identity validates the
   generator-degree assignment end to end); self-pairing
   9·divided_square = 9·61 = 549.

**Excluded, with reasons:**

- **Fermat-114 signed join class β** (Dec31e material): its recorded pairing is
  −72γ in a formal Betti model, γ not a rational number — the record itself
  states the value is a pairing shadow, not a period. No exact rational
  |⟨Σ_c, Σ_c⟩| exists in-tree. Excluded.
- **Explicit-divisor / cone signed combination** (`witnesses/divisor-equation-target.json`,
  `src/bind_signed_profiles.py`): a signed combination of seed profiles whose
  signed degree sums to 0, but the tree records only its intersections against
  reference columns (period data), not its Gram self-pairing. No exact
  |⟨Σ_c, Σ_c⟩| in-tree. Excluded.
- **Upstream ladder example surfaces** (P², Q₂, S(1,2), CI K3 in the imported
  bridge's theorem 5): discriminant values stated by upstream for its own
  canonical examples; they are not composites held in this tree with our
  certificates. Only S(2,2) coincides with an in-tree composite (row 2), where
  it cross-checks: the bridge's Δ(S(2,2)) = 64 = 4·20 − 4² from our ⟨S, S⟩ = 20.

The sample is six composites. That is what the tree holds; no sample was
manufactured.

## 2. Measurement table (exact, over ℚ)

| # | Composite Σ_c | Host | deg Z⁺ | deg Z⁻ | ⟨Σ_c, Σ_c⟩ | |⟨Σ_c, Σ_c⟩| |
|---|---|---|---:|---:|---:|---:|
| 1 | [plane]_prim = [Z] − (1/6)[H²] | X₆ | 1 | 1 | 125/6 | 125/6 |
| 2 | [Aoki–Shioda]_prim = [Z] − [H²] | X₆ | 6 | 6 | 60 | 60 |
| 3 | [type 3]_prim = [Z] − 2[H²] | X₆ | 12 | 12 | 96 | 96 |
| 4 | [S]_prim = [S] − [H²] (scroll) | X₄ seed-555 | 4 | 4 | 16 | 16 |
| 5 | Sat(L) p=3 witness (signed sum of 53 seed cycles) | X₆ | 38 | 35 | 549 | 549 |
| 6 | Sat(L) p=2 witness, primitive (24 Aoki − 24[H²]) | X₆ | 144 | 144 | 1584 | 1584 |

Pattern on this sample: five of six rows are exactly balanced
(deg Z⁺ = deg Z⁻) — forced for the primitive projections (rows 1–4, 6) because
the subtracted part is a multiple of H² whose degree equals the class's own
degree by construction, and near-balanced for the p=3 witness (38 vs 35, net
degree 3). Sorted by |⟨Σ_c, Σ_c⟩| (16, 125/6, 60, 96, 549, 1584), the
max(deg Z⁺, deg Z⁻) values (4, 1, 6, 12, 38, 144) broadly grow with the
discriminant, with one inversion (the linear plane's primitive square 125/6
exceeds the scroll's 16 while its degrees are smaller). But
every row is a *minimal recorded representative* of its class in the tree —
no row is an inflated representative, so the table by itself tests nothing
about descent; it fixes the floor-side endpoints the law would have to
respect. This is a measurement pattern, not evidence for or against the law.

## 3. One residual liaison step

### 3.1 The step as the tree defines it

The only residual-liaison step definitions in-tree are the imported upstream
quartic-fourfold ones, which agree exactly:

- `SignedLiaisonCancellationAndDiscriminantDescentBridge.lean`
  (`lean/imported/rationalhodge/`, imported peer material, not qualified by
  Us): `liaisonDeg (D_CI d) = D_CI − d` with D_CI = 4·e₁·e₂ for a link by
  X₄ ∩ V(F₁, F₂) of multidegree (e₁, e₂); `liaisonSelfInt (k d s) =
  4k² − 2kd + s` for the residual [S′] = k·[H²] − [S], k = e₁e₂;
  `hodgeDiscriminant (d s) = 4s − d²`, invariant under the step by the
  identity 4(4k² − 2kd + s) − (4k − d)² = 4s − d².
- `SignedVirtualCycleLiaisonPeeler.link_surface` in
  `src/imported/rationalhodge/argon10_neural_manifold/argon10_manifold/signed_liaison_descent.py`
  implements the same formulas on a (deg, self_int) record, flips the sign,
  and **raises when the residual degree 4k − d ≤ 0**.

The step is class-level: it consumes only (deg, self-intersection) and a
choice of k = e₁e₂ ≥ 1. It does not certify that a complete intersection of
the chosen multidegree containing the surface exists; that geometric
existence is not recorded in-tree for any composite here, and the imported
material's theorems about the step (discriminant invariance, greedy descent
to a Rao floor, the √|Δ| lower bound) are **peer claims in an imported,
unqualified draft**, used here only as the *definition* of the step.
`OMAProjectiveLiaisonAdapter.lean` and `ProjectiveLiaisonHilbertBurchBridge.lean`
define liaison in support/Hilbert–Burch terms for the OMA leaf machinery and
do not define a residual step for these composites. The lab's own frontier
record already notes the liaison-peeling instrument is new work; no
sextic liaison step is defined anywhere in-tree.

### 3.2 Execution on the scroll composite (row 4)

The scroll composite is the only measured composite on a quartic fourfold.
Pair step in the peeler's sense (the same k applied to both components):
Z⁺ = S (d = 4, s = 20, Δ = 64), Z⁻ = H² (d = 4, s = 4, Δ = 0).

| k = e₁e₂ | S → (d′, s′) | H² → (d′, s′) | (deg Z⁺, deg Z⁻) after | Effect |
|---|---|---|---|---|
| 1 | residual degree 0 — invalid | residual degree 0 — invalid | — | the peeler raises on d′ ≤ 0 |
| 2 | (4, 20) | (4, 4) | (4, 4) | **held** |
| 3 | (8, 32) | (8, 16) | (8, 8) | **rose** |
| 4 | (12, 52) | (12, 36) | (12, 12) | **rose** |

Δ-invariance verified exactly at every valid k (4s′ − d′² = 64 and 0
respectively). Lowering would require d′ = 4k − 4 < 4, i.e. k < 2; the only
such k is 1, the degenerate link. So on the one composite where the tree
defines the step, **no admissible single residual liaison step lowers
(deg Z⁺, deg Z⁻)**: the minimal admissible link is an exact fixed point of
the degree map at (4, 4) (d = 2k with k = 2), and all others raise. This is
the expected behaviour at an already-minimal representative — the upstream
material's own descent theorem only *unwinds* previously applied links — and
it is recorded as the probe's step outcome, not as a refutation of the law's
chain form: the law concerns minimal chains over growing |⟨Σ_c, Σ_c⟩|, which
this probe does not test (frontier §3(a): chain-mapping is scheduled only
after the first probe returns numbers; these are the numbers).

### 3.3 Blocker for the remaining rows

Rows 1–3, 5, 6 live on the Fermat **sextic** fourfold. The in-tree step is
quartic-specific in its constants (D_CI = 4·e₁e₂ rests on ⟨H², H²⟩ = 4);
on X₆ the corresponding complete-intersection class is e₁e₂·[H²] with
⟨H², H²⟩ = 6, and **no in-tree material — ours or imported — defines the
sextic residual step**. Inventing the sextic analogue here would be exactly
the fabricated-instrument move the frontier record forbids. The step for the
sextic rows is therefore NOT EXECUTED, and the blocker is: *no in-tree
definition of a residual liaison step for surfaces on the sextic fourfold*
(avenue HODGE-LIAISON-PEEL owns building it).

## 4. Verdict

**MEASUREMENT-ONLY.** The measurement table (§2) is landed and exact. The
liaison step was executed on the single composite where the tree defines it
(scroll, §3.2): degrees held at the minimal admissible link and rose at all
larger ones; no admissible step lowers an already-minimal representative.
For the five sextic composites the step is not definable in-tree (§3.3).
Nothing here confirms or refutes the degree law, its monotonicity, or the
regularity floor; the probe sharpens the hypothesis's testable content in
one place — any future chain-mapping must start from *inflated*
representatives (e.g. even liaison towers, which the imported material's
theorem 1 describes), since at minimal representatives the step has no
descent direction. No certificate in this record required a higher-degree
rung, so the typed state NEEDS_HIGHER_DEGREE_RUNG does not arise.

## 5. Receipts

- Driver: `scp_probe.py`, sha256
  `2087a2c0955057bc3950a6de362a4207ef755c7551d2abd711dc309d70f979af`, staged
  on the recurrence share at `signed-cancellation-probe-20261231/` with a copy
  of `witnesses/division-witness.json` (sha256
  `d81a3d22f654aae2ce572b30afbc678aaae278034c70359a5a0efbfb2edd8fdc`, MATCH
  against the tree copy).
- Results: `result-prod3.json` / `result-vm1.json` in the same staging —
  byte-identical, sha256
  `6202f0eb7b8b90f6cb73d9f10bee31976a21f342ba1d9744f0708adc1b5ab0af`, rc 0 on
  both nodes (exact stdlib `fractions` arithmetic; every identity in §1–§3
  asserted inside the driver).
- This record's sha256 is verified on read-back at landing and carried in the
  STATE.md entry for this lane.
