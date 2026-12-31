# Leaf-92 obligation (a), joint inputs (i)+(ii) — step S1: one shell instantiation for the first join quotient host (Dec 31, 2026)

Work_id: `hodge-leaf92-s1-instantiation-20261231`. Lane: main-chat subagent
lane, Dec 31, 2026, America/Whitehorse. Subject: route step S1 of
`docs/LEAF92-EXPLICIT-TERMS-20261231.md` §5 — fix one shell instantiation
for the first join quotient host, in the vocabulary of the staged Dec31h
package (`LeafBridge.CycleSamples`, Bridge.lean; shell types in
`OMAStatements/S_wp_hodge_conjecture.lean`, staged on the recurrence share
at `dec31h-qual-20261231/pkg/`, byte-identical to upstream's manifest per
`docs/DEC31H-CYCLESAMPLES-QUALIFICATION-20261231.md`).

**Typed outcome: S1 CARRIED TO ITS HONEST LIMIT — the instantiation is
written down with exactly seven named holes.** The parameters the finite
model fixes are fixed below with sources: the host (the alpha1 join
quotient resolution), `(s, k) = (2, 2)`, the character data, the cycle's
profile-level data, and the form's pairing shadow. The data the model does
not fix are recorded as `NEEDS_*` holes with production routes, in §3:
the ambient `n` (NEEDS_EMBEDDING), the host's equations
(NEEDS_HOST_EQUATIONS), the resolution's charts
(NEEDS_RESOLUTION_CHARTS), the form representative
(NEEDS_FORM_REPRESENTATIVE), the identification itself
(NEEDS_IDENTIFICATION — input (i)), the chain terms (NEEDS_CHAIN_TERMS —
input (ii) proper, route step S3), and the period value
(NEEDS_SIMPLEX_PERIOD_VALUE — route step S4, GAP-L19-3). **The first
blocking datum is the embedding**: until a projective embedding of the
quotient (or its resolution) is chosen and its invariant equations are
written, there is no `HSpace n` for any other datum to live in. Nothing
was fabricated; leaf 92, R3.H2 and the root remain OPEN.

Deliverable alongside this record: the draft Lean file
`lean/drafts/Leaf92S1Alpha1Instantiation.lean` (sha256
`3567ebd34af8f1d8788b467cd29786f817227eb1c8b89247f6ac701b1a1884ff`),
which compiles clean (rc 0, no diagnostics) on prod3 under the fleet
image `wst-lean:v4.35.0` (Lean 4.35.0), core Lean only, no imports, no
`sorry`, no axioms, no geometric theorem: it fixes the finite data of §2
as definitions, states the kernel-decidable checks on them (character
sums, the F114 quotient datum, the shell side condition `1 ≤ k ≤ s`) as
proved theorems, and names the seven holes as constructors of an
inductive type `S1Hole`. It is a data draft, NOT a qualification of any
geometric statement.

## 1. The host

The first join quotient host is the **alpha1 quotient resolution**:

- The Fermat threefold `X^3_114` is the degree-114 Fermat hypersurface
  `x_0^114 + x_1^114 + x_2^114 + x_3^114 + x_4^114 = 0` in `P^4`, with
  diagonal group `G = {g ∈ (Z/114)^5 : Σ g_i = 0}` (U15 §0, citing
  `docs/FERMAT_114_CARRIER_GEOMETRIC_AUDIT.md`).
- `alpha1 = (1, 25, 43, 57, 102)` (coordinate sum 228 = 2·114, a
  character of `G`). `K_alpha1 = ker(chi_alpha1) ≤ G`, `|K_alpha1| =
  114^3`; `Q_alpha1 = X^3_114 / K_alpha1` (singular); `U_alpha1` is a
  smooth projective resolution of `Q_alpha1` (U15 §0). F05 calls
  `Y1 = X^3 / ker(chi_alpha1)` "the first quotient Y1 of the join" and
  verifies its ruled source and birational torus model (the Kummer
  relation `w^114 = x_0 · x_1^25 · x_2^43 · x_3^57` holds as an exponent
  identity; F05 §3, cross-node receipt `cd494695…`).
