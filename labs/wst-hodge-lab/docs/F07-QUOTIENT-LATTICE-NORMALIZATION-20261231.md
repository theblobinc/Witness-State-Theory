# F07 — Quotient lattice normalization for the Fermat-114 join pairing

Date: Dec 31, 2026. Work id: `hodge-f07-quotient-lattice-20261231`.
Lane: Hodge 20-lane allocation, lane F07 (named UNSTAFFED in
`docs/COORD-20LANE-INTAKE-20261231.md` §4: "the Fine-interior step rests
on the quotient-lattice normalization against the bridge document. No
lane owns it.").

## Verdict

**CONFIRMED — the normalization premise holds, by exact finite
computation, for both join characters.** The quotient-lattice
normalization that the peer join document
(`docs/FERMAT114-EXPLICIT-JOIN-PAIRING-20261231.md`) presupposes for its
Fine-interior certificates — and flags for confirmation against
`docs/FERMAT_114_FINE_INTERIOR_BRIDGE.md` and the Batyrev input audited
in `docs/BHATTACHARJEE-S9III-READTHROUGH-20261231.md` — is exactly the
normalization those two references use. Every identification the
premise consists of was recomputed from the definitions by exact
integer/rational arithmetic on prod3 and vm1 (receipts below); no step
rests on the peer document's say-so. The Fine-interior step of the join
pairing is therefore upgraded from *premise-dependent* to *grounded*:
for both quotient simplices, the Batyrev Fine interior is empty. What
this does and does not change downstream is itemized in §5.

## 1. The premise, stated exactly

The join document works with m = 114 and the two length-five characters
a = (1,25,43,57,102) and b = (39,63,68,80,92) of the Fermat threefold
factors. For each character α it exhibits integral vectors
k ∈ Z^5_{\ge 0} ("dual-lattice normals") with min_i k_i = 0 and
α·k ≡ 0 (mod 114), and positive weights δ_l, such that
Σ_l δ_l k^(l) = D·(1,1,1,1,1) with Σ_l δ_l = D + 1 (a: D = 24,
Σδ = 25; b: D = 3, Σδ = 4). It then argues: on the quotient simplex in
scaled barycentric coordinates (Σ_i λ_i = 1), each such form has
minimum 0, and "a point in the interior of its Fine interior would have
every such form at least one, contradicting the weighted sums. Thus
Fine interior empty," and it instructs the reader to "confirm
quotient-lattice normalization against FERMAT_114_FINE_INTERIOR_BRIDGE.md
and the Batyrev input in BHATTACHARJEE-S9III-READTHROUGH-20261231.md."

The premise being presupposed is the conjunction of the following
identifications (P1)–(P4):

- (P1) *The lattice.* The character lattice of the quotient torus for α
  is L_α = {u ∈ M₀ : u ≡ jᾱ (mod m) for some j}, where M₀ is the rank-4
  exponent lattice of the Fermat threefold's open torus (the Newton
  polytope of the quotient Laurent polynomial f = Σ_k x^{m(e_k−e_0)} is
  the simplex P with vertices m(e_k − e_0) in L_α). This is the setup of
  Bhattacharjee's `lem:fine` (paper lines 941–982), audited as written
  in the readthrough §1.
- (P2) *The dual lattice.* The nonzero elements of the dual lattice
  L_α^∨ are exactly the functionals ν_g(u) = (g·u)/m with g ∈ Z^5
  nonconstant and g·ᾱ ≡ 0 (mod m) — `lem:fine`(a), audited as written in
  the readthrough §1. In the bridge document's ratio coordinates
  (x_i/x_4, i = 0..3) the same statement reads: M_α = mZ⁴ + Z(α₀,…,α₃),
  and its dual consists of (k₀−k₄,…,k₃−k₄)/m for five integers k_i with
  α·k ≡ 0 (mod m).
