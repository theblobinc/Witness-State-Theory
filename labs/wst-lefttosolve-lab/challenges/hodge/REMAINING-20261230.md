# wp-hodge-conjecture - what is left to be solved (ledger of 2026-12-30)

Canonical ledger for the lefttosolve / open-math-agents (OMA) Hodge tree, computed
mechanically from the copies imported into our own tree - not from the GitHub API.

- Imported source: lefttosolve2/open-math-agents @ main HEAD 5a5887fc46e7df78fc997c898e0e174e1ba30b28
- Mirror in our tree: labs/wst-hodge-lab/upstream/open-math-agents/ (manifest labs/wst-hodge-lab/upstream/open-math-agents-MANIFEST.json, sha256 8337f9000a2dd049a76c9746af54cc209ced270ce2d076adf739f0b07a30bd33)
- Working copies: labs/wst-hodge-lab/lean/imported/open-math-agents/
- Citations for every file below: labs/wst-hodge-lab/docs/OMA-CITATIONS-20261230.md (+ .json)
- Unmerged PR-branch set (Patrick Kelava): labs/wst-hodge-lab/upstream/open-math-agents-pr-branches/ - see section 6.
- Licence: Apache-2.0 throughout; credit headers in the files are the attribution of record.

## 1. The count, recomputed from our imported copy

- Problem nodes in the tree: 442 (root + every reduction step).
- Nodes with a proof file in main: 233.
- Nodes split by at least one reduction: 131 (159 reduction files).
- Nodes closed by the fixpoint (proved, or some reduction whose every step is closed): 249.
- FRONTIER LEAVES (no proof file, no reduction): 92 - R1: 26, R2: 38, R3: 28.
- Root wp-hodge-conjecture closed: NO.

Reconciliation with the earlier same-day count of 96 frontier leaves: that count was
taken at upstream HEAD d32ff8e1 with 229 proof files. Between d32ff8e1 and the imported
HEAD 5a5887fc, upstream added exactly 4 proof files, all in the R2 branch: the frontier
fell 96 -> 92 (R2: 42 -> 38) and the closure fixpoint rose 245 -> 249. The two counts are
consistent; 92 is the frontier at the HEAD we actually hold.

Text-level sorry scan of the imported set: the ONLY sorry in all 393 Lean files is the
statement file's own theorem main (by design - the statement is the problem). Every
reduction and proof file is sorry-free as text. "Proved in main" remains the registry's
claim until we compile the files ourselves - see the usability section (5).

## 2. The three cores and the cheapest paths

Every root branch bottoms out at the same mathematical core - intermediate cycles
(2 <= k <= d-2) on arbitrary smooth projective varieties:

- R1.H3 (via reduction R1 of the root: H1 Lefschetz (1,1) CLOSED, H2 classical 1-cycles CLOSED, H3 OPEN)
- R2.H3 (H1, H2 CLOSED; H3 OPEN)
- R3.H2 (H1 CLOSED; H2 OPEN)

Cheapest completions (fewest frontier leaves on a single root-to-leaf chain):

- Via R1: ONE leaf - wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.H1 (leaf 12 below; weak approximation / finite mesh).
- Via R3: ONE leaf - wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1 (leaf 92 below; finite-system exactness).
- Via R2 through our L2 node (wp-hodge-conjecture.R2.H3.R3.H1): TWO leaves under its R1 reduction - leaves 63 and 64 below.

Honesty note: "one leaf left" on the R1 and R3 chains means one leaf of a self-similar
formal tree. That leaf quantifies over all smooth projective varieties and encodes the
geometric content of the conjecture itself; it is the Millennium core, not a computation.

## 3. Classification of the frontier leaves

Each leaf is classified by the character of its statement (the def Hk body in its parent
reduction file, quoted in full in section 4):

- (i) formalization / analytic-encoding leaf: a statement about the OMA shell's own
  machinery (chains, periods, ambient forms, neighborhoods, de Rham representation in
  the shell) - real analysis/topology the shell needs, not Hodge theory proper.
- (ii) genuine geometric content: read mathematically, the statement asserts Hodge-type
  content for general smooth projective varieties.
- (iii) finite / computational: finite-dimensional linear algebra over Q or C, Farkas
  alternatives, rank counts - no quantification over the geometry of varieties.

Totals: (i) 46, (ii) 37, (iii) 9. By branch: R1 (i) 16 / (ii) 9 / (iii) 1; R2 (i) 16 / (ii) 19 / (iii) 3; R3 (i) 14 / (ii) 9 / (iii) 5.

Classification is a judgement call at the margins; leaves where the call is close carry
an explicit "(judgement call)" remark in their character note.

## 4. The frontier leaves, with their statements

Statement text is the def Hk : Prop body extracted verbatim from our imported copy of
the parent reduction file. A small number are truncated at 8,000 characters and marked.

### Branch R1 (26 leaves)

#### `wp-hodge-conjecture.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Lefschetz (1,1)-range conclusion, ambient bound n<=150: a period-vanishing (d-1)-cycle is homologous to a small-support cycle, for all smooth projective X.

```lean
def H1 : Prop :=
  ∀ n d : ℕ, n ≤ 150 → ∀ (X : Set (HSpace n)), SmoothProj n d X → 2 ≤ d →
  ∀ c : Chain (2 * (d - 1)) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) (2 * (d - 1)), OffDiagonalTest X d (d - 1) ω → period ω c = 0) →
  ∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n (d - 1) Y ∧
    ∃ a : Chain (2 * (d - 1)) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain (2 * (d - 1) + 1) (HSpace n), ChainIn X b ∧ boundary (2 * (d - 1)) b = c - a
```

#### `wp-hodge-conjecture.R1.H1.R1.H1.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Same (1,1)-range conclusion as the n<=150 sibling, band 150<n<=300 (the banding is a shell artefact; the content is identical).

```lean
def H2 : Prop :=
  ∀ n d : ℕ, 150 < n → n ≤ 300 → ∀ (X : Set (HSpace n)), SmoothProj n d X → 2 ≤ d →
  ∀ c : Chain (2 * (d - 1)) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) (2 * (d - 1)), OffDiagonalTest X d (d - 1) ω → period ω c = 0) →
  ∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n (d - 1) Y ∧
    ∃ a : Chain (2 * (d - 1)) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain (2 * (d - 1) + 1) (HSpace n), ChainIn X b ∧ boundary (2 * (d - 1)) b = c - a
```

#### `wp-hodge-conjecture.R1.H2.R1.H1.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H2.R1.H1.R1.lean`
- Class: (iii)
- Character: Finite period linear algebra: finitely many (1,1) test forms detect all functionals, and any r+1 top-degree test forms are rationally dependent over periods.

```lean
def H2 : Prop :=
  ∀ (n m : ℕ) (X : Set (HSpace n)), SmoothProj n (2+m) X → 0 < m →
  ∃ (r : ℕ) (θ : Fin r → AmbientForm (HSpace n) 2),
    (∀ i, OffDiagonalTest X (2+m) 1 (θ i)) ∧
    (∀ cf : Fin r → ℂ,
      (∀ c : Chain 2 (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
        ∑ i, cf i * period (θ i) c = 0) → ∀ i, cf i = 0) ∧
    ∀ Ω : Fin (r+1) → AmbientForm (HSpace n) (2*(1+m)),
      (∀ i, OffDiagonalTest X (2+m) (1+m) (Ω i)) →
      ∃ cf : Fin (r+1) → ℂ, (∃ i, cf i ≠ 0) ∧
        ∀ a, ChainIn X a → IsSmoothChain a → IsCycle a →
          ∑ i, cf i * period (Ω i) a = 0

/-- Compatibility of forward cup with periods, on any path whose
two endpoints are smooth. No inverse or rank assumption. -/
```

#### `wp-hodge-conjecture.R1.H2.R1.H1.R1.H4`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H2.R1.H1.R1.lean`
- Class: (i)
- Character: Neighborhood/two-open moving lemma: cycles near an algebraic subset can be moved onto it inside a neighborhood. Shell analytic infrastructure.

```lean
def H4 : Prop :=
  ∀ (n : ℕ) (X T : Set (HSpace n)), ProjAlg n X → T ⊆ X → ProjAlg n T →
    ∃ V : Set (HSpace n), IsOpen V ∧ T ⊆ V ∧
    (∀ (j : ℕ) (a : Chain j (HSpace n)), ChainIn (X ∩ V) a → IsCycle a →
      ∃ u, ChainIn T u ∧ IsCycle u ∧ ∃ b, ChainIn X b ∧ boundary j b = a-u) ∧
    ∀ Y U : Set (HSpace n), Y ⊆ X → IsOpen U → Y ⊆ U ∪ V →
      ∀ (j : ℕ) (a : Chain j (HSpace n)), ChainIn Y a → IsCycle a →
        ∃ u, ChainIn Y u ∧ IsCycle u ∧
          (∀ s, u s ≠ 0 → (∀ x, s x ∈ U) ∨ (∀ x, s x ∈ V)) ∧
          ∃ b, ChainIn Y b ∧ boundary j b = a-u
```

#### `wp-hodge-conjecture.R1.H2.R1.H2.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H2.R1.H2.R1.lean`
- Class: (ii)
- Character: Lefschetz (1,1) input in shell form: existence of a smooth type-(1,1) form and functional detecting a given 2-cycle class.

```lean
def H1 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (k+1) X →
    ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
    (∀ η, OffDiagonalTest X (k+1) k η → period η c = 0) →
    ∃ (θ : AmbientForm (HSpace n) 2) (L : Chain 2 (HSpace n) →ₗ[ℚ] ℚ)
      (z : Chain (2*k+2) (HSpace n)),
      (∀ j : ℕ, ContDiff ℝ j θ) ∧
      (∀ (V : Set (HChartSpace (k+1))) g, HolLiftInto X V g → ∀ u ∈ V,
        let f := fun t => projPt (g t)
        let D := fderiv ℝ f u
        (∀ v : Fin 3 → HChartSpace (k+1), extDeriv θ (f u) (fun i => D (v i)) = 0) ∧
        ∀ z : ℂ, ‖z‖ = 1 → ∀ v : Fin 2 → HChartSpace (k+1),
          θ (f u) (fun i => D (z • v i)) = (z * star z) * θ (f u) (fun i => D (v i))) ∧
      (∀ p, ChainIn X p → L (boundary 2 p) = 0) ∧
      (∀ v, ChainIn X v → IsSmoothChain v → IsCycle v → period θ v = (L v : ℂ)) ∧
      ChainIn X z ∧ IsCycle z ∧
      let front : C(BarySimplex 2, BarySimplex (2*k+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin 3 => (⟨i.val,by omega⟩ : Fin (2*k+3))),
          _root_.stdSimplex.continuous_map _⟩
      let rear : C(BarySimplex (2*k), BarySimplex (2*k+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin (2*k+1) => (⟨2+i.val,by omega⟩ : Fin (2*k+3))),
          _root_.stdSimplex.continuous_map _⟩
      let cap := Finsupp.linearCombination ℚ (fun s : Simplex (2*k+2) (HSpace n) =>
        L (Finsupp.single (s.comp front) 1) • Finsupp.single (s.comp rear) (1 : ℚ)) z
      ∃ b, ChainIn X b ∧ boundary (2*k) b = c - cap

/-- Local Poincare data for any closed (1,1)-form. On a sufficiently
fine good cover take (1,0) primitives and integrate them on smooth edges.
The differences have holomorphic primitives on pairwise intersections.
No rationality, integral defects or Hodge cycle enter here. -/
```

#### `wp-hodge-conjecture.R1.H3.R1.H1.R1.H1.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H1.R1.H1.R1.lean`
- Class: (i)
- Character: Barycentric cut/subdivision machinery for a nonzero rational functional on projective-space chains. Shell chain machinery.

```lean
def H2 : Prop :=
  ∀ (n k r : ℕ) (X : Set (HSpace n)), SmoothProj n (2*k+r) X → 1 ≤ r →
    let P : Set (HSpace n) :=
      {x | ∃ v : Fin (n+1) → ℂ, v ≠ 0 ∧ projPt v = x}
    ∀ L : Chain 2 (HSpace n) →ₗ[ℚ] ℚ,
    (∀ b, ChainIn P b → L (boundary 2 b) = 0) →
    (∃ z, ChainIn P z ∧ IsCycle z ∧ L z ≠ 0) →
    let cut := fun j : ℕ =>
      let front : C(BarySimplex 2, BarySimplex (j+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin 3 => (⟨i.val,by omega⟩ : Fin (j+3))),
          _root_.stdSimplex.continuous_map _⟩
      let rear : C(BarySimplex j, BarySimplex (j+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin (j+1) => (⟨2+i.val,by omega⟩ : Fin (j+3))),
          _root_.stdSimplex.continuous_map _⟩
      Finsupp.linearCombination ℚ (fun s : Simplex (j+2) (HSpace n) =>
        L (Finsupp.single (s.comp front) 1) • Finsupp.single (s.comp rear) (1 : ℚ))
    let A : ∀ m : ℕ, Chain (2*(k+m)) (HSpace n) →ₗ[ℚ] Chain (2*k) (HSpace n) :=
      Nat.rec (motive:=fun m => Chain (2*(k+m)) (HSpace n) →ₗ[ℚ] Chain (2*k) (HSpace n))
        LinearMap.id (fun i f => f.comp (cut (2*(k+i))))
    ∀ F : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ, (∀ b, ChainIn X b → F (boundary (2*k) b) = 0) →
    (∀ u : Chain (2*(k+r)) (HSpace n), ChainIn X u → IsSmoothChain u → IsCycle u →
      F (A r u) = 0) →
    ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c → F c = 0

/-- The inverse Lefschetz map on off-diagonal periods only. A rationally
linear extension makes evaluation available on continuous boundaries. -/
```

#### `wp-hodge-conjecture.R1.H3.R1.H1.R1.H1.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H1.R1.H1.R1.lean`
- Class: (i)
- Character: Sibling of the preceding cut/subdivision leaf (same parent reduction). Shell chain machinery.

```lean
def H3 : Prop :=
  ∀ (n k r : ℕ) (X : Set (HSpace n)), SmoothProj n (2*k+r) X → 1 ≤ r →
    let P : Set (HSpace n) :=
      {x | ∃ v : Fin (n+1) → ℂ, v ≠ 0 ∧ projPt v = x}
    ∀ L : Chain 2 (HSpace n) →ₗ[ℚ] ℚ,
    (∀ b, ChainIn P b → L (boundary 2 b) = 0) →
    (∃ z, ChainIn P z ∧ IsCycle z ∧ L z ≠ 0) →
    let cut := fun j : ℕ =>
      let front : C(BarySimplex 2, BarySimplex (j+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin 3 => (⟨i.val,by omega⟩ : Fin (j+3))),
          _root_.stdSimplex.continuous_map _⟩
      let rear : C(BarySimplex j, BarySimplex (j+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin (j+1) => (⟨2+i.val,by omega⟩ : Fin (j+3))),
          _root_.stdSimplex.continuous_map _⟩
      Finsupp.linearCombination ℚ (fun s : Simplex (j+2) (HSpace n) =>
        L (Finsupp.single (s.comp front) 1) • Finsupp.single (s.comp rear) (1 : ℚ))
    let A : ∀ m : ℕ, Chain (2*(k+m)) (HSpace n) →ₗ[ℚ] Chain (2*k) (HSpace n) :=
      Nat.rec (motive:=fun m => Chain (2*(k+m)) (HSpace n) →ₗ[ℚ] Chain (2*k) (HSpace n))
        LinearMap.id (fun i f => f.comp (cut (2*(k+i))))
    ∀ η, OffDiagonalTest X (2*k+r) (k+r) η →
    (∀ u, ChainIn X u → IsSmoothChain u → IsCycle u → period η u = 0) ∨
    ∃ β, OffDiagonalTest X (2*k+r) k β ∧
      ∃ G : Chain (2*k) (HSpace n) →ₗ[ℚ] ℂ,
        (∀ b, ChainIn X b → G (boundary (2*k) b) = 0) ∧
        (∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
          G c = period β c) ∧
        ∀ u : Chain (2*(k+r)) (HSpace n), ChainIn X u → IsSmoothChain u → IsCycle u →
          period η u = G (A r u)
```

#### `wp-hodge-conjecture.R1.H3.R1.H1.R1.H3.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H1.R1.H3.R1.lean`
- Class: (i)
- Character: Local-to-neighborhood propagation of period vanishing near an algebraic subset, n<=300. De Rham/neighborhood infrastructure of the shell.

```lean
def H1 : Prop :=
  ∀ (n d : ℕ), n ≤ 300 → ∀ (X : Set (HSpace n)), SmoothProj n d X →
    ∀ T : Set (HSpace n), T ⊆ X → ProjAlg n T →
    ∀ (j : ℕ) (L : Chain j (HSpace n) →ₗ[ℚ] ℚ),
      (∀ b, ChainIn X b → L (boundary j b) = 0) →
      (∀ a, ChainIn T a → L a = 0) →
      ∃ V, IsOpen V ∧ T ⊆ V ∧ ∀ u, ChainIn (X ∩ V) u → IsCycle u → L u = 0
```

#### `wp-hodge-conjecture.R1.H3.R1.H1.R1.H3.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H1.R1.H3.R1.lean`
- Class: (i)
- Character: Same local-to-neighborhood propagation, band n>300.

```lean
def H2 : Prop :=
  ∀ (n d : ℕ), 300 < n → ∀ (X : Set (HSpace n)), SmoothProj n d X →
    ∀ T : Set (HSpace n), T ⊆ X → ProjAlg n T →
    ∀ (j : ℕ) (L : Chain j (HSpace n) →ₗ[ℚ] ℚ),
      (∀ b, ChainIn X b → L (boundary j b) = 0) →
      (∀ a, ChainIn T a → L a = 0) →
      ∃ V, IsOpen V ∧ T ⊆ V ∧ ∀ u, ChainIn (X ∩ V) u → IsCycle u → L u = 0
```

#### `wp-hodge-conjecture.R1.H3.R1.H1.R2.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H1.R2.lean`
- Class: (i)
- Character: Hard Lefschetz package as finite data: a finite-dimensional space carrying operators D,U,W with sl2 relations, a primitive projector and a period-detection equivalence. Finite-model encoding (judgement call: the content is Hard Lefschetz, the form is a finite shell model).

```lean
def H1 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  ∃ (l : ℕ) (α : Chain 2 (HSpace n) →ₗ[ℚ] ℚ)
    (h : (r : ℕ) → Chain (2*r) (HSpace n) → Fin l → ℂ)
    (D U W P Q : Module.End ℚ (Fin l → ℂ)),
    (∀ x, W (D x) = D (W x) - (2:ℚ) • D x ∧ W (U x) = U (W x) + (2:ℚ) • U x ∧
      D (U x) = U (D x) - W x ∧ (D^(d+1)) x = 0 ∧ (U^(d+1)) x = 0 ∧
      P (D x) = D (P x) ∧ P (W x) = W (P x) ∧
      Q (D x) = D (Q x) ∧ Q (W x) = W (Q x)) ∧
    (∀ r ≤ d, ∀ c : Chain (2*r) (HSpace n), ChainIn X c → IsCycle c →
      IsSmoothChain c → W (h r c) = (2*(r:ℚ)-d) • h r c ∧ Q (h r c) = h r c ∧
      (P (h r c) = h r c ↔ ∀ ω, OffDiagonalTest X d r ω → period ω c = 0)) ∧
    (∀ r ≤ d, ∀ x, W x = (2*(r:ℚ)-d) • x → Q x = x →
      ∃ c, ChainIn X c ∧ IsCycle c ∧ IsSmoothChain c ∧ h r c = x) ∧
    (∀ b, ChainIn {x | ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = x} b →
      α (boundary 2 b) = 0) ∧
    ∀ r < d, ∀ c a, ChainIn X c → IsCycle c → IsSmoothChain c →
      ChainIn X a → IsCycle a → IsSmoothChain a → h r c = D (h (r+1) a) →
      let t := 2*r
      let f : C(BarySimplex 2,BarySimplex (t+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin 3 => (⟨i.val, by omega⟩ : Fin (t+3))),
          _root_.stdSimplex.continuous_map _⟩
      let g : C(BarySimplex t,BarySimplex (t+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin (t+1) => (⟨2+i.val, by omega⟩ : Fin (t+3))),
          _root_.stdSimplex.continuous_map _⟩
      ∃ b, ChainIn X b ∧ boundary t b = c -
        Finsupp.linearCombination ℚ (fun s : Simplex (t+2) (HSpace n) =>
          α (Finsupp.single (s.comp f) 1) • Finsupp.single (s.comp g) (1 : ℚ)) a
```

#### `wp-hodge-conjecture.R1.H3.R1.H1.R2.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H1.R2.lean`
- Class: (i)
- Character: Strong deformation retraction of a neighborhood of an algebraic subset onto the subset. Topological infrastructure.

```lean
def H3 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
    ∀ T : Set (HSpace n), T ⊆ X → ProjAlg n T →
    ∃ (V : Set (HSpace n)) (K : C((↥(X ∩ V)) × ℝ, HSpace n)),
      IsOpen V ∧ T ⊆ V ∧ (∀ x t, K (x,t) ∈ X) ∧
      (∀ x, K (x,0) = x.val) ∧ ∀ x, K (x,1) ∈ T
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: CHEAPEST R1 PATH LEAF. Weak approximation / finite mesh: a Hodge-type cycle (2<=k, k+2<=d) admits finite mesh data such that every finite family of test probes and every tolerance admit a rational approximant chain. This is the geometric core of the R1 branch.

```lean
def H1 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  ∀ k : ℕ, d ≤ 2*k → k+2 ≤ d →
  ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω, OffDiagonalTest X d k ω → period ω c = 0) →
  let E := HSpace n
  let j := 2*k
  let U := Fin (k+1) → Fin (n+1) → ℂ
  ∃ (m s : ℕ) (P : Fin s → Fin m → Fin (k+1) × Fin (n+1))
  (v : U) (B : ℝ),
  let Q := fun (w : Fin s → ℂ) (A : U) =>
  ∑ i, w i * ∏ l, A (P i l).1 (P i l).2
  let test := fun (x : E) (A : U) =>
  fun row col => A row col - ∑ h, A row h * x (h,col)
  let z := fun (σ : Simplex j E) (i : Fin (j+1)) => σ (_root_.stdSimplex.vertex i)
  ∀ F : Finset U, ∀ τ > (0:ℝ),
  ∃ (w : Fin s → ℂ) (r : Chain j E), ‖w‖ ≤ B ∧ Q w v = 1 ∧
    ChainIn X r ∧ IsCycle r ∧ (∃ e, ChainIn X e ∧ boundary j e = c - r) ∧
    (∀ σ, r σ ≠ 0 → ∀ x y, dist (σ x) (σ y) < τ) ∧
    (∑ σ ∈ r.support with τ ≤ ∑ A ∈ F, ‖Q w (test (z σ 0) A)‖,
      |(r σ : ℝ)| * ∏ i : Fin j, dist (z σ i.succ) (z σ i.castSucc)) < τ
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.lean`
- Class: (i)
- Character: Uniform analytic bound: one constant C controls all periods of a fixed cycle against normalized smooth test forms. Analytic estimate infrastructure.

```lean
def H1 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (2*k) X → 2 ≤ k →
  ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
    (∀ α, OffDiagonalTest X (2*k) k α → period α c = 0) →
  ∃ C : ℝ, 1 ≤ C ∧
  ∀ F : Finset (AmbientForm (HSpace n) (2*k)), (∀ β ∈ F,
    (∀ z ∈ X, ‖β z‖ ≤ 1) ∧ (∀ r : ℕ, ContDiff ℝ r β) ∧
    (∀ (U : Set (HChartSpace (2*k))) (g : HChartSpace (2*k) → (Fin (n+1) → ℂ)),
        HolLiftInto X U g → ∀ u ∈ U,
          let Q := fun v => projPt (g v)
          let D := fderiv ℝ Q u
          ∀ v : Fin (2*k+1) → HChartSpace (2*k),
            extDeriv β (Q u) (fun i => D (v i)) = 0) ∧ period β c ≠ 0) →
  let E := Fin (n+1) → ℂ
  let D := Fin k → ℂ
  ∃ η : ℝ, 0 < η ∧ ∀ t : ℝ, 0 < t → t ≤ 1 → ∀ p : Finset D,
    ∃ (N : ℕ) (x : Fin N → Fin N → ℝ) (z : Fin N → E),
    (∃ T : Finset (Fin N), T.card * t^(2*k) ≤ C ∧
      ∀ i, ∃ j ∈ T, dist (x i) (x j) ≤ t/8) ∧
    (∀ i, (∑ j, z i j * star (z i j)) = 1 ∧ projPt (z i) ∈ X) ∧
    (∀ β ∈ F, ∃ i, η ≤ ‖β (projPt (z i))‖) ∧
    (∀ i j, ‖z i - z j‖ ≤ dist (x i) (x j) + t) ∧
    ∀ i, ∃ φ : D → Fin N, φ 0 = i ∧
      let b := fun u => ∑ j, star (z i j) * z (φ u) j
      let g := fun u => (b u)⁻¹ • z (φ u)
      (∀ u ∈ p, u ∈ ball 0 6 → dist (x i) (x (φ u)) ≤ C * ‖u‖ + t) ∧
      (∀ u ∈ p, u ∈ ball 0 6 → 1 ≤ C * ‖b u‖) ∧
      (∀ u ∈ p, u ∈ ball 0 6 → ∀ v ∈ p, v ∈ ball 0 6 →
        ‖u-v‖ ≤ C * dist (x (φ u)) (x (φ v)) + t) ∧
      ∀ u ∈ p, u ∈ ball 0 5 → ∀ h : D, u+h ∈ p → u+Complex.I • h ∈ p →
        t/2 ≤ ‖h‖ → ‖h‖ ≤ t →
        ‖g (u + Complex.I • h) - g u - Complex.I • (g (u+h)-g u)‖ ≤ C*t^2
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.lean`
- Class: (i)
- Character: Quantitative finite detection with explicit tolerances (delta, e, h): separation of a cycle by finitely many period data. Analytic-encoding step feeding the core (judgement call).

```lean
def H1 : Prop :=
  ∀ (n d: ℕ) (X: Set (HSpace n)), SmoothProj n d X →
  ∀ k, d≤2*k → k+2≤d →
  let C := Chain (2*k) (HSpace n)
  ∀ c: C, ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ α, OffDiagonalTest X d k α → period α c=0) →
  ∀ T: Set (AmbientForm (HSpace n) (2*k)), (∀ β ∈ T,
    period β c≠0 ∧ ∃ L: C →ₗ[ℚ] ℂ, (∀ b, ChainIn X b → L (boundary (2*k) b)=0) ∧
    ∀ a, ChainIn X a → IsSmoothChain a → IsCycle a → L a=period β a) →
  ∀ β: T, ∃ v ∈ Submodule.span ℂ {f: T → ℂ | ∃ a: C, ChainIn X a ∧
    IsSmoothChain a ∧ IsCycle a ∧ ∀ γ: T, f γ=period γ.1 a}, v β≠0 ∧
  ∃ K ⊆ X, (∀ γ: T, v γ≠0 → ∃ x ∈ K, γ.1 x≠0) ∧
  ∃ M: ℝ, 1≤M ∧ ∀ δ: ℝ, 0<δ →
  ∀ e: ℝ, 0<e → e≤1/4 → ∀ h: ℝ, 0<h → h≤1/16 →
  let E := Fin (n+1) → ℂ
  ∃ (N: ℕ) (z: Fin N → E) (w: Fin N → ℝ),
    (∀ i, (∑ l, z i l*star (z i l))=1 ∧ projPt (z i) ∈ X) ∧
    (∀ x ∈ K, ∃ i, dist (projPt (z i)) x<δ) ∧
    (∀ i, 0≤w i) ∧ (∑ i, w i)≤1 ∧
    ∀ p: E, (∑ l, p l*star (p l))=1 → projPt p ∈ X →
    let b := fun j => ∑ l, star (p l)*z j l
    let u := fun j => (b j)⁻¹ • z j
    let s := fun j => max (1-‖b j‖^2) (‖u j-p‖^2/2)
    ((∃ i, z i=p) → e^k≤M*∑ j with s j≤e, w j) ∧
    ∃ r: Fin N → ℝ, (∀ j, w j≤r j) ∧ (∑ j, r j)≤1 ∧
    ∃ B: ℝ, 0≤B ∧
    let l: ℝ := k
    let G := fun x y => if |s y-s x|≤h ∧ ‖u y-u x‖≤h then B else 0
    let J := Fin N
    let A := fun (j:J) (f:J → ℝ) (b:ℝ) (p:J × J) =>
      G p.1 p.2*(if p.1=j then f p.2 else 0) +
      G p.1 p.2*(if p.2=j then f p.1 else 0) - b
    let D: Set (J × J → ℝ) := {v | ∃ j, s j≤1/2 ∧ (
      v=A j (fun y => -(s y-s j)) (-((l-(l+1)*s j)*w j-h*r j)) ∨
      v=A j (fun y => s y-s j) ((l+1)*w j) ∨
      v=A j (fun y => (s y-s j)/(1-s j)+
        (s y-s j)^2/(2*(1-s j)*(1-s j-h))) (l*w j+h*r j) ∨
      v=A j (fun y => ‖u y-u j‖^2) (M*r j) ∨
      ∃ (P: E →L[ℂ] ℂ) (Q: E →L[ℂ] E →L[ℂ] ℂ) (t: ℂ),
        v=A j (fun y => ((P (u y-u j)+Q (u y-u j) (u y-u j))*t).re)
          (‖t‖*(h*r j*(‖P‖+‖Q‖))))}
    ∀ g ∈ convexHull ℝ (insert 0 D), ∃ p, g p≤0
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R2.H1.R1.H1.R2.H1.R1.H1.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Countable test-form family: existence of a cycle annihilated by all off-diagonal tests but detected by one form of the family. Geometric existence content inside the core (judgement call).

