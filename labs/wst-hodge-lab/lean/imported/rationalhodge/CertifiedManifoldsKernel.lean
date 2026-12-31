/-
  CertifiedManifoldsKernel.lean
  =============================
  Zero-axiom, zero-sorry Lean 4 + Mathlib formalization of the real/complex
  analytical, geometric, and verifiability theorems from:
    "Certified Manifolds, Controlled Singularities, High-Dimensional Paradoxes,
     and Countable Classes of Finitely Verifiable Uncomputable Objects"
-/

import Mathlib

namespace CertifiedManifolds

/-! ### 1. Telescoping Irrational Summation (Section 1.1) -/

/-- The n-th telescoping summand a_n(r) = r / ((n + 1 + r) * (n + r)) for 0-indexed n. -/
noncomputable def aTerm (r : ℝ) (n : ℕ) : ℝ :=
  r / (((n + 1 : ℕ) : ℝ) + r) / ((n : ℝ) + r)

/-- Exact partial-fraction decomposition of each summand. -/
theorem aTerm_eq_sub {r : ℝ} (hr : 0 < r) (n : ℕ) :
    aTerm r n = ((n + 1 : ℕ) : ℝ) / (((n + 1 : ℕ) : ℝ) + r) - (n : ℝ) / ((n : ℝ) + r) := by
  unfold aTerm
  have h1 : ((n : ℝ) + r) ≠ 0 := by positivity
  have h2 : (((n + 1 : ℕ) : ℝ) + r) ≠ 0 := by positivity
  field_simp [h1, h2]
  push_cast
  ring

/-- Exact finite-horizon telescoping certificate: A_K(r) = ∑_{n=0}^{K-1} aTerm r n = K / (K + r). -/
theorem telescoping_partial_sum {r : ℝ} (hr : 0 < r) (K : ℕ) :
    (∑ n ∈ Finset.range K, aTerm r n) = (K : ℝ) / ((K : ℝ) + r) := by
  induction K with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, ih, aTerm_eq_sub hr k]
    ring

/-- Every finite partial sum is strictly less than 1 for r > 0. -/
theorem telescoping_strictly_lt_one {r : ℝ} (hr : 0 < r) (K : ℕ) :
    (∑ n ∈ Finset.range K, aTerm r n) < 1 := by
  rw [telescoping_partial_sum hr K]
  have hden : (0 : ℝ) < (K : ℝ) + r := by positivity
  rw [div_lt_one hden]
  linarith

/-! ### 2. Non-Collapse of Prime-Sphere Norm Radius C = √p (Section 1.2–1.3) -/

/-- For every prime p, the sphere radius C = √p is irrational (boundary non-collapse). -/
theorem prime_norm_radius_irrational {p : ℕ} (hp : Nat.Prime p) :
    Irrational (Real.sqrt (p : ℝ)) := by
  refine irrational_sqrt_natCast_iff.mpr ?_
  rintro ⟨k, hk⟩
  have hdvd : k ∣ p := ⟨k, hk⟩
  rcases hp.eq_one_or_self_of_dvd k hdvd with rfl | rfl
  · exact hp.ne_one (by omega)
  · nlinarith [hp.two_le]

/-! ### 3. Generalized (1, p) Rational Sigmoid Group Law & Cayley Lift (Theorem 1) -/

/-- Binary rational sigmoid group law ⊕_{f,p} on (1, p). -/
noncomputable def sigAdd (p a b : ℝ) : ℝ :=
  1 + ((p - 1) * (a - 1) * (b - 1)) / ((a - 1) * (b - 1) + (p - a) * (p - b))

/-- Rational Cayley-sigmoid Möbius map g_p(u) = 1 + (p - 1)*u / (u + 1). -/
noncomputable def cayleySig (p u : ℝ) : ℝ :=
  1 + ((p - 1) * u) / (u + 1)

/-- The midpoint (p + 1) / 2 is the exact identity element of ⊕_{f,p}. -/
theorem sigAdd_identity {p a : ℝ} (hp : 1 < p) :
    sigAdd p a ((p + 1) / 2) = a := by
  unfold sigAdd
  have hden : (a - 1) * ((p + 1) / 2 - 1) + (p - a) * (p - (p + 1) / 2) = (p - 1) ^ 2 / 2 := by ring
  have hne : (p - 1) ^ 2 / 2 ≠ 0 := by
    have : (0 : ℝ) < p - 1 := by linarith
    positivity
  rw [hden]
  have hdiv : ((p - 1) * (a - 1) * ((p + 1) / 2 - 1)) / ((p - 1) ^ 2 / 2) = a - 1 := by
    rw [div_eq_iff hne]
    ring
  linarith