- (P3) *The Fine-interior condition and its threshold.* Batyrev's Fine
  interior relative to L_α is F(P) = {x ∈ P : ⟨x,ν⟩ ≥ min_P ν + 1 for
  all nonzero ν ∈ L_α^∨} (Batyrev's Definition 1.2, matching his
  Definition 2.1 form — readthrough §1, setup checks). The constant is
  exactly 1, in the pairing of L_α with L_α^∨. In barycentric
  coordinates this becomes: for y = Σ_k y_k m(e_k − e_0) ∈ P
  (y_k ≥ 0, Σ y_k = 1) and ν = ν_g,
  ν_g(y) − min_P ν_g = Σ_k y_k g_k − min_k g_k (`lem:fine`(a)); shifting
  g by a constant — which leaves ν_g unchanged on M₀ and leaves the
  congruence g·ᾱ ≡ 0 (mod m) invariant because Σα ≡ 0 (mod m) — to
  min_k g_k = 0 gives the bridge document's form: y ∈ F(P) forces
  Σ_k y_k g_k ≥ 1 for every nonzero g ∈ K_α := {k ∈ Z^5 : α·k ≡ 0
  (mod m)} with min_k g_k = 0.
- (P4) *The certificates live in this normalization.* The join
  document's normals are elements of K_α (not merely integer vectors),
  so (P3) applies to them, and the weighted-sum contradiction
  (Σ_k y_k · D = D ≥ Σ_l δ_l = D + 1) is a contradiction inside
  Batyrev's definition, not inside an ad hoc one.

If any of (P1)–(P4) failed — a different lattice, a different dual, or a
threshold constant ≠ 1 — the certificates would prove emptiness of the
wrong set (or of no named set), and the join document's first geometric
step would remain a premise. Sensitivity note: the contradiction needs
a threshold constant c with c > D/(D+1); the certificates have margins
c > 24/25 (orbit a) and c > 3/4 (orbit b) — so the conclusion is in
fact insensitive to any rescaling of the threshold within (24/25, 1],
but Batyrev's constant is exactly 1 and that is what (P3) verifies the
transcription against.

## 2. What was computed (exact, finite)

Driver: `f07_driver.py`, pure Python stdlib (integer HNF bases,
Fraction dual bases, fixed RNG seed 20261231 — deterministic, so the
two node receipts are byte-identical). Run detached on prod3 and on vm1
from node-local copies; receipts `results/f07-quotient-lattice-20261231-prod3.json`
and `-vm1.json` on the recurrence share staging `f07-quotlat-20261231/`,
sha256 recorded in §6. Per character α ∈ {a, b}, plus the bridge
document's character A = (39,57,63,80,103) as a control:

- **(L1) Paper lattice.** Σα ≡ 0 (mod 114) (a: 228; b: 342; A: 342);
  gcd(α₀,…,α₄,114) = 1; the subgroup ⟨[α]⟩ ⊆ (Z/114)^5 has exactly 114
  elements (enumerated). With ᾱ = α − (Σα)e₀ ∈ M₀ a lift of [α], the
  lattice mM₀ + Zᾱ has index 114³ = 1,481,544 in M₀ — equal to
  114⁴/|⟨[α]⟩|, the index of the paper's preimage definition — and
  HNF membership in mM₀ + Zᾱ agrees with the paper's defining
  congruence (u mod 114 ∈ ⟨[α]⟩) on 4,000 random samples plus 500
  structured samples per character. Hence L_α = mM₀ + Zᾱ: the paper's
  lattice is the lattice generated as claimed.
- **(L2) Bridge lattice.** Under the drop-last-coordinate isomorphism
  φ: M₀ → Z⁴, φ(ᾱ) − (α₀,…,α₃) = (−Σα, 0, 0, 0) ∈ 114Z⁴, and
  φ(L_α) = 114Z⁴ + Z(α₀,…,α₃) — the bridge document's M_α — proved by
  mutual generator membership plus equal index (HNF forms also agree).
  So the bridge's ratio-coordinate lattice and the paper's L_α are the
  same lattice in two coordinate systems.