```lean
def H1 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  ∀ k : ℕ, d ≤ 2*k → k+2 ≤ d →
  ∀ (ι : Type), Countable ι → ∀ f : ι → AmbientForm (HSpace n) (2*k),
    (∀ i, let ω := f i
        (∀ z ∈ X, ‖ω z‖ ≤ 1) ∧ (∀ r : ℕ, ContDiff ℝ r ω) ∧
        (∀ (U : Set (HChartSpace d)) (g : HChartSpace d → (Fin (n+1) → ℂ)),
          HolLiftInto X U g → ∀ u ∈ U,
            let F := fun t => projPt (g t)
            let L := fderiv ℝ F u
            ∀ v : Fin (2*k+1) → HChartSpace d,
              extDeriv ω (F u) (fun i => L (v i)) = 0) ∧
        ∃ c : Chain (2*k) (HSpace n), ChainIn X c ∧ IsSmoothChain c ∧ IsCycle c ∧
          (∀ α, OffDiagonalTest X d k α → period α c = 0) ∧ period ω c ≠ 0) →
    ∃ z : ι → Fin (n+1) → ℂ, (∀ i, z i ≠ 0 ∧ projPt (z i) ∈ X ∧ f i (projPt (z i)) ≠ 0) ∧
      ∀ A : ι → Fin (k+1) × Fin (n+1) → ℂ, (∀ i j, ∑ l, A i (j,l) * z i l = 0) →
        ∃ Q : MvPolynomial (Fin (k+1) × Fin (n+1)) ℂ, Q ≠ 0 ∧ ∀ i, eval (A i) Q = 0
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.lean`
- Class: (i)
- Character: Manufacture of an auxiliary ambient form with prescribed period 1 and type conditions. Shell form-construction step (judgement call).

```lean
def H1 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (2*k) X → 2 ≤ k →
    ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
    (∀ ω, OffDiagonalTest X (2*k) k ω → period ω c = 0) →
    let E := HSpace n
    let L := Fin (2*k+1) → E →L[ℂ] ℂ
    let A := {β : AmbientForm E (2*k) // period β c = 1 ∧ (∀ r : ℕ, ContDiff ℝ r β) ∧
      ∀ (U : Set (HChartSpace (2*k))) g, HolLiftInto X U g → ∀ u ∈ U,
        let f := fun t => projPt (g t)
        ∀ v : Fin (2*k+1) → HChartSpace (2*k),
          extDeriv β (f u) (fun j => fderiv ℝ f u (v j)) = 0}
    let B := {p : A × AmbientForm E (2*k) // Continuous p.2 ∧
      ∃ (q : ℕ) (h : q+1 = 2*k) (η : AmbientForm E q), (∀ r : ℕ, ContDiff ℝ r η) ∧
        ∀ x v, p.2 x v = p.1.val x v - extDeriv η x (v ∘ Fin.cast h)}
    ∃ (δ : A → ℝ) (e : L → ℕ), (∀ a, 0 < δ a) ∧
      ∀ (S : Finset B) (J : Finset L) (ε : ℝ), 0 < ε →
      ∃ (w : B → E × (Fin (2*k) → E)) (P : ∀ l, (Fin (2*k+1) → Fin (e l+1)) → ℂ),
        (∀ b ∈ S, let x := (w b).1; let v := (w b).2;
          (x ∈ X ∧ v ∈ Metric.closedBall 0 1) ∧ δ b.val.1 ≤ ‖b.val.2 x v‖ ∧
          ∀ (s : Fin (k+1) → Fin (2*k)) (t : Fin (k+1) → Fin (n+1) × Fin (n+1)),
            (Matrix.of fun i j => ∑ a, v (s i) ((t j).1,a) * x (a,(t j).2)).det = 0) ∧
        ∀ l ∈ J, P l ∈ Metric.sphere 0 1 ∧ ∀ b ∈ S,
          ‖∑ j, P l j * ∏ a, l a (w b).1 ^ (j a).val‖ ≤ ε
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.R1.lean`
- Class: (i)
- Character: Neighborhood retraction onto any projective algebraic set, identity on the set and locally mapping into it. Analytic infrastructure.

```lean
def H1 : Prop :=
  ∀ n Z, ProjAlg n Z → ∃ p : C(HSpace n,HSpace n),
    ∀ z ∈ Z, p z = z ∧ ∀ᶠ y in 𝓝 z, p y ∈ Z

-- Surjectivity of integration on open sets, near a compact subset.
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.R1.lean`
- Class: (i)
- Character: De Rham representation on open sets: every rational cycle-functional is the period functional of a smooth closed form. Shell de Rham machinery.

```lean
def H2 : Prop :=
  ∀ n j (U K : Set (HSpace n)), IsOpen U → IsCompact K → K ⊆ U →
    ∀ L : Chain j (HSpace n) →ₗ[ℚ] ℚ,
    (∀ b, ChainIn U b → L (boundary j b)=0) →
    ∃ (ω : AmbientForm (HSpace n) j) (W : Set (HSpace n)),
      (∀ r : ℕ, ContDiff ℝ r ω) ∧ IsOpen W ∧ K ⊆ W ∧ W ⊆ U ∧
      (∀ x ∈ W, extDeriv ω x = 0) ∧
      ∀ c, ChainIn W c → IsSmoothChain c → IsCycle c → period ω c = (L c : ℂ)

-- Injectivity on open sets, with a primitive cut off near a compact set.
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.R1.lean`
- Class: (i)
- Character: Local Poincare lemma with cutoff near a compact subset. Shell de Rham machinery.

```lean
def H3 : Prop :=
  ∀ n j (V K : Set (HSpace n)), IsOpen V → IsCompact K → K ⊆ V →
    ∀ ω : AmbientForm (HSpace n) (j+1), (∀ r : ℕ, ContDiff ℝ r ω) →
    (∀ x ∈ V, extDeriv ω x=0) →
    (∀ c, ChainIn V c → IsSmoothChain c → IsCycle c → period ω c=0) →
    ∃ (η : AmbientForm (HSpace n) j) (W : Set (HSpace n)), (∀ r : ℕ, ContDiff ℝ r η) ∧
      (∀ r : ℕ, ContDiff ℝ r (extDeriv η)) ∧ IsOpen W ∧ K ⊆ W ∧
      ∀ x ∈ W, ω x + extDeriv η x = 0

-- Stokes on smooth cycles, in the form of invariance under an exact shift.
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.R1.H4`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R1.H2.R1.lean`
- Class: (i)
- Character: Stokes invariance: periods are unchanged under exact shifts of the form. Shell machinery.

```lean
def H4 : Prop :=
  ∀ n j (c : Chain (j+1) (HSpace n)), IsSmoothChain c → IsCycle c →
    ∀ (ω : AmbientForm (HSpace n) (j+1)) (η : AmbientForm (HSpace n) j),
      (∀ r : ℕ, ContDiff ℝ r ω) → (∀ r : ℕ, ContDiff ℝ r η) →
      period (ω + extDeriv η) c = period ω c

noncomputable section
variable {E F : Type} [TopologicalSpace E] [TopologicalSpace F] {k : ℕ}
private def idx (i : Fin (k+1)) (j : Fin (k+2)) : Fin (k+1) :=
  ⟨if j.val ≤ i.val then j.val else j.val-1,by split <;> omega⟩
private def ht (i : Fin (k+1)) (j : Fin (k+2)) : Fin 2 :=
  ⟨if j.val ≤ i.val then 1 else 0,by split <;> omega⟩

private def stepP (H : C(ℝ × E,F)) (s : Simplex k E) (i : Fin (k+1)) :
    Simplex (k+1) F := ⟨fun x => H ((stdSimplex.map (ht i) x).val 1,
      s (stdSimplex.map (idx i) x)), by
    have e := stdSimplex.continuous_map (S:=ℝ) (idx i)
    have h := stdSimplex.continuous_map (S:=ℝ) (ht i)
    exact H.continuous.comp (((continuous_apply 1).comp (continuous_subtype_val.comp h)).prodMk (s.continuous.comp e))⟩

private lemma upval (i : Fin (k+1)) (j : Fin k) :
    (i.succAbove j).val = if j.val < i.val then j.val else j.val+1 := by
  split
  · rw [Fin.succAbove_of_castSucc_lt _ _ (by simp only [Fin.lt_def,Fin.val_castSucc]; omega)]; rfl
  · rw [Fin.succAbove_of_le_castSucc _ _ (by simp only [Fin.le_def,Fin.val_castSucc]; omega)]; rfl

private lemma middleP (H : C(ℝ × E,F)) (s : Simplex k E) (i : Fin k) :
    simplexFace (stepP H s i.castSucc) i.castSucc.succ =
      simplexFace (stepP H s i.succ) i.succ.castSucc := by
  have a : (ht i.castSucc).comp i.castSucc.succ.succAbove =
      (ht i.succ).comp i.succ.castSucc.succAbove := by
    funext j
    apply Fin.ext
    simp only [Function.comp_apply,ht,upval,Fin.val_succ,Fin.val_castSucc]
    split_ifs <;> omega
  have b : (idx i.castSucc).comp i.castSucc.succ.succAbove =
      (idx i.succ).comp i.succ.castSucc.succAbove := by
    funext j
    apply Fin.ext
    simp only [Function.comp_apply,idx,upval,Fin.val_succ,Fin.val_castSucc]
    split_ifs <;> omega
  apply ContinuousMap.ext
  intro x
  simp only [simplexFace,ContinuousMap.comp_apply,ContinuousMap.coe_mk,stepP,
    stdSimplex.map_comp_apply,a,b]

private def swapP (x : Fin (k+2) × Fin (k+1)) : Fin (k+2) × Fin (k+1) :=
  (x.1.succAbove x.2,⟨if x.2.val < x.1.val then x.1.val-1 else x.1.val,by split <;> omega⟩)
private lemma swapTwice : Function.Involutive (swapP (k:=k)) := by
  rintro ⟨i,j⟩
  apply Prod.ext <;> apply Fin.ext <;> simp only [swapP,upval] <;> split_ifs <;> omega

set_option maxHeartbeats 750000 in
private lemma skipP (H : C(ℝ × E,F)) (s : Simplex (k+1) E)
    (i : Fin (k+2)) (j : Fin (k+1)) :
    simplexFace (stepP H s i) (i.succ.succAbove (i.succAbove j)) =
      stepP H (simplexFace s (swapP (i,j)).1) (swapP (i,j)).2 := by
  have a : (ht i).comp (i.succ.succAbove (i.succAbove j)).succAbove =
      ht (swapP (i,j)).2 := by
    funext v
    apply Fin.ext
    simp only [Function.comp_apply,ht,swapP,upval,Fin.val_succ]
    split_ifs <;> omega
  have b : (idx i).comp (i.succ.succAbove (i.succAbove j)).succAbove =
      (swapP (i,j)).1.succAbove.comp (idx (swapP (i,j)).2) := by
    funext v
    apply Fin.ext
    simp only [Function.comp_apply,idx,swapP,upval,Fin.val_succ]
    split_ifs <;> omega
  apply ContinuousMap.ext
  intro x
  simp only [simplexFace,ContinuousMap.comp_apply,ContinuousMap.coe_mk,stepP,
    stdSimplex.map_comp_apply,a,b]


private lemma endsP (H : C(ℝ × E,F)) (s : Simplex k E) (f g : C(E,F))
    (ha : ∀ x, H (0,s x) = f (s x)) (hb : ∀ x, H (1,s x) = g (s x)) :
    simplexFace (stepP H s 0) 0 = f.comp s ∧
    simplexFace (stepP H s (Fin.last k)) (Fin.last (k+1)) = g.comp s := by
  have a : (ht (0:Fin (k+1))).comp (0:Fin (k+2)).succAbove = fun _ => 0 := by
    funext j
    apply Fin.ext
    simp [ht]
  have b : (idx (0:Fin (k+1))).comp (0:Fin (k+2)).succAbove = id := by
    funext j
    apply Fin.ext
    simp [idx]
  have c : (ht (Fin.last k)).comp (Fin.last (k+1)).succAbove = fun _ => 1 := by
    funext j
    apply Fin.ext
    simp only [Function.comp_apply,ht,upval,Fin.val_last,Fin.val_one]
    split_ifs <;> omega
  have d : (idx (Fin.last k)).comp (Fin.last (k+1)).succAbove = id := by
    funext j
    apply Fin.ext
    simp only [Function.comp_apply,idx,upval,Fin.val_last,id_eq]
    split_ifs <;> omega
  constructor
  · ext1 x
    simp only [simplexFace,ContinuousMap.comp_apply,ContinuousMap.coe_mk,stepP,
      stdSimplex.map_comp_apply,a,b,stdSimplex.map_id_apply]
    have e : (stdSimplex.map (fun _ : Fin (k+1) => (0:Fin 2)) x).val 1 = 0 := by
      change FunOnFinite.linearMap ℝ ℝ _ x.val (1:Fin 2) = 0
      simp [FunOnFinite.linearMap_apply_apply]
    rw [e]
    exact ha _
  · ext1 x
    simp only [simplexFace,ContinuousMap.comp_apply,ContinuousMap.coe_mk,stepP,
      stdSimplex.map_comp_apply,c,d,stdSimplex.map_id_apply]
    have e : (stdSimplex.map (fun _ : Fin (k+1) => (1:Fin 2)) x).val 1 = 1 := by
      change FunOnFinite.linearMap ℝ ℝ _ x.val (1:Fin 2) = 1
      simp [FunOnFinite.linearMap_apply_apply,x.property.2]
    rw [e]
    exact hb _

private abbrev oneP {D : Type} [TopologicalSpace D] {j : ℕ} (s : Simplex j D) :=
  Finsupp.single s (1:ℚ)

private def prism (H : C(ℝ × E,F)) (j : ℕ) : Chain j E →ₗ[ℚ] Chain (j+1) F :=
  Finsupp.linearCombination ℚ (fun s =>
    ∑ i, (-1:ℚ)^i.val • oneP (stepP H s i))

private lemma prism_gen (H : C(ℝ × E,F)) (s : Simplex k E) :
    prism H k (oneP s) = ∑ i, (-1:ℚ)^i.val • oneP (stepP H s i) := by
  simp [prism,oneP,Finsupp.linearCombination_single]

private lemma bd_gen {D : Type} [TopologicalSpace D] (s : Simplex (k+1) D) :
    boundary k (oneP s) = ∑ i, (-1:ℚ)^i.val • oneP (simplexFace s i) := by
  simp [boundary,oneP,Finsupp.linearCombination_single,Finsupp.smul_single]

private lemma prism_mem (H : C(ℝ × E,F)) (s : Simplex k E)
    (T : Set F) (h : ∀ x, ∀ t ∈ Icc (0:ℝ) 1, H (t,s x) ∈ T) :
    ChainIn T (prism H k (oneP s)) := by
  intro r hr y
  by_contra hy
  apply hr
  rw [prism_gen,Finsupp.finsetSum_apply]
  apply Finset.sum_eq_zero
  intro i _
  have e : r ≠ stepP H s i := by
    rintro rfl
    apply hy
    apply h
    let t := stdSimplex.map (ht i) y
    refine ⟨t.property.1 _,?_⟩
    have z := t.property.2
    rw [Fin.sum_univ_two] at z
    exact (le_add_of_nonneg_left (t.property.1 0)).trans z.le
  simp [oneP,Finsupp.single_eq_of_ne e]

private lemma weightedFace (H : C(ℝ × E,F)) (s : Simplex k E)
    (i : Fin (k+1)) :
    (-1:ℚ)^i.val • boundary k (oneP (stepP H s i)) =
    oneP (simplexFace (stepP H s i) i.castSucc) -
    oneP (simplexFace (stepP H s i) i.succ) +
    ∑ j : Fin k, (-1:ℚ)^(i.val+(i.succ.succAbove (i.succAbove j)).val) •
      oneP (simplexFace (stepP H s i) (i.succ.succAbove (i.succAbove j))) := by
  have e : (-1:ℚ)^i.val * (-1:ℚ)^i.val = 1 := by rw [← mul_pow]; norm_num
  have ei : i.succ.succAbove i = i.castSucc :=
    Fin.succAbove_of_castSucc_lt _ _ (by simp only [Fin.lt_def,Fin.val_castSucc,Fin.val_succ]; omega)
  rw [bd_gen,Fin.sum_univ_succAbove _ i.succ,Fin.sum_univ_succAbove _ i,ei]
  simp only [smul_add,Fin.val_succ,Fin.val_castSucc,Finset.smul_sum,smul_smul,
    pow_succ,← mul_assoc,e,one_smul,one_mul,neg_one_smul,pow_add]
  abel

private lemma outerP (H : C(ℝ × E,F)) (s : Simplex k E) (f g : C(E,F))
    (ha : ∀ x, H (0,s x) = f (s x)) (hb : ∀ x, H (1,s x) = g (s x)) :
    (∑ i : Fin (k+1), (oneP (simplexFace (stepP H s i) i.castSucc) -
         oneP (simplexFace (stepP H s i) i.succ))) = oneP (f.comp s) - oneP (g.comp s) := by
  obtain ⟨h0,h1⟩ := endsP H s f g ha hb
  rw [Finset.sum_sub_distrib,Fin.sum_univ_succ,
    Fin.sum_univ_castSucc (fun i => oneP (simplexFace (stepP H s i) i.succ))]
  have hc : (∑ i : Fin k, oneP (simplexFace (stepP H s i.castSucc) i.castSucc.succ)) =
      ∑ i : Fin k, oneP (simplexFace (stepP H s i.succ) i.succ.castSucc) :=
    Finset.sum_congr rfl (fun i _ => congrArg _ (middleP H s i))
  rw [hc, show (0:Fin (k+1)).castSucc = 0 from rfl,
    show (Fin.last k).succ = Fin.last (k+1) from rfl,h0,h1]
  abel

