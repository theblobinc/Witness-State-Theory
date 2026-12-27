def Dcmp (s B t A : Nat) : Prop := 3 ^ s * 2 ^ B < 3 ^ t * 2 ^ A
theorem dcmp_trans (s B t A u C : Nat) (h1 : Dcmp s B t A) (h2 : Dcmp t A u C) :
    Dcmp s B u C := by
  exact Nat.lt_trans h1 h2
theorem dcmp_not_self (s B : Nat) : ¬ Dcmp s B s B := fun h => (Nat.lt_irrefl _) h
theorem dcmp_scale_pow3 (s B t A r : Nat) (h : Dcmp s B t A) :
    Dcmp (s + r) B (t + r) A := by
  unfold Dcmp at h ⊢
  rw [Nat.pow_add, Nat.pow_add, Nat.mul_right_comm (3 ^ s) (3 ^ r) (2 ^ B), Nat.mul_right_comm (3 ^ t) (3 ^ r) (2 ^ A)]
  have hpos : 0 < 3 ^ r := Nat.pow_pos (by decide)
  exact (Nat.mul_lt_mul_right hpos).mpr h
theorem dcmp_scale_pow2 (s B t A C : Nat) (h : Dcmp s B t A) :
    Dcmp s (B + C) t (A + C) := by
  unfold Dcmp at h ⊢
  rw [Nat.pow_add, Nat.pow_add, ← Nat.mul_assoc (3 ^ s) (2 ^ B) (2 ^ C), ← Nat.mul_assoc (3 ^ t) (2 ^ A) (2 ^ C)]
  have hpos : 0 < 2 ^ C := Nat.pow_pos (by decide)
  exact (Nat.mul_lt_mul_right hpos).mpr h
theorem dcmp_scale (s B t A r C : Nat) (h : Dcmp s B t A) :
    Dcmp (s + r) (B + C) (t + r) (A + C) :=
  dcmp_scale_pow2 _ _ _ _ _ (dcmp_scale_pow3 _ _ _ _ _ h)

#print axioms dcmp_scale
