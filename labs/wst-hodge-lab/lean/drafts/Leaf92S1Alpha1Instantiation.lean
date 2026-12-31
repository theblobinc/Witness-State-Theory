/-!
Leaf-92 S1 instantiation draft — first join quotient host (character alpha1).

Work_id: `hodge-leaf92-s1-instantiation-20261231`. DRAFT — data only.
This file records, in the shell's own parameter shape, every datum of the
Dec31h `LeafBridge.CycleSamples` context that the finite Fermat-114 model
in the Hodge tree actually fixes for the first join quotient host, and it
names every remaining hole as a constructor of `S1Hole` below. It contains
NO geometric theorem, NO `sorry`, NO axiom, and no fabricated datum: the
holes are the deliverable's named content, each with its production route
in `docs/LEAF92-S1-INSTANTIATION-20261231.md`.

Sources (in-tree): `docs/U15-DIAGONAL-DISCHARGE-20261231.md` §0 (host
naming), `docs/F05-ALPHA1-RULED-SOURCE-VERIFICATION-20261231.md` (Y1 and
its torus model), `docs/REVIEW-F114-DEGREE-FREE-CYLINDER-SPLIT-20261231.md`
§§A–F (both join quotient resolutions carry the existence-level r = 2
certificate), `docs/DEC31H-CYCLESAMPLES-QUALIFICATION-20261231.md` §1
(the shell context, verbatim), `witnesses/leaf92-acceptance-harness-20261231/
join-mixed-divisor-orbit1.package.json` (the beta data at profile level).
-/

namespace Leaf92S1

/-- The Fermat-114 modulus: characters live in `(ZMod 114)^5` with
coordinate sum `0`; here residues are plain naturals `< 114`. -/
def modulus : Nat := 114

/-- alpha1 = (1, 25, 43, 57, 102): the first join quotient character
(U15 §0). The quotient is `Q_alpha1 = X^3_114 / ker (chi_alpha1)` and
`U_alpha1` is a smooth projective resolution of it (the S1 host). -/
def alpha1 : List Nat := [1, 25, 43, 57, 102]

/-- alpha2 = (39, 63, 68, 80, 92): the second join quotient character
(F07 join orbit b); the join package's second character `B`. -/
def alpha2 : List Nat := [39, 63, 68, 80, 92]

/-- The bridge character (39, 57, 63, 80, 103) (F07 control A; U13's
`Q_a`) — recorded here only to keep it distinct from the S1 host. -/
def bridgeCharacter : List Nat := [39, 57, 63, 80, 103]

/-- `A = 13 * alpha2 mod 114 = (51, 21, 86, 14, 56)`, the quotient datum
of the F114 review §A (13 is a unit mod 114; A is primitive). -/
def alpha2QuotientDatum : List Nat := alpha2.map (fun a => (13 * a) % 114)

/-- The marked Pham orbit representative of the join package's beta term
(`explicit_terms`, type `pham_marked_orbit`). Profile-level data only:
it is NOT a list of simplices of any `HSpace n`. -/
def betaMarkedRepresentative : List Nat := [1, 7, 78, 79, 86, 91]

/-- The shell parameter `s` for the S1 host: `U_alpha1` is a threefold,
and `CycleSamples` is stated for `SmoothProj n (s+1) X`, so `s = 2`. -/
def sParam : Nat := 2

/-- The shell parameter `k` for the S1 host: the distinguished class is
of type `(2,2)`, so `k = 2` (and `1 ≤ k ≤ s` holds with equality). -/
def kParam : Nat := 2

/-- The ambient parameter `n` of the COVERING Fermat threefold
`X^3_114 = {x_0^114 + x_1^114 + x_2^114 + x_3^114 + x_4^114 = 0} ⊆ P^4`:
`n = 4`. This is NOT the host's `n` — see `S1Hole.embedding`. -/
def nCover : Nat := 4