private lemma sig
[... truncated in this ledger; full text in the parent reduction file in the imported tree ...]
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R2.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R2.lean`
- Class: (ii)
- Character: Segre/product construction with asymptotic density: product varieties built from X carry the needed cycle data for infinitely many parameters. Geometric construction step (judgement call).

```lean
def H1 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (2*k) X → 2 ≤ k →
    ∃ q : ℝ, q < 1 ∧ ∃ᶠ s : ℕ in atTop,
    let r := 2*k+2*s
    let K := 2*k+s
    let I := Fin (n+1) × (Fin r → Fin (1+1))
    let V := {v : Fin (1+1) → ℂ // v ≠ 0}
    ∀ (N : ℕ) (e : I ≃ Fin (N+1)) (Y : Set (HSpace N)), SmoothProj N (2*k+r) Y →
      (∀ y, y ∈ Y ↔ ∃ x ∈ X, ∃ v : Fin r → V, y = fun p =>
        x ((e.symm p.1).1,(e.symm p.2).1) *
          ∏ i, projPt (v i).val ((e.symm p.1).2 i,(e.symm p.2).2 i)) →
    let C' := Chain (2*K) (HSpace N)
    let move := fun (π : Equiv.Perm (Fin r)) =>
      let f := fun i => e ((e.symm i).1,(e.symm i).2 ∘ π)
      let P : HSpace N →L[ℝ] HSpace N :=
        ContinuousLinearMap.pi fun p => ContinuousLinearMap.proj (R := ℝ) (f p.1,f p.2)
      Finsupp.lmapDomain ℚ ℚ (fun t : Simplex (2*K) (HSpace N) =>
        (⟨P,P.continuous⟩ : C(HSpace N,HSpace N)).comp t)
    ∀ w : C', ChainIn Y w → IsSmoothChain w → IsCycle w →
      (∀ ω, OffDiagonalTest Y (2*k+r) K ω → period ω w = 0) →
    ∀ (b : ℕ) (π : Fin b → Equiv.Perm (Fin r)), q * r.choose (r/2) < b →
    ∃ a : Fin b → ℚ, a ≠ 0 ∧ ∃ Z ⊆ Y, SmallSupport N K Z ∧
      ∃ u, ChainIn Z u ∧ IsCycle u ∧ ∃ v, ChainIn Y v ∧
        boundary (2*K) v = (∑ i, a i • move (π i) w) - u
```

#### `wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R2.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R1.H2.R3.H1.R2.lean`
- Class: (ii)
- Character: Existence form of the same product construction. Geometric construction step (judgement call).

```lean
def H2 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (2*k) X → 2 ≤ k →
    ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
    (∀ ω, OffDiagonalTest X (2*k) k ω → period ω c = 0) →
    ∀ s : ℕ,
    let r := 2*k+2*s
    let K := 2*k+s
    let I := Fin (n+1) × (Fin r → Fin (1+1))
    let V := {v : Fin (1+1) → ℂ // v ≠ 0}
    ∃ (N : ℕ) (e : I ≃ Fin (N+1)) (Y : Set (HSpace N)), SmoothProj N (2*k+r) Y ∧
      (∀ y, y ∈ Y ↔ ∃ x ∈ X, ∃ v : Fin r → V, y = fun p =>
        x ((e.symm p.1).1,(e.symm p.2).1) *
          ∏ i, projPt (v i).val ((e.symm p.1).2 i,(e.symm p.2).2 i)) ∧
    let C' := Chain (2*K) (HSpace N)
    let move := fun (π : Equiv.Perm (Fin r)) =>
      let f := fun i => e ((e.symm i).1,(e.symm i).2 ∘ π)
      let P : HSpace N →L[ℝ] HSpace N :=
        ContinuousLinearMap.pi fun p => ContinuousLinearMap.proj (R := ℝ) (f p.1,f p.2)
      Finsupp.lmapDomain ℚ ℚ (fun t : Simplex (2*K) (HSpace N) =>
        (⟨P,P.continuous⟩ : C(HSpace N,HSpace N)).comp t)
    let sup := fun (m j : ℕ) (B : Set (HSpace m)) (z : Chain (2*j) (HSpace m)) =>
      ∃ Z ⊆ B, SmallSupport m j Z ∧ ∃ a, ChainIn Z a ∧ IsCycle a ∧
        ∃ b, ChainIn B b ∧ boundary (2*j) b = z-a
    ∃ (A : Submodule ℚ C') (D : Finset (Fin r) → Set C'),
      (∀ w, sup N K Y w → w ∈ A) ∧
      (∀ S, ∀ w ∈ D S, ChainIn Y w ∧ IsSmoothChain w ∧ IsCycle w ∧
        ∀ ω, OffDiagonalTest Y (2*k+r) K ω → period ω w = 0) ∧
      (∀ S, S.card ≤ s → D S ⊆ A) ∧
      ((∀ S, S.card ≤ s+k → D S ⊆ A) → sup n k X c) ∧
      (∀ S T, S.card = T.card → ∀ w ∈ D S, w ∉ A →
        ∃ π, move π w ∈ D T ∧ move π w ∉ A) ∧
      ∀ S, ∃ P : C' →ₗ[ℚ] C', (∀ w ∈ A, P w ∈ A) ∧
        (∀ w ∈ D S, P w = w) ∧ ∀ T, MapsTo P (D T) (D (T ∩ S))
```

#### `wp-hodge-conjecture.R1.H3.R2.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R2.H1.R1.lean`
- Class: (i)
- Character: Mesh approximation: a cycle is homologous to one whose simplices have diameter < delta, with a hyperplane-avoidance side condition. Approximation infrastructure (judgement call).

```lean
def H1 : Prop :=
  ∀ (n k : ℕ), 2 ≤ k → ∀ X : Set (HSpace n), SmoothProj n (2*k) X →
    ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
    (∀ form, OffDiagonalTest X (2*k) k form → period form c = 0) →
    (∃ l : Fin (n+1) → ℂ, ChainIn {x | ∃ z, z ≠ 0 ∧ projPt z = x ∧
      (∑ i, l i * z i) ≠ 0} c) →
    ∀ (δ : ℝ), 0 < δ → ∀ f : (Fin (2*k+1) → HSpace n) → ℚ,
    (∀ v : Fin (2*k+2) → HSpace n, (∀ i, v i ∈ X) →
      (∀ i j, dist (v i) (v j) < δ) →
      ∑ i : Fin (2*k+2), (-1:ℚ)^i.val * f (v ∘ i.succAbove) = 0) →
    (∃ u, ChainIn X u ∧ IsCycle u ∧
      (∃ b, ChainIn X b ∧ boundary (2*k) b = c-u) ∧
      (∀ s, u s ≠ 0 → ∀ x y, dist (s x) (s y) < δ) ∧
      (∑ s ∈ u.support, u s * f (fun i => s (_root_.stdSimplex.vertex i))) ≠ 0) →
    ∃ D : ℕ, 0 < D ∧
      ∀ P : Finset ((Fin (k+1) → Fin (D+1)) → MvPolynomial (Fin (n+1)) ℂ),
        (∀ p ∈ P, ∀ a, (p a).IsHomogeneous ((k+1)*D)) →
      ∀ ε : ℝ, 0 < ε →
        ∃ S : Finset (HSpace n), (∀ x ∈ S, x ∈ X) ∧
          (∀ g : (Fin (2*k) → HSpace n) → ℚ,
            ∃ v : Fin (2*k+1) → HSpace n, (∀ i, v i ∈ S) ∧
            (∀ i j, dist (v i) (v j) < ε) ∧
            f v ≠ ∑ i : Fin (2*k+1), (-1:ℚ)^i.val * g (v ∘ i.succAbove)) ∧
          ∀ p ∈ P, ∃ a : (Fin (k+1) → Fin (D+1)) → ℂ, ‖a‖ = 1 ∧
            ∀ x ∈ S, ∀ j, ‖∑ e, a e *
              MvPolynomial.eval (fun i => x (i,j)) (p e)‖ < ε

/-- A comparison with ordered vertex cochains. The same local
reading f must work for every subvariety on which L vanishes. -/
```

#### `wp-hodge-conjecture.R1.H3.R2.H2.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R2.H2.R1.lean`
- Class: (ii)
- Character: Hyperplane-section induction: a nonbounding cycle on a smooth hyperplane section with controlled complement. Geometric induction content.

```lean
def H2 : Prop :=
  ∀ (n d k : ℕ), 2 ≤ k → k < d →
  ∀ X : Set (HSpace n), SmoothProj n d X →
  ∀ p : ℕ, 2*k+p = 2*(d-1) →
  ∀ Y U : Set (HSpace n), Y ⊆ X → U ⊆ X → SmoothProj n (d-1) Y →
    (∃ l : Fin (n+1) → ℂ, Y = {x ∈ X | ∃ z, z ≠ 0 ∧ projPt z = x ∧
      (∑ i, l i * z i) = 0}) →
    ((2*k < d ∧ U = ∅) ∨ ∃ m, d+m = 2*k ∧
      (∃ A : Fin (m+1) → Fin (n+1) → ℂ,
        U = {x ∈ X | ∃ z, z ≠ 0 ∧ projPt z = x ∧
          (fun a => ∑ i, A a i * z i) ≠ 0}) ∧ SmoothProj n (p+1) (X \ U)) →
  ∀ t : Chain (2*k+p) (HSpace n), ChainIn Y t → IsSmoothChain t → IsCycle t →
    (¬ ∃ b, ChainIn Y b ∧ boundary (2*k+p) b = t) →
  let F : Simplex (2*k+p) (HSpace n) → Simplex p (HSpace n) := fun σ =>
    σ.comp ⟨_root_.stdSimplex.map (fun i : Fin (p+1) =>
      (⟨i.val, by omega⟩ : Fin (2*k+p+1))), _root_.stdSimplex.continuous_map _⟩
  let G : Simplex (2*k+p) (HSpace n) → Simplex (2*k) (HSpace n) := fun σ =>
    σ.comp ⟨_root_.stdSimplex.map (fun i : Fin (2*k+1) =>
      (⟨p+i.val, by omega⟩ : Fin (2*k+p+1))), _root_.stdSimplex.continuous_map _⟩
  ∀ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ,
    (∀ b, ChainIn X b → IsSmoothChain b → L (boundary (2*k) b) = 0) →
    (∀ a, ChainIn U a → IsSmoothChain a → IsCycle a → L a = 0) →
    (∀ M : Chain p (HSpace n) →ₗ[ℚ] ℚ,
      (∀ b, ChainIn X b → M (boundary p b) = 0) →
      (∑ σ ∈ t.support, (t σ * M (Finsupp.single (F σ) 1)) •
        L (Finsupp.single (G σ) 1)) = 0) →
    ∀ a, ChainIn X a → IsSmoothChain a → IsCycle a → L a = 0

/-- Transfer one off-diagonal test from Y to X. Only the pairings
against restrictions of ambient cochains are specified. In the range
d ≤ 2k the transfer must also have zero periods away from the linear base. -/
```

#### `wp-hodge-conjecture.R1.H3.R2.H2.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R2.H2.R1.lean`
- Class: (ii)
- Character: Sibling hyperplane-section induction leaf (same parent reduction).

```lean
def H3 : Prop :=
  ∀ (n d k : ℕ), 2 ≤ k → k < d →
  ∀ X : Set (HSpace n), SmoothProj n d X →
  ∀ p : ℕ, 2*k+p = 2*(d-1) →
  ∀ Y U : Set (HSpace n), Y ⊆ X → U ⊆ X → SmoothProj n (d-1) Y →
    (∃ l : Fin (n+1) → ℂ, Y = {x ∈ X | ∃ z, z ≠ 0 ∧ projPt z = x ∧
      (∑ i, l i * z i) = 0}) →
    ((2*k < d ∧ U = ∅) ∨ ∃ m, d+m = 2*k ∧
      (∃ A : Fin (m+1) → Fin (n+1) → ℂ,
        U = {x ∈ X | ∃ z, z ≠ 0 ∧ projPt z = x ∧
          (fun a => ∑ i, A a i * z i) ≠ 0}) ∧ SmoothProj n (p+1) (X \ U)) →
  ∀ t : Chain (2*k+p) (HSpace n), ChainIn Y t → IsSmoothChain t → IsCycle t →
    (¬ ∃ b, ChainIn Y b ∧ boundary (2*k+p) b = t) →
  let F : Simplex (2*k+p) (HSpace n) → Simplex p (HSpace n) := fun σ =>
    σ.comp ⟨_root_.stdSimplex.map (fun i : Fin (p+1) =>
      (⟨i.val, by omega⟩ : Fin (2*k+p+1))), _root_.stdSimplex.continuous_map _⟩
  let G : Simplex (2*k+p) (HSpace n) → Simplex (2*k) (HSpace n) := fun σ =>
    σ.comp ⟨_root_.stdSimplex.map (fun i : Fin (2*k+1) =>
      (⟨p+i.val, by omega⟩ : Fin (2*k+p+1))), _root_.stdSimplex.continuous_map _⟩
  ∀ η, OffDiagonalTest Y (d-1) k η →
    ∃ ξ, OffDiagonalTest X d k ξ ∧
      (∀ a, ChainIn U a → IsSmoothChain a → IsCycle a → period ξ a = 0) ∧
      ∀ M : Chain p (HSpace n) →ₗ[ℚ] ℚ,
        (∀ b, ChainIn X b → M (boundary p b) = 0) →
        (∑ σ ∈ t.support, (t σ * M (Finsupp.single (F σ) 1)) • simplexPeriod η (G σ)) =
        (∑ σ ∈ t.support, (t σ * M (Finsupp.single (F σ) 1)) • simplexPeriod ξ (G σ))

/-- Stokes on a single smooth simplex, for tangentially closed forms. -/
```

#### `wp-hodge-conjecture.R1.H3.R3.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R1.H3.R3.lean`
- Class: (i)
- Character: Chain-level boundary algebra: explicit Finsupp linear-combination formulas for the shell boundary operator. Pure shell encoding.

```lean
def H3 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
    ∀ k : ℕ, 2 ≤ k → k+2 ≤ d →
    let j := 2*k
    let E := HSpace n
    let M := Fin (k+1) → Fin (n+1) → ℂ
    let bd : (a : ℕ) → Chain a E →ₗ[ℚ] Chain (a-1) E :=
      fun a => Nat.casesOn (motive := fun h =>
        Chain h E →ₗ[ℚ] Chain (h-1) E) a 0 (fun t => boundary t)
    let V : Chain j E →ₗ[ℚ] ((Fin (j+1) → E) →₀ ℚ) :=
      Finsupp.linearCombination ℚ (fun s => Finsupp.single
        (fun i : Fin (j+1) => s (_root_.stdSimplex.vertex i)) (1 : ℚ))
    let D : ((Fin (j+2) → E) →₀ ℚ) →ₗ[ℚ] ((Fin (j+1) → E) →₀ ℚ) :=
      Finsupp.linearCombination ℚ (fun b => ∑ i : Fin (j+2),
        ((-1 : ℚ)^i.val) • Finsupp.single (b ∘ i.succAbove) (1 : ℚ))
    ∃ (m s : ℕ) (P : Fin s → Fin m → Fin (k+1) × Fin (n+1))
      (w : Fin s → ℂ) (v : M)
      (p : ℕ) (η : Fin p → AmbientForm E j) (g : Fin p → ℂ →ₗ[ℚ] ℚ),
    let Q := fun (A : M) =>
      ∑ i, w i * ∏ l, A (P i l).1 (P i l).2
    let test := fun (x : E) (A : M) =>
      fun row col => A row col - ∑ h, A row h * x (h,col)
    Q v = 1 ∧ (∀ i, OffDiagonalTest X d k (η i)) ∧
    ∀ ε > (0:ℝ), ∀ F : Finset M,
    ∃ δ > (0:ℝ), δ ≤ ε ∧
      ∀ S : Finset E, (∀ x ∈ S, x ∈ X) → (∀ x ∈ X, ∃ y ∈ S, dist x y < δ) →
      ∀ T : Finset (Simplex j E),
        (∀ σ ∈ T, IsSmoothSimplex σ ∧ (∀ t, σ t ∈ X) ∧
          (∀ x y, dist (σ x) (σ y) < δ) ∧
          ∀ i, σ (_root_.stdSimplex.vertex i) ∈ S) →
      ∀ L : ((Fin (j+1) → E) →₀ ℚ) →ₗ[ℚ] ℚ,
        (∀ b : Fin (j+2) → E, (∀ i, b i ∈ S) →
          (∀ i l, dist (b i) (b l) < ε) → L (D (Finsupp.single b 1)) = 0) →
        (∀ z : Fin (j+1) → E, (∀ i, z i ∈ S) →
          (∀ A ∈ F, ‖Q (test (z 0) A)‖ < ε) → L (Finsupp.single z 1) = 0) →
      ∃ H : (Chain (j-1) E × (Fin p → ℚ)) →ₗ[ℚ] ℚ,
        ∀ σ ∈ T, L (V (Finsupp.single σ 1)) =
          H (bd j (Finsupp.single σ 1),fun i => g i (simplexPeriod (η i) σ))

-- My homogeneous elimination and compactness arguments in PR #326547,
-- with no import of that reduction. Source: https://github.com/lefttosolve2/open-math-agents/pull/326547
/-- Simultaneously lower finitely many positive tolerances and combine
their finite probes. No countability condition on the probe type. -/
```

### Branch R2 (38 leaves)

#### `wp-hodge-conjecture.R2.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H1.R1.lean`
- Class: (i)
- Character: Cech-type data: a finite convex holomorphic chart cover with rational cocycle data and a nonbounding top cycle. Shell encoding of Cech machinery.

```lean
def H1 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (k+1) X →
    ∀ u : Chain (2*k) (HSpace n), ChainIn X u → IsCycle u →
    ∃ (r : ℕ) (U : Fin r → Set (HSpace n)) (d : Fin r → Fin r → Fin r → ℚ)
      (z : Chain (2*k+2) (HSpace n)), 0 < r ∧
    (∀ i, IsOpen (U i)) ∧ (X ⊆ ⋃ i, U i) ∧
    (∀ i, ∃ (V : Set (HChartSpace (k+1))), ∃ g, HolLiftInto X V g ∧ Convex ℝ V ∧
      InjOn (fun y => projPt (g y)) V ∧ (fun y => projPt (g y)) '' V = X ∩ U i) ∧
    (∀ i j a b, ∀ x ∈ X ∩ U i ∩ U j ∩ U a ∩ U b,
      d j a b - d i a b + d i j b - d i j a = 0) ∧
    ChainIn X z ∧ IsCycle z ∧ (¬ ∃ b, ChainIn X b ∧ boundary (2*k+2) b = z) ∧
    ∀ (t : Chain (2*k+2) (HSpace n)) (l : HSpace n → Fin r),
      ChainIn X t → IsCycle t → (∃ b, ChainIn X b ∧ boundary (2*k+2) b = z-t) →
      (∀ s, t s ≠ 0 → ∀ y i, s y ∈ U (l (s (_root_.stdSimplex.vertex i)))) →
    let face : C(BarySimplex (2*k), BarySimplex (2*k+2)) :=
      ⟨_root_.stdSimplex.map (fun i : Fin (2*k+1) => (⟨2+i.val,by omega⟩ : Fin (2*k+3))),
        _root_.stdSimplex.continuous_map _⟩
    let v := fun (s : Simplex (2*k+2) (HSpace n)) (i : Fin (2*k+3)) =>
      l (s (_root_.stdSimplex.vertex i))
    ∃ b, ChainIn X b ∧ boundary (2*k) b = u -
      Finsupp.linearCombination ℚ (fun s => d (v s 0) (v s 1) (v s 2) •
        Finsupp.single (s.comp face) (1 : ℚ)) t

/-- The holomorphic obstruction vanishes. On a cover by Stein charts,
if the cap on a nonzero top cycle represents a smooth Hodge input, the
image of the rational two-cocycle in O is a coboundary. This is the
analytic comparison with the (0,2) component, not a support statement. -/
```

#### `wp-hodge-conjecture.R2.H1.R1.H1.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H1.R1.lean`
- Class: (i)
- Character: Companion Cech leaf: from the same cocycle data, control of an arbitrary top-degree cycle. Shell encoding.

```lean
def H2 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (k+1) X →
    ∀ u : Chain (2*k) (HSpace n), ChainIn X u → IsCycle u →
    IsSmoothChain u → (∀ ω, OffDiagonalTest X (k+1) k ω → period ω u = 0) →
    ∀ (r : ℕ) (U : Fin r → Set (HSpace n)) (d : Fin r → Fin r → Fin r → ℚ),
    (∀ i, IsOpen (U i)) → (X ⊆ ⋃ i, U i) →
    (∀ i, ∃ (V : Set (HChartSpace (k+1))), ∃ g, HolLiftInto X V g ∧ Convex ℝ V ∧
      InjOn (fun y => projPt (g y)) V ∧ (fun y => projPt (g y)) '' V = X ∩ U i) →
    (∀ i j a b, ∀ x ∈ X ∩ U i ∩ U j ∩ U a ∩ U b,
      d j a b - d i a b + d i j b - d i j a = 0) →
    ∀ (t : Chain (2*k+2) (HSpace n)) (l : HSpace n → Fin r),
      ChainIn X t → IsCycle t → (¬ ∃ b, ChainIn X b ∧ boundary (2*k+2) b = t) →
      (∀ s, t s ≠ 0 → ∀ y i, s y ∈ U (l (s (_root_.stdSimplex.vertex i)))) →
    (let face : C(BarySimplex (2*k), BarySimplex (2*k+2)) :=
      ⟨_root_.stdSimplex.map (fun i : Fin (2*k+1) => (⟨2+i.val,by omega⟩ : Fin (2*k+3))),
        _root_.stdSimplex.continuous_map _⟩
    let v := fun (s : Simplex (2*k+2) (HSpace n)) (i : Fin (2*k+3)) =>
      l (s (_root_.stdSimplex.vertex i))
    ∃ b, ChainIn X b ∧ boundary (2*k) b = u -
      Finsupp.linearCombination ℚ (fun s => d (v s 0) (v s 1) (v s 2) •
        Finsupp.single (s.comp face) (1 : ℚ)) t) →
    ∃ f : Fin r → Fin r → HSpace n → ℂ,
    (∀ i j, ContinuousOn (f i j) (X ∩ U i ∩ U j)) ∧
    (∀ i j (V : Set (HChartSpace (k+1))) g, HolLiftInto X V g →
      ∀ y ∈ V, projPt (g y) ∈ U i ∩ U j →
        DifferentiableAt ℂ (fun w => f i j (projPt (g w))) y) ∧
    ∀ i j b, ∀ x ∈ X ∩ U i ∩ U j ∩ U b, f j b x - f i b x + f i j x = (d i j b : ℂ)

/-- Triviality on a complement. For a holomorphic bundle, GAGA and a
nonzero rational section give local nonvanishing functions off a small
algebraic subset. Only continuous functions are needed there. -/
```

#### `wp-hodge-conjecture.R2.H1.R1.H1.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Cocycle trivialization off a small-support set: a holomorphic 1-cocycle becomes a coboundary away from an algebraic subset of small support. This is the Lefschetz (1,1) mechanism in shell form.

```lean
def H3 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (k+1) X →
    ∀ (r : ℕ) (U : Fin r → Set (HSpace n)) (g : Fin r → Fin r → HSpace n → ℂ),
    (∀ i, IsOpen (U i)) → (X ⊆ ⋃ i, U i) →
    (∀ i j, ContinuousOn (g i j) (X ∩ U i ∩ U j)) →
    (∀ i j, ∀ x ∈ X ∩ U i ∩ U j, g i j x ≠ 0) →
    (∀ i j (V : Set (HChartSpace (k+1))) p, HolLiftInto X V p →
      ∀ y ∈ V, projPt (p y) ∈ U i ∩ U j →
        DifferentiableAt ℂ (fun w => g i j (projPt (p w))) y) →
    (∀ i j b, ∀ x ∈ X ∩ U i ∩ U j ∩ U b, g i j x * g j b x = g i b x) →
    ∃ (A : Set (HSpace n)) (h : Fin r → HSpace n → ℂ), A ⊆ X ∧ SmallSupport n k A ∧
      (∀ i, ContinuousOn (h i) ((X \ A) ∩ U i)) ∧
      (∀ i, ∀ x ∈ (X \ A) ∩ U i, h i x ≠ 0) ∧
      ∀ i j, ∀ x ∈ (X \ A) ∩ U i ∩ U j, g i j x = h j x / h i x

/-- Topology of a projective pair, even singular. A neighborhood allows
moving cycles into the closed subset up to ambient homology. Subdivide
for the two opens and a given finite cover with common vertex labels. -/
```

#### `wp-hodge-conjecture.R2.H1.R1.H1.R1.H4`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H1.R1.lean`
- Class: (i)
- Character: Two-open/neighborhood decomposition companion to the R1 moving lemma. Shell infrastructure.

```lean
def H4 : Prop :=
  ∀ (n : ℕ) (X A : Set (HSpace n)), ProjAlg n X → A ⊆ X → ProjAlg n A →
    ∃ V : Set (HSpace n), IsOpen V ∧ A ⊆ V ∧
    (∀ (m : ℕ) (u : Chain m (HSpace n)), ChainIn (X ∩ V) u → IsCycle u →
      ∃ a, ChainIn A a ∧ IsCycle a ∧ ∃ b, ChainIn X b ∧ boundary m b = u-a) ∧
    ∀ (r : ℕ) (U : Fin r → Set (HSpace n)), 0 < r →
      (∀ i, IsOpen (U i)) → (X ⊆ ⋃ i, U i) →
      ∀ (m : ℕ) (z : Chain m (HSpace n)), ChainIn X z → IsCycle z →
      ∃ (t : Chain m (HSpace n)) (l : HSpace n → Fin r), ChainIn X t ∧ IsCycle t ∧
        (∃ b, ChainIn X b ∧ boundary m b = z-t) ∧
        (∀ s, t s ≠ 0 → ∀ y i, s y ∈ U (l (s (_root_.stdSimplex.vertex i)))) ∧
        ∀ s, t s ≠ 0 → (∀ x, s x ∈ V) ∨ (∀ x, s x ∉ A)

/-- Continuous logarithms on a whole singular triangle or edge. -/
```

#### `wp-hodge-conjecture.R2.H1.R1.H1.R2.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H1.R2.lean`
- Class: (ii)
- Character: Same Lefschetz (1,1) form-existence leaf as in the R1 branch (shared subtree shape).

```lean
def H1 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (k+1) X →
    ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
    (∀ η, OffDiagonalTest X (k+1) k η → period η c = 0) →
    ∃ (θ : AmbientForm (HSpace n) 2) (L : Chain 2 (HSpace n) →ₗ[ℚ] ℚ)
      (z : Chain (2*k+2) (HSpace n)),
      (∀ j : ℕ, ContDiff ℝ j θ) ∧
      (∀ (V : Set (HChartSpace (k+1))) g, HolLiftInto X V g → ∀ u ∈ V,
        let f := fun t => projPt (g t)
        let D := fderiv ℝ f u
        (∀ v : Fin 3 → HChartSpace (k+1), extDeriv θ (f u) (fun i => D (v i)) = 0) ∧
        ∀ z : ℂ, ‖z‖ = 1 → ∀ v : Fin 2 → HChartSpace (k+1),
          θ (f u) (fun i => D (z • v i)) = (z * star z) * θ (f u) (fun i => D (v i))) ∧
      (∀ p, ChainIn X p → L (boundary 2 p) = 0) ∧
      (∀ v, ChainIn X v → IsSmoothChain v → IsCycle v → period θ v = (L v : ℂ)) ∧
      ChainIn X z ∧ IsCycle z ∧
      let front : C(BarySimplex 2, BarySimplex (2*k+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin 3 => (⟨i.val,by omega⟩ : Fin (2*k+3))),
          _root_.stdSimplex.continuous_map _⟩
      let rear : C(BarySimplex (2*k), BarySimplex (2*k+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin (2*k+1) => (⟨2+i.val,by omega⟩ : Fin (2*k+3))),
          _root_.stdSimplex.continuous_map _⟩
      let cap := Finsupp.linearCombination ℚ (fun s : Simplex (2*k+2) (HSpace n) =>
        L (Finsupp.single (s.comp front) 1) • Finsupp.single (s.comp rear) (1 : ℚ)) z
      ∃ b, ChainIn X b ∧ boundary (2*k) b = c - cap

/-- Local Poincare data for any closed (1,1)-form. On a sufficiently
fine good cover take (1,0) primitives and integrate them on smooth edges.
The differences have holomorphic primitives on pairwise intersections.
No rationality, integral defects or Hodge cycle enter here. -/
```

#### `wp-hodge-conjecture.R2.H1.R1.H1.R2.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H1.R2.lean`
- Class: (ii)
- Character: Same cocycle-trivialization (Lefschetz (1,1) mechanism) leaf as its sibling.

```lean
def H3 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (k+1) X →
    ∀ (r : ℕ) (U : Fin r → Set (HSpace n)) (g : Fin r → Fin r → HSpace n → ℂ),
    (∀ i, IsOpen (U i)) → (X ⊆ ⋃ i, U i) →
    (∀ i j, ContinuousOn (g i j) (X ∩ U i ∩ U j)) →
    (∀ i j, ∀ x ∈ X ∩ U i ∩ U j, g i j x ≠ 0) →
    (∀ i j (V : Set (HChartSpace (k+1))) p, HolLiftInto X V p →
      ∀ y ∈ V, projPt (p y) ∈ U i ∩ U j →
        DifferentiableAt ℂ (fun w => g i j (projPt (p w))) y) →
    (∀ i j b, ∀ x ∈ X ∩ U i ∩ U j ∩ U b, g i j x * g j b x = g i b x) →
    ∃ (A : Set (HSpace n)) (h : Fin r → HSpace n → ℂ), A ⊆ X ∧ SmallSupport n k A ∧
      (∀ i, ContinuousOn (h i) ((X \ A) ∩ U i)) ∧
      (∀ i, ∀ x ∈ (X \ A) ∩ U i, h i x ≠ 0) ∧
      ∀ i j, ∀ x ∈ (X \ A) ∩ U i ∩ U j, g i j x = h j x / h i x


/-- Relative topology. A closed degree-two cochain which vanishes
on every small smooth cycle in the complement has cap supported on
the specified projective subset. No period or type test appears. -/
```

#### `wp-hodge-conjecture.R2.H1.R1.H2.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H2.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Hard-case leaf, n<=150: a Hodge-type cycle that is not finitely supported, not a boundary, and admits no single-chart model must still be algebraic (conclusion in parent file). Geometric core content in negated form.

```lean
def H1 : Prop :=
  ∀ n d : ℕ, n ≤ 150 → ∀ (X : Set (HSpace n)), SmoothProj n d X →
  ∀ k : ℕ, 1 ≤ k → k + 2 ≤ d →
  ∀ c : Chain (2 * k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) (2 * k), OffDiagonalTest X d k ω → period ω c = 0) →
  ¬ (∃ S : Finset (HSpace n), (S : Set (HSpace n)) ⊆ X ∧ ChainIn (S : Set (HSpace n)) c) →
  ¬ (∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c) →
  ¬ (∃ (U : Set (HChartSpace d)) (V : Set (HSpace n))
      (g : HChartSpace d → (Fin (n + 1) → ℂ)) (h : HSpace n → HChartSpace d)
      (u₀ : HChartSpace d),
      HolLiftInto X U g ∧ u₀ ∈ U ∧ StarConvex ℝ u₀ U ∧
      (fun u => projPt (g u)) '' U = X ∩ V ∧
      ContinuousOn h (X ∩ V) ∧ (∀ u ∈ U, h (projPt (g u)) = u) ∧
      ChainIn (X ∩ V) c) →
  (∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n (k + 1) Y ∧
    ∃ a : Chain (2 * k) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c - a) →
  ∃ F : Subfield ℂ, Countable F ∧
    ∀ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ,
      (∀ b, ChainIn X b → L (boundary (2*k) b) = 0) → L c ≠ 0 →
      ∃ a : Chain (2*k) (HSpace n), ChainIn X a ∧ IsCycle a ∧ L a ≠ 0 ∧
        ∀ s, a s ≠ 0 → ∀ x, ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = s x ∧
          ∀ b, z b ≠ 0 → ∀ v : Fin (k+1) → MvPolynomial (Fin (n+1)) F,
            ¬ AlgebraicIndependent F ((MvPolynomial.aeval (fun i => z i / z b)) ∘ v)
```

#### `wp-hodge-conjecture.R2.H1.R1.H2.R1.H1.R1.H1.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H2.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Same hard-case leaf, band 150<n<=300.

```lean
def H2 : Prop :=
  ∀ n d : ℕ, 150 < n → n ≤ 300 → ∀ (X : Set (HSpace n)), SmoothProj n d X →
  ∀ k : ℕ, 1 ≤ k → k + 2 ≤ d →
  ∀ c : Chain (2 * k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) (2 * k), OffDiagonalTest X d k ω → period ω c = 0) →
  ¬ (∃ S : Finset (HSpace n), (S : Set (HSpace n)) ⊆ X ∧ ChainIn (S : Set (HSpace n)) c) →
  ¬ (∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c) →
  ¬ (∃ (U : Set (HChartSpace d)) (V : Set (HSpace n))
      (g : HChartSpace d → (Fin (n + 1) → ℂ)) (h : HSpace n → HChartSpace d)
      (u₀ : HChartSpace d),
      HolLiftInto X U g ∧ u₀ ∈ U ∧ StarConvex ℝ u₀ U ∧
      (fun u => projPt (g u)) '' U = X ∩ V ∧
      ContinuousOn h (X ∩ V) ∧ (∀ u ∈ U, h (projPt (g u)) = u) ∧
      ChainIn (X ∩ V) c) →
  (∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n (k + 1) Y ∧
    ∃ a : Chain (2 * k) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c - a) →
  ∃ F : Subfield ℂ, Countable F ∧
    ∀ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ,
      (∀ b, ChainIn X b → L (boundary (2*k) b) = 0) → L c ≠ 0 →
      ∃ a : Chain (2*k) (HSpace n), ChainIn X a ∧ IsCycle a ∧ L a ≠ 0 ∧
        ∀ s, a s ≠ 0 → ∀ x, ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = s x ∧
          ∀ b, z b ≠ 0 → ∀ v : Fin (k+1) → MvPolynomial (Fin (n+1)) F,
            ¬ AlgebraicIndependent F ((MvPolynomial.aeval (fun i => z i / z b)) ∘ v)
```

#### `wp-hodge-conjecture.R2.H1.R1.H2.R1.H1.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H2.R1.H1.R1.lean`
- Class: (ii)
- Character: Same hard-case leaf, band n>300.

```lean
def H2 : Prop :=
  ∀ (n d : ℕ), 300 < n → ∀ (X : Set (HSpace n)), SmoothProj n d X →
  ∀ k : ℕ, 1 ≤ k → k + 2 ≤ d →
  ∀ c : Chain (2 * k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) (2 * k), OffDiagonalTest X d k ω → period ω c = 0) →
  ¬ (∃ S : Finset (HSpace n), (S : Set (HSpace n)) ⊆ X ∧ ChainIn (S : Set (HSpace n)) c) →
  ¬ (∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c) →
  ¬ (∃ (U : Set (HChartSpace d)) (V : Set (HSpace n))
      (g : HChartSpace d → (Fin (n + 1) → ℂ)) (h : HSpace n → HChartSpace d)
      (u₀ : HChartSpace d),
      HolLiftInto X U g ∧ u₀ ∈ U ∧ StarConvex ℝ u₀ U ∧
      (fun u => projPt (g u)) '' U = X ∩ V ∧
      ContinuousOn h (X ∩ V) ∧ (∀ u ∈ U, h (projPt (g u)) = u) ∧
      ChainIn (X ∩ V) c) →
  (∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n (k + 1) Y ∧
    ∃ a : Chain (2 * k) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c - a) →
  ∃ F : Subfield ℂ, Countable F ∧
    ∀ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ,
      (∀ b, ChainIn X b → L (boundary (2*k) b) = 0) → L c ≠ 0 →
      ∃ a : Chain (2*k) (HSpace n), ChainIn X a ∧ IsCycle a ∧ L a ≠ 0 ∧
        ∀ s, a s ≠ 0 → ∀ x, ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = s x ∧
          ∀ b, z b ≠ 0 → ∀ v : Fin (k+1) → MvPolynomial (Fin (n+1)) F,
            ¬ AlgebraicIndependent F ((MvPolynomial.aeval (fun i => z i / z b)) ∘ v)
```

#### `wp-hodge-conjecture.R2.H1.R1.H2.R1.H2.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H2.R1.H2.R1.lean`
- Class: (ii)
- Character: Transcendence-dimension bound: points whose coordinates have transcendence degree >2k over a countable subfield form a set of Hausdorff dimension <= 2k, n<=300. Genuine geometric-measure content.

```lean
def H1 : Prop :=
  ∀ (n k : ℕ), n ≤ 300 → ∀ (F : Subfield ℂ), Countable F →
    dimH {x : HSpace n | ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = x ∧
      ∀ b, z b ≠ 0 → ∀ v : Fin (k+1) → MvPolynomial (Fin (n+1)) F,
        ¬ AlgebraicIndependent F ((MvPolynomial.aeval (fun i => z i / z b)) ∘ v)}
      ≤ ((2*k : ℕ) : ℝ≥0∞)
```

#### `wp-hodge-conjecture.R2.H1.R1.H2.R1.H2.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H2.R1.H2.R1.lean`
- Class: (ii)
- Character: Same transcendence-dimension bound, band n>300.

```lean
def H2 : Prop :=
  ∀ (n k : ℕ), 300 < n → ∀ (F : Subfield ℂ), Countable F →
    dimH {x : HSpace n | ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = x ∧
      ∀ b, z b ≠ 0 → ∀ v : Fin (k+1) → MvPolynomial (Fin (n+1)) F,
        ¬ AlgebraicIndependent F ((MvPolynomial.aeval (fun i => z i / z b)) ∘ v)}
      ≤ ((2*k : ℕ) : ℝ≥0∞)
```

#### `wp-hodge-conjecture.R2.H1.R1.H2.R1.H4.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H2.R1.H4.R1.lean`
- Class: (i)
- Character: Closed-neighborhood moving lemma, n<=300. Shell infrastructure.

```lean
def H1 : Prop :=
  ∀ (n d : ℕ), n ≤ 300 → ∀ (X : Set (HSpace n)), SmoothProj n d X →
    ∀ T : Set (HSpace n), T ⊆ X → ProjAlg n T →
    IsClosed T ∧ ∃ V, IsOpen V ∧ T ⊆ V ∧
      ∀ (j : ℕ) (a : Chain j (HSpace n)), ChainIn (X ∩ V) a → IsCycle a →
        ∃ u, ChainIn T u ∧ IsCycle u ∧
          ∃ b, ChainIn X b ∧ boundary j b = a-u
```

#### `wp-hodge-conjecture.R2.H1.R1.H2.R1.H4.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H2.R1.H4.R1.lean`
- Class: (i)
- Character: Closed-neighborhood moving lemma, band n>300.

```lean
def H2 : Prop :=
  ∀ (n d : ℕ), 300 < n → ∀ (X : Set (HSpace n)), SmoothProj n d X →
    ∀ T : Set (HSpace n), T ⊆ X → ProjAlg n T →
    IsClosed T ∧ ∃ V, IsOpen V ∧ T ⊆ V ∧
      ∀ (j : ℕ) (a : Chain j (HSpace n)), ChainIn (X ∩ V) a → IsCycle a →
        ∃ u, ChainIn T u ∧ IsCycle u ∧
          ∃ b, ChainIn X b ∧ boundary j b = a-u
```

#### `wp-hodge-conjecture.R2.H1.R1.H2.R3.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H2.R3.lean`
- Class: (ii)
- Character: Same hard-case core leaf family as the R2.H1.R1.H2.R1.H1 leaves.

```lean
def H1 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  ∀ k : ℕ, 1 ≤ k → k + 2 ≤ d →
  ∀ c : Chain (2 * k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) (2 * k), OffDiagonalTest X d k ω → period ω c = 0) →
  ¬ (∃ S : Finset (HSpace n), (S : Set (HSpace n)) ⊆ X ∧ ChainIn (S : Set (HSpace n)) c) →
  ¬ (∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c) →
  ¬ (∃ (U : Set (HChartSpace d)) (V : Set (HSpace n))
      (g : HChartSpace d → (Fin (n + 1) → ℂ)) (h : HSpace n → HChartSpace d)
      (u₀ : HChartSpace d),
      HolLiftInto X U g ∧ u₀ ∈ U ∧ StarConvex ℝ u₀ U ∧
      (fun u => projPt (g u)) '' U = X ∩ V ∧
      ContinuousOn h (X ∩ V) ∧ (∀ u ∈ U, h (projPt (g u)) = u) ∧
      ChainIn (X ∩ V) c) →
  (∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n (k + 1) Y ∧
    ∃ a : Chain (2 * k) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c - a) →
  ∀ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ,
    (∀ b, ChainIn X b → L (boundary (2*k) b) = 0) → L c ≠ 0 →
    ∃ F : Subfield ℂ, Countable F ∧ ∃ P : ℕ → Set (HSpace n),
      (∀ i, P i ⊆ X ∧ ∃ a, ChainIn (P i) a ∧ IsCycle a ∧ L a ≠ 0) ∧
      μH[((2*k-1 : ℕ) : ℝ)] ((⋂ i : ℕ, closure (⋃ j ≥ i, P j)) \
        {x | ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = x ∧
          ∀ b, z b ≠ 0 → ∀ v : Fin (k+1) → MvPolynomial (Fin (n+1)) F,
            ¬ AlgebraicIndependent F ((MvPolynomial.aeval (fun i => z i / z b)) ∘ v)}) = 0

/-- The tube around T and D can be chosen before the cycle. The
exceptional part of D outside the indicated field bound may be dense. -/
```

#### `wp-hodge-conjecture.R2.H1.R1.H2.R3.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R1.H2.R3.lean`
- Class: (i)
- Character: Measure-zero exceptional set: if the non-algebraic part of a set has (j+1)-measure zero, cycles transfer into a neighborhood of the algebraic part. Analytic transfer lemma (judgement call).

```lean
def H2 : Prop :=
  ∀ (n j p : ℕ), 2*p < j+1 → ∀ (F : Subfield ℂ), Countable F →
  ∀ X T D U : Set (HSpace n), ProjAlg n X → ProjAlg n T → IsOpen U → T ∪ D ⊆ X ∩ U →
    μH[((j+1 : ℕ) : ℝ)] (D \ {x | ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = x ∧
        ∀ b, z b ≠ 0 → ∀ v : Fin (p+1) → MvPolynomial (Fin (n+1)) F,
          ¬ AlgebraicIndependent F ((MvPolynomial.aeval (fun i => z i / z b)) ∘ v)}) = 0 →
    ∃ W, IsOpen W ∧ T ∪ D ⊆ W ∧ W ⊆ U ∧
      ∀ a : Chain (j+1) (HSpace n), ChainIn (X ∩ W) a → IsCycle a →
        ∃ u, ChainIn T u ∧ IsCycle u ∧ ∃ b, ChainIn (X ∩ U) b ∧ boundary (j+1) b = a-u

/-- Two-open decomposition before the correction on the overlap.
Here even Z may be arbitrary. -/
```

#### `wp-hodge-conjecture.R2.H1.R2.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R2.H1.R1.lean`
- Class: (ii)
- Character: Chow-type parametrization: a small-support subset is covered by finitely many smooth projective models under explicit rational maps. Geometric content.

```lean
def H1 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
    ∀ k : ℕ, 1 ≤ k → k+1 ≤ d →
    ∀ Y, Y ⊆ X → SmallSupport n (k+1) Y →
    ∃ (r m : ℕ) (Z : Fin r → Set (HSpace m)) (F : Fin r → C(HSpace m,HSpace n)),
      (∀ i, SmoothProj m (k+1) (Z i) ∧ MapsTo (F i) (Z i) Y ∧
        (∀ z : Fin (m+1) → ℂ, z ≠ 0 → projPt z ∈ Z i →
          ∃ (e : ℕ) (T : Fin (n+1) → MvPolynomial (Fin (m+1)) ℂ),
            (∀ i, (T i).IsHomogeneous e) ∧ (fun i => MvPolynomial.eval z (T i)) ≠ 0 ∧
            ∀ w : Fin (m+1) → ℂ, w ≠ 0 → projPt w ∈ Z i →
              (fun i => MvPolynomial.eval w (T i)) ≠ 0 →
              projPt (fun i => MvPolynomial.eval w (T i)) = F i (projPt w))) ∧
      (∀ A : Fin r → Set (HSpace m), (∀ i, A i ⊆ Z i) →
        (∀ i, SmallSupport m k (A i)) → SmallSupport n k (⋃ i, (F i) '' (A i))) ∧
      ∀ a : Chain (2*k) (HSpace n), ChainIn Y a → IsCycle a →
        ∃ u : Fin r → Chain (2*k) (HSpace m),
          (∀ i, ChainIn (Z i) (u i) ∧ IsCycle (u i)) ∧
          ∃ b, ChainIn X b ∧ boundary (2*k) b =
            a - ∑ i, Finsupp.mapDomain (fun s : Simplex (2*k) (HSpace m) => (F i).comp s) (u i)

/-- Project a rational Betti cochain onto all its off-diagonal parts
with the Weil signs. Pullback through any regular map realizes the two
cochains by the same list of pure forms with different coefficients. -/
```

#### `wp-hodge-conjecture.R2.H1.R2.H1.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R2.H1.R1.lean`
- Class: (i)
- Character: Extension of a rational cycle-functional to a complex one, compatibly with rational maps. Functional-analytic step (judgement call).

```lean
def H2 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
    ∀ k : ℕ, 1 ≤ k → k ≤ d →
    ∀ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ,
    (∀ b, ChainIn X b → L (boundary (2*k) b) = 0) →
    ∃ P : Chain (2*k) (HSpace n) →ₗ[ℚ] ℂ,
      (∀ b, ChainIn X b → P (boundary (2*k) b) = 0) ∧
      ∀ (m h : ℕ) (Z : Set (HSpace m)), SmoothProj m h Z → k ≤ h →
      ∀ F : C(HSpace m,HSpace n), MapsTo F Z X →
      (∀ z : Fin (m+1) → ℂ, z ≠ 0 → projPt z ∈ Z →
        ∃ (e : ℕ) (T : Fin (n+1) → MvPolynomial (Fin (m+1)) ℂ),
          (∀ i, (T i).IsHomogeneous e) ∧ (fun i => MvPolynomial.eval z (T i)) ≠ 0 ∧
          ∀ w : Fin (m+1) → ℂ, w ≠ 0 → projPt w ∈ Z →
            (fun i => MvPolynomial.eval w (T i)) ≠ 0 →
            projPt (fun i => MvPolynomial.eval w (T i)) = F (projPt w)) →
      ∃ (t : ℕ) (a b : Fin t → ℕ) (ω : Fin t → AmbientForm (HSpace m) (2*k)),
        (∀ i, (∀ l : ℕ, ContDiff ℝ l (ω i)) ∧ a i + b i = 2*k ∧
          ∀ (V : Set (HChartSpace h)) g, HolLiftInto Z V g → ∀ y ∈ V,
            let f := fun t => projPt (g t)
            let D := fderiv ℝ f y
            (∀ v : Fin (2*k+1) → HChartSpace h,
              extDeriv (ω i) (f y) (fun j => D (v j)) = 0) ∧
            ∀ z : ℂ, ‖z‖ = 1 → ∀ v : Fin (2*k) → HChartSpace h,
              ω i (f y) (fun j => D (z • v j)) =
                (z ^ (a i) * (star z) ^ (b i)) * ω i (f y) (fun j => D (v j))) ∧
        ∀ u : Chain (2*k) (HSpace m), ChainIn Z u → IsSmoothChain u → IsCycle u →
          let w := Finsupp.mapDomain (fun s : Simplex (2*k) (HSpace m) => F.comp s) u
          (L w : ℂ) = ∑ i, period (ω i) u ∧
          P w = ∑ i, if a i = b i then 0 else (-1:ℂ)^(a i + k) * period (ω i) u

/-- Numerical Hodge-Riemann inequalities on a single smooth variety.
The coordinates and the rational form are independent of all test
cochains. No regular map is part of this assertion. -/
```

#### `wp-hodge-conjecture.R2.H1.R2.H1.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R2.H1.R1.lean`
- Class: (iii)
- Character: Finite-dimensional model for the homology of one fixed variety: every cycle is homologous to one in a fixed finite-dimensional rational model equipped with a bilinear period form. Finite-dimensionality content (judgement call).

```lean
def H3 : Prop :=
  ∀ (m h : ℕ) (Z : Set (HSpace m)), SmoothProj m h Z →
    ∀ k : ℕ, 1 ≤ k → k ≤ h →
    ∃ (N : ℕ) (U : (Fin N → ℚ) →ₗ[ℚ] Chain (2*k) (HSpace m))
      (G : (Fin N → ℚ) →ₗ[ℚ] (Fin N → ℚ) →ₗ[ℚ] ℚ),
      (∀ v, ChainIn Z (U v) ∧ IsSmoothChain (U v) ∧ IsCycle (U v)) ∧
      (∀ u : Chain (2*k) (HSpace m), ChainIn Z u → IsCycle u →
        ∃ v b, ChainIn Z b ∧ boundary (2*k) b = u - U v) ∧
      ∀ (x : Fin N → ℚ) (t : ℕ) (a b : Fin t → ℕ) (ω : Fin t → AmbientForm (HSpace m) (2*k)),
      (∀ i, (∀ l : ℕ, ContDiff ℝ l (ω i)) ∧ a i + b i = 2*k ∧
        ∀ (V : Set (HChartSpace h)) g, HolLiftInto Z V g → ∀ y ∈ V,
          let f := fun t => projPt (g t)
          let D := fderiv ℝ f y
          (∀ v : Fin (2*k+1) → HChartSpace h,
            extDeriv (ω i) (f y) (fun j => D (v j)) = 0) ∧
          ∀ z : ℂ, ‖z‖ = 1 → ∀ v : Fin (2*k) → HChartSpace h,
            ω i (f y) (fun j => D (z • v j)) =
              (z ^ (a i) * (star z) ^ (b i)) * ω i (f y) (fun j => D (v j))) →
      (∀ y, (G x y : ℂ) = ∑ i, period (ω i) (U y)) →
      let D := (∑ i, if a i = b i then 0 else (-1:ℂ)^(a i + k) * period (ω i) (U x)).re
      0 ≤ D ∧ (D = 0 →
        (∀ η, OffDiagonalTest Z h k η → period η (U x) = 0) ∧
        0 ≤ G x x ∧ (G x x = 0 → x = 0))


/-- Extend the functional on the image by choosing a vector space complement.
No finite-dimensionality assertion about the chain groups is used. -/
```

#### `wp-hodge-conjecture.R2.H1.R2.H2.R1.H4`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H1.R2.H2.R1.lean`
- Class: (i)
- Character: Good-cover Cech infrastructure: contractible finite intersections of metric balls plus period data. Shell encoding.

```lean
def H4 : Prop :=
  ∀ (n k : ℕ) (X : Set (HSpace n)), SmoothProj n (k+1) X →
    ∀ (r : ℕ) (U : Fin r → Set (HSpace n)) (l : HSpace n → Fin r)
      (t : Chain (2*k+2) (HSpace n)),
    (∀ i, IsOpen (U i)) → (X ⊆ ⋃ i, U i) →
    (∀ S : Set (Fin r), S.Nonempty → (X ∩ ⋂ i ∈ S, U i).Nonempty →
      ContractibleSpace (↥(X ∩ ⋂ i ∈ S, U i))) →
    (∀ i, ∃ x ∈ X, ∃ ρ : ℝ, 0 < ρ ∧ ρ < 1 ∧ U i = {y | ∑ a, ‖y a - x a‖^2 < ρ}) →
    ChainIn X t → IsCycle t → (¬ ∃ b, ChainIn X b ∧ boundary (2*k+2) b = t) →
    (∀ s, t s ≠ 0 → ∀ x i, s x ∈ U (l (s (_root_.stdSimplex.vertex i)))) →
    ∀ P : (Fin r → Fin r → Fin r → ℂ) →ₗ[ℂ] ℂ,
    (∀ (d : Fin r → Fin r → Fin r → ℂ) (f : Fin r → Fin r → HSpace n → ℂ),
      (∀ i j, ContinuousOn (f i j) (X ∩ U i ∩ U j)) →
      (∀ i j (V : Set (HChartSpace (k+1))) g, HolLiftInto X V g →
        ∀ y ∈ V, projPt (g y) ∈ U i ∩ U j →
          DifferentiableAt ℂ (fun w => f i j (projPt (g w))) y) →
      (∀ i j a, ∀ x ∈ X ∩ U i ∩ U j ∩ U a, f j a x - f i a x + f i j x = d i j a) →
      P d = 0) →
    ∃ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℂ,
      (∀ b, ChainIn X b → L (boundary (2*k) b) = 0) ∧
      (L = 0 ∨ ∃ ω, OffDiagonalTest X (k+1) k ω ∧
        ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
          L c = period ω c) ∧
      ∀ d : Fin r → Fin r → Fin r → ℂ,
        (∀ i j a b, ∀ x ∈ X ∩ U i ∩ U j ∩ U a ∩ U b,
          d j a b - d i a b + d i j b - d i j a = 0) →
        let face : C(BarySimplex (2*k), BarySimplex (2*k+2)) :=
          ⟨_root_.stdSimplex.map (fun i : Fin (2*k+1) => (⟨2+i.val, by omega⟩ : Fin (2*k+3))),
            _root_.stdSimplex.continuous_map _⟩
        let v := fun (s : Simplex (2*k+2) (HSpace n)) (i : Fin (2*k+3)) =>
          l (s (_root_.stdSimplex.vertex i))
        P d = ∑ s ∈ t.support, ((t s : ℂ) * L (Finsupp.single (s.comp face) 1)) *
          d (v s 0) (v s 1) (v s 2)

variable {n k r : ℕ}
```

#### `wp-hodge-conjecture.R2.H3.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Core non-presentation leaf: a Hodge-type cycle not presentable via one hypersurface equation and linear forms. Geometric core content.

```lean
def H1 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  ∀ k : ℕ, 2 ≤ k → k + 2 ≤ d → k + 2 ≤ n →
  ∀ c : Chain (2 * k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) (2 * k), OffDiagonalTest X d k ω → period ω c = 0) →
  (¬ ∃ (Y₀ : Set (HSpace n)), Y₀ ⊆ X ∧ ProjAlg n Y₀ ∧
    ∃ (e : ℕ) (f : MvPolynomial (Fin (n + 1)) ℂ), f.IsHomogeneous e ∧
      (∃ L' : Fin (k + 2) → Fin (n + 1) → ℂ,
        ∀ z : Fin (n + 1) → ℂ, z ≠ 0 → projPt z ∈ Y₀ →
          MvPolynomial.eval z f ≠ 0 ∨ ∃ q : Fin (k + 2), (∑ i : Fin (n + 1), L' q i * z i) ≠ 0) ∧
      ∃ a : Chain (2 * k) (HSpace n),
        ChainIn (Y₀ ∩ {x : HSpace n | ∃ w : Fin (n + 1) → ℂ, w ≠ 0 ∧ projPt w = x ∧
          MvPolynomial.eval w f = 0}) a ∧ IsCycle a ∧
        ∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c - a) →
  (∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n (k + 2) Y ∧
    ∃ a : Chain (2 * k) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c - a) →
  ∀ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ, L c ≠ 0 →
    (∀ b : Chain (2*k+1) (HSpace n), ChainIn X b → L (boundary (2*k) b) = 0) →
    ∀ ψ : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ, (∀ a, IsCycle a → ψ a = L a) →
    ∃ s : Simplex (2*k) (HSpace n),
      ψ (Finsupp.single s 1) ≠ 0 ∧ (∀ t, s t ∈ X) ∧
      ∃ z : BarySimplex (2*k) → Fin (n+1) → ℂ,
        (∀ t, z t ≠ 0 ∧ projPt (z t) = s t) ∧
        (∀ i, Continuous (fun t => z t i)) ∧
        (∃ D : Set (BarySimplex (2*k)), Dense D ∧ ∀ x ∈ D, ∀ y ∈ D,
          ∃ γ : ℝ → BarySimplex (2*k), Continuous γ ∧ γ 0 = x ∧ γ 1 = y ∧
            ∀ i, AnalyticOnNhd ℝ (fun u => z (γ u) i) Set.univ) ∧
        ∃ (E : Set (BarySimplex (2*k))) (q : ℕ), ¬ IsMeagre E ∧
          ∀ U : Finset (BarySimplex (2*k)), (↑U : Set (BarySimplex (2*k))) ⊆ E →
            U.card ≤ q → (AlgebraicIndependent.matroid ℚ ℂ).eRk
              (⋃ t ∈ (↑U : Set (BarySimplex (2*k))), Set.range (z t)) < ↑(q * (k+2))
```

#### `wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Given small-support homology for a cycle and a functional detecting it, quantitative approximation data exist. Core separation step (judgement call).

```lean
def H1 : Prop :=
  ∀ n d X, SmoothProj n d X →
  ∀ k j : ℕ, 3 ≤ k → k+2 ≤ j → j+1 ≤ d → j+1 ≤ 2*k → j+1 ≤ n →
  ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω, OffDiagonalTest X d k ω → period ω c = 0) →
  (∃ Y, Y ⊆ X ∧ SmallSupport n (j+1) Y ∧
    ∃ a : Chain (2*k) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b, ChainIn X b ∧ boundary (2*k) b = c - a) →
  ∀ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ, L c ≠ 0 →
  (∀ b, ChainIn X b → L (boundary (2*k) b) = 0) →
  ∀ (R : C(HSpace n,HSpace n)) (C τ : ℝ), 0 < C → 0 < τ →
  (∀ x ∈ X, R x = x) →
  (∀ x ∈ X, ∀ y, dist y x < τ → R y ∈ X ∧ dist (R y) x ≤ C * dist y x) →
  ∃ (N : ℕ) (B : ℝ), 0 < B ∧
  ∀ δ : ℝ, 0 < δ → ∀ D : Finset (Fin j → ℂ), (∀ x ∈ D, ‖x‖ ≤ 1) →
  ∃ (m : ℕ) (x : Fin m → Fin j → ℂ) (v : Fin N → Fin m → Fin (n+1) → ℂ)
    (W : Finset (List (Fin j))),
  (∀ t, ‖x t‖ ≤ 1) ∧ (∀ y ∈ D, ∃ t, x t = y) ∧
  (∀ i t, 5/4 ≤ ‖v i t‖ ∧ ‖v i t‖ ≤ 7/4) ∧
  (∀ i t, ‖x t‖ = 1 → ∃ l s, ∃ b : ℂ,
    ‖x s‖ ≤ 1/2 ∧ ‖b‖ ≤ 2 ∧ dist (v i t) (b • v l s) < δ) ∧
  (∀ i q, ∀ a : Fin m → ℂ, ‖∑ t, a t * v i t q‖ ≤ B *
    ‖((fun w : ↥W => ∑ t, a t * (w.val.map (fun r => x t r / 2)).prod),
      (δ : ℂ) • a)‖) ∧
  ∃ (l : ℕ) (P : Fin l → HSpace n)
    (E : Finset (Fin (2*k+1) → Fin l))
    (r : (Fin (2*k+1) → Fin l) → ℝ)
    (b : ℕ) (u : (Fin (2*k+1) → Fin l) → ℤ),
    (∀ i, P i ∈ X) ∧ 0 < b ∧
    (∀ s ∈ E, (u s : ℚ) = (b : ℚ) * L (Finsupp.single
      (R.comp ⟨fun t : BarySimplex (2*k) => ∑ h, t.val h • P (s h),
        continuous_finsetSum _ fun h _ =>
        ((continuous_apply h).comp continuous_subtype_val).smul continuous_const⟩) 1)) ∧
    (∀ B₀ : ℕ, ∃ p : ℕ, p.Prime ∧ B₀ < p ∧
      ¬ ∃ φ : (Fin (2*k) → Fin l) → ZMod p, ∀ s ∈ E,
        (∑ h : Fin (2*k+1), (-1 : ZMod p)^h.val * φ (s ∘ h.succAbove)) = u s) ∧
    (∀ s ∈ E, 0 < r s ∧ r s < δ ∧
      ∀ h, dist (P (s h)) (P (s 0)) ≤ r s) ∧
    (∑ s ∈ E, if ∃ i t, dist (P (s 0)) (projPt (v i t)) < δ
      then 0 else (r s)^(2*k)) < δ

/-- Arbitrarily large bad primes rule out a rational primitive. -/
```

#### `wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H1.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H1.R1.lean`
- Class: (iii)
- Character: Farkas alternative over Q: either a rational solution of a finite face-incidence system exists, or a finitely supported rational dependence certifies unsolvability. Pure finite linear algebra, no geometry.

```lean
def H3 : Prop :=
  ∀ (S F : Type) (m : ℕ) (face : S → Fin m → F) (E : Finset S)
    (u : S → ℚ),
    (¬ ∃ φ : F → ℚ, ∀ s ∈ E,
      (∑ h, (-1 : ℚ)^h.val * φ (face s h)) = u s) →
    ∃ A : S →₀ ℚ, A.support ⊆ E ∧
      (∑ s ∈ A.support, ∑ h, Finsupp.single (face s h)
        ((-1 : ℚ)^h.val * A s)) = 0 ∧
      (∑ s ∈ A.support, A s * u s) ≠ 0
```

#### `wp-hodge-conjecture.R2.H3.R1.H2.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H2.R1.lean`
- Class: (i)
- Character: Dense-sequence approximation with volume control near an open set. Analytic approximation infrastructure.

```lean
def H2 : Prop :=
  ∀ (n : ℕ) (X T : Set (HSpace n)), ProjAlg n X → T ⊆ X → ProjAlg n T →
    ∀ m : ℕ, 0 < m → ∀ d : ℕ → HSpace n, DenseRange d →
    ∃ P, IsOpen P ∧ T ⊆ P ∧ ∃ ε : ℝ≥0∞, 0 < ε ∧
    ∃ K : Finset (Fin (m+1) → ℕ), ∀ a : Chain m (HSpace n), ChainIn X a → IsCycle a →
      (∀ f ∈ K, volume ((fun z (i : Fin m) =>
        dist (d (f i.succ)) z - dist (d (f 0)) z) ''
        ((⋃ s ∈ a.support, range s) \ P)) < ε) →
      ∃ z : Chain m (HSpace n), ChainIn T z ∧ IsCycle z ∧
        ∃ b : Chain (m+1) (HSpace n), ChainIn X b ∧ boundary m b = a - z

/-- Algebraic closure of the test, in the common-hyperplane language.
Every set of k+2 coordinates satisfies a nonzero homogeneous equation. -/
```

#### `wp-hodge-conjecture.R2.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1.R1.lean`
- Class: (iii)
- Character: Finite-dimensional homogeneous-polynomial algebra: a basis of a homogeneous component and finrank counts feeding the core separation. Finite linear algebra (judgement call).

```lean
def H1 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  ∀ k j : ℕ, 3 ≤ k → k + 2 ≤ j → j + 1 ≤ d → j + 1 ≤ 2*k → j + 1 ≤ n →
  ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω, OffDiagonalTest X d k ω → period ω c = 0) →
  (∃ Y ⊆ X, SmallSupport n (j+1) Y ∧ ∃ a, ChainIn Y a ∧ IsCycle a ∧
    ∃ b, ChainIn X b ∧ boundary (2*k) b = c - a) →
  ∀ φ : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ,
    (∀ b, ChainIn X b → φ (boundary (2*k) b) = 0) → φ c ≠ 0 →
  ∃ e m : ℕ, ∃ B : Basis (Fin m) ℂ (homogeneousSubmodule (Fin (n+1)) ℂ e),
    let N := finrank ℂ (homogeneousSubmodule (Fin (j+2)) ℂ e)
    ∀ δ ε : ℝ, 0 < δ → 0 < ε →
    let I := {f : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ // ∀ a, IsCycle a → f a = 0}
    ∀ G : Finset I, ∃ A : Set (HSpace n),
      (∀ f ∈ G, ∃ s : Simplex (2*k) (HSpace n),
        (∀ t, s t ∈ X ∧ dist (s t) (s (_root_.stdSimplex.vertex 0)) < δ) ∧
        s (_root_.stdSimplex.vertex 0) ∈ A ∧
        f.val (Finsupp.single s 1) ≠ φ (Finsupp.single s 1)) ∧
      ∀ (x : Fin N → HSpace n), (∀ i, x i ∈ A) → ∀ h : Fin N → Fin (n+1),
        (∑ y : Fin N → Fin m, ‖(Matrix.of fun i l =>
          eval (fun r => x i (r,h i)) (B (y l)).val).det‖) ≤ ε
```

#### `wp-hodge-conjecture.R2.H3.R1.H2.R2.H1.R2.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H2.R2.H1.R2.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Core separation step of the same family as the R2.H3.R1.H2 leaves: from small-support homology and a detecting functional, finite presentation data. (Judgement call.)

```lean
def H1 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  ∀ k j : ℕ, 3 ≤ k → k + 2 ≤ j → j + 1 ≤ d → j + 1 ≤ 2 * k → j + 1 ≤ n →
  ∀ c : Chain (2 * k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) (2 * k), OffDiagonalTest X d k ω → period ω c = 0) →
  (∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n (j + 1) Y ∧
    ∃ a : Chain (2 * k) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c - a) →
  ∀ φ : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ,
    (∀ b, ChainIn X b → φ (boundary (2*k) b) = 0) → φ c ≠ 0 →
  ∃ (e r : ℕ) (p : Fin r → MvPolynomial (Fin (j+2)) ℂ), 0 < r ∧
    LinearIndependent ℂ p ∧ (∀ i, (p i).IsHomogeneous e) ∧
    ∀ G : Finset {g : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ //
      ∀ a, IsCycle a → g a = 0},
    G.Nonempty → ∀ δ : ℝ, 0 < δ →
    ∃ (m : ℕ) (z : Fin m → Fin (n+1) → ℂ) (g : Fin m → ↥G)
      (C : Finset ↥G → Finset (Finset (Fin m))),
    (∀ i, ‖z i‖ = 1 ∧ ∃ s : Simplex (2*k) (HSpace n),
      s (_root_.stdSimplex.vertex 0) = projPt (z i) ∧
      (∀ t, s t ∈ X ∧ dist (s t) (projPt (z i)) < δ) ∧
      φ (Finsupp.single s 1) ≠ (g i).val.val (Finsupp.single s 1)) ∧
    C ∅ = {∅} ∧
    (∀ A, ∀ F ∈ C A, F.card = A.card ∧ F.image g ⊆ A) ∧
    (∀ A, ∀ w : Finset (Fin m) → ZMod 2,
      (∑ F ∈ C A, ∑ i ∈ F, w (F.erase i)) =
        ∑ a ∈ A, ∑ F ∈ C (A.erase a), w F) ∧
    ∀ F ∈ C Finset.univ, ∀ b : Fin r → Fin m, (∀ t, b t ∈ F) →
      ∀ u : Fin (j+2) ↪ Fin (n+1),
      ‖(Matrix.of fun i l => eval (z (b i) ∘ u) (p l)).det‖ < δ
```

#### `wp-hodge-conjecture.R2.H3.R1.H2.R2.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H2.R2.lean`
- Class: (i)
- Character: Neighborhood with boundary control: cycles in a neighborhood whose boundary lies on T can be filled relative to T. Shell infrastructure.

```lean
def H3 : Prop :=
  ∀ (n m : ℕ) (X T : Set (HSpace n)), ProjAlg n X → T ⊆ X → ProjAlg n T →
    ∃ V, IsOpen V ∧ T ⊆ V ∧
      ∀ a : Chain (m+1) (HSpace n), ChainIn (X ∩ V) a → ChainIn T (boundary m a) →
        ∃ c, ChainIn T c ∧ ∃ b, ChainIn X b ∧ boundary (m+1) b = a - c

/-- One neighborhood for all cycles, with the filling constrained to
the prescribed open set. R can be nonclosed and dense in D. -/
```

#### `wp-hodge-conjecture.R2.H3.R1.H2.R2.H4`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H2.R2.lean`
- Class: (i)
- Character: Measure-zero remainder version of the neighborhood transfer lemma. Shell infrastructure.

```lean
def H4 : Prop :=
  ∀ (n m : ℕ) (X T D U R : Set (HSpace n)), ProjAlg n X → T ⊆ X → ProjAlg n T →
    IsCompact D → D ⊆ X → R ⊆ D → IsOpen U → T ⊆ U → D ⊆ U →
    μH[((m+1 : ℕ) : ℝ)] (R \ T) = 0 →
    ∃ O, IsOpen O ∧ T ⊆ O ∧ R ⊆ O ∧
      ∀ a : Chain (m+1) (HSpace n), ChainIn (X ∩ O) a → IsCycle a →
        ∃ c, ChainIn T c ∧ ∃ b, ChainIn (X ∩ U) b ∧ boundary (m+1) b = a - c
```

#### `wp-hodge-conjecture.R2.H3.R1.H2.R3.H1.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H2.R3.H1.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Core separation step, same family as the two preceding R2.H3.R1.H2 leaves. (Judgement call.)

```lean
def H1 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  ∀ k j : ℕ, 3 ≤ k → k + 2 ≤ j → j + 1 ≤ d → j + 1 ≤ 2 * k → j + 1 ≤ n →
  ∀ c : Chain (2 * k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
  (∀ ω : AmbientForm (HSpace n) (2 * k), OffDiagonalTest X d k ω → period ω c = 0) →
  (∃ Y : Set (HSpace n), Y ⊆ X ∧ SmallSupport n (j + 1) Y ∧
    ∃ a : Chain (2 * k) (HSpace n), ChainIn Y a ∧ IsCycle a ∧
      ∃ b : Chain (2 * k + 1) (HSpace n), ChainIn X b ∧ boundary (2 * k) b = c - a) →
  ∀ φ : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ,
    (∀ b, ChainIn X b → φ (boundary (2*k) b) = 0) → φ c ≠ 0 →
  ∃ (e : ℕ) (K : (Fin (n-j) → ℂ) →ₗ[ℂ] Fin (n+1) → ℂ)
    (F : Fin (n-j) → MvPolynomial (Fin (n+1)) ℂ) (C : ℝ),
    0 < e ∧ Function.Injective K ∧ (∀ i, (F i).IsHomogeneous e) ∧
    (∀ t i, eval (K t) (F i) = t i ^ e) ∧ 0 < C ∧
    ∀ η : ℝ, 0 < η →
    ∀ ψ : Chain (2*k) (HSpace n) →ₗ[ℚ] ℝ,
    (∀ a, ChainIn X a → IsCycle a → (∀ s ∈ a.support, Metric.diam (range s) < η) →
      ψ a = η * φ a) →
    ∃ s : Simplex (2*k) (HSpace n), (∀ t, s t ∈ X) ∧ Metric.diam (range s) < η ∧
      ∃ z : Fin (n+1) → ℂ, ‖z‖ = 1 ∧ projPt z = s (_root_.stdSimplex.vertex 0) ∧
        Metric.diam (range s)^(2*k) * ‖fun i => eval z (F i)‖^2 < C * |ψ (Finsupp.single s 1)|
```

#### `wp-hodge-conjecture.R2.H3.R1.H2.R3.H1.R1.H1.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H2.R3.H1.R1.H1.R1.lean`
- Class: (i)
- Character: Hahn-Banach extension with a weight bound on finitely supported rational functions. General analysis lemma for the shell coefficient spaces (judgement call).

```lean
def H2 : Prop :=
  ∀ (I : Type) (V : Submodule ℚ (I →₀ ℚ)) (f : (I →₀ ℚ) →ₗ[ℚ] ℝ) (w : I → ℝ),
    (∀ i, 0 ≤ w i) →
    (∀ a ∈ V, |f a| ≤ ∑ i ∈ a.support, |(a i : ℝ)| * w i) →
    ∃ g : (I →₀ ℚ) →ₗ[ℚ] ℝ, (∀ a ∈ V, g a = f a) ∧
      ∀ i, |g (Finsupp.single i 1)| ≤ w i
```

#### `wp-hodge-conjecture.R2.H3.R1.H2.R3.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R1.H2.R3.lean`
- Class: (i)
- Character: Quantitative decay: a functional vanishing on an algebraic subset is bounded by the mass of a cycle outside any neighborhood of it. Analytic estimate.

```lean
def H2 : Prop :=
  ∀ (n m : ℕ) (X Y : Set (HSpace n)), 0 < m → ProjAlg n X → Y ⊆ X → ProjAlg n Y →
  ∀ φ : Chain m (HSpace n) →ₗ[ℚ] ℚ, (∀ b, ChainIn X b → φ (boundary m b) = 0) →
    (∀ a, ChainIn Y a → IsCycle a → φ a = 0) →
    ∃ (Z : Set (HSpace n)) (ε C : ℝ), IsOpen Z ∧ Y ⊆ Z ∧ 0 < ε ∧ 0 < C ∧
      ∀ a, ChainIn X a → IsCycle a → (∀ s ∈ a.support, Metric.diam (range s) < ε) →
        |(φ a : ℝ)| ≤ C * (∑ s ∈ a.support,
          if s (_root_.stdSimplex.vertex 0) ∈ Zᶜ then
            |(a s : ℝ)| * Metric.diam (range s)^m else 0)

-- Reused from @William7743 in PR 326797, including the good-row certificate.
```

#### `wp-hodge-conjecture.R2.H3.R2.H2.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R2.H2.R1.lean`
- Class: (ii)
- Character: A nonbounding Hodge-type cycle admits a rational functional and a smooth detecting form satisfying the shell type conditions. Geometric core content.

```lean
def H2 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
    ∀ k : ℕ, 2 ≤ k → k+3 ≤ d →
    ∀ u : Chain (2*k) (HSpace n), ChainIn X u → IsSmoothChain u → IsCycle u →
    (∀ η, OffDiagonalTest X d k η → period η u = 0) →
    (¬ ∃ b, ChainIn X b ∧ boundary (2*k) b = u) →
    ∃ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ, ((∀ b, ChainIn X b → L (boundary (2*k) b) = 0) ∧
    ∃ α : AmbientForm (HSpace n) (2*k), (∀ l : ℕ, ContDiff ℝ l α) ∧
    (∀ (V : Set (HChartSpace d)) g, HolLiftInto X V g → ∀ y ∈ V,
      let f := fun t => projPt (g t)
      let D := fderiv ℝ f y
      (∀ v : Fin (2*k+1) → HChartSpace d, extDeriv α (f y) (fun j => D (v j)) = 0) ∧
      ∀ z : ℂ, ‖z‖ = 1 → ∀ v : Fin (2*k) → HChartSpace d,
        α (f y) (fun j => D (z • v j)) =
          (z ^ k * (star z) ^ k) * α (f y) (fun j => D (v j))) ∧
    ∀ u : Chain (2*k) (HSpace n), ChainIn X u → IsSmoothChain u → IsCycle u →
      (L u : ℂ) = period α u) ∧ L u ≠ 0

/-- Separation in the other direction on a single smooth source.
This includes the middle dimension. There is no map or support. -/
```

#### `wp-hodge-conjecture.R2.H3.R2.H3.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R2.H3.R1.lean`
- Class: (ii)
- Character: Sibling of the preceding detecting-form leaf.

```lean
def H2 : Prop :=
  ∀ (n j : ℕ) (X : Set (HSpace n)), SmoothProj n (j+1) X →
    ∀ k : ℕ, k+1 ≤ j → j+1 ≤ 2*k →
    ∀ u : Chain (2*k) (HSpace n), ChainIn X u → IsSmoothChain u → IsCycle u →
    (∀ η, OffDiagonalTest X (j+1) k η → period η u = 0) →
    (¬ ∃ b, ChainIn X b ∧ boundary (2*k) b = u) →
    ∃ L : Chain (2*k) (HSpace n) →ₗ[ℚ] ℚ, ((∀ b, ChainIn X b → L (boundary (2*k) b) = 0) ∧
    ∃ α : AmbientForm (HSpace n) (2*k), (∀ l : ℕ, ContDiff ℝ l α) ∧
    (∀ (V : Set (HChartSpace (j+1))) g, HolLiftInto X V g → ∀ y ∈ V,
      let f := fun t => projPt (g t)
      let D := fderiv ℝ f y
      (∀ v : Fin (2*k+1) → HChartSpace (j+1), extDeriv α (f y) (fun j => D (v j)) = 0) ∧
      ∀ z : ℂ, ‖z‖ = 1 → ∀ v : Fin (2*k) → HChartSpace (j+1),
        α (f y) (fun j => D (z • v j)) =
          (z ^ k * (star z) ^ k) * α (f y) (fun j => D (v j))) ∧
    ∀ u : Chain (2*k) (HSpace n), ChainIn X u → IsSmoothChain u → IsCycle u →
      (L u : ℂ) = period α u) ∧ L u ≠ 0

/-- On a smooth source of dimension j, each nonzero rational class
represented by a pure (k,k) form detects at least one diagonal cycle. -/
```

#### `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.lean`
- Class: (ii)
- Character: Pure-type form step: a form satisfying the shell (k,k)-type conditions detects the cycle class (type-test content). (Judgement call.)

```lean
def H1 : Prop :=
  ∀ (n j : ℕ) (X : Set (HSpace n)), SmoothProj n (j+1) X →
  ∀ k : ℕ, k+1 ≤ j → j+1 = 2*k →
  ∀ α : AmbientForm (HSpace n) (2*k),
  ((∀ l : ℕ, ContDiff ℝ l α) ∧
  (∀ (V : Set (HChartSpace (j+1))) g, HolLiftInto X V g → ∀ y ∈ V,
    let f := fun t => projPt (g t)
    let D := fderiv ℝ f y
    (∀ v : Fin (2*k+1) → HChartSpace (j+1),
      extDeriv α (f y) (fun i => D (v i)) = 0) ∧
    ∀ z : ℂ, ‖z‖ = 1 → ∀ v : Fin (2*k) → HChartSpace (j+1),
      α (f y) (fun i => D (z • v i)) =
        (z ^ k * (star z) ^ k) * α (f y) (fun i => D (v i))) ∧
  (∀ u : Chain (2*k) (HSpace n), ChainIn X u → IsSmoothChain u → IsCycle u →
    ∃ q : ℚ, (q:ℂ) = period α u)) →
  (∃ u : Chain (2*k) (HSpace n), ChainIn X u ∧ IsSmoothChain u ∧ IsCycle u ∧
    period α u ≠ 0) →
  (∀ Y : Set (HSpace n), Y ⊆ X → SmallSupport n j Y → SmoothProj n j Y →
    ¬ (∃ u : Chain (2*k) (HSpace n), ChainIn Y u ∧ IsSmoothChain u ∧ IsCycle u ∧
    period α u ≠ 0)) →
  ∃ (A : Set (HSpace n)) (m : ℕ) (M : Set (HSpace m)) (F : C(HSpace m,HSpace n)),
    A ⊆ X ∧ SmallSupport n j A ∧ SmoothProj m (j) M ∧ MapsTo F M A ∧
    (∀ l : ℕ, ContDiff ℝ l F) ∧
    (∀ (V : Set (HChartSpace j)) g, HolLiftInto M V g → ∀ y ∈ V,
      ∃ W : Set (HChartSpace (j+1)), ∃ p u, HolLiftInto X W p ∧ u ∈ W ∧
        F (projPt (g y)) = projPt (p u) ∧
        ∀ v : HChartSpace j, ∃ w : HChartSpace (j+1), ∀ z : ℂ,
          fderiv ℝ F (projPt (g y)) (fderiv ℝ (fun t => projPt (g t)) y (z • v)) =
            fderiv ℝ (fun t => projPt (p t)) u (z • w)) ∧
    ∃ u : Chain (2*k) (HSpace m), ChainIn M u ∧ IsSmoothChain u ∧ IsCycle u ∧
      period α (Finsupp.mapDomain (fun s : Simplex (2*k) (HSpace m) => F.comp s) u) ≠ 0

/-- A Lefschetz predecessor and its restriction to pencils on fixed sources. -/
```

#### `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H2.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H2.R1.lean`
- Class: (i)
- Character: Chain-level cap-product construction formulas. Shell chain algebra.

```lean
def H2 : Prop :=
  ∀ n j X, SmoothProj n (j+2) X →
  ∀ k : ℕ, k+1 ≤ j → j+2 < 2*(k+1) →
  let cap := fun (θ : Chain 2 (HSpace n) →ₗ[ℚ] ℚ) =>
    Finsupp.linearCombination ℚ (fun s : Simplex (2*k+2) (HSpace n) =>
      let r := fun {a : ℕ} (f : Fin (a+1) → Fin (2*k+3)) =>
        Finsupp.single (s.comp (⟨_root_.stdSimplex.map f,
          _root_.stdSimplex.continuous_map _⟩ : C(BarySimplex a, _))) (1 : ℚ)
      θ (r (a := 2) (fun i => ⟨i.val, by omega⟩)) •
        r (a := 2*k) (fun i => ⟨2+i.val, by omega⟩))
  ∀ θ : Chain 2 (HSpace n) →ₗ[ℚ] ℚ,
  (∀ c, ChainIn {x | ∃ z, z ≠ 0 ∧ projPt (n:=n) z = x} c → θ (boundary 2 c) = 0) →
  (∃ u, ChainIn X u ∧ IsSmoothChain u ∧ IsCycle u ∧
     ¬ ∃ c, ChainIn X c ∧ boundary (2*k) c = cap θ u) →
  ∃ (D : Set (HSpace n)) (A B : Fin (n+1) → ℂ),
  let Y := fun t : ℂ => {x ∈ X | ∃ z, z ≠ 0 ∧ projPt z = x ∧
    (∑ i, A i * z i) = t * (∑ i, B i * z i)}
  D ⊆ X ∧ SmallSupport n (j+1) D ∧ SmoothProj n (j+1) D ∧
  (∃ E : Set ℂ, E.Finite ∧ ∀ t ∉ E, SmoothProj n (j+1) (Y t)) ∧
  ∀ m M, ∀ (F : C(HSpace m,HSpace n)),
    SmoothProj m (j+1) M → MapsTo F M X →
    (∀ l : ℕ, ContDiff ℝ l F) →
    (∀ (V : Set (HChartSpace (j+1))) g, HolLiftInto M V g → ∀ y ∈ V,
      ∃ W p u, HolLiftInto X (d := j+2) W p ∧ u ∈ W ∧ F (projPt (g y)) = projPt (p u) ∧
        ∀ v : HChartSpace (j+1), ∃ w : HChartSpace (j+2), ∀ z : ℂ,
          fderiv ℝ F (projPt (g y)) (fderiv ℝ (fun t => projPt (g t)) y (z • v)) =
            fderiv ℝ (fun t => projPt (p t)) u (z • w)) →
    ∃ E : Set ℂ, E.Finite ∧ ∀ t ∉ E,
      ∀ u : Chain (2*k) (HSpace m), ChainIn (M ∩ F ⁻¹' Y t) u → IsSmoothChain u → IsCycle u →
      ∃ v w, ChainIn M v ∧ IsSmoothChain v ∧ IsCycle v ∧
        ChainIn D w ∧ IsSmoothChain w ∧ IsCycle w ∧
        ∃ c, ChainIn X c ∧ boundary (2*k) c =
          Finsupp.mapDomain (fun s : Simplex (2*k) (HSpace m) => F.comp s) u -
          (cap θ (Finsupp.mapDomain (fun s : Simplex (2*k+2) (HSpace m) => F.comp s) v) + cap θ w)

/-- A smooth representative of a cap on a given smooth section. -/
```

#### `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H2.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H3.R1.H1.R1.H2.R1.H1.R1.H2.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: Jacobian criterion for algebraic independence over an intermediate field, applied to a homogeneous system. Genuine field/variety content (judgement call: algebraic rather than Hodge-geometric, but a real theorem, not shell plumbing).

```lean
def H1 : Prop :=
  ∀ (s n j : ℕ) (t a : ℂ) (K : IntermediateField ℚ ℂ) (L : Subalgebra K ℂ),
  Transcendental L t →
  let D := Fin 3 × Fin (s+1) × Fin (n+1)
  let B := HSpace s × HSpace n
  ∀ (Q : MvPolynomial Bool L) (T : Set (MvPolynomial D L)),
  let q := fun u b => eval₂Hom (algebraMap L ℂ) (fun i : Bool => if i then u else b) Q
  let C := fun u b => {x : B | ∃ z w, z ≠ 0 ∧ w ≠ 0 ∧ (projPt z, projPt w) = x ∧
    ∀ P ∈ T, eval₂Hom (algebraMap L ℂ)
      (fun i : D => ![1,u,b] i.1 * z i.2.1 * w i.2.2) P = 0}
  q t a = 0 → deriv (q t) a ≠ 0 →
  (∀ P ∈ T, ∃ e, P.IsHomogeneous e) →
  (∀ x : D → ℂ, (∀ P ∈ T, eval₂Hom (algebraMap L ℂ) x P = 0) →
    ∃ (r : Fin 3 → ℂ) (z : Fin (s+1) → ℂ) (w : Fin (n+1) → ℂ), ∀ i, x i = r i.1 * z i.2.1 * w i.2.2) →
  IsConnected (C t a) →
  (∀ x ∈ C t a, ∃ (d : HChartSpace j) (g : HChartSpace j → B),
    g d = x ∧ ContDiffAt ℝ ω g d ∧ Function.Injective (fderiv ℝ g d) ∧
    (∀ᶠ v in 𝓝 d, g v ∈ C t a) ∧ (∀ W ∈ 𝓝 d, ∀ᶠ y in 𝓝[C t a] x, y ∈ g '' W)) →
  ∀ U ∈ 𝓝 t, ∀ W ∈ 𝓝 a,
  ∃ (m : ℕ) (M : Set (HSpace m)) (F : HSpace m → HSpace n),
  SmoothProj m (j+1) M ∧
  (∀ z : Fin (m+1) → ℂ, z ≠ 0 → projPt z ∈ M →
    ∃ σ : Fin (n+1) → Fin (m+1), z ∘ σ ≠ 0 ∧
    ∀ w, w ≠ 0 → projPt w ∈ M → w ∘ σ ≠ 0 → projPt (w ∘ σ) = F (projPt w)) ∧
  ∃ (i : B → HSpace m) (p : HSpace m → ℂ), ∀ x ∈ C t a,
  ContDiffAt ℝ ω p (i x) ∧
  (∀ᶠ y in 𝓝[M] (i x), ∃ b z, p y ∈ U ∧ b ∈ W ∧ q (p y) b = 0 ∧ (z,F y) ∈ C (p y) b) ∧
  ∃ r : ℂ × ℂ × B → HSpace m, ContDiffAt ℝ ω r (t,a,x) ∧
  (∀ᶠ y in 𝓝[C t a] x, r (t,a,y) = i y) ∧
  ∀ᶠ y in 𝓝 (t,a,x), q y.1 y.2.1 = 0 → y.2.2 ∈ C y.1 y.2.1 →
    r y ∈ M ∧ p (r y) = y.1 ∧ F (r y) = y.2.2.2

/-- Real analytic graph charts from regular projective formulas. -/
```

#### `wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.H4`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R2.H3.R1.H4.R1.lean`
- Class: (i)
- Character: Chart lifting: a holomorphic lift extends to a higher-dimensional chart with matching derivatives. Analytic encoding.

```lean
def H4 : Prop :=
  ∀ (n j : ℕ) (X Y : Set (HSpace n)), Y ⊆ X →
  ∀ (V : Set (HChartSpace j)) g, HolLiftInto Y V g → ∀ y ∈ V,
    ∃ W : Set (HChartSpace (j+1)), ∃ p u, HolLiftInto X W p ∧ u ∈ W ∧
      projPt (g y) = projPt (p u) ∧
      ∀ v : HChartSpace j, ∃ w : HChartSpace (j+1), ∀ z : ℂ,
        fderiv ℝ (fun t => projPt (g t)) y (z • v) =
          fderiv ℝ (fun t => projPt (p t)) u (z • w)
```

#### `wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: L2 SUBTREE LEAF (under R2.H3.R3.H1.R1.H2): given small-support homology for a Hodge-type cycle and a functional nonzero on it, product-chart data separate the cycle. Core content on the L2 line.

```lean
def H1 : Prop :=

  ∀ (n d:ℕ) (X:Set (HSpace n)),SmoothProj n d X →
  ∀ k j: ℕ,k+1 ≤ j→j+1 ≤ d→j+1 ≤ 2*k →
  let r:=2*k
  let B:=HSpace n
  let S:=HSpace 1
  ∀ c: Chain r B,ChainIn X c→IsSmoothChain c→IsCycle c →
  (∀ ω,OffDiagonalTest X d k ω→period ω c=0) →
  (∃ Y,Y⊆X∧SmallSupport n (j+1) Y ∧
  ∃ a: Chain r B,ChainIn Y a∧IsCycle a ∧
  ∃ b,ChainIn X b∧boundary r b=c-a) →
  ∀ L: Chain r B →ₗ[ℚ] ℚ,(∀ b,ChainIn X b→L (boundary r b)=0)→L c≠0 →
  let U:=fun i: Fin 2 => {x: S | ∃ z: Fin 2→ℂ,z≠0∧projPt z=x∧z i≠0}
  ∀ (N:ℕ) (e:Fin (n+1) × Fin 2 ≃ Fin (N+1))
  (T:Set (HSpace N)) (F:C(HSpace N,HSpace n)) (P:C(HSpace N,HSpace 1)),
  let h:=fun (z: Fin (n+1)→ℂ) (w: Fin 2→ℂ) =>
    projPt (fun i => z (e.symm i).1*w (e.symm i).2)
  (∀ y∈T,∃ z w,h z w=y∧z≠0∧w≠0∧projPt z∈X∧F y=projPt z∧P y=projPt w) →
  (∀ (z:Fin (n+1)→ℂ) (w:Fin 2→ℂ),z≠0→w≠0→P (h z w)=projPt w) →
  (∀ (z:Fin (n+1)→ℂ) (w:Fin 2→ℂ),z≠0→w≠0→projPt z∈X→h z w∈T) →
  let a: C(BarySimplex 1,BarySimplex (r+1)) :=
  ⟨stdSimplex.map (fun i: Fin 2 => (⟨i.val,by omega⟩: Fin (r+2))),
  stdSimplex.continuous_map _⟩
  let b: C(BarySimplex r,BarySimplex (r+1)) :=
  ⟨stdSimplex.map (fun i: Fin (r+1) => (⟨1+i.val,by omega⟩: Fin (r+2))),
  stdSimplex.continuous_map _⟩
  let D:=HSpace N
  let G:=Finsupp.linearCombination ℚ (fun s: Simplex (r+1) D =>
    L (Finsupp.single (F.comp (s.comp b)) 1) • Finsupp.single (P.comp (s.comp a)) (1:ℚ))
  let Z:=Fin (N+1)→ℂ
  ∃ t:ℕ, 0<t ∧
  let m:=finrank ℂ (homogeneousSubmodule (Fin (j+3)) ℂ t)
  ∃ τ:Chain 1 S→ₗ[ℚ] ℚ,(∀ v,ChainIn (U 0∩U 1) v→τ (boundary 1 v)=0) ∧
  ∀ (ε:ℝ),0<ε→∀ E:Finset (MvPolynomial (Fin (N+1)) ℂ),∀ D':Finset (Chain (r+1) D→ₗ[ℚ] ℚ),
  ∃ W:Set Z,(∀ z∈W,‖z‖=1 ∧ projPt z∈T) ∧
  (∀ z:Fin m→W,∃ d:Fin m→ℂ,‖d‖=1 ∧ ∀ p∈E,p.IsHomogeneous t→‖∑ i,d i * eval (z i).val p‖≤ε) ∧
  ∀ f∈D',∃ (l:Fin 2) (s:Simplex (r+2) D),
  ∃ z∈W,(∀ x,s x∈T ∧ 1≤3*‖P (s x) (l,l)‖ ∧ dist (s x) (projPt z)<ε) ∧
  let w:=boundary (r+1) (Finsupp.single s 1)
  f w ≠ if l=0 then 0 else τ (G w)
```

#### `wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.lean`
- Class: (i)
- Character: L2 SUBTREE LEAF (under R2.H3.R3.H1.R1.H2): front/rear face maps and the chain-level product formula. Shell chain machinery.

```lean
def H3 : Prop :=
  ∀ (N n r : ℕ) (V : Set (HSpace N)) (X : Set (HSpace n)) (U : Set (HSpace 1))
    (F : C(HSpace N,HSpace n)) (P : C(HSpace N,HSpace 1)),
  Set.MapsTo F V X → Set.MapsTo P V U →
  ∀ L : Chain r (HSpace n) →ₗ[ℚ] ℚ, (∀ b, ChainIn X b → L (boundary r b) = 0) →
  let a: C(BarySimplex 1,BarySimplex (r+1)) :=
    ⟨_root_.stdSimplex.map (fun i: Fin 2 => (⟨i.val,by omega⟩: Fin (r+2))),
      _root_.stdSimplex.continuous_map _⟩
  let b: C(BarySimplex r,BarySimplex (r+1)) :=
    ⟨_root_.stdSimplex.map (fun i: Fin (r+1) => (⟨1+i.val,by omega⟩: Fin (r+2))),
      _root_.stdSimplex.continuous_map _⟩
  ∀ u : Chain (r+2) (HSpace N), ChainIn V u →
    ∃ v, ChainIn U v ∧ boundary 1 v =
      Finsupp.linearCombination ℚ (fun s: Simplex (r+1) (HSpace N) =>
        L (Finsupp.single (F.comp (s.comp b)) 1) • Finsupp.single (P.comp (s.comp a)) (1:ℚ))
          (boundary (r+1) u)

set_option maxHeartbeats 600000 in
```

### Branch R3 (28 leaves)

#### `wp-hodge-conjecture.R3.H2.R1.H2.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean`
- Class: (i)
- Character: Smooth approximation of an algebraic set: arbitrarily close smooth maps of a neighborhood into the set. Whitney-type analytic infrastructure.

```lean
def H1 : Prop :=
  ∀ (n : ℕ) (Y : Set (HSpace n)), ProjAlg n Y →
    ∀ ε : ℝ, 0 < ε → ∃ (U : Set (HSpace n)) (F : HSpace n → HSpace n),
      IsOpen U ∧ Y ⊆ U ∧ ContDiff ℝ ∞ F ∧ MapsTo F U Y ∧ ∀ x ∈ U, dist (F x) x < ε

/-- Smooth replacement in a nearby image. The domain can be any open
subset, with a uniform tolerance depending only on the smooth ambient X. -/
```

#### `wp-hodge-conjecture.R3.H2.R1.H2.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean`
- Class: (i)
- Character: Stability of cycles under small smooth perturbations of the ambient variety. Analytic infrastructure.

```lean
def H2 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
    ∃ δ : ℝ, 0 < δ ∧
      ∀ (U : Set (HSpace n)) (F : HSpace n → HSpace n),
        IsOpen U → ContDiff ℝ ∞ F → MapsTo F U X → (∀ x ∈ U, dist (F x) x < δ) →
        ∀ (j : ℕ) (a : Chain j (HSpace n)), ChainIn (X ∩ U) a → IsCycle a →
          ∃ q : Chain j (HSpace n), ChainIn (F '' U) q ∧ IsSmoothChain q ∧ IsCycle q ∧
            ∃ b : Chain (j+1) (HSpace n), ChainIn X b ∧ boundary j b = a - q

/-- A smooth tangentially closed form induces a linear functional on
continuous chains, agreeing with its periods on smooth cycles. -/
```

#### `wp-hodge-conjecture.R3.H2.R1.H2.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H2.R1.lean`
- Class: (i)
- Character: A closed pure-type form induces its period functional on all chains (de Rham pairing is well defined in the shell). (Judgement call.)

```lean
def H3 : Prop :=
  ∀ (n d j : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
    ∀ η : AmbientForm (HSpace n) j, ContDiff ℝ 1 η →
    (∀ (U : Set (HChartSpace d)) (z : HChartSpace d → Fin (n+1) → ℂ),
      HolLiftInto X U z → ∀ u ∈ U, ∀ v : Fin (j+1) → HChartSpace d,
        extDeriv η (projPt (z u)) (fun i => fderiv ℝ (fun t => projPt (z t)) u (v i)) = 0) →
    ∃ L : Chain j (HSpace n) →ₗ[ℚ] ℂ,
      (∀ b, ChainIn X b → L (boundary j b) = 0) ∧
      ∀ c, ChainIn X c → IsSmoothChain c → IsCycle c → L c = period η c


-- Projector calculations adapted from @AnilAlapati and @matthewalbert-tech.
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R1.H1.R1.H1.R1.lean`
- Class: (i)
- Character: Finite detection with a uniform bound D: a dual basis of cycles is detected by a finite point set at every tolerance. Finite-detection engine (judgement call: finite in form, quantified over all X).

```lean
def H1 : Prop :=
  ∀ n d X, SmoothProj n d X → ∀ k ≤ d,
  let V := HSpace n
  let W := Submodule.span ℚ {c : Chain (2*k) V |
    ChainIn X c ∧ IsSmoothChain c ∧ IsCycle c} ⊓
    ⨅ ω : {ω // OffDiagonalTest X d k ω},
      LinearMap.ker (Finsupp.linearCombination ℚ (simplexPeriod ω.val))
  ∀ c : Fin (d+1) → Chain (2*k) V, (∀ i, c i ∈ W) →
  ∀ O : Set V, IsOpen O → X ⊆ O →
  ∀ F : Fin (d+1) → Dual ℚ (Chain (2*k) V),
    (∀ i b, ChainIn O b → F i (boundary (2*k) b) = 0) →
    (∀ i j, F i (c j) = if i = j then 1 else 0) →
  ∃ D : ℕ, ∀ δ : ℝ, 0 < δ →
  ∃ Z : Finset (Fin (n+1) → ℂ),
    (∀ z ∈ Z, ‖z‖=1 ∧ projPt z ∈ X) ∧
    (∀ S : Finset (Fin (n+1)), k+2 ≤ S.card →
      ∃ (r : ℕ) (P : MvPolynomial (Fin (n+1)) ℂ), r ≤ D ∧ P ≠ 0 ∧
        P.IsHomogeneous r ∧ (∀ u ∈ P.support, u.support ⊆ S) ∧
        ∀ z ∈ Z, MvPolynomial.eval z P = 0) ∧
    ∃ a : Chain (2*k) V, IsCycle a ∧
      ChainIn {x ∈ O | ∃ z∈Z, dist x (projPt z) < δ} a ∧ ∃ i, F i a ≠ 0
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R2.H2.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R1.H3.R2.H2.R1.lean`
- Class: (ii)
- Character: A small-support set Z detects a full dual system: some dual functional is nonzero on a cycle inside any neighborhood of Z. Core separation content (judgement call).

```lean
def H1 : Prop :=
  ∀ n d X, SmoothProj n d X → ∀ k ≤ d,
  let V := HSpace n
  let W := Submodule.span ℚ {c : Chain (2*k) V |
    ChainIn X c ∧ IsSmoothChain c ∧ IsCycle c} ⊓
    ⨅ ω : {ω // OffDiagonalTest X d k ω},
      LinearMap.ker (Finsupp.linearCombination ℚ (simplexPeriod ω.val))
  ∀ c : Fin (d+1) → Chain (2*k) V, (∀ i, c i ∈ W) →
  ∃ Z ⊆ X, SmallSupport n k Z ∧
    ∀ U : Set V, IsOpen U → Z ⊆ U →
    ∀ F : Fin (d+1) → Dual ℚ (Chain (2*k) V),
      (∀ i y, ChainIn X y → F i (boundary (2*k) y) = 0) →
      (∀ i j, F i (c j) = if i = j then 1 else 0) →
      ∃ i a, ChainIn (X ∩ U) a ∧ IsCycle a ∧ F i a ≠ 0
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R2.H2.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R2.H2.R1.lean`
- Class: (iii)
- Character: Rank comparison between boundary span, small-support span and cycle span inside a fixed ambient (the parent "size" function). Finite-dimensional rank content (judgement call).

```lean
def H2 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
      let size := fun (N D : ℕ) (Y : Set (HSpace N)) =>
        let f := fun k : ℕ =>
          let S := HSpace N
          let C := Submodule.span ℚ {c : Chain (2*k) S | ∃ s, (∀ t, s t ∈ Y) ∧
            c = boundary (2*k) (Finsupp.single s 1)}
          let B := Submodule.span ℚ {c : Chain (2*k) S | ∃ Z ⊆ Y,
            SmallSupport N k Z ∧ ChainIn Z c ∧ IsCycle c}
          let Z := Submodule.span ℚ {c : Chain (2*k) S |
            ChainIn Y c ∧ IsSmoothChain c ∧ IsCycle c}
          let W := (Z ⊓ ⨅ ω : {ω // OffDiagonalTest Y D k ω},
            LinearMap.ker (Finsupp.linearCombination ℚ (simplexPeriod ω.val))).map C.mkQ
          (finrank ℚ W, finrank ℚ ↥(W ⊓ B.map C.mkQ))
        ∑ k ∈ Finset.range (D+1), f k
      let p := fun m : ℕ => if m=1 then size n d X else
        let N := (n+1)^m-1
        let e : Fin (N+1) ≃ (Fin m → Fin (n+1)) :=
          (Fintype.equivFinOfCardEq (by simp [N,Nat.sub_add_cancel (Nat.one_le_pow m (n+1) (by omega))])).symm
        size N (m*d) {y | ∃ x : Fin m → HSpace n, (∀ i, x i ∈ X) ∧
          ∀ i j, y (i,j) = ∏ r, x r (e i r,e j r)}
      let h := fun j => (p (2*j)).1 + 1
      ∃ C : ℕ, ∀ n : ℕ, 0 < n → h n * h (3*n) ≤ C * h (2*n)^2
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R2.H2.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R1.H1.R2.H2.R1.lean`
- Class: (iii)
- Character: Sibling rank-comparison leaf (same parent reduction).

```lean
def H3 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
      let size := fun (N D : ℕ) (Y : Set (HSpace N)) =>
        let f := fun k : ℕ =>
          let S := HSpace N
          let C := Submodule.span ℚ {c : Chain (2*k) S | ∃ s, (∀ t, s t ∈ Y) ∧
            c = boundary (2*k) (Finsupp.single s 1)}
          let B := Submodule.span ℚ {c : Chain (2*k) S | ∃ Z ⊆ Y,
            SmallSupport N k Z ∧ ChainIn Z c ∧ IsCycle c}
          let Z := Submodule.span ℚ {c : Chain (2*k) S |
            ChainIn Y c ∧ IsSmoothChain c ∧ IsCycle c}
          let W := (Z ⊓ ⨅ ω : {ω // OffDiagonalTest Y D k ω},
            LinearMap.ker (Finsupp.linearCombination ℚ (simplexPeriod ω.val))).map C.mkQ
          (finrank ℚ W, finrank ℚ ↥(W ⊓ B.map C.mkQ))
        ∑ k ∈ Finset.range (D+1), f k
      let p := fun m : ℕ => if m=1 then size n d X else
        let N := (n+1)^m-1
        let e : Fin (N+1) ≃ (Fin m → Fin (n+1)) :=
          (Fintype.equivFinOfCardEq (by simp [N,Nat.sub_add_cancel (Nat.one_le_pow m (n+1) (by omega))])).symm
        size N (m*d) {y | ∃ x : Fin m → HSpace n, (∀ i, x i ∈ X) ∧
          ∀ i j, y (i,j) = ∏ r, x r (e i r,e j r)}
      let h := fun j => (p (2*j)).1 + 1
      ∀ N : ℕ, ∃ n ≥ N,
        8 * (∑ j ∈ Finset.Icc n (3*n), ((p (2*j)).1 - (p (2*j)).2) * h (4*n-j)) ≤
          ∑ j ∈ Finset.Icc n (3*n), h j * h (4*n-j)
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R1.lean`
- Class: (iii)
- Character: Finite-dimensionality: the quotient of the cycle span by the boundary span is finite over Q (Module.Finite).

```lean
def H3 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X → ∀ k : ℕ, k ≤ d →
    let Z := Submodule.span ℚ {c : Chain (2*k) (HSpace n) |
      ChainIn X c ∧ IsSmoothChain c ∧ IsCycle c}
    let C := Submodule.span ℚ {c : Chain (2*k) (HSpace n) |
      ∃ s : Simplex (2*k+1) (HSpace n), (∀ t, s t ∈ X) ∧
        c = boundary (2*k) (Finsupp.single s 1)}
    Module.Finite ℚ (LinearMap.range (C.mkQ.comp Z.subtype))

/-- Stokes descent. No smoothness is required of the filling. -/
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R1.H4`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R1.lean`
- Class: (i)
- Character: Shell Stokes fact: a cycle in the boundary span has vanishing periods against all test forms. Well-definedness of the shell period pairing.

```lean
def H4 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X → ∀ k : ℕ, k ≤ d →
    let Z := Submodule.span ℚ {c : Chain (2*k) (HSpace n) |
      ChainIn X c ∧ IsSmoothChain c ∧ IsCycle c}
    let C := Submodule.span ℚ {c : Chain (2*k) (HSpace n) |
      ∃ s : Simplex (2*k+1) (HSpace n), (∀ t, s t ∈ X) ∧
        c = boundary (2*k) (Finsupp.single s 1)}
    ∀ c ∈ Z, c ∈ C → ∀ ω, OffDiagonalTest X d k ω → period ω c = 0
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H3.R1.H1.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H1.R1.H3.R1.H1.R1.lean`
- Class: (ii)
- Character: Explicit product geometry: the product of Fermat-type cubic curves and a filtration construction on it. Specific geometric construction feeding the R3 core.

```lean
def H2 : Prop :=
 ∀ p:ℕ,
 let k:=p+1
 let d:=2*k
 let j:=2*p+1
 let m:=4*k+1
 ∀ N (e:Fin (N+1) ≃ (Fin m → Fin 3)),
 let V:=HSpace N
 let A:={y:V | ∃ x:Fin m → HSpace 2,
   (∀ i, ∃ z:Fin 3 → ℂ, z≠0 ∧ projPt z=x i ∧ z 0^3+z 1^3+z 2^3=0) ∧
   ∀ i l, y (i,l)=∏ r, x r (e i r,e l r)}
 let T:=Chain d V
 let B:=fun X => span ℚ {c:T | ∃ b, ChainIn X b ∧ boundary d b=c}
 ∀ Y ⊆ A, SmoothProj N d Y →
 let W:=span ℚ {c:T | ChainIn Y c ∧ IsSmoothChain c ∧ IsCycle c ∧
   ∀ η, OffDiagonalTest Y d k η → period η c=0}
 let I:=Icc (0:ℝ) 1
 let P:=MvPolynomial (Fin (N+1)) ℂ
 let F:=fun h:P => {x∈Y | ∃ z, z≠0 ∧ projPt z=x ∧ MvPolynomial.eval z h=0}
 let E:=V × ℝ
 let J:=fun t:ℝ => Finsupp.lmapDomain ℚ ℚ
   (fun s:Simplex j V => (ContinuousMap.id V |>.prodMk (ContinuousMap.const V t)).comp s)
 let R:=B Y ⊔ span ℚ {z:T | ∃ h:P, h.IsHomogeneous 1 ∧
   SmoothProj N j (F h) ∧ SmallSupport N j (F h) ∧ ChainIn (F h) z ∧ IsCycle z}
 W ⊓ B A ≤ R ⊔ span ℚ {a:T | ∃ (b:ℕ) (g:P), g.IsHomogeneous b ∧ SmallSupport N j (F g) ∧
 ∀ ε:ℝ, 0 < ε → ∃ (r:ℕ) (h:Fin (r+1) → ℝ → P),
   (∀ i z, ContinuousOn (fun t => MvPolynomial.eval z (h i t)) I) ∧
   (∀ i, h i 0=h 0 0 ∧ h i 1=h 0 0) ∧
   (∀ i, ∀ t∈I, (h i t).IsHomogeneous b ∧ SmoothProj N j (F (h i t)) ∧
     ∀ z, ‖z‖=1 → ‖MvPolynomial.eval z g - MvPolynomial.eval z (h i t)‖ < ε) ∧
   ∃ (c:Fin (r+1) → Chain d E) (u v:Fin (r+1) → Chain j V),
     (∀ i, ChainIn {x:E | x.2∈I ∧ x.1∈F (h i (max 0 (min 1 (2*x.2-1/2))))} (c i)) ∧
     (∀ i, boundary j (c i)=J 1 (u i)-J 0 (v i)) ∧ (∑ i,u i)=(∑ i,v i) ∧
     a - (∑ i, Finsupp.lmapDomain ℚ ℚ (fun s:Simplex d E => ContinuousMap.fst.comp s) (c i)) ∈ R}

open Route04.Sections Route03.Petals

set_option maxHeartbeats 1000000 in
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R2.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H2.R2.lean`
- Class: (iii)
- Character: Finrank comparison of cycle spans under a hyperplane section. Finite-dimensional rank content.

```lean
def H2 : Prop :=
  let B := fun n k (T : Set (HSpace n)) =>
    span ℚ {c : Chain (2*k) (HSpace n) | ∃ b, ChainIn T b ∧ boundary (2*k) b=c}
  let S := fun n k (T : Set (HSpace n)) => B n k T ⊔
    span ℚ {c : Chain (2*k) (HSpace n) | ∃ Z ⊆ T, SmallSupport n k Z ∧ ChainIn Z c ∧ IsCycle c}
  let h := fun n k (T : Set (HSpace n)) => finrank ℚ ((S n k T).map (B n k T).mkQ)
  let H := fun n (l : Fin (n+1) → ℂ) => {x : HSpace n | ∃ z, z≠0 ∧ projPt z=x ∧
    ∑ i, l i * z i=0}
  let G := fun n p (T : Set (HSpace n)) (l : Fin (n+1) → ℂ) =>
    span ℚ {c : Chain (2*p) (HSpace n) |
      ∃ Z ⊆ T ∩ H n l, SmallSupport n p Z ∧ ChainIn Z c ∧ IsCycle c}
  ∀ n p T, SmoothProj n (2*p+1) T →
    ∃ l : Fin (n+1) → ℂ, let V := (G n p T l).map (B n p T).mkQ
      Module.Finite ℚ V ∧ finrank ℚ V ≤ h n (p+1) T
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H2.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H2.R1.lean`
- Class: (i)
- Character: Nonvanishing of 2-dimensional homology of projective space inside the shell (a nonbounding 2-cycle exists). Foundational shell fact (judgement call).

```lean
def H1 : Prop :=
  ∀ n : ℕ, 0 < n →
  let Y := {x : HSpace n | ∃ z, z≠0 ∧ projPt z=x}
  ∃ c : Chain 2 (HSpace n), ChainIn Y c ∧ IsCycle c ∧
    ¬∃ z, ChainIn Y z ∧ boundary 2 z=c

/-- Relative cup vanishing. Outside W the inclusion in Y contracts.
The second cochain is only required to vanish on cycles in W. -/
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H2.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H2.R1.lean`
- Class: (i)
- Character: Relative cup-product vanishing under contraction hypotheses. Shell cochain algebra.

```lean
def H2 : Prop :=
  ∀ (n q : ℕ) (Y Z W : Set (HSpace n)), Z ⊆ Y → W ⊆ Z → ProjAlg n Z → ProjAlg n W →
  (∀ b∈Z \ W, ∃ F : ℝ × HSpace n → HSpace n, ∀ x∈Z \ W,
    F (0,x)=x ∧ F (1,x)=b ∧ ∀ t, ContinuousAt F (t,x) ∧ F (t,x)∈Y) →
  let B := fun i (A : Set (HSpace n)) =>
    span ℚ {x : Chain i (HSpace n) | ∃ z, ChainIn A z ∧ boundary i z=x}
  ∀ h ∈ (B 2 Y).dualAnnihilator, ∀ g ∈ (B q Z).dualAnnihilator,
  (∀ w, ChainIn W w → IsCycle w → g w=0) →
  let a : Fin 3 → Fin (q+2+1) := fun i => ⟨i.val,by omega⟩
  let b : Fin (q+1) → Fin (q+2+1) := fun i => ⟨2+i.val,by omega⟩
  let cup := Finsupp.linearCombination ℚ (fun s : Simplex (q+2) (HSpace n) =>
    h (Finsupp.single (s.comp ⟨_root_.stdSimplex.map a,_root_.stdSimplex.continuous_map a⟩) 1) *
    g (Finsupp.single (s.comp ⟨_root_.stdSimplex.map b,_root_.stdSimplex.continuous_map b⟩) 1))
  ∀ u, ChainIn Z u → IsCycle u → cup u=0

/-- One supported cycle admits a smooth representative of diagonal type. -/
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H2.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H2.R1.lean`
- Class: (ii)
- Character: A cycle supported on a small-support subset is homologous to a smooth Hodge-type cycle in X. Near-core conclusion form.

```lean
def H3 : Prop :=
  ∀ n i X, SmoothProj n (2*i) X → 0 < i → ∀ Z ⊆ X, SmallSupport n i Z →
  ∀ x : Chain (2*i) (HSpace n), ChainIn Z x → IsCycle x →
  ∃ y, ChainIn X y ∧ IsSmoothChain y ∧ IsCycle y ∧
    (∀ ω, OffDiagonalTest X (2*i) i ω → period ω y=0) ∧
    ∃ z, ChainIn X z ∧ boundary (2*i) z=x-y

/-- Primitive middle Hodge–Riemann sign with an arbitrary generator u at the top.
The smooth cycle y need not have algebraic support. -/
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H2.R1.H4`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H2.R1.lean`
- Class: (i)
- Character: Cap-product construction with Hodge-Riemann sign data. Pairing construction in the shell (judgement call).

```lean
def H4 : Prop :=
  ∀ n k X, SmoothProj n (2*(k+1)) X →
  let p := 2*(k+1)
  let Y := {x : HSpace n | ∃ z, z≠0 ∧ projPt z=x}
  let B := fun i (A : Set (HSpace n)) =>
    span ℚ {x : Chain i (HSpace n) | ∃ z, ChainIn A z ∧ boundary i z=x}
  let cap := fun i j : ℕ =>
    let a : Fin (j+1) → Fin (i+j+1) := fun t => ⟨t.val,by omega⟩
    let b : Fin (i+1) → Fin (i+j+1) := fun t => ⟨j+t.val,by omega⟩
    Finsupp.linearCombination ℚ (fun s : Simplex (i+j) (HSpace n) =>
      (Dual.eval ℚ (Chain j (HSpace n)) (Finsupp.single
        (s.comp ⟨_root_.stdSimplex.map a,_root_.stdSimplex.continuous_map a⟩) 1)).smulRight
        (Finsupp.single
          (s.comp ⟨_root_.stdSimplex.map b,_root_.stdSimplex.continuous_map b⟩) (1:ℚ)))
  ∀ u : Chain (p+p) (HSpace n), ChainIn X u → IsCycle u →
    (¬∃ z, ChainIn X z ∧ boundary (p+p) z=u) →
  ∃ ε : ℚ, ∀ h∈(B 2 Y).dualAnnihilator,
    (∃ c, ChainIn Y c ∧ IsCycle c ∧ h c≠0) →
  ∀ v∈(B p X).dualAnnihilator, ∀ y, ChainIn X y → IsSmoothChain y → IsCycle y →
    (∀ ω, OffDiagonalTest X (2*(k+1)) (k+1) ω → period ω y=0) →
    cap p p u v-y∈B p X → cap (2*k) 2 y h∈B (2*k) X → y∉B p X → 0 < ε * v y

set_option maxHeartbeats 3200000 in
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.R1.lean`
- Class: (ii)
- Character: Same small-support-to-smooth-Hodge-cycle conclusion as its sibling, in the adjacent dimension cases.

```lean
def H1 : Prop :=
  ∀ i j : ℕ, 0 < i → (j=i+1 ∨ j=i+2) → ∀ n X, SmoothProj n (i+j) X →
  ∀ A ⊆ X, SmallSupport n i A →
  ∀ x : Chain (2*i) (HSpace n), ChainIn A x → IsCycle x →
  ∃ y, ChainIn X y ∧ IsSmoothChain y ∧ IsCycle y ∧
    (∀ ω, OffDiagonalTest X (i+j) i ω → period ω y=0) ∧
    ∃ z, ChainIn X z ∧ boundary (2*i) z=x-y

/-- A nonzero top class and a finite spanning family for middle homology.
There is no duality or intersection pairing condition. -/
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.R1.lean`
- Class: (iii)
- Character: Finite spanning: middle homology of a variety is spanned by boundaries plus a finite set of cycles, given a nonzero top class. Finite-dimensionality content (judgement call).

```lean
def H2 : Prop :=
  ∀ i : ℕ, 0 < i → ∀ n Y, SmoothProj n (2*i) Y →
  (∃ t : Chain (2*i+2*i) (HSpace n), ChainIn Y t ∧ IsCycle t ∧
    ¬∃ z, ChainIn Y z ∧ boundary (2*i+2*i) z=t) ∧
  let C := Chain (2*i) (HSpace n)
  let B := span ℚ {x : C | ∃ z, ChainIn Y z ∧ boundary (2*i) z=x}
  ∃ P : Finset C, (∀ y∈P, ChainIn Y y ∧ IsCycle y) ∧
    ∀ y : C, ChainIn Y y → IsCycle y → y∈B ⊔ span ℚ (P : Set C)

/-- Move the locus supporting a dual class in relation to a single
correspondence. Only an upper bound on its image is needed. -/
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.R1.H3`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.R1.lean`
- Class: (ii)
- Character: Correspondence step: the locus supporting a dual class can be moved relative to a correspondence with an image bound. Geometric content.

```lean
def H3 : Prop :=
  let C := fun n i => Chain (2*i) (HSpace n)
  let B := fun n i (X : Set (HSpace n)) =>
    span ℚ {x : C n i | ∃ z, ChainIn X z ∧ boundary (2*i) z=x}
  let S := fun n i (X : Set (HSpace n)) => B n i X ⊔ span ℚ {x : C n i |
    ∃ Z ⊆ X, SmallSupport n i Z ∧ ChainIn Z x ∧ IsCycle x}
  ∀ n m p q r d, 0 < p → 0 < q → 0 < r →
  ∀ X Y, SmoothProj n (p+q) X → SmoothProj m d Y →
  ∀ R ⊆ X ×ˢ Y, (∃ (N : ℕ) (e : Fin (N+1) ≃ Fin (n+1) × Fin (m+1)),
    SmallSupport N (q+r) ((fun z : HSpace n × HSpace m => fun a =>
      z.1 ((e a.1).1,(e a.2).1)*z.2 ((e a.1).2,(e a.2).2)) '' R)) →
  ∀ u : Chain (2*p+2*q) (HSpace n), ChainIn X u → IsCycle u →
    (¬∃ z, ChainIn X z ∧ boundary (2*p+2*q) z=u) →
  ∀ v∈(B n q X).dualAnnihilator, ∀ b : Bool,
    let I : Fin (2*q+1) → Fin (2*p+2*q+1) :=
      fun t => ⟨if b then t.val else 2*p+t.val, by split <;> omega⟩
    let J : Fin (2*p+1) → Fin (2*p+2*q+1) :=
      fun t => ⟨if b then 2*q+t.val else t.val, by split <;> omega⟩
    Finsupp.linearCombination ℚ (fun s : Simplex (2*p+2*q) (HSpace n) =>
      v (Finsupp.single (s.comp ⟨_root_.stdSimplex.map I,_root_.stdSimplex.continuous_map I⟩) 1) •
        Finsupp.single (s.comp ⟨_root_.stdSimplex.map J,_root_.stdSimplex.continuous_map J⟩) (1:ℚ))
      u ∈ S n p X →
    ∃ A ⊆ X, SmallSupport n p A ∧ (∀ c, ChainIn (X ∩ Aᶜ) c → IsCycle c → v c=0) ∧
      ∃ D ⊆ Y, SmallSupport m r D ∧ ∀ z∈R, z.1∈A → z.2∈D

/-- Relative Alexander–Whitney pairing on a cover by two cylinders.
One subset is open and the other is a projective algebraic subset of its factor. -/
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.R1.H4`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H3.R1.lean`
- Class: (i)
- Character: Kunneth-type product vanishing for dual classes on two varieties. Shell algebra (judgement call).

```lean
def H4 : Prop :=
  ∀ n m i j (X A : Set (HSpace n)) (Y D : Set (HSpace m)), ProjAlg n X → ProjAlg m Y →
    ((IsOpen A ∧ D ⊆ Y ∧ ProjAlg m D) ∨ (IsOpen D ∧ A ⊆ X ∧ ProjAlg n A)) →
  ∀ (v : Dual ℚ (Chain (2*j) (HSpace n))) (g : Dual ℚ (Chain (2*i) (HSpace m))),
    (∀ z, ChainIn X z → v (boundary (2*j) z)=0) →
    (∀ z, ChainIn Y z → g (boundary (2*i) z)=0) →
    (∀ x, ChainIn (X ∩ A) x → IsCycle x → v x=0) →
    (∀ y, ChainIn (Y ∩ D) y → IsCycle y → g y=0) →
    let a : Fin (2*j+1) → Fin (2*i+2*j+1) := fun t => ⟨t.val,by omega⟩
    let b : Fin (2*i+1) → Fin (2*i+2*j+1) := fun t => ⟨2*j+t.val,by omega⟩
    let f := Finsupp.linearCombination ℚ (fun s : Simplex (2*i+2*j) (HSpace n × HSpace m) =>
      v (Finsupp.single (ContinuousMap.fst.comp
        (s.comp ⟨_root_.stdSimplex.map a,_root_.stdSimplex.continuous_map a⟩)) 1) *
      g (Finsupp.single (ContinuousMap.snd.comp
        (s.comp ⟨_root_.stdSimplex.map b,_root_.stdSimplex.continuous_map b⟩)) 1))
    ∀ w, ChainIn {z | z.1∈X ∧ z.2∈Y ∧ (z.1∈A ∨ z.2∈D)} w → IsCycle w → f w=0

set_option maxHeartbeats 3100000 in
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H4.R1.H3.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R1.H4.R1.H3.R1.lean`
- Class: (i)
- Character: Wedge/cup construction for pairs of dual classes. Shell algebra.

```lean
def H1 : Prop :=
  ∀ i j : ℕ, 0 < i → (j=i+1 ∨ j=i+2) → ∀ n X, SmoothProj n (i+j) X →
  let V := HSpace n
  let C := fun a => Dual ℚ (Chain (2*a) V)
  let Z := fun (X:Set V) a (p:C a) => ∀ z, ChainIn X z → p (boundary (2*a) z)=0
  let P := {x:V | ∃ z, z≠0 ∧ projPt z=x}
  let W := fun {E:Type} [TopologicalSpace E] (F G:C(E,V)) d a b (p:C a) (q:C b) =>
    if e:2*a+2*b=d then
     let I : Fin (2*a+1) → Fin (d+1) := fun u => ⟨u.val,by omega⟩
     let J : Fin (2*b+1) → Fin (d+1) := fun u => ⟨2*a+u.val,by omega⟩
     Finsupp.linearCombination ℚ (fun s:Simplex d E =>
      p (Finsupp.single (F.comp (s.comp ⟨_root_.stdSimplex.map I,_root_.stdSimplex.continuous_map I⟩)) 1) *
      q (Finsupp.single (G.comp (s.comp ⟨_root_.stdSimplex.map J,_root_.stdSimplex.continuous_map J⟩)) 1))
    else 0
  let U := fun d => W (ContinuousMap.id V) (ContinuousMap.id V) (2*d)
  ∀ h:C 1, Z P 1 h → (∃ x, ChainIn P x ∧ IsCycle x ∧ h x≠0) →
  ∀ Y ⊆ X, SmoothProj n (2*i) Y → ∀ t:Chain (2*(2*i)) V, ChainIn Y t → IsCycle t →
  ∃ (N:ℕ) (e:Fin (N+1) ≃ Fin (n+1) × Fin (n+1)),
  let I := {u : Σ a b : ℕ, C a × C b //
    u.1 + u.2.1 = 2*i ∧ Z X u.1 u.2.2.1 ∧ Z Y u.2.1 u.2.2.2}
  let M := W (⟨Prod.fst,continuous_fst⟩:C(V × V,V)) ⟨Prod.snd,continuous_snd⟩ (2*i+2*j)
  let L := fun u : I =>
    let a := u.val.1
    let b := u.val.2.1
    let p := u.val.2.2.1
    let q := u.val.2.2.2
    let A := U (a+1) a 1 p h
    let B := U (b+1) 1 b h q
    if j=i+1 then M (a+1) b A q + (2:ℚ) • M a (b+1) p B
    else M (a+2) b (U (a+2) (a+1) 1 A h) q + (4:ℚ) • M (a+1) (b+1) A B +
      (4:ℚ) • M a (b+2) p (U (b+2) 1 (b+1) h B)
  let y := fun u : I => U (2*i) u.val.1 u.val.2.1 u.val.2.2.1 u.val.2.2.2 t
  ∀ f : I →₀ ℚ, Finsupp.linearCombination ℚ y f ≠ 0 →
  ∃ R ⊆ X ×ˢ Y, SmallSupport N (i+j) ((fun z:V × V => fun r =>
      z.1 ((e r.1).1,(e r.2).1)*z.2 ((e r.1).2,(e r.2).2)) '' R) ∧
  ∃ w:Chain (2*i+2*j) (V × V), ChainIn R w ∧ IsCycle w ∧
    Finsupp.linearCombination ℚ (fun u => L u w) f ≠ 0
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R2.H2.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H1.R1.H2.R1.H3.R2.H2.R1.lean`
- Class: (ii)
- Character: Hyperplane-section kernel content: a functional annihilating boundaries and small-support cycles on T and on T-cap-H has the stated kernel property. Lefschetz-hyperplane content (judgement call).

```lean
def H1 : Prop :=
  let B := fun n k (T : Set (HSpace n)) =>
      span ℚ {c : Chain (2*k) (HSpace n) | ∃ b, ChainIn T b ∧ boundary (2*k) b=c}
    let H := fun n (l : Fin (n+1) → ℂ) => {x : HSpace n | ∃ z, z≠0 ∧ projPt z=x ∧
      ∑ i, l i * z i=0}
    let G := fun n p (T : Set (HSpace n)) (l : Fin (n+1) → ℂ) =>
      span ℚ {c : Chain (2*p) (HSpace n) |
        ∃ Z ⊆ T ∩ H n l, SmallSupport n p Z ∧ ChainIn Z c ∧ IsCycle c}
    ∀ n p T, SmoothProj n (2*p+1) T → ∀ Z ⊆ T, SmallSupport n p Z →
      ∀ c : Chain (2*p) (HSpace n), ChainIn Z c → IsCycle c →
        ∀ φ : Chain (2*p) (HSpace n) →ₗ[ℚ] ℚ, B n p T ≤ φ.ker → φ c ≠ 0 →
        ∀ K : Subfield ℂ, Countable K →
          ∃ l : Fin (n+1) → ℂ, AlgebraicIndependent K l ∧ ∃ b ∈ G n p T l, φ b ≠ 0
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R2.H3.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H3.R1.lean`
- Class: (i)
- Character: Segre re-embedding machinery producing the finite model tuple (W,S,B A,B X). Shell encoding (judgement call).

```lean
def H1 : Prop :=
  let p := fun n d k (X A : Set (HSpace n)) =>
    let C := Chain (2*k) (HSpace n)
    let B := fun Y => Submodule.span ℚ {x : C | ∃ b, ChainIn Y b ∧ boundary (2*k) b=x}
    let S := B X ⊔ Submodule.span ℚ {x : C | ∃ V ⊆ X, SmallSupport n k V ∧ ChainIn V x ∧ IsCycle x}
    let W := Submodule.span ℚ {x : C | ChainIn X x ∧ IsSmoothChain x ∧ IsCycle x ∧
      ∀ η, OffDiagonalTest X d k η → period η x=0}
    (W,S,B A,B X)
  let sg := fun n (X : Set (HSpace n)) (r : ℕ) =>
    let N := (n+1)^r-1
    let a : Fin (N+1) ≃ (Fin r → Fin (n+1)) := Fintype.equivOfCardEq
      (by simp [N,Nat.sub_add_cancel (Nat.one_le_pow r (n+1) (by omega))])
    {y : HSpace N | ∃ x : Fin r → HSpace n, (∀ i, x i ∈ X) ∧
      ∀ i j, y (i,j) = ∏ q, x q (a i q,a j q)}
  let E := {x | ∃ z : Fin 3 → ℂ, z ≠ 0 ∧ projPt z = x ∧ z 0^3 + z 1^3 + z 2^3 = 0}
  ∀ n d X, SmoothProj n d X → ∀ k, k ≤ d →
    let t := max k (d-k)+1
    let A := sg 2 E (4*t+1)
    let N := 3^(4*t+1)-1
    ∀ D ⊆ A, SmoothProj N (2*t) D →
    (∀ W : Set (HSpace (4*t+1)), SmoothProj (4*t+1) (2*t) W →
      ∃ Q : HChartSpace (N+1) →L[ℂ] HChartSpace (4*t+1+1),
      ∀ z, z ≠ 0 → projPt z ∈ A → projPt z ∉ D → Q z ≠ 0 ∧ projPt (Q z) ∉ W) →
    ∃ Y ⊆ A, SmoothProj N (2*t) Y ∧
    let R := p n d k X X
    let T := p N (2*t) t Y A
    ∃ (I : Chain (2*k) (HSpace n) →ₗ[ℚ] Chain (2*t) (HSpace N))
        (P : Chain (2*t) (HSpace N) →ₗ[ℚ] Chain (2*k) (HSpace n)),
        (∀ c ∈ R.1, I c ∈ T.1 ⊓ T.2.2.1 ∧ P (I c)-c ∈ R.2.2.2) ∧
          (∀ y ∈ T.2.1, P y ∈ R.2.1) ∧
    ∀ m, 0 < m →
    let n := (N+1)^m-1
    let W := sg N A m
    let B := sg N D m
    let Z := sg N Y m
    SmoothProj n (m*(4*t+1)) W ∧ SmoothProj n (2*(m*t)) Z ∧ Z ⊆ W ∧
    ∀ j, ∀ c : Chain j (HSpace n), ChainIn Z c → IsSmoothChain c → IsCycle c →
      ∃ a, ChainIn B a ∧ IsSmoothChain a ∧ IsCycle a ∧ ∃ b, ChainIn W b ∧ boundary j b=c-a
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H4.R1.H2.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R3.H1.R1.H4.R1.H2.R1.lean`
- Class: (ii)
- Character: Triple Segre product of a simply connected variety carries the required form data. Geometric construction (judgement call).

```lean
def H1 : Prop :=
  ∀ n d (Z : Set (HSpace n)), SmoothProj n d Z → SimplyConnectedSpace (↥Z) → 0 < d → ∀ k, k≤d →
  let i := d+k
  let j := d+(d-k)
  let N := (n+1)^3-1
  let e : Fin (N+1) ≃ (Fin 3 → Fin (n+1)) := Fintype.equivOfCardEq
    (by simp [N,Nat.sub_add_cancel (Nat.one_le_pow 3 (n+1) (by omega))])
  let V := HSpace N
  let X := {y : V | ∃ x : Fin 3 → HSpace n, (∀ t, x t∈Z) ∧
    ∀ a b, y (a,b)=∏ t, x t (e a t,e b t)}
  let Y := {y : Chain (2*j) V // ChainIn X y ∧ IsSmoothChain y ∧ IsCycle y}
  let W := Submodule.span ℚ {f : Y → ℚ | ∃ η : AmbientForm V (2*j),
    (∀ r : ℕ, ContDiff ℝ r η) ∧
    (∀ U g, HolLiftInto X (d:=i+j) U g → ∀ x∈U,
      let a := fun t => projPt (g t)
      let D := fderiv ℝ a x
      (∀ v, extDeriv η (a x) (D ∘ v)=0) ∧ ∀ z : ℂ, ‖z‖=1 → ∀ v,
        η (a x) (fun t => D (z • v t))=z^j*star z^j*η (a x) (D ∘ v)) ∧
    ∀ y : Y, (f y : ℂ)=period η y.val}
  ∃ (m : ℕ) (y : Fin m → Y), ∀ f∈W, f ≠ 0 → ∃ r : ℕ,
  let L := Fin (r+1) → ℂ
  let E := L →L[ℂ] L
  let D := {w : Fin (N+1) → ℂ | w≠0 ∧ projPt w∈X}
  ∃ F : C(V,E), (∀ x∈X, F x * F x=F x) ∧ (∃ B : ℝ, ∀ x∈X, ‖F x‖≤B) ∧
    (∀ b : Bool,
      let P := fun z => if b then 1 - F (projPt z) else F (projPt z)
      ∀ w∈D, ∀ v : L, ∃ p : Fin (r+1) → MvPolynomial (Fin (N+1)) ℂ,
      let u := fun z i => MvPolynomial.eval (if b then star z else z) (p i)
      u w=P w v ∧ ∀ z∈D, P z (u z)=u z) ∧
    ¬∃ c, ChainIn {a : E | a*a=a} c ∧ boundary (2*j) c =
      ∑ t, f (y t) • Finsupp.mapDomain (fun s : Simplex (2*j) V => F.comp s) (y t).val

set_option maxHeartbeats 2400000 in
/-- Purity of rational readings of the same class of idempotents. -/
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H4.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H4.R1.H1.R1.lean`
- Class: (i)
- Character: Cup product of dual classes via the explicit P construction. Shell algebra.

```lean
def H1 : Prop :=
  ∀ n d X, SmoothProj n d X → 2≤d → ∀ k ≤ d,
  let a:=2*(d-k)
  let b:=2*k
  let m:=a+b
  let D:=fun j=>Dual ℚ (Chain j (HSpace n))
  let Z:=fun j (v:D j)=>∀ c, ChainIn X c → v (boundary j c)=0
  let I:=fun j (h:Fin (j+1)→Fin (m+1))=>(⟨_root_.stdSimplex.map h,continuous_map h⟩:C(BarySimplex j,BarySimplex m))
  let P:=fun (E:Type) [TopologicalSpace E] (F G:C(E,HSpace n)) (v:D a) (f:D b)=>
    linearCombination ℚ (fun s:Simplex m E=>
      v (single (F.comp (s.comp (I a fun i=>⟨i.val,by omega⟩))) 1) *
      f (single (G.comp (s.comp (I b fun i=>⟨a+i.val,by omega⟩))) 1))
  let p:=P _ (.id _) (.id _)
  ∃ u:Chain m (HSpace n), ChainIn X u ∧ IsCycle u ∧ (¬∃ c, ChainIn X c ∧ boundary m c=u) ∧
  ∃ e:Chain b (HSpace n), ChainIn X e ∧ IsSmoothChain e ∧ IsCycle e ∧
  (∀ η, OffDiagonalTest X d k η → period η e=0) ∧ ∃ l:D b, Z b l ∧ l e≠0 ∧
  ∃ (g t₀:ℕ) (A:Type) (_:CommRing A) (_:Algebra ℚ A) (J:Ideal A)
    (q:A) (τ:A→ₗ[ℚ]ℚ) (U:D a→ₗ[ℚ]↥J) (V:D b→ₗ[ℚ]↥J),
  let ι:=algebraMap ℚ A
  q∈J ∧ J^(g+1)=⊥ ∧ τ (q^g)≠0 ∧
  ∀ t≥t₀, let r:=t+2
  let E:=Fin r→HSpace n
  let F:=fun i:Fin r=>(⟨fun x=>x i,continuous_apply i⟩:C(E,HSpace n))
  ∃ (S:Set E) (h:∀ x∈S,∀ i,x i∈X), (∀ x∈S,∀ σ:Equiv.Perm (Fin r),x ∘ σ∈S) ∧
  (∃ (N:ℕ) (h:Fin (N+1)≃(Fin r→Fin (n+1))), SmoothProj N d
    ((fun x:E=>fun ij=>∏ i,x i (h ij.1 i,h ij.2 i)) '' S)) ∧
  (∀ i j,∃ x∈S,x i=x j) ∧
  (∀ (b:↥S) (o:↥X) (u:∀i,Path (⟨b.val i,h _ b.property i⟩:↥X) o),
    let G:=FundamentalGroup ↥X o
    let f:=fun x:FundamentalGroup ↥S b=>fun i=>
      fundamentalGroupMulEquivOfPath (u i)
        (FundamentalGroup.map (⟨fun z:↥S=>⟨z.val i,h _ z.property i⟩,((continuous_apply i).comp continuous_subtype_val).subtype_mk _⟩:C(↥S,↥X)) b x)
    Function.Injective f ∧ ∀ x:Fin r→G,x∈range f ↔ IsOfFinOrder (∏i,of (x i))) ∧
  ∃ z:Chain m E, ChainIn S z ∧ IsCycle z ∧
  ∀ v f, Z a v → Z b f →
    ∀ c i,(r:ℚ)*P E (F c) (F i) v f z =
    τ (if c=i then ι (p v f u)*(1+q)^(t+1) else (ι (p v l u)+(U v).val)*(ι (f e)+(V f).val)*(1+q)^t)
```

#### `wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H4.R1.H2.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R1.H3.R3.H4.R1.H3.R1.H4.R1.H2.R1.lean`
- Class: (ii)
- Character: Finite monodromy quotient: a self-map finite up to a finite permutation group yields a finite-fundamental-group model mapping onto its image. Geometric covering content.

```lean
def H1 : Prop :=
  ∀ N d W, SmoothProj N d W →
  ∀ (A : (Fin (N+1) → ℂ) →ₗ[ℂ] (Fin (N+1) → ℂ)) (F : HSpace N → HSpace N),
  (∀ z, z ≠ 0 → projPt z ∈ W → A z ≠ 0 ∧ F (projPt z) = projPt (A z)) →
  (∃ G : Finset (Equiv.Perm (Fin (N+1))), ∀ x ∈ W, ∀ y,
    (y ∈ W ∧ F x = F y) ↔ ∃ σ ∈ G, y = fun a => x (σ a.1,σ a.2)) →
  (∃ (Q : Type) (_ : TopologicalSpace Q) (q : ↥W → Q), Topology.IsQuotientMap q ∧
    (∀ x y, q x = q y ↔ F x.val = F y.val) ∧ ∀ b, Finite (FundamentalGroup Q b)) →
  ∃ k Y, SmoothProj k d Y ∧ (∀ b, Finite (FundamentalGroup (↥Y) b)) ∧
    ∃ v : HSpace k → HSpace N, v '' Y = F '' W ∧
    (∃ (M : ℕ) (e : Fin (M+1) ≃ Fin (k+1) × Fin (N+1)),
      ProjAlg M ((fun y : HSpace k => fun a =>
        y ((e a.1).1,(e a.2).1) * v y ((e a.1).2,(e a.2).2)) '' Y)) ∧
    ∃ P, IsOpen P ∧ (W ∩ P).Nonempty ∧
      ∀ w ∈ W ∩ P, ∃! y : ↥Y, v y.val = F w

/-- Smooth model of the dominating component of a projective
relation with generically one-point fibres. Only continuous maps on
the model itself are requested. -/
```

#### `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H1.R1.H1.R1.H1.R1.lean`
- Class: (i)
- Character: Cap product with a 2-dimensional class, chain-level formulas. Shell chain algebra.

```lean
def H1 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  let E := HSpace n
  let Z := fun α : Chain 2 E →ₗ[ℚ] ℚ =>
    ∀ b, ChainIn {x | ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = x} b → α (boundary 2 b) = 0
  let cap := fun (j : ℕ) (β : Chain 2 E →ₗ[ℚ] ℚ) =>
    Finsupp.linearCombination ℚ (fun s : Simplex (2*j+2) E =>
      let f : C(BarySimplex 2, BarySimplex (2*j+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin 3 => (⟨i.val, by omega⟩ : Fin (2*j+3))),
          _root_.stdSimplex.continuous_map _⟩
      let g : C(BarySimplex (2*j), BarySimplex (2*j+2)) :=
        ⟨_root_.stdSimplex.map (fun i : Fin (2*j+1) => (⟨2+i.val, by omega⟩ : Fin (2*j+3))),
          _root_.stdSimplex.continuous_map _⟩
      β (Finsupp.single (s.comp f) 1) • Finsupp.single (s.comp g) (1 : ℚ))
  let I := fun (l : ℕ) (c : Chain (2*l) E) => ChainIn X c ∧ IsSmoothChain c ∧ IsCycle c ∧
    ∀ η, OffDiagonalTest X d l η → period η c = 0
  ∀ k : ℕ, d = 2*k+2 →
  ∀ α : Chain 2 E →ₗ[ℚ] ℚ, Z α → (∃ z : Chain 2 E, ChainIn X z ∧ IsSmoothChain z ∧ IsCycle z ∧ α z ≠ 0) →
  ∀ a, I (k+1) a → (∃ b, ChainIn X b ∧ boundary (2*k) b = cap k α a) →
  ∀ F : Chain (2*(k+1)) E →ₗ[ℚ] ℚ,
    (∀ e, ChainIn X e → F (boundary (2*(k+1)) e) = 0) →
    F a ≠ 0 →
    ∀ ψ : Chain (2*(k+1)) E →ₗ[ℚ] ℚ, (∀ c, IsCycle c → ψ c = F c) →
      ∃ D : Set (BarySimplex (2*(k+1))), D.Countable ∧ Dense D ∧
      ∃ s : ℕ → Simplex (2*(k+1)) E,
        (∀ i, (∀ t, s i t ∈ X) ∧ ψ (Finsupp.single (s i) 1) ≠ 0) ∧
        ∀ (t : ℕ → ℕ → BarySimplex (2*(k+1))) (x : ℕ → BarySimplex (2*(k+1))),
          (∀ i a, t i a ∈ D) →
          (∀ i, Tendsto (t i) atTop (𝓝 (x i))) →
          ∀ z : ℕ → ℕ → Fin (n+1) → ℂ,
            (∀ i a, z i a ≠ 0 ∧ projPt (z i a) = s i (t i a)) →
            ¬ IsMeagre {A : Fin ((k+1)+2) × Fin (n+1) → ℝ |
              ∃ (i d : ℕ) (P : MvPolynomial (Fin ((k+1)+2)) ℂ),
                P ≠ 0 ∧ P.IsHomogeneous d ∧ Set.Infinite {a |
                  MvPolynomial.eval (fun j => ∑ l, (A (j,l) : ℂ) * z i a l) P = 0}}
```

#### `wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H3.R1.H3.R1.H2`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R2.H2.R2.H1.R1.H3.R1.H3.R1.H3.R1.lean`
- Class: (i)
- Character: Back/cap maps and span comparisons. Shell chain algebra.

```lean
def H2 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X →
  let E := HSpace n
  let B := fun (j : ℕ) => Submodule.span ℚ
    {v : Chain (2*j) E | ∃ e, ChainIn X e ∧ boundary (2*j) e = v}
  let A := fun (T : Set E) (j : ℕ) =>
    Submodule.span ℚ {c : Chain (2*j) E |
      (∃ b, ChainIn T b ∧ boundary (2*j) b = c) ∨
      ∃ Y, Y ⊆ T ∧ SmallSupport n j Y ∧ ChainIn Y c ∧ IsCycle c}
  let Z := fun α : Chain 2 E →ₗ[ℚ] ℚ =>
    ∀ b, ChainIn {x | ∃ z : Fin (n+1) → ℂ, z ≠ 0 ∧ projPt z = x} b → α (boundary 2 b) = 0
  let back := fun (j : ℕ) (β : Chain 2 E →ₗ[ℚ] ℚ) =>
    Finsupp.linearCombination ℚ (fun s : Simplex (2*j+2) E =>
      let f : C(BarySimplex 2, BarySimplex (2*j+2)) :=
        ⟨stdSimplex.map (fun i : Fin 3 => (⟨2*j+i.val, by omega⟩ : Fin (2*j+3))),
          stdSimplex.continuous_map _⟩
      let g : C(BarySimplex (2*j), BarySimplex (2*j+2)) :=
        ⟨stdSimplex.map (fun i : Fin (2*j+1) => (⟨i.val, by omega⟩ : Fin (2*j+3))),
          stdSimplex.continuous_map _⟩
      β (Finsupp.single (s.comp f) 1) • Finsupp.single (s.comp g) (1 : ℚ))
  let S := fun j => (A X j).map (B j).mkQ
  let Q := fun j => Chain (2*j) E ⧸ B j
  let hit := fun (k l : ℕ) (w : Chain (2*l+2*k) E) =>
    Finsupp.linearCombination ℚ (fun s : Simplex (2*l+2*k) E =>
      let f : C(BarySimplex (2*k), BarySimplex (2*l+2*k)) :=
        ⟨stdSimplex.map (fun i : Fin (2*k+1) => (⟨i.val,by omega⟩ : Fin (2*l+2*k+1))),
          stdSimplex.continuous_map _⟩
      let g : C(BarySimplex (2*l), BarySimplex (2*l+2*k)) :=
        ⟨stdSimplex.map (fun i : Fin (2*l+1) => (⟨2*k+i.val,by omega⟩ : Fin (2*l+2*k+1))),
          stdSimplex.continuous_map _⟩
      (Dual.eval ℚ (Q k) ((B k).mkQ (Finsupp.single (s.comp f) 1))).smulRight
        ((B l).mkQ (Finsupp.single (s.comp g) 1))) w
  ∀ k l, k+1+l=d → k+1<l →
    ∀ w : Chain (2*l+2*(k+1)) E, ChainIn X w → IsCycle w →
    ∀ a ∈ A X (k+1), a ∉ B (k+1) →
      (∀ α, Z α → back k α a ∈ B k) →
      ∃ f, hit (k+1) l w f ∈ S l ∧ f ((B (k+1)).mkQ a) ≠ 0
```

#### `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1`

- Parent reduction (our imported copy): `reductions/wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.lean`
- Class: (ii)
- Character: CHEAPEST R3 PATH LEAF. Finite-system exactness on the R3 line: on an (s+1)-fold, a cycle annihilated by all off-diagonal pure-type tests is detected exactly by the finite system of periods against pure-type forms (full statement in the parent reduction file). The geometric core of the R3 branch.

```lean
def H1 : Prop :=
  ∀ n s k X, 1 ≤ k → k ≤ s → SmoothProj n (s+1) X →
    ∀ c, ChainIn X c → IsSmoothChain c → IsCycle c →
    (∀ ω, OffDiagonalTest X (s+1) k ω → period ω c = 0) →
    ∀ η : AmbientForm (HSpace n) (2*k),
    ((∀ r : ℕ, ContDiff ℝ r η) ∧
      ∀ (U : Set (HChartSpace (s+1))) g,
        HolLiftInto X U g → ∀ u ∈ U,
          let f := fun t => projPt (g t)
          let D := fderiv ℝ f u
          (∀ v : Fin (2*k+1) → HChartSpace (s+1),
            extDeriv η (f u) (D ∘ v) = 0) ∧
          ∀ z : ℂ, ‖z‖ = 1 → ∀ v : Fin (2*k) → HChartSpace (s+1),
            η (f u) (fun j => D (z • v j)) =
              (z^k * (star z)^k) * η (f u) (D ∘ v)) →
    (∀ v, ChainIn X v → IsSmoothChain v → IsCycle v → ∃ q : ℚ, (q : ℝ) = (period η v).re) →
    0 < (period η c).re →
    (∀ Y ⊆ X, SmoothProj n s Y →
      ∀ v, ChainIn Y v → IsSmoothChain v → IsCycle v → (period η v).re = 0) →
    ∀ (R : C(HSpace n,HSpace n)) r, 0 < r →
      (∀ m : ℕ, ContDiff ℝ m R) → (∀ x ∈ X, R x = x) →
      (∀ x ∈ X, ∀ y, dist y x < 4*r → R y ∈ X) →
    ∀ (m : ℕ) (u : Fin m → HSpace n), (∀ i, u i ∈ X) →
      (∀ x ∈ X, ∃ i, dist (u i) x < r) →
    ∀ D : (Fin (2*k+1) → Fin m) → Simplex (2*k) (HSpace n),
      (∀ v t, D v t = R (∑ i, t.val i • u (v i))) →
    ∀ L : ℝ →ₗ[ℚ] ℚ, L 1 = 1 →
    ∃ (e a : ℕ) (P : Fin a → MvPolynomial (Fin (n+1)) ℂ)
      (w : Fin (n+1) → ℂ) (B : ℝ),
      (∀ j, (P j).IsHomogeneous e) ∧ w ≠ 0 ∧ projPt w ∈ X ∧
    ∀ ε : ℝ, 0 < ε →
    ∃ (b : Fin a → ℂ) (l : ℕ) (z : Fin l → (Fin (n+1) → ℂ)) (h : Fin l → Fin m),
      ‖b‖ ≤ B ∧ (∑ j, b j * eval w (P j)) = 1 ∧
      (∀ i, ‖z i‖ = 1 ∧ projPt (z i) ∈ X ∧
        ‖∑ j, b j * eval (z i) (P j)‖ < ε) ∧
      (∀ i, dist (u (h i)) (projPt (z i)) < r) ∧
      ¬ ∃ A : (Fin (2*k) → Fin l) → ℚ,
        ∀ v : Fin (2*k+1) → Fin l,
        (∀ i j, dist (projPt (z (v i))) (projPt (z (v j))) < ε) →
          (∑ i : Fin (2*k+1), (-1:ℚ)^i.val * A (v ∘ i.succAbove)) =
            L (simplexPeriod η (D (h ∘ v))).re

/-- Algebraic dimension drop for a proper subset of a connected manifold. -/
```

## 5. Usability of the imported proof files (what a qualification run needs)

- Import structure: the statement file imports 9 Mathlib modules only and declares
  namespace OMA.S_wp_hodge_conjecture. Every other imported file imports exactly ONE
  internal module - its parent reduction (module OMAReductions.R_<chain>), or, for the
  three root reductions, the statement (module OMAStatements.S_wp_hodge_conjecture) -
  plus Mathlib modules (87 files use blanket `import Mathlib`; tactic/analysis modules
  otherwise). 148 distinct internal import tokens occur (147 OMAReductions + 1
  OMAStatements); ZERO are unresolved against the imported set: the corpus
  (statement + 159 reductions + 233 proofs) is dependency-closed within itself.
- Shape: the dependency graph is a forest of chains rooted at the statement file.
  A proof file is checked standalone against its parent reduction module (registry
  checker convention); nothing imports a proof file.
- Module layout requirement: our working copies in lean/imported/open-math-agents/ are
  flat by basename and are NOT compilable as-is - the module names (OMAStatements.*,
  OMAReductions.*) do not match those paths. A qualification run must build against
  the upstream/ mirror layout (or a generated lakefile / -R root mapping that exposes
  statements/ as OMAStatements and reductions/ as OMAReductions), in topological
  order: statement, then reductions, then proofs.
- Toolchain: the wp-hodge files state no toolchain pin themselves. Several cite
  Mathlib source at commit 0df444a360eaa60ab8c11dca51a86af692955474 as the reference
  for adapted arguments, and use <;> simp continuations "for compatibility across
  Mathlib versions" - i.e. they were written against the registry checker's Mathlib,
  near that commit, NOT against our fleet Lean 4.35.0 / Mathlib 56a00585. Version drift
  is the main qualification risk.
- Required next step (not run in this pass): a bounded smoke compile on the prod3
  carrier - statement file, the three root reductions, and the L1 proof chain
  (proofs/wp-hodge-conjecture.R2.H1.R1.H2.R2.H1.lean, 42,932 lines) - to measure
  breakage under our toolchain before committing to a full 393-file campaign.
  Full-campaign shape if the smoke passes: fleet jobs in topological order; several
  proof files exceed 40,000 lines, so expect long per-file compiles.

## 6. The unmerged PR-branch set (Patrick Kelava)

Landed 2026-12-30 at labs/wst-hodge-lab/upstream/open-math-agents-pr-branches/
(14 unique files from 17 PR file-slots; manifest labs/wst-hodge-lab/upstream/
open-math-agents-pr-branches-MANIFEST.json). None of these files is in upstream main.
Effect on this ledger if they merged: NONE of Patrick's proof files discharges a
frontier leaf of the main tree - each of his proofs proves a step of one of his own
new reductions, which are themselves not in main. His one reduction of an existing
main node is reductions/wp-hodge-conjecture.R2.H3.R3.H1.R2.lean, an alternative R2
reduction of our L2 node (wp-hodge-conjecture.R2.H3.R3.H1); his proof of its H1 is in
the set, but the reduction's remaining steps are unproved even in the PR, so L2 would
not close either. The main-tree frontier above is unchanged by the PR set.

## 7. Reconciliation with our own Q-stack

Plain statement: NONE of our existing qualified material discharges ANY of the 92
frontier leaves. Our Q1/Q2/Q12 certificates, the qualified obligation modules
(HodgeDescent / HodgeResidue / HodgeSpanning) and the 12 qualified bridges are
instance-level exact arithmetic in our own formalism, about specific varieties
(the Fermat sextic, the seed-555 scroll quartic). Every frontier leaf quantifies over
ALL smooth projective varieties inside the OMA shell's Chain/period formalism - a
different statement universe with no shared definitions: our Lean files do not import
OMAStatements/OMAReductions, and the OMA files contain nothing about our instances.

Correspondence of content (not discharge): the OMA tree encodes as leaf hypotheses
exactly the kinds of statements our open obligations name -

- Q4 Chow-to-Betti: the recurring leaf conclusion form "a period-vanishing cycle is
  homologous to a cycle supported on a small-support (algebraic) subset" - e.g. the
  parent conclusions behind leaves 1, 2, 63 and 92, and leaves 78/80 in near-core form.
- Q5 residue-cohomology: the local and de Rham-representation leaves (17-20, 38/39,
  52/53, 67, 73) - periods realized by forms, local primitives, neighborhood transfer.
- Q6 spanning: the finite-dimensionality / finite-spanning leaves (44, 72, 81) and the
  finite-detection leaves (3, 68).
- Q7 purity: every leaf whose hypothesis is the shell pure-type test (OffDiagonalTest)
  - the type conditions are the hypothesis form of the conjecture throughout, sharpest
  at leaves 59 and 92.
- Q8 descent: the field-of-definition leaves (36, 37, 61, 89) - countable subfields,
  algebraic independence, finite quotients.

So the two stacks attack the same content from opposite ends: the OMA tree assumes
these statements as hypotheses at leaf level and discharges everything classical
around them; our stack proves certified instances of the same content for specific
varieties. Neither presently implies the other.

## 8. What is left to be solved - summary

1. The 92 frontier leaves of section 4 - of which 37 carry genuine geometric content,
   46 are analytic/encoding infrastructure of the OMA shell, and 9 are finite
   linear algebra. Closing any single root branch requires its core leaves; the
   cheapest chains run through leaf 12 (R1) and leaf 92 (R3), each of which IS the
   geometric core in leaf form.
2. Independent qualification of the 233 imported proofs under our toolchain
   (section 5) - until then, "proved in main" is upstream's claim, not our receipt.
3. On our own stack, unchanged by this import: Q4, Q5, Q6, Q7, Q8 remain open as
   geometric obligations (section 7).

