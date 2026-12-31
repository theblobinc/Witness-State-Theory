import OMAReductions.R_wp_hodge_conjecture_R1_H3_R1_H2_R1_H3_R1_H1_R1
import Mathlib

-- Proof of step wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H2

/-!
# Eventual mod-`(p+1)` integer liftings separating `v` from a finite kernel set

Proves `OMA.R_wp_hodge_conjecture_R1_H3_R1_H2_R1_H3_R1_H1_R1.H2` unconditionally.
Let `S` be the union of the supports of `v` and of the finitely many `t ∈ E`, and clear
the denominators of `f (single z 1)` on `S` by `D`, giving integers `c z = D · f (single z 1)`
(and `c z = 0` off `S`). Take `g z := c z mod (p+1)`. Then every `t ∈ E` is killed by the
lift `b = c` (since `∑ t z c z = D · f t = 0`), while any lift for `v` would force
`(p+1) ∣ K := M · D · f v ≠ 0` (after clearing the denominators of `v` by `M`),
impossible once `p ≥ |K|`.
-/

open scoped BigOperators Classical

theorem OMA.solution : OMA.R_wp_hodge_conjecture_R1_H3_R1_H2_R1_H3_R1_H1_R1.H2 := by
  intro Z v E hE f hfv hfE
  let S : Finset Z := v.support ∪ hE.toFinset.biUnion (fun t => t.support)
  let q : Z → ℚ := fun z => f (Finsupp.single z 1)
  let D : ℕ := ∏ z ∈ S, (q z).den
  have hDpos : 0 < D := Finset.prod_pos fun z _ => (q z).den_pos
  let c : Z → ℤ := fun z => if z ∈ S then ((D / (q z).den : ℕ) : ℤ) * (q z).num else 0
  have hc : ∀ z ∈ S, (c z : ℚ) = D * q z := by
    intro z hz
    have hdvd : (q z).den ∣ D := Finset.dvd_prod_of_mem _ hz
    have hden : ((q z).den : ℚ) ≠ 0 := by exact_mod_cast (q z).den_nz
    simp only [c, if_pos hz]
    rw [Int.cast_mul, Int.cast_natCast, Nat.cast_div hdvd hden]
    calc (D : ℚ) / (q z).den * (q z).num = D * ((q z).num / (q z).den) := by ring
      _ = D * q z := by rw [Rat.num_div_den]
  have hc0 : ∀ z, q z = 0 → c z = 0 := by
    intro z hz
    simp only [c]
    split_ifs <;> simp [hz]
  have hlin : ∀ t : Z →₀ ℚ, f t = ∑ z ∈ t.support, t z * q z := by
    intro t
    conv_lhs => rw [← Finsupp.sum_single t]
    rw [Finsupp.sum, map_sum]
    refine Finset.sum_congr rfl fun z _ => ?_
    rw [← Finsupp.smul_single_one z (t z), map_smul, smul_eq_mul]
  have hS_E : ∀ t ∈ E, t.support ⊆ S := fun t ht z hz =>
    Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨t, hE.mem_toFinset.mpr ht, hz⟩)
  have hS_v : v.support ⊆ S := Finset.subset_union_left
  -- clear the denominators of `v`
  let M : ℕ := ∏ z ∈ v.support, (v z).den
  have hMpos : 0 < M := Finset.prod_pos fun z _ => (v z).den_pos
  let wv : Z → ℤ := fun z => ((M / (v z).den : ℕ) : ℤ) * (v z).num
  have hw : ∀ z ∈ v.support, (wv z : ℚ) = M * v z := by
    intro z hz
    have hdvd : (v z).den ∣ M := Finset.dvd_prod_of_mem _ hz
    have hden : ((v z).den : ℚ) ≠ 0 := by exact_mod_cast (v z).den_nz
    simp only [wv]
    rw [Int.cast_mul, Int.cast_natCast, Nat.cast_div hdvd hden]
    calc (M : ℚ) / (v z).den * (v z).num = M * ((v z).num / (v z).den) := by ring
      _ = M * v z := by rw [Rat.num_div_den]
  let K : ℤ := ∑ z ∈ v.support, wv z * c z
  have hK : (K : ℚ) = M * D * f v := by
    simp only [K]
    push_cast
    rw [hlin v, Finset.mul_sum]
    refine Finset.sum_congr rfl fun z hz => ?_
    rw [hw z hz, hc z (hS_v hz)]
    ring
  have hKne : K ≠ 0 := by
    intro h
    have hM : (M : ℚ) ≠ 0 := by exact_mod_cast hMpos.ne'
    have hD : (D : ℚ) ≠ 0 := by exact_mod_cast hDpos.ne'
    have h0 := hK
    rw [h, Int.cast_zero] at h0
    exact (mul_ne_zero (mul_ne_zero hM hD) hfv) h0.symm
  rw [Filter.eventually_atTop]
  refine ⟨K.natAbs, fun p hp => ?_⟩
  let g : Z → Fin (p + 1) := fun z => ⟨((c z : ZMod (p + 1))).val, ZMod.val_lt _⟩
  have hgdvd : ∀ z, ((p + 1 : ℕ) : ℤ) ∣ c z - ((g z).val : ℤ) := by
    intro z
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
    simp [g]
  refine ⟨g, ?_⟩
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · -- no admissible lift kills `v`
    rintro ⟨b, hb, hsum⟩
    have hint : (∑ z ∈ v.support, wv z * b z : ℤ) = 0 := by
      have h1 : ((∑ z ∈ v.support, wv z * b z : ℤ) : ℚ) =
          M * ∑ z ∈ v.support, v z * (b z : ℚ) := by
        push_cast
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun z hz => ?_
        rw [hw z hz]
        ring
      rw [hsum, mul_zero] at h1
      exact_mod_cast h1
    have hdiv : ((p + 1 : ℕ) : ℤ) ∣ K := by
      have h1 : ((p + 1 : ℕ) : ℤ) ∣ ∑ z ∈ v.support, wv z * (c z - b z) := by
        refine Finset.dvd_sum fun z _ => Dvd.dvd.mul_left ?_ _
        have h2 := dvd_sub (hgdvd z) (hb z)
        rwa [sub_sub_sub_cancel_right] at h2
      have h3 : ∑ z ∈ v.support, wv z * (c z - b z) = K := by
        simp only [K, mul_sub, Finset.sum_sub_distrib, hint, sub_zero]
      rwa [h3] at h1
    have habs : |K| < ((p + 1 : ℕ) : ℤ) := by
      have h1 : (K.natAbs : ℤ) ≤ (p : ℤ) := by exact_mod_cast hp
      calc |K| = (K.natAbs : ℤ) := Int.abs_eq_natAbs K
        _ < ((p + 1 : ℕ) : ℤ) := by push_cast; linarith
    exact hKne (Int.eq_zero_of_abs_lt_dvd hdiv habs)
  · -- every `t ∈ E` is killed by the lift `b = c`
    intro t ht
    refine ⟨c, hgdvd, ?_⟩
    have h1 : ∑ z ∈ t.support, t z * (c z : ℚ) = D * f t := by
      rw [hlin t, Finset.mul_sum]
      refine Finset.sum_congr rfl fun z hz => ?_
      rw [hc z (hS_E t ht hz)]
      ring
    rw [h1, hfE t ht, mul_zero]
  · -- `g` is supported where `f (single z 1) ≠ 0`
    intro z hz hfz
    apply hz
    have h0 : c z = 0 := hc0 z hfz
    simp [g, h0]