/-- Reflection (p + 1) - a is the exact group inverse in ((1, p), ⊕_{f,p}). -/
theorem sigAdd_inverse {p a : ℝ} (ha1 : 1 < a) (hap : a < p) :
    sigAdd p a ((p + 1) - a) = (p + 1) / 2 := by
  unfold sigAdd
  have hpos : 0 < (a - 1) * (p - a) := mul_pos (by linarith) (by linarith)
  have hden : (a - 1) * (p + 1 - a - 1) + (p - a) * (p - (p + 1 - a)) = 2 * ((a - 1) * (p - a)) := by ring
  have hne : 2 * ((a - 1) * (p - a)) ≠ 0 := by linarith
  rw [hden]
  have hdiv : ((p - 1) * (a - 1) * (p + 1 - a - 1)) / (2 * ((a - 1) * (p - a))) = (p - 1) / 2 := by
    rw [div_eq_iff hne]
    ring
  linarith

/-- Exact Rational Cayley-Sigmoid Multiplicative Homomorphism: g_p(u * v) = g_p(u) ⊕_{f,p} g_p(v). -/
theorem cayleySig_mul {p u v : ℝ} (hp : 1 < p) (hu : 0 < u) (hv : 0 < v) :
    cayleySig p (u * v) = sigAdd p (cayleySig p u) (cayleySig p v) := by
  unfold cayleySig sigAdd
  have hp1 : (0 : ℝ) < p - 1 := by linarith
  have hu1 : (0 : ℝ) < u + 1 := by linarith
  have hv1 : (0 : ℝ) < v + 1 := by linarith
  have huv1 : (0 : ℝ) < u * v + 1 := by positivity
  have hA1 : 1 + (p - 1) * u / (u + 1) - 1 = (p - 1) * u / (u + 1) := by ring
  have hB1 : 1 + (p - 1) * v / (v + 1) - 1 = (p - 1) * v / (v + 1) := by ring
  have hAp : p - (1 + (p - 1) * u / (u + 1)) = (p - 1) / (u + 1) := by
    rw [eq_div_iff (ne_of_gt hu1)]
    have : (p - 1) * u / (u + 1) * (u + 1) = (p - 1) * u := div_mul_cancel₀ _ (ne_of_gt hu1)
    linarith
  have hBp : p - (1 + (p - 1) * v / (v + 1)) = (p - 1) / (v + 1) := by
    rw [eq_div_iff (ne_of_gt hv1)]
    have : (p - 1) * v / (v + 1) * (v + 1) = (p - 1) * v := div_mul_cancel₀ _ (ne_of_gt hv1)
    linarith
  rw [hA1, hB1, hAp, hBp]
  have hden_pos : (0 : ℝ) < ((p - 1) * u / (u + 1)) * ((p - 1) * v / (v + 1)) +
      ((p - 1) / (u + 1)) * ((p - 1) / (v + 1)) := by positivity
  congr 1
  rw [div_eq_div_iff (ne_of_gt huv1) (ne_of_gt hden_pos)]
  have hprod : ((p - 1) * u / (u + 1)) * ((p - 1) * v / (v + 1)) +
      ((p - 1) / (u + 1)) * ((p - 1) / (v + 1)) =
      (p - 1) ^ 2 * (u * v + 1) / ((u + 1) * (v + 1)) := by
    field_simp [ne_of_gt hu1, ne_of_gt hv1]
  have hnum : (p - 1) * ((p - 1) * u / (u + 1)) * ((p - 1) * v / (v + 1)) =
      (p - 1) ^ 3 * (u * v) / ((u + 1) * (v + 1)) := by
    field_simp [ne_of_gt hu1, ne_of_gt hv1]
  rw [hprod, hnum]
  ring

/-! ### 4. Exact SO(3) Rodrigues Norm Conservation (Hard Sphere Certificate ||v||² = p) -/