- **(L3) Dual lattice.** K_α = {k ∈ Z^5 : α·k ≡ 0 (mod 114)} has index
  114 in Z^5 (HNF determinant), HNF membership agrees with the
  congruence on 4,000 random samples and on the full box {−2,…,2}^5 per
  character, and (1,1,1,1,1) ∈ K_α (the constant shifts of (P3) are
  legitimate). The dual lattice N_α of φ(L_α), computed from the inverse
  transpose of the HNF basis over Q, satisfies: 114·N_α is integral,
  and the lattice generated by ψ(k) = (k₀−k₄,…,k₃−k₄) over generators k
  of K_α equals 114·N_α — mutual generator membership plus equal index
  (both indices 114 in Z⁴). Every ψ(k) was also checked to pair
  integrally with the φ(L_α) basis directly. This is exactly the bridge
  document's dual description, now derived from the lattice rather than
  asserted.
- **(C1) Certificates.** Every stated normal (5 for a, 4 for b, 3 for
  the control A) satisfies α·k ≡ 0 (mod 114), lies in K_α by HNF
  membership, is nonzero, nonnegative, and has min entry 0. Weighted
  sums reproduce exactly: a: (24,24,24,24,24), total weight 25;
  b: (3,3,3,3,3), total weight 4; control A: (10,18,18,18,0), total
  weight 19 (the bridge's own contradiction: the summed form is ≤ 18 on
  the simplex while Fine-interior membership would force ≥ 19).
- **(T1) Transcription identity.** For 600 random exact-rational
  barycentric points y and random k ∈ K_α per character,
  ⟨p(y), ν_k⟩ − min_P ν_k = Σ_i y_i k_i − min_i k_i holds exactly
  (Fraction arithmetic), where p(y) = Σ_{i<4} y_i·m·e_i and
  ν_k = ψ(k)/114. This is the bridge's derivation of the Fine-interior
  inequality, verified as an identity, not sampled numerically.

## 3. What remains paper-level (literature anchors, not recomputed here)

The normalization is now finite-verified; the theorems that *use* it
remain literature, with anchors already audited in the tree:

- Batyrev's criterion itself: [Bat24, Corollary 5.6] — "A
  non-degenerate hypersurface Z ⊂ T^d with Newton polytope P has
  negative Kodaira dimension if and only if P is F-hollow" (Batyrev,
  "Projecting lattice polytopes according to the minimal model
  program", Simons Symposia 2024, doi:10.1007/978-3-031-74134-0_1;
  arXiv:2307.16306) — verified verbatim against the published chapter
  by the readthrough lane (§2 of the readthrough), including that
  Batyrev's F(P) is the Definition 1.2 / 2.1 form used in (P3).
- Nondegeneracy of the quotient Laurent polynomial: [Bat24, Example
  5.2] (for a lattice simplex in characteristic 0, nondegeneracy of
  Σ c_m t^m ⟺ Π c_m ≠ 0; here every vertex coefficient is 1) —
  verified verbatim by the readthrough lane (§1, setup checks). The
  bridge document gives the same conclusion directly (face exponent
  vectors are affinely independent).
- The quotient construction — that X°/K is the hypersurface in the
  quotient torus T/K with Newton polytope P in L_α, and the downstream
  chain (κ < 0 ⇒ uniruled in dimension 3 via [Mor88]/[Miy88] with the
  two recorded compressions, the coniveau lemmas, `prop:joindivisor`) —
  is Bhattacharjee's `lem:fine` / `thm:uniruled` setup, audited as
  written (with compressions recorded) in the readthrough. The paper is
  UNREFEREED (Zenodo 10.5281/zenodo.23401546, v1.8.0); F07 does not
  change that status.
