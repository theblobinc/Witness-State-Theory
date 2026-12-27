def Dcmp (s B t A : Nat) : Prop := 3 ^ s * 2 ^ B < 3 ^ t * 2 ^ A
theorem dcmp_asymm (s B t A : Nat) (h : Dcmp s B t A) : ¬ Dcmp t A s B :=
  fun h2 => Nat.lt_irrefl _ (Nat.lt_trans h2 h)
theorem dcmp_trichotomy (s B t A : Nat) :
    Dcmp s B t A ∨ 3 ^ s * 2 ^ B = 3 ^ t * 2 ^ A ∨ Dcmp t A s B := by
  unfold Dcmp
  omega
theorem dcmp_le_iff_not_rev (s B t A : Nat) :
    3 ^ t * 2 ^ A ≤ 3 ^ s * 2 ^ B ↔ ¬ Dcmp s B t A := by
  unfold Dcmp
  omega
theorem exists_window_argmax (f : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ ∀ i, i < t → f i ≤ f p := by
  induction t with
  | zero => exact False.elim (Nat.lt_irrefl 0 ht)
  | succ n ih =>
    cases n with
    | zero =>
      refine ⟨0, by omega, ?_⟩
      intro i hi
      have hi0 : i = 0 := by omega
      rw [hi0]
      exact Nat.le_refl _
    | succ m =>
      obtain ⟨p, hp, hm⟩ := ih (by omega)
      cases Nat.le_total (f (Nat.succ m)) (f p) with
      | inl hle =>
        refine ⟨p, by omega, ?_⟩
        intro i hi
        cases Nat.lt_or_ge i (Nat.succ m) with
        | inl hlt => exact hm i hlt
        | inr hge =>
          have hi2 : i = Nat.succ m := by omega
          rw [hi2]
          exact hle
      | inr hge =>
        refine ⟨Nat.succ m, by omega, ?_⟩
        intro i hi
        cases Nat.lt_or_ge i (Nat.succ m) with
        | inl hlt => exact Nat.le_trans (hm i hlt) hge
        | inr hge2 =>
          have hi2 : i = Nat.succ m := by omega
          rw [hi2]
          exact Nat.le_refl _

theorem exists_dcurve_argmax (s B : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ ∀ i, i < t → ¬ Dcmp (s p) (B p) (s i) (B i) := by
  obtain ⟨p, hp, hm⟩ := exists_window_argmax (fun i => 3 ^ s i * 2 ^ B i) t ht
  refine ⟨p, hp, ?_⟩
  intro i hi hlt
  have hle := hm i hi
  unfold Dcmp at hlt
  omega
theorem dcurve_argmax_spec (s B : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ ∀ i, i < t →
      Dcmp (s i) (B i) (s p) (B p) ∨ 3 ^ s i * 2 ^ B i = 3 ^ s p * 2 ^ B p := by
  obtain ⟨p, hp, hmax⟩ := exists_dcurve_argmax s B t ht
  refine ⟨p, hp, ?_⟩
  intro i hi
  have hnot := hmax i hi
  rcases dcmp_trichotomy (s i) (B i) (s p) (B p) with h | h | h
  · exact Or.inl h
  · exact Or.inr h
  · exact absurd h hnot

#print axioms exists_dcurve_argmax
#print axioms dcurve_argmax_spec