/-- Dot product in ℝ³. -/
def dot3 (a b : ℝ × ℝ × ℝ) : ℝ :=
  a.1 * b.1 + a.2.1 * b.2.1 + a.2.2 * b.2.2

/-- Cross product in ℝ³. -/
def cross3 (a b : ℝ × ℝ × ℝ) : ℝ × ℝ × ℝ :=
  (a.2.1 * b.2.2 - a.2.2 * b.2.1,
   a.2.2 * b.1 - a.1 * b.2.2,
   a.1 * b.2.1 - a.2.1 * b.1)

/-- Squared Euclidean norm in ℝ³. -/
def normSq3 (v : ℝ × ℝ × ℝ) : ℝ := dot3 v v

/-- Exact Rodrigues rotation step for unit axis k (||k||² = 1) and angle θ. -/
noncomputable def rodriguesUnit (k v : ℝ × ℝ × ℝ) (θ : ℝ) : ℝ × ℝ × ℝ :=
  let kv := cross3 k v
  let kkv := cross3 k kv
  (v.1 + Real.sin θ * kv.1 + (1 - Real.cos θ) * kkv.1,
   v.2.1 + Real.sin θ * kv.2.1 + (1 - Real.cos θ) * kkv.2.1,
   v.2.2 + Real.sin θ * kv.2.2 + (1 - Real.cos θ) * kkv.2.2)

/-- Hard Norm Certificate Theorem: Rodrigues rotation preserves ||v||₂² identically over ℝ! -/
theorem rodriguesUnit_preserves_normSq (k v : ℝ × ℝ × ℝ) (hk : normSq3 k = 1) (θ : ℝ) :
    normSq3 (rodriguesUnit k v θ) = normSq3 v := by
  unfold rodriguesUnit cross3 normSq3 dot3 at *
  have htrig : Real.sin θ ^ 2 + Real.cos θ ^ 2 = 1 := Real.sin_sq_add_cos_sq θ
  have h1 : (k.1 * k.1 + k.2.1 * k.2.1 + k.2.2 * k.2.2) = 1 := by linarith
  have hdiff :
      (v.1 + Real.sin θ * (k.2.1 * v.2.2 - k.2.2 * v.2.1) +
        (1 - Real.cos θ) * (k.2.1 * (k.1 * v.2.1 - k.2.1 * v.1) - k.2.2 * (k.2.2 * v.1 - k.1 * v.2.2))) ^ 2 +
      (v.2.1 + Real.sin θ * (k.2.2 * v.1 - k.1 * v.2.2) +
        (1 - Real.cos θ) * (k.2.2 * (k.2.1 * v.2.2 - k.2.2 * v.2.1) - k.1 * (k.1 * v.2.1 - k.2.1 * v.1))) ^ 2 +
      (v.2.2 + Real.sin θ * (k.1 * v.2.1 - k.2.1 * v.1) +
        (1 - Real.cos θ) * (k.1 * (k.2.2 * v.1 - k.1 * v.2.2) - k.2.1 * (k.2.1 * v.2.2 - k.2.2 * v.2.1))) ^ 2
      - (v.1 * v.1 + v.2.1 * v.2.1 + v.2.2 * v.2.2)
      = ((k.2.1 * v.2.2 - k.2.2 * v.2.1) ^ 2 + (k.2.2 * v.1 - k.1 * v.2.2) ^ 2 + (k.1 * v.2.1 - k.2.1 * v.1) ^ 2) *
          (Real.sin θ ^ 2 + Real.cos θ ^ 2 - 1)
        + (1 - Real.cos θ) ^ 2 *
          ((k.2.1 * v.2.2 - k.2.2 * v.2.1) ^ 2 + (k.2.2 * v.1 - k.1 * v.2.2) ^ 2 + (k.1 * v.2.1 - k.2.1 * v.1) ^ 2) *
          (k.1 * k.1 + k.2.1 * k.2.1 + k.2.2 * k.2.2 - 1) := by
    ring
  have hzero :
      ((k.2.1 * v.2.2 - k.2.2 * v.2.1) ^ 2 + (k.2.2 * v.1 - k.1 * v.2.2) ^ 2 + (k.1 * v.2.1 - k.2.1 * v.1) ^ 2) *
          (Real.sin θ ^ 2 + Real.cos θ ^ 2 - 1)
        + (1 - Real.cos θ) ^ 2 *
          ((k.2.1 * v.2.2 - k.2.2 * v.2.1) ^ 2 + (k.2.2 * v.1 - k.1 * v.2.2) ^ 2 + (k.1 * v.2.1 - k.2.1 * v.1) ^ 2) *
          (k.1 * k.1 + k.2.1 * k.2.1 + k.2.2 * k.2.2 - 1) = 0 := by
    rw [htrig, h1]
    ring
  linarith [hdiff, hzero]

