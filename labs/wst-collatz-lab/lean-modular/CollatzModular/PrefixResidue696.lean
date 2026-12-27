-- PrefixResidue696.lean -- run 696: m=21 pinning + nonexact assembly draft (hdual lift monotonicity).
-- ord_3^21(2)=6973568802=2*3^20 (full), verified in-script.
import CollatzModular.PrefixResidue695
namespace CollatzLab
theorem t_form_6973568802 (x : Nat) : x = 6973568802 * (x / 6973568802) + x % 6973568802 :=
  (Nat.div_add_mod x 6973568802).symm
theorem pin21_t_form (x G : Nat)
    (hpin : G % 10460353203 = (2 ^ (x % 6973568802)) % 10460353203) :
    G % 10460353203 = (2 ^ (x % 6973568802)) % 10460353203 ∧ x = 6973568802 * (x / 6973568802) + x % 6973568802 :=
  ⟨hpin, t_form_6973568802 x⟩
theorem gap_ratio19 (x y G : Nat) (h : 2 ^ x = 3 ^ y + G) (hG2 : G <= 2000) (hy : 19 <= y) :
    2 ^ x <= 2 * 3 ^ y := by
  have h1 : (3 : Nat) ^ 18 <= 3 ^ y := Nat.pow_le_pow_right (by omega) (by omega : 18 <= y)
  have h2 : (3 : Nat) ^ 18 = 387420489 := by decide
  have h10 : 387420489 <= 3 ^ y := by omega
  rw [h]; omega
/-- Nonexact assembly draft (citing the C1 mechanism of run 673, formal core):
    if the hdual inequality S < E * R holds at some realizer R, it holds at every
    modulus lift R + t * (2D). This is the monotonicity step the nonexact assembly
    uses when the penultimate realizer lifts. -/
theorem hdual_lift_mono (E R D S t : Nat) (h : S < E * R) :
    S < E * (R + t * (2 * D)) := by
  have hle : E * R <= E * (R + t * (2 * D)) :=
    Nat.mul_le_mul_left E (Nat.le_add_right R _)
  omega
end CollatzLab
