import HodgeGeneralPrismFaces
import HodgePrismSignedSum

/-! Signed actual prism generators and their alternating face cancellation.
Linear extension and relative descent are separate. -/
namespace WST.Hodge.GeneralPrismGenerator
open CategoryTheory Limits Convexity AlgebraicTopology
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativeSimplexCycle
open WST.Hodge.GeneralPrismAffine WST.Hodge.GeneralPrismFaces
open WST.Hodge.PrismSignedSum
open Finset
noncomputable section

theorem sum_range_of_fin {G : Type*} [AddCommMonoid G] :
    ∀ (m : ℕ) (f : Fin m → G) (g : ℕ → G),
      (∀ i : Fin m, g i.val = f i) →
      (∑ i ∈ range m, g i) = ∑ i : Fin m, f i := by
  intro m
  induction m with
  | zero => intro f g h; simp
  | succ m ih =>
    intro f g h
    rw [sum_range_succ', Fin.sum_univ_succ]
    have hshift : (∑ i ∈ range m, g (i+1)) = ∑ i : Fin m, f i.succ :=
      ih (fun i => f i.succ) (fun i => g (i+1)) (fun i => h i.succ)
    have h0 : g 0 = f 0 := h (0 : Fin (m+1))
    rw [hshift,h0]
    exact add_comm _ _

def extendTwo {a b : ℕ} {G : Type*} [Zero G] (f : Fin a → Fin b → G) (i j : ℕ) : G :=
  if hi : i < a then if hj : j < b then f ⟨i,hi⟩ ⟨j,hj⟩ else 0 else 0

theorem sum_extendTwo {a b : ℕ} {G : Type*} [AddCommMonoid G] (f : Fin a → Fin b → G) :
    (∑ i ∈ range a, ∑ j ∈ range b, extendTwo f i j) =
      ∑ i : Fin a, ∑ j : Fin b, f i j := by
  apply sum_range_of_fin
  intro i
  apply sum_range_of_fin
  intro j
  simp [extendTwo,i.isLt,j.isLt]

theorem signed_shift {G : Type*} [AddCommGroup G] (a b : ℕ) (h : a = b+1) (x : G) :
    (-1 : ℤ)^a • x = -((-1 : ℤ)^b • x) := by
  rw [h,pow_succ,mul_comm,mul_zsmul]
  simp

theorem sign_even (m : ℕ) : (-1 : ℤ)^(m+m) = 1 := by
  rw [← two_mul,pow_mul]
  norm_num

theorem sign_odd (m : ℕ) : (-1 : ℤ)^(m+m+1) = -1 := by
  rw [pow_succ,sign_even]
  norm_num

def prismGen {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) {n : ℕ} (s : SingularSimplex X n) :
    Coeff ⟶ (absC Y).X (n+1) :=
  ∑ k : Fin (n+1), (-1 : ℤ)^k.val • absGen (prismSimplex H s k)

def faceTerm {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) {n : ℕ}
    (s : SingularSimplex X (n+1)) (k : Fin (n+2)) (i : Fin (n+3)) :
    Coeff ⟶ (absC Y).X (n+1) :=
  (-1 : ℤ)^(k.val+i.val) • absGen ((singularSet Y).δ i (prismSimplex H s k))

def sideTerm {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) {n : ℕ}
    (s : SingularSimplex X (n+1)) (i : Fin (n+2)) (k : Fin (n+1)) :
    Coeff ⟶ (absC Y).X (n+1) :=
  (-1 : ℤ)^(i.val+k.val) • absGen (prismSimplex H ((singularSet X).δ i s) k)

theorem actual_signed_faces {X Y : TopCat.{0}} (H : C(Δ 1 × X,Y)) {n : ℕ}
    (s : SingularSimplex X (n+1)) :
    (∑ k : Fin (n+2), ∑ i : Fin (n+3), faceTerm H s k i) +
      (∑ i : Fin (n+2), ∑ k : Fin (n+1), sideTerm H s i k) =
      absGen ((TopCat.toSSet.map (endpoint H time1)).app (Opposite.op (SimplexCategory.mk (n+1))) s) -
      absGen ((TopCat.toSSet.map (endpoint H time0)).app (Opposite.op (SimplexCategory.mk (n+1))) s) := by
  rw [← sum_extendTwo (faceTerm H s), ← sum_extendTwo (sideTerm H s)]
  apply signed_face_cancellation (n+1)
  · simp [extendTwo,faceTerm,prism_top_face]
  · change extendTwo (faceTerm H s) (n+1) (n+2) = _
    simp only [extendTwo,show n+1 < n+2 by omega,dif_pos,show n+2 < n+3 by omega,faceTerm]
    change (-1 : ℤ)^(n+1+(n+1)+1) •
      absGen ((singularSet Y).δ (Fin.last (n+2)) (prismSimplex H s (Fin.last (n+1)))) = _
    rw [sign_odd,prism_bottom_face]
    simp
  · intro k hk
    have hk1 : k+1 < n+2 := by omega
    have hk2 : k+1 < n+3 := by omega
    have hk0 : k < n+2 := by omega
    simp only [extendTwo,hk1,hk2,hk0,dif_pos,faceTerm]
    let K : Fin (n+2) := ⟨k+1,hk1⟩
    have hd := prism_diagonal_face H s K (by dsimp [K]; omega)
    change (-1 : ℤ)^((k+1)+(k+1)) • absGen ((singularSet Y).δ K.castSucc (prismSimplex H s K)) =
      -((-1 : ℤ)^(k+(k+1)) • absGen ((singularSet Y).δ K.castSucc (prismSimplex H s (previousSplit K))))
    rw [hd]
    exact signed_shift _ _ (by omega) _
  · intro k hk i hi
    have hk1 : k < n+2 := by omega
    have hi1 : i < n+3 := by omega
    have hi2 : i < n+2 := by omega
    have hk0 : k-1 < n+1 := by omega
    simp only [extendTwo,hk1,hi1,hi2,hk0,dif_pos,faceTerm,sideTerm]
    let K : Fin (n+2) := ⟨k,hk1⟩
    let I : Fin (n+3) := ⟨i,hi1⟩
    have hki : I.val < K.val := hi
    change (-1 : ℤ)^(k+i) • absGen ((singularSet Y).δ I (prismSimplex H s K)) =
      -((-1 : ℤ)^(i+(k-1)) • absGen (prismSimplex H ((singularSet X).δ (bottomFaceIndex K I hki) s) (bottomSplit K I hki)))
    rw [prism_bottom_side_face H s K I hki]
    exact signed_shift _ _ (by omega) _
  · intro k hk i hi hki
    have hk1 : k < n+2 := by omega
    have hi1 : i < n+3 := by omega
    have hi2 : i-1 < n+2 := by omega
    have hk0 : k < n+1 := by omega
    simp only [extendTwo,hk1,hi1,hi2,hk0,dif_pos,faceTerm,sideTerm]
    let K : Fin (n+2) := ⟨k,hk1⟩
    let I : Fin (n+3) := ⟨i,hi1⟩
    have hh : K.val+1 < I.val := hki
    change (-1 : ℤ)^(k+i) • absGen ((singularSet Y).δ I (prismSimplex H s K)) =
      -((-1 : ℤ)^((i-1)+k) • absGen (prismSimplex H ((singularSet X).δ (topFaceIndex K I hh) s) (topSplit K I hh)))
    rw [prism_top_side_face H s K I hh]
    exact signed_shift _ _ (by omega) _


#print axioms sum_range_of_fin
#print axioms sum_extendTwo
#print axioms actual_signed_faces
end
end WST.Hodge.GeneralPrismGenerator