/-! ### 5. Fock-Fischer Real Degree-2 PSD Gram Certificate (SymGramPosSemidef over ℝ³) -/

/-- For ANY 3 real vectors u1, u2, u3 ∈ ℝ³ and scalars c1, c2, c3 ∈ ℝ, the Fock-Fischer
    degree-2 Gram quadratic form ∑ c_i c_j <u_i, u_j>² is nonnegative (PSD certificate!). -/
theorem fock_gram_real_psd_3 (u1 u2 u3 : ℝ × ℝ × ℝ) (c1 c2 c3 : ℝ) :
    0 ≤ c1 * c1 * (dot3 u1 u1) ^ 2 + c2 * c2 * (dot3 u2 u2) ^ 2 + c3 * c3 * (dot3 u3 u3) ^ 2
      + 2 * c1 * c2 * (dot3 u1 u2) ^ 2 + 2 * c1 * c3 * (dot3 u1 u3) ^ 2 + 2 * c2 * c3 * (dot3 u2 u3) ^ 2 := by
  let Sxx := c1 * u1.1 * u1.1 + c2 * u2.1 * u2.1 + c3 * u3.1 * u3.1
  let Sxy := c1 * u1.1 * u1.2.1 + c2 * u2.1 * u2.2.1 + c3 * u3.1 * u3.2.1
  let Sxz := c1 * u1.1 * u1.2.2 + c2 * u2.1 * u2.2.2 + c3 * u3.1 * u3.2.2
  let Syy := c1 * u1.2.1 * u1.2.1 + c2 * u2.2.1 * u2.2.1 + c3 * u3.2.1 * u3.2.1
  let Syz := c1 * u1.2.1 * u1.2.2 + c2 * u2.2.1 * u2.2.2 + c3 * u3.2.1 * u3.2.2
  let Szz := c1 * u1.2.2 * u1.2.2 + c2 * u2.2.2 * u2.2.2 + c3 * u3.2.2 * u3.2.2
  have hEq :
      c1 * c1 * (dot3 u1 u1) ^ 2 + c2 * c2 * (dot3 u2 u2) ^ 2 + c3 * c3 * (dot3 u3 u3) ^ 2
        + 2 * c1 * c2 * (dot3 u1 u2) ^ 2 + 2 * c1 * c3 * (dot3 u1 u3) ^ 2 + 2 * c2 * c3 * (dot3 u2 u3) ^ 2
      = Sxx ^ 2 + 2 * Sxy ^ 2 + 2 * Sxz ^ 2 + Syy ^ 2 + 2 * Syz ^ 2 + Szz ^ 2 := by
    unfold dot3
    dsimp only [Sxx, Sxy, Sxz, Syy, Syz, Szz]
    ring
  rw [hEq]
  positivity

/-! ### 6. Rational Proportional Closure on M_m = {S² + T² = m} (Theorem 2(1)) -/

/-- Complex norm conservation for the rational proportional lift z_k = z₁^k * conj(v₀)^{k-1} / m^{k-1}. -/
theorem proportional_closure_normSq {m : ℝ} (hm : 0 < m) (z₁ v₀ : ℂ)
    (hz : Complex.normSq z₁ = m) (hv : Complex.normSq v₀ = m) (k : ℕ) (hk : 1 ≤ k) :
    Complex.normSq (z₁ ^ k * (starRingEnd ℂ v₀) ^ (k - 1) / ((m : ℂ) ^ (k - 1))) = m := by
  have hmne : m ≠ 0 := ne_of_gt hm
  rw [map_div₀, map_mul, map_pow, map_pow, map_pow, Complex.normSq_conj, Complex.normSq_ofReal]
  rw [hz, hv]
  cases k with
  | zero => omega
  | succ n =>
    simp only [Nat.add_sub_cancel]
    have hden : (m * m) ^ n ≠ 0 := pow_ne_zero n (mul_ne_zero hmne hmne)
    rw [div_eq_iff hden]
    ring