- The second join quotient is `U_(39,63,68,80,92)` (alpha2, F07 join
  orbit b). The F114 review (§§C, F) produced the existence-level
  `r = 2` Bloch–Srinivas diagonal certificate for BOTH resolutions, at
  the same classical standard — this is the pair of resolutions the
  explicit-terms lane's S1 refers to, and alpha1 is the first.
- `U_alpha1` is a threefold: complex dimension 3. It is NOT the
  Fermat-114 carrier and NOT the bridge quotient
  `U_(39,57,63,80,103)` (F07 control A), for which no domination input
  exists (proper-support record, GAP-PS-3); the bridge character is
  recorded in the draft file only to keep it distinct.

## 2. The complete shell checklist, datum by datum

`CycleSamples` is universally quantified over its whole context; for the
leaf application the instantiation must fix the data in rows 1–7 below
(rows 8–10 are universally quantified context — the antecedent must hold
for ALL of them, so S1 does not fix them; they are listed because the
task's checklist requires them and because condition (iv) consumes row
10). Types are verbatim from the staged package.

| # | Datum | Shell type (verbatim) | Status |
|---|-------|----------------------|--------|
| 1 | ambient `n` | `n : ℕ`; ambient `V := HSpace n`, `HSpace n := (Fin (n+1) × Fin (n+1)) → ℂ`; points via `projPt (z : Fin (n+1) → ℂ)` | **NEEDS_EMBEDDING** (§3.1) |
| 2 | `s` | `s : ℕ`, host dimension `s+1` | **FIXED: `s = 2`** (host is a threefold, U15 §0) |
| 3 | `k` | `k : ℕ`, `1 ≤ k`, `k ≤ s` | **FIXED: `k = 2`** ((2,2) class; side conditions hold with equality — proved in the draft file) |
| 4 | host `X` | `X : Set (HSpace n)` with `SmoothProj n (s+1) X`, i.e. a `ProjAlg n X` witness (a set of homogeneous `MvPolynomial (Fin (n+1)) ℂ` equations whose projectivised zero locus is `X`) + `IsConnected X` + per-point chart data (`HolLiftInto` lift `g`, continuous inverse `h`, injective `fderiv ℝ`) | **NEEDS_HOST_EQUATIONS + NEEDS_RESOLUTION_CHARTS** (§3.2–3.3); the host's identity as `U_alpha1` is fixed (§1) |
| 5 | cycle `c` | `c : Chain (2k) (HSpace n)`, `Chain k E := Simplex k E →₀ ℚ` (finitely supported rational function on continuous simplices), with `ChainIn X c`, `IsSmoothChain c`, `IsCycle c`, and annihilation by every `OffDiagonalTest X (s+1) k ω` | **PARTIAL at profile level** (§2.1); as a chain: **NEEDS_CHAIN_TERMS + NEEDS_IDENTIFICATION** |
| 6 | form `η` | `η : AmbientForm (HSpace n) (2*k)`, `AmbientForm E m := E → E [⋀^Fin m]→L[ℝ] ℂ`, with `∀ r, ContDiff ℝ r η` and the `(k,k)`-type condition tested on holomorphic lifts (closedness `extDeriv η = 0` on lifts; rotation eigenvalue `z^k (star z)^k`) | **NEEDS_FORM_REPRESENTATIVE** (§3.4); pairing shadow supplied (§2.2) |
| 7 | context hypotheses | `hq`: every smooth cycle has rational real `η`-period; `hpos`: `0 < (period η c).re`; `hy`: `η`-periods vanish on smooth cycles of smooth `s`-dimensional subvarieties | **NOT SUPPLIED** as shell statements (§2.3) |
| 8 | retraction `R`, radius `r` | `R : C(V, V)`, `∀ m, ContDiff ℝ m R`, `R x = x` on `X`, `dist y x < 4r → R y ∈ X`; `r : ℝ`, `0 < r` | Universally quantified — not S1 data (§2.4) |
| 9 | cover `u` | `m : ℕ`, `u : Fin m → V`, `u i ∈ X`, `r`-dense in `X` | Universally quantified — not S1 data (§2.4) |
| 10 | interpolation `D` | `D : (Fin (2k+1) → Fin m) → Simplex (2k) V` with `D v t = R (Σ i, t.val i • u (v i))` | Universally quantified — not S1 data; consumed by condition (iv) via `simplexPeriod η (D (h ∘ v))` (§2.4) |