/-- Every datum the S1 instantiation still lacks, as a named hole.
Each constructor is one `NEEDS_*` item of the S1 record, with its
production route stated there. -/
inductive S1Hole : Type
  /-- NEEDS_EMBEDDING: no projective embedding of `Q_alpha1` or of its
  resolution `U_alpha1` into any `P^n` is written in-tree, so the host's
  ambient `n : Nat` (and with it `HSpace n`) is unfixed. The covering
  threefold's `n = 4` does not descend: `P^4 / ker (chi_alpha1)` is not
  `P^4`. Route: a `ker (chi_alpha1)`-invariant monomial embedding of the
  quotient (a descended, sufficiently divisible `O(d)`), then `n` is the
  dimension of the invariant monomial space minus one. -/
  | embedding
  /-- NEEDS_HOST_EQUATIONS: `SmoothProj n (s+1) X` requires a `ProjAlg`
  witness — a set of homogeneous equations in `Fin (n+1)` variables whose
  projectivised zero locus is `X`. No such equation set for the quotient
  or its resolution exists in-tree; the quotient is defined only as
  `X^3_114 / ker (chi_alpha1)` with `|ker (chi_alpha1)| = 114^3`. Route:
  invariant-ring generators and relations for the descended embedding. -/
  | hostEquations
  /-- NEEDS_RESOLUTION_CHARTS: `SmoothProj` also requires, at every point,
  chart data (`HolLiftInto` lifts, a continuous inverse, injective real
  differential). The resolution `U_alpha1` is used existentially in-tree
  (U15 §3); no blowup sequence or chart atlas for it is written. Route:
  an explicit resolution (e.g. the toric/Kummer model's resolution) with
  charts recorded per stratum. -/
  | resolutionCharts
  /-- NEEDS_FORM_REPRESENTATIVE: the form `eta : AmbientForm (HSpace n)
  (2 * k)` must be an explicit ambient alternating multilinear map with
  the smoothness and `(k,k)`-type properties. The finite model supplies
  only eta's pairing shadow on the model's cycles (the join package's
  stated pairing `-72 * gamma`, a finite Betti-model identity). No
  polynomial or coefficient representative of eta exists in-tree. -/
  | formRepresentative
  /-- NEEDS_IDENTIFICATION: obligation (a) input (i) itself — the
  identification of the finite model's beta (profile, pairing, Gysin/cup
  data) with a shell cycle `c` on the S1 host and a shell form eta whose
  periods reproduce the model's pairing. Gysin record REDUCED item (iii)
  stands (F114 review §E). S1 and input (i) share this step. -/
  | identification
  /-- NEEDS_CHAIN_TERMS: obligation (a) input (ii) proper (route step
  S3) — beta as a `Chain (2 * k) (HSpace n)`, a finitely supported
  rational function on continuous simplices, from which the per-mesh
  weights are read off. Blocked behind S2's carrying-subset equations. -/
  | chainTerms
  /-- NEEDS_SIMPLEX_PERIOD_VALUE: route step S4; GAP-L19-3.
  `simplexPeriod` is noncomputable as defined and no value of it exists
  anywhere in the tree. S1's completion does NOT supply it. -/
  | periodValue

/-! ### Exact finite checks on the data above (kernel-decidable). -/

/-- alpha1's coordinate sum is `228 = 2 * 114`, i.e. `0` in `ZMod 114`:
alpha1 is a character of the diagonal group `G`. -/
theorem alpha1_sum : alpha1.foldl (· + ·) 0 = 228 := by decide

/-- alpha2's coordinate sum is `342 = 3 * 114`, i.e. `0` in `ZMod 114`. -/
theorem alpha2_sum : alpha2.foldl (· + ·) 0 = 342 := by decide

/-- The bridge character's coordinate sum is `342 = 3 * 114`. -/
theorem bridge_sum : bridgeCharacter.foldl (· + ·) 0 = 342 := by decide

/-- The F114 review §A quotient datum, recomputed from alpha2. -/
theorem alpha2_quotient_datum :
    alpha2QuotientDatum = [51, 21, 86, 14, 56] := by decide

/-- The beta marked representative's coordinate sum is `342`. -/
theorem beta_marked_sum : betaMarkedRepresentative.foldl (· + ·) 0 = 342 := by
  decide

/-- The shell side conditions `1 ≤ k` and `k ≤ s` for `(s, k) = (2, 2)`. -/
theorem k_bounds : 1 ≤ kParam ∧ kParam ≤ sParam := by decide

end Leaf92S1