/-! ### 7. Trace-Gated Telescoping Certificate C_K²(τ) & Finite Refutability (Theorem 9) -/

/-- Prefix validity gate I_n(V) ∈ {0, 1}: equals 1 iff every step j ≤ n passed verifier V. -/
noncomputable def prefixGate (V : ℕ → Bool) (n : ℕ) : ℝ :=
  if ∀ j ≤ n, V j = true then 1 else 0

/-- Trace-Gated Telescoping Certificate C_K²(V) = 1 + (p - 1) * ∑_{n=0}^{K-1} I_n(V) * aTerm √2 n. -/
noncomputable def traceCertSq (p : ℝ) (V : ℕ → Bool) (K : ℕ) : ℝ :=
  1 + (p - 1) * ∑ n ∈ Finset.range K, prefixGate V n * aTerm (Real.sqrt 2) n

/-- Finite Refutability (Theorem 9(2)): If ANY step n₀ fails (V n₀ = false), then all gates
    at n ≥ n₀ vanish identically and C_K²(V) freezes PERMANENTLY at C_{n₀}²(V) < p! -/
theorem traceCertSq_freezes_on_fault {p : ℝ} (hp : 1 < p) (V : ℕ → Bool) {n₀ : ℕ}
    (hfault : V n₀ = false) (K : ℕ) (hK : n₀ ≤ K) :
    traceCertSq p V K = traceCertSq p V n₀ ∧ traceCertSq p V n₀ < p := by
  have hzero : ∀ n, n₀ ≤ n → prefixGate V n = 0 := by
    intro n hn
    unfold prefixGate
    rw [if_neg]
    intro hall
    have := hall n₀ hn
    rw [hfault] at this
    cases this
  constructor
  · unfold traceCertSq
    congr 2
    symm
    apply Finset.sum_subset (Finset.range_mono hK)
    intro x _ hx
    have hge : n₀ ≤ x := Nat.not_lt.mp (by simpa using hx)
    simp [hzero x hge]
  · unfold traceCertSq
    have hle : (∑ n ∈ Finset.range n₀, prefixGate V n * aTerm (Real.sqrt 2) n) ≤
               (∑ n ∈ Finset.range n₀, aTerm (Real.sqrt 2) n) := by
      apply Finset.sum_le_sum
      intro n _
      have hterm : 0 ≤ aTerm (Real.sqrt 2) n := by
        unfold aTerm
        have : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
        positivity
      unfold prefixGate
      split_ifs <;> linarith
    have hlt : (∑ n ∈ Finset.range n₀, aTerm (Real.sqrt 2) n) < 1 :=
      telescoping_strictly_lt_one (Real.sqrt_pos.mpr (by norm_num)) n₀
    nlinarith

/-! ### 8. Post's Duality Core (Theorem 7) -/

theorem posts_deciding_witness_exists (L : ℕ → Prop)
    (Vpos Vneg : ℕ → ℕ → Bool)
    (hpos : ∀ x, L x ↔ ∃ w, Vpos x w = true)
    (hneg : ∀ x, ¬ L x ↔ ∃ w, Vneg x w = true) :
    ∀ x, ∃ w, Vpos x w = true ∨ Vneg x w = true := by
  intro x
  by_cases hx : L x
  · obtain ⟨w, hw⟩ := (hpos x).mp hx
    exact ⟨w, Or.inl hw⟩
  · obtain ⟨w, hw⟩ := (hneg x).mp hx
    exact ⟨w, Or.inr hw⟩

end CertifiedManifolds

#print axioms CertifiedManifolds.telescoping_partial_sum
#print axioms CertifiedManifolds.telescoping_strictly_lt_one
#print axioms CertifiedManifolds.prime_norm_radius_irrational
#print axioms CertifiedManifolds.sigAdd_identity
#print axioms CertifiedManifolds.sigAdd_inverse
#print axioms CertifiedManifolds.cayleySig_mul
#print axioms CertifiedManifolds.rodriguesUnit_preserves_normSq
#print axioms CertifiedManifolds.fock_gram_real_psd_3
#print axioms CertifiedManifolds.proportional_closure_normSq
#print axioms CertifiedManifolds.traceCertSq_freezes_on_fault
#print axioms CertifiedManifolds.posts_deciding_witness_exists
