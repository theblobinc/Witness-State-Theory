# Leaf-92 obligation (a), input (ii) — explicit sampling terms attack (Dec 31, 2026)

Work_id: `hodge-leaf92-explicit-terms-20261231`. Lane: main-chat subagent lane,
Dec 31, 2026, America/Whitehorse. Subject: leaf 92 of the wp-hodge-conjecture
tree, obligation (a) (Fermat-114 join seed), input (ii) — the explicit sampling
terms required by the Dec31h `CycleSamples` antecedent, and the `simplexPeriod`
value required by its condition (iv).

**Typed outcome: NEEDS_EXPLICIT_TERMS + NEEDS_SIMPLEX_PERIOD_VALUE.** The terms
cannot be constructed from the data the tree currently holds. The obstruction
is itemised exactly in §4; the cheapest production route is in §5. No terms
were fabricated: §4.4 records why any finite file purporting to *be* the terms
would not satisfy the antecedent as stated. Leaf 92, R3.H2 and the root remain
OPEN; no other position in the tree changes.

Sources read for this record (all in-tree): `docs/DEC31H-CYCLESAMPLES-QUALIFICATION-20261231.md`
(statement audit + fleet qualification of the Dec31h package, work_id
`hodge-dec31h-cyclesamples-qualify-20261231`); the package sources themselves,
staged on the recurrence share at `dec31h-qual-20261231/pkg/` (`Bridge.lean`,
`OMAStatements/S_wp_hodge_conjecture.lean`, byte-identical to upstream's
`upstream.sha256` manifest per the Dec31h qualification); `docs/L19-EVERY-ACCURACY-20261231.md`
(GAP-L19-2, GAP-L19-3); `docs/REVIEW-F114-DEGREE-FREE-CYLINDER-SPLIT-20261231.md`
(§E: the standing leaf-92 input list); the three acceptance packages in
`witnesses/leaf92-acceptance-harness-20261231/`; `docs/F114-GYSIN-CUP-SELF-PRODUCTION-20261231.md`.

## 1. What the antecedent concretely requires as "explicit terms"

`LeafBridge.CycleSamples` (Bridge.lean, lines 16–57 of the staged copy) is a
single `Prop`, universally quantified over the leaf's full context: all
`n s k` with `1 ≤ k ≤ s`, all `X` with `SmoothProj n (s+1) X`, all smooth
rational cycles `c` on `X` annihilated by every off-diagonal test form, all
`(k,k)`-type forms `η` satisfying the stated smoothness/type hypotheses and
the context hypotheses (hq: rational real `η`-periods for all smooth cycles;
hpos: `(period η c).re > 0`; hy: vanishing on smooth proper subvarieties of
dimension `s`), and all retraction data `R`, radius `r > 0`, finite covers
`u : Fin m → V` by points of `X`, and affine interpolations
`D : (Fin (2k+1) → Fin m) → Simplex (2k) V` of the stated form — the
antecedent is asserted *before* any rational retraction `L` is chosen.

Against that context it asserts: there exists one growth constant `C : ℕ`
such that **at every mesh `ε > 0`** there exist

- `l > 0` and sample points `z : Fin l → (Fin (n+1) → ℂ)` with `‖z i‖ = 1`
  and `projPt (z i) ∈ X` for all `i`;
- cover labels `h : Fin l → Fin m` with `dist (u (h i)) (projPt (z i)) < r`;
- rational weights `w : (Fin (2k+1) → Fin l) → ℚ` on ordered vertex tuples,

satisfying exactly four conditions:

- **(i) Rank bound.** For every `e a : ℕ` and every family
  `P : Fin a → MvPolynomial (Fin (n+1)) ℂ` of homogeneous degree-`e`
  polynomials, `(Matrix.of fun i j => eval (z i) (P j)).rank ≤ C * (e+1)^s`,
  with the *same* `z` for all `(e, P)`.
- **(ii) Mesh locality.** `w v ≠ 0` implies
  `dist (projPt (z (v i))) (projPt (z (v j))) < ε` for all `i j`.
- **(iii) Coboundary annihilation.** For every
  `A : (Fin (2k) → Fin l) → ℚ`,
  `∑ v, w v * ∑ i : Fin (2k+1), (-1)^i * A (v ∘ i.succAbove) = 0` — a finite
  rational identity in `w` alone.
- **(iv) Nonzero rational period.** There is `q : ℚ`, `q ≠ 0`, with
  `∑ v, (w v : ℝ) * (simplexPeriod η (D (h ∘ v))).re = (q : ℝ)`.