The conclusion-side data (`C : ℕ`, and per mesh `ε` the tuple
`(l, z, h, w)`) are NOT S1 data: `C` is S2's output (Hilbert function of
the carrying subset) and `(l, z, h, w)` is S3's.

### 2.1 What the finite model supplies for the cycle (row 5)

All of it at character/profile level over `ℚ(ζ_114)`, none of it as a
chain of simplices:

- The distinguished class is the join package's **β** (candidate
  `join-mixed-divisor-orbit1-20261231`, `construction_type:
  join_construction`), built from BOTH characters: `U_j = Psi_1^t
  PD(A^j delta_1)` with `A = g_0` the alpha1 character, `V_j = Psi_2^t
  PD(B^j delta_2)` with `B = g_0^3 g_2 g_4^{-2}` the alpha2 character
  (exponent check `3·39 + 68 − 2·92 = 1` recorded in the package), and
  `D_0 = Σ_{j=0}^{113} (U_{j+76} − U_{j+38}) ⊗ V_{−j}` (package field
  `algebraic_data.coordinate_data`).
- `explicit_terms`: one term `{coeff: "1", representative:
  [1, 7, 78, 79, 86, 91], type: "pham_marked_orbit"}` — a marked Pham
  orbit representative (coordinate sum 342 = 3·114; checked in the draft
  file). As the explicit-terms record §3 established, this reconstructs
  a profile vector; it contains no points of `X`, no simplices, no
  weights, and is NOT re-labelled here as chain data.
- `claimed_profile`: the profile identity `[profile(β)] = (γ/108) ·
  [profile(c_O)]`, strengthened integrally to exact denominator 18
  (Dec31h §3; replay-verified in the Dec31e intake).
- The Gysin/cup data of the two supports, produced by our own lane and
  passing the acceptance harness A1–A4 (`docs/F114-GYSIN-CUP-SELF-
  PRODUCTION-20261231.md`): cross matrix `C` with `2166·C` reproducing
  `tensor.csv` at all 1,296 entries, Fourier diagonalisation over
  `ℚ(ζ_114)`, Smith diagonal forced to `[1 ×34, 19, 19]`.
- The finite-model counterpart of the off-diagonal annihilation
  hypothesis is β's construction from the two character projectors
  (`Psi_1`, `Psi_2` Gysin maps): β is a pure character component, which
  is what annihilation by off-diagonal test forms says in the model's
  vocabulary. This is a counterpart, not a transport — the transport is
  NEEDS_IDENTIFICATION.

### 2.2 What the finite model supplies for the form (row 6)

