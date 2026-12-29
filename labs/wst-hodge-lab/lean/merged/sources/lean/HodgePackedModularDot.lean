import HodgePackedBitLaws

/-! Modular dot products without Mathlib. Natural representatives are
sufficient for the fields of order 2 and 3. -/
namespace WST.Hodge.PackedModularDot
open WST.Hodge.PackedAtom WST.Hodge.PackedBitLaws

def dot {n : Nat} (r : Row n) (x : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k+1 => dot r x k + coeff r k * x k

theorem add_congr (p a b c d : Nat) (h : a%p=b%p) (g : c%p=d%p) :
    (a+c)%p=(b+d)%p := by
  rw [Nat.add_mod a c p, Nat.add_mod b d p, h,g]

theorem mul_congr (p a b c d : Nat) (h : a%p=b%p) (g : c%p=d%p) :
    (a*c)%p=(b*d)%p := by
  rw [Nat.mul_mod a c p, Nat.mul_mod b d p, h,g]

theorem dot_plus_mod {n p : Nat} (hp : p=2 ∨ p=3) (a b : Row n)
    (ha : Valid p a) (hb : Valid p b) (x : Nat → Nat) (k : Nat) (hk : k≤n) :
    dot (plus p a b) x k % p = (dot a x k + dot b x k) % p := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hi : k<n := by omega
    have hh := plus_mod hp a b ha hb ⟨k,hi⟩
    have hh' : coeff (plus p a b) k % p = (coeff a k+coeff b k)%p := by
      rw [hh,Nat.mod_mod]
    simp only [dot]
    calc
      _ = ((dot a x k+dot b x k)+(coeff a k+coeff b k)*x k)%p :=
        add_congr p _ _ _ _ (ih (by omega)) (mul_congr p _ _ _ _ hh' rfl)
      _ = _ := by rw [Nat.add_mul]; congr 1; omega

theorem dot_scale_mod {n p : Nat} (hp : p=2 ∨ p=3) (a : Row n)
    (ha : Valid p a) (c : Nat) (hc : c<p) (x : Nat → Nat) (k : Nat) (hk : k≤n) :
    dot (scale c a) x k % p = (c * dot a x k) % p := by
  induction k with
  | zero => simp [dot]
  | succ k ih =>
    have hi : k<n := by omega
    have hh := scale_mod hp a ha c hc ⟨k,hi⟩
    have hh' : coeff (scale c a) k % p = (c*coeff a k)%p := by
      rw [hh,Nat.mod_mod]
    simp only [dot]
    calc
      _ = (c*dot a x k + (c*coeff a k)*x k)%p :=
        add_congr p _ _ _ _ (ih (by omega)) (mul_congr p _ _ _ _ hh' rfl)
      _ = _ := by rw [Nat.mul_add,Nat.mul_assoc]

theorem pivot_square_mod {p v : Nat} (hp : p=2 ∨ p=3) (hv : 0<v) (hl : v<p) :
    (v*v)%p=1%p := by
  have casesV : v=1 ∨ v=2 := by omega
  rcases casesV with rfl | rfl <;> rcases hp with rfl | rfl <;> (first | omega | decide)

theorem pivot_cancel_zero {p v t : Nat} (hp : p=2 ∨ p=3) (hv : 0<v) (hl : v<p)
    (h : (v*t)%p=0) : t%p=0 := by
  have hp0 : 0<p := by omega
  calc
    t%p = (1*t)%p := by simp
    _ = ((v*v)*t)%p := mul_congr p _ _ _ _ (pivot_square_mod hp hv hl).symm rfl
    _ = (v*(v*t))%p := by rw [Nat.mul_assoc]
    _ = (v*0)%p := mul_congr p _ _ _ _ rfl (by simpa using h)
    _ = 0 := by simp

#print axioms add_congr
#print axioms mul_congr
#print axioms dot_plus_mod
#print axioms dot_scale_mod
#print axioms pivot_square_mod
#print axioms pivot_cancel_zero
end WST.Hodge.PackedModularDot