So the "explicit terms" the antecedent consumes are **not a finite list**: they
are a construction, uniform in `ε`, producing `(l, z, h, w)` per mesh, together
with (a) a certificate for the rank bound (i) across all polynomial families —
in practice the Hilbert function of one carrying algebraic subset — and (b) the
period identity (iv) evaluated in the shell's own `simplexPeriod`.

## 2. What a `simplexPeriod` value is, and why none exists

`simplexPeriod` (statements file, line 148) is `noncomputable`: for a simplex
`s` it takes `g := simplexExtension s`, where `simplexExtension` is defined by
`Classical.choose` on a smooth parametrisation of `s`, and returns the Bochner
integral `∫ t in stdSimplex j, ω (g t) (fun i => fderiv ℝ g t (Pi.single i 1))`.
There is no algorithm and no closed form attached to the definition. The L19
record (GAP-L19-3) established that no value of `simplexPeriod` is computed
anywhere in the tree, the imported material, or the lab's own files, and this
lane re-confirmed that by grep over `docs/`, `witnesses/` and the staged
package: the symbol occurs only in the package sources and in records *about*
the gap. A value can only be produced after `η` and the simplices
`D (h ∘ v)` are fixed as explicit data in the shell's vocabulary (§4.1) — and
then only by a separate exact-integration argument, since the definition as
written does not compute.

## 3. What the tree actually holds, measured against §1

- **Acceptance-package `explicit_terms` — PRESENT, but at profile level only.**
  All three packages in `witnesses/leaf92-acceptance-harness-20261231/` carry
  an `explicit_terms` field, and none of them is sampling data in the sense of
  §1: `join-mixed-divisor-orbit1.package.json` has one term
  `{coeff: "1", representative: [1, 7, 78, 79, 86, 91], type: "pham_marked_orbit"}`;
  `pham-cO-orbit1.package.json` has the same single marked-orbit term;
  `carrier-s19-1.package.json` has one term
  `{a: 1, coeff: "1", l: 19, type: "standard_element"}`. These terms are inputs
  to the A1–A4 acceptance harness: they reconstruct a *profile vector* over
  ℚ(ζ₁₁₄) in exact rational arithmetic (and for the join package that
  reconstruction passes A1–A4 — the Gysin/cup self-production record). They
  contain no points of `X`, no cover labels, no per-mesh weights, and no
  simplices. Identifying them with the `CycleSamples` terms would conflate two
  different types that happen to share a field name; this lane does not do so.
- **claimed_profile — PRESENT** (unchanged from Dec31h §3): the quotient profile
  identity `[profile(β)] = (γ/108)·[profile(c_O)]`, strengthened integrally to
  exact denominator 18, replay-verified in the Dec31e intake.
- **stated_pairing — PRESENT as a finite-model identity; still NOT a period.**
  The join package's stated pairing is `−72γ` in the finite Betti model. The
  mixed-class multiplier `m` remains uncomputed (Dec31e), and no stated pairing
  in the model is a value of `simplexPeriod` (§2).
- **algebraic_data — PARTIAL, advanced since Dec31h.** Item (a) of the Dec31h
  §3 missing list — the two supports' Gysin and cup matrices — has since been
  produced by the lab's own Gysin/cup self-production lane (cross matrix `C`
  reproducing `tensor.csv` at all 1,296 entries; Dec31g 114-pairing table
  confirmed over all 12,996 pairs; acceptance A1–A4 pass). Items (b) and (c)
  stand exactly as recorded there: (b) no equations and no Hilbert function for
  one algebraic subset `Z ⊆ X` of complex dimension `≤ s` carrying the cycle;
  (c) no subdivision data turning a geometric cycle into per-mesh
  `(l, z, h, w)`.

## 4. The precise obstruction — three independent blockers, each sufficient

**4.1 No shell-level host instantiation exists.** Every datum §1 requires is
typed in the statement shell's vocabulary: an ambient `HSpace n`, a subset
`X ⊆ HSpace n` given as a `SmoothProj`, a form `η : AmbientForm (HSpace n) (2k)`
with coefficients, a cover `u`, a retraction `R`, an interpolation `D`. No such
instantiation — for the Fermat-114 join host or for any other host — has ever
been written in this tree. The Fermat-114 material the lab holds lives in the
finite character/profile model over ℚ(ζ₁₁₄) (character projectors, profiles,
Gram/pairing tables). There is nothing in the shell's vocabulary to attach
sample points `z i ∈ Fin (n+1) → ℂ` to: `n` itself is not fixed anywhere for
this host.

**4.2 The vocabulary bridge is obligation (a)(i), which is itself open.** Even
if shell data were stipulated, identifying the finite model's β (whose profile
and pairing are what we actually hold) with a cycle `c` in the shell's sense —
with `X`, `η` and `period η c` matching the model's stated pairing — is exactly
the Betti/profile identification, input (i) of obligation (a). The F114 review
§E records that it remains open (Gysin record REDUCED item (iii) stands). Input
(ii) therefore cannot be discharged before, or independently of, input (i) by
any data currently in the tree.