Only η's **pairing shadow**: the join package's `stated_pairing` is
`−72γ` (`relation.kind: equal_to_minus72gamma`), an identity in the
finite Betti model, replay-verified exactly in the Dec31e intake
(Dec31h §3: "PRESENT as a finite-model identity; NOT a period"). No
coefficients of any ambient form, in any coordinates, exist in-tree.
The F114 review's quotient datum for the alpha2 side, `A = 13·alpha2
mod 114 = (51, 21, 86, 14, 56)` (primitive; §A, verified exactly on two
nodes), is character data of the same kind — it constrains which
character component η must pair against, and is recorded in the draft
file; it is not a form.

### 2.3 The context hypotheses (row 7)

- `hpos`: the model's shadow is `−72γ ≠ 0`. But `hpos` is a statement
  about the real number `(period η c).re` in the shell; `−72γ` is an
  element of `ℚ(ζ_114)` in a finite model. Neither its nonvanishing nor
  any sign transfers without NEEDS_IDENTIFICATION, and no measured
  `(Z, y)` period pair exists for the exceptional direction (GAP-L19-2,
  per the explicit-terms record §4.3). Status: NOT SUPPLIED.
- `hq`, `hy`: universal statements over all smooth cycles of the host
  (resp. of its `s`-dimensional subvarieties). No finite-model
  counterpart exists in-tree. Status: NOT SUPPLIED — they are proof
  obligations of the eventual application, not data S1 can stipulate.

### 2.4 The universally quantified data (rows 8–10)

`R`, `r`, `u`, `D` are bound by `∀` in `CycleSamples` itself, before the
existential conclusion: an S1 instantiation neither may nor needs to
fix them, and fixing one choice would weaken the antecedent. Two honest
notes: (a) no explicit retraction `R` for any embedding of any Fermat-114
host exists in-tree — irrelevant to S1, but it means the antecedent's
hypotheses are themselves non-vacuous only by the classical tubular-
neighbourhood existence for smooth projective `X`, which is a paper-level
fact, not an in-tree datum; (b) row 10 is where `simplexPeriod` enters:
condition (iv) evaluates `simplexPeriod η (D (h ∘ v))`, so S4's period
step must work for the universally quantified affine `D`, which is
exactly why the explicit-terms record §5 S4 observes that
`simplexPeriod` on an affine simplex is a universal rational expression
in the vertex data — that part of S4 does not wait on a choice of `D`,
but it does wait on η (row 6) and on the identification (row 5).

## 3. The holes, in blocking order, with production routes

### 3.1 NEEDS_EMBEDDING — the first blocking datum

`n` is unfixed for `U_alpha1`, and every other shell datum is typed in
`HSpace n`, so this hole blocks all others. What is fixed: the covering
threefold's `n = 4` (§1). What does not work: using `n = 4` for the
quotient — `Q_alpha1` is a quotient of `X^3_114 ⊆ P^4` by `K_alpha1`;
`P^4 / K_alpha1` is not `P^4`, and no map `Q_alpha1 → P^4` (let alone an
embedding of the resolution) is written in-tree. The F05 torus model is
birational (a Kummer-type model of the quotient's function field), not a
projective embedding, and it models the singular quotient's birational
class, not the resolution. **Production route:** choose a
`K_alpha1`-linearised, sufficiently divisible power `O(d)` on `P^4`
whose `K_alpha1`-invariant sections descend to a very ample bundle on
`Q_alpha1` (concretely: compute the invariant monomial space
`H^0(P^4, O(d))^{K_alpha1}` for the first `d` making the descended
bundle very ample — a finite exact computation in the character model,
since `K_alpha1` acts diagonally); the descended embedding
`Q_alpha1 ↪ P^{N}` with `N = dim H^0(P^4, O(d))^{K_alpha1} − 1` then
fixes `n := N` for the singular quotient, and the resolution's `n` is
the same once the resolution is taken inside that embedding (route
3.3). The equations those coordinates must satisfy are row 4's content
(3.2): homogeneous polynomials in `Fin (n+1)` variables, `K_alpha1`-
invariant on the nose (they are pullbacks of the descended ideal),
vanishing exactly on the projectivised quotient, and including the
Fermat equation's invariant descendants.

### 3.2 NEEDS_HOST_EQUATIONS

`ProjAlg n X` requires the actual equation set. In-tree we hold: the
Fermat equation on the cover; the group action data (`G`, `K_alpha1`,
`|K_alpha1| = 114^3`, the character). We do not hold: invariant-ring
generators for `K_alpha1` acting on `ℂ[x_0,…,x_4]`, nor the relations
among them cutting out the quotient. **Production route:** compute the
invariant ring by character decomposition (each graded piece is a
character-eigenspace count of exactly the kind the lab's profile drivers
already perform — the `(s,t)`-residue counts of the proper-support
record are the same computation at the level of `H^{3,0}`), take the
first graded piece giving the 3.1 embedding, and compute its relation
ideal by exact linear algebra over `ℚ` in that degree range. Output:
the `equations : Set (MvPolynomial (Fin (n+1)) ℂ)` witness, with
homogeneity certificates per equation.

### 3.3 NEEDS_RESOLUTION_CHARTS

`SmoothProj` is not just `ProjAlg`: at every point it demands chart data
in the shell's form. `U_alpha1` is used purely existentially in-tree
(U15 §3: "a smooth projective resolution"; the Bloch–Srinivas argument
needs only existence plus the domination). No blowup sequence, no
stratification, no chart atlas for this resolution exists in-tree.
**Production route:** resolve the descended quotient (3.1) explicitly —
the quotient's singularities are finite diagonal-quotient singularities,
so a toric-style resolution of the Kummer/torus model (F05 §3) is the
cheapest concrete candidate — and record, per stratum, the shell's
chart tuple `(U, V, g, h)` with the `HolLiftInto` data. This is the
largest of the three embedding-side holes and the one with no finite
shortcut; it is classical geometry work, stated here at its true size.

### 3.4 NEEDS_FORM_REPRESENTATIVE

η must be given as an ambient alternating multilinear map with
coefficients, smooth of all orders, of `(k,k)` type on the host's
tangent spaces. The model's data (§2.2) fixes η's character component
and its pairing against β, nothing more. **Production route:** once
3.1–3.3 fix coordinates and charts, η is to be produced as the ambient
extension of the character-eigensection the model names — in practice a
polynomial representative built from the same monomial data as the
projector `P` of the F114 review §D (the single-character projector over
`ℚ(ζ_114)`, rationalised as the orbit projector), with the type and
closedness conditions then checked on the charts of 3.3. Naming the
representative before the embedding exists would be fabrication; this
lane does not do it.

### 3.5 NEEDS_IDENTIFICATION (input (i) — the shared step)

Even with 3.1–3.4 in hand, S1 is complete only when the finite model's β
is identified with the shell cycle `c` and the model's pairing with
`(period η c).re` — the Betti/profile identification, Gysin record
REDUCED item (iii), standing per F114 review §E. This is obligation
(a)(i) itself; the explicit-terms record's conclusion stands and is now
sharper: **(i) and S1 are one work item, and its concrete content is
exactly 3.1–3.5** — an embedding, its equations, a resolution with
charts, a form representative, and the identification of β and of the
pairing under them.

### 3.6 NEEDS_CHAIN_TERMS and NEEDS_SIMPLEX_PERIOD_VALUE (not S1)

NEEDS_CHAIN_TERMS is input (ii) proper (route S3): it waits on S2's
carrying-subset equations inside the S1 host, per the explicit-terms
record §5. NEEDS_SIMPLEX_PERIOD_VALUE is route S4 / GAP-L19-3:
`simplexPeriod` is `noncomputable` (`Classical.choose` parametrisation +
Bochner integral, statements file line 148) and no value of it exists
anywhere in the tree (grep-confirmed by two lanes). Neither is an S1
deliverable; both are recorded here so the instantiation's boundary is
exact.

## 4. What S1's completion would unlock, and what it would not

- **Unlocks S2.** With `(n, X, η)` fixed in the shell's vocabulary, S2's
  step — explicit resolution-center equations for the β support inside
  this host, `Z` taken to be that support, and its Hilbert function
  computed exactly — has a host to attach to, and its output is the
  growth constant `C` certifying rank bound (i). Until S1 lands, S2
  has no host (explicit-terms record §5, final paragraph — unchanged).
- **Unlocks the statement of S3.** The per-mesh `(l, z, h, w)` generator
  is a construction on `X ⊆ HSpace n`; it cannot even be stated before
  `n` and `X` exist as shell data.
- **Does NOT supply the period.** Condition (iv)'s value — a
  `simplexPeriod` evaluation, GAP-L19-3 — remains its own step (S4)
  even after S1 completes; §2.4(b) records why S4 is nevertheless
  well-posed once η is a polynomial representative (universal rational
  expression in the vertex data of the affine `D`).
- **Does NOT discharge `hq`/`hpos`/`hy`** (§2.3), does not prove
  `CycleSamples` for this host, and does not advance obligation (b)
  (universal proper-support) or (c) (the formal port). It converts
  leaf-92 obligation (a)'s inputs (i)+(ii) from two named gaps into one
  work item with a five-part concrete content (§3.5) and a blocking
  order (embedding → equations → charts → form → identification).

## 5. Verdicts

- S1: **CARRIED TO ITS HONEST LIMIT** — host, `(s, k)`, character data,
  cycle profile data, and pairing shadow fixed with sources (§§1–2);
  seven holes named, first blocker = NEEDS_EMBEDDING, each with a
  production route (§3). Draft Lean data file produced and compiled
  rc 0 on prod3 (fleet image `wst-lean:v4.35.0`); it is a draft, not a
  qualification.
- Input (i): **NEEDS_IDENTIFICATION**, now with concrete content
  (§3.5). Input (ii): unchanged — **NEEDS_EXPLICIT_TERMS**, its S1 part
  being this record. Input (iii): unchanged —
  **NEEDS_SIMPLEX_PERIOD_VALUE** (GAP-L19-3).
- Leaf 92, R3.H2, root: **OPEN**. No other position in the tree changes.