- A proof of the normalization *inside* a formal system (Lean) would
  require formalizing lattice duality and Batyrev's definition; that is
  L20-territory and is not attempted here. F07's settlement is at the
  level the premise lives at: exact finite lattice computation plus
  audited literature anchors.

## 4. A distinction the record should keep

The bridge document's second character is A = (39,57,63,80,103); the
join document's b = (39,63,68,80,92) is a different character (not a
unit multiple of A mod 114 — checked: no unit t with tA ≡ b). The
bridge therefore contains a certificate for the join's a (= the
bridge's B) but none for b. The normalization argument is uniform in α
(it uses only Σα ≡ 0 (mod 114) and gcd(α,114) = 1), and this lane ran
the full computation on b itself — so b's certificate is grounded by
direct computation, not by appeal to the bridge's A.

## 5. Downstream status changes

Under this CONFIRMED outcome:

- `docs/FERMAT114-JOIN-PAIRING-VERIFICATION-20261231.md` Claim 2: the
  recorded caveat ("the step from these certificates to Fine-interior
  emptiness of the actual quotient simplex depends on the
  quotient-lattice normalization … that identification is a geometric
  premise, not part of the arithmetic verified here") is DISCHARGED.
  Claim 2 now reads: certificates confirmed as exact arithmetic AND the
  normalization they presuppose confirmed by exact computation —
  F(P_a) = ∅ and F(P_b) = ∅ as Batyrev Fine interiors relative to L_α.
- The join document's geometric coniveau section: its first step
  (empty Fine interior for both quotient simplices) is grounded. With
  [Bat24, Cor 5.6] and nondegeneracy (both verbatim-audited in the
  readthrough), the κ < 0 conclusion for the two quotient threefolds
  now rests on verified inputs at every step F07's premise touched.
- Lane F12 / U15-adjacent work that cites Fine-interior emptiness for
  these two quotient lattices inherits the grounded status.
- UNCHANGED: the join pairing identity (verification Claim 5) remains
  a paper-level PEER CLAIM (no finite matrix for T exists to recompute);
  the coniveau generation and candidate-existence conclusions remain
  PEER CLAIMs resting on the unrefereed Bhattacharjee paper and the
  classical inputs; the Betti-versus-profile comparison
  ([profile(β)] = (γ/108)·[profile(c_O)]) is untouched by this lane;
  leaf-92 obligation (a) remains OPEN at the A3 bar — its Fine-interior
  sub-step is no longer the flagged premise within it.

Had any of (L1)–(L3), (C1), (T1) failed, the failing identification
would have been named here and Claim 2 would have stayed
premise-dependent (for b only, if only b had failed). None failed, on
either node.

## 6. Receipts

- Driver: staged on the recurrence share at
  `f07-quotlat-20261231/f07_driver.py`, sha256
  `f9699bda46850383912581bee945badabe1ec83cce595501906818f3249d1ce2`.
- prod3 run: invocation tag `f07-run-prod3` (host_command on
  tbi-production-3), detached PID 2672839
  (`f07-quotlat-20261231/run-prod3.pid`); receipt
  `f07-quotlat-20261231/results-prod3.json`, sha256
  `675f0a7e8c8034cb4c2e920797338c5dcb6679b6e29a4f729489ce5f29a42b6e`.
- vm1 run: invocation tag `f07-run-vm1` (host_command on vm1), detached
  PID 762559 (`f07-quotlat-20261231/run-vm1.pid`); receipt
  `f07-quotlat-20261231/results-vm1.json`, sha256
  `675f0a7e8c8034cb4c2e920797338c5dcb6679b6e29a4f729489ce5f29a42b6e`.
- The two receipts are byte-identical (deterministic driver); a third
  execution of the same driver on the Muse VM produced the same bytes
  again (same sha256).
- Results JSON also landed in the Hodge tree at
  `results/f07-quotient-lattice-20261231.json` (same bytes).