**4.3 No carrying subset, no measured period.** The classical sufficient route
(upstream README, as audited in Dec31h §1) is a smooth singular rational cycle
carried by a projective algebraic subset `Z` of complex dimension `≤ s` with
nonzero indicated real period. For the Fermat-114 instance: (a) no equations
for such a `Z` are in hand — the F114 review §E records explicit
resolution-center equations as still open — so the Hilbert-function certificate
that condition (i) needs does not exist; (b) no pair `(Z, y)` with nonzero
`η`-period for the exceptional direction is provided by the existing period
table (GAP-L19-2), so condition (iv) has no measured value to land on, in
addition to the definitional obstruction of §2.

**4.4 Why no finite artifact could substitute.** The antecedent quantifies over
all `ε > 0` and all `(e, P)` with one constant `C`. A single finite
`(l, z, h, w)` dataset — at one mesh, however exactly computed — satisfies
none of (i)–(iv) as stated: (i) is a universal assertion over polynomial
families, (ii)–(iv) must hold at *every* mesh. The deliverable that discharges
input (ii) is therefore a construction plus two certificates (Hilbert function;
period evaluation), not a data file. Producing a finite file and labelling it
the explicit terms would be a fabrication against the antecedent's own
conditions, and this lane does not do it.

## 5. Cheapest route to produce the terms (ordered; each step names its output)

- **S1 — Fix one shell instantiation (discharges blocker 4.1; depends on
  (a)(i)).** For the first join quotient resolution (the F114 review produced
  the existence-level `r = 2` diagonal certificate for both resolutions), write
  down `(n, s, k)` with `k = 2`, the host `X` in `HSpace n`, and an explicit
  polynomial representative of `η`, in the statements file's own definitions.
  Output: a Lean-side / specification-side host record. This is the same work
  as discharging input (i) for that host — the two inputs share this step.
- **S2 — Equations + Hilbert function for the carrying subset (discharges
  4.3(a), certifies (i)).** Produce the explicit resolution-center equations
  for the β support in the S1 host (already a named open item in the F114
  review §E), take `Z` to be that support, and compute its Hilbert function
  exactly (fleet python / exact Gröbner-free routes only — no CAS without
  Hugh's word, per standing rule). Output: `Z`'s equations and the constant `C`
  with its Hilbert-function certificate.
- **S3 — Subdivision construction (produces the terms themselves).** With `Z`'s
  equations in hand, the upstream README's classical construction applies:
  triangulate the carried cycle at mesh `ε`; the weights `w` are then *read
  off* the cycle's rational coefficients under barycentric subdivision (they
  are determined by the chain, not chosen), and (ii)/(iii) are finite exact
  checks per mesh, verifiable by independent rational recomputation.
  Output: the per-mesh `(l, z, h, w)` generator with receipts.
- **S4 — Period evaluation (discharges (iv); closes GAP-L19-3 for this host).**
  With `η` a polynomial form (S1) and `D` the affine interpolation of the
  antecedent, `simplexPeriod η` on an affine simplex is a universal rational
  expression in the vertex data (integral of a polynomial form over the
  standard simplex); evaluating it exactly on the S3 simplices and summing
  against `w` gives the candidate `q`, whose nonvanishing and rationality are
  then certified against `(period η c).re` via the S1 identification. Output:
  the first `simplexPeriod` value in the tree, with its exact-arithmetic
  receipt.

Until S1 lands, S2–S4 have no host to attach to; until S2 lands, condition (i)
is uncertifiable. The binding constraint is S1, and S1 is shared with input
(i) — so the honest sequencing for obligation (a) is: (i) and the S1 part of
(ii) are one work item, not two.

## 6. Verdicts

- Input (ii), explicit sampling terms: **NEEDS_EXPLICIT_TERMS** — not
  constructible from in-tree data; blockers §4.1–§4.3, each independently
  sufficient; production route §5.
- Input (iii) as it bears on (ii): **NEEDS_SIMPLEX_PERIOD_VALUE** — GAP-L19-3
  stands; no value exists; route S4.
- The profile-level `explicit_terms` already in the acceptance packages are
  correctly typed for the A1–A4 harness and are **not** re-labelled as
  `CycleSamples` terms.
- Leaf 92 obligation (a) position unchanged: inputs (i) Betti/profile
  identification, (ii) explicit sampling terms, (iii) certified rational period
  all remain open; (i) and (ii) share step S1. Leaf 92, R3.H2, root: OPEN.
