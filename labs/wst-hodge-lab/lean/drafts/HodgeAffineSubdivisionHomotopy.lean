import HodgeSingularSubdivisionMap

/-! Recursive finite affine subdivision homotopy. The recurrence is
evaluated on ordered vertex tuples BEFORE applying any singular-chain
evaluation; no cone on an arbitrary singular representative quotient.
The actual affine-generator homotopy equation is proved separately
from extension to the global coproduct homotopy and image/mesh gates. -/

namespace WST.Hodge.AffineSubdivisionHomotopy
open CategoryTheory AlgebraicTopology
open scoped BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.AffineSubdivision WST.Hodge.AffineSubdivisionChainMap
open WST.Hodge.SingularSubdivisionMap
noncomputable section

abbrev Tuple (m n : ℕ) := Fin (n+1) → Δ m
abbrev Evaluator (m n : ℕ) (M : Type*) := Tuple m n → M

/-- Apply an evaluator to the alternating faces of an ordered vertex tuple. -/
def boundaryEval {m n : ℕ} {M : Type*} [AddCommGroup M]
    (F : Evaluator m n M) : Evaluator m (n+1) M :=
  fun v => ∑ j : Fin (n+2), (-1 : ℤ)^j.val • F (deleteVertex v j)

/-- Pull an evaluator back along first-apex coning of vertex tuples. -/
def coneEval {m n : ℕ} {M : Type*} (b : Δ m)
    (F : Evaluator m (n+1) M) : Evaluator m n M :=
  fun v => F (coneVertices b v)

lemma coneEval_sub {m n : ℕ} {M : Type*} [AddCommGroup M]
    (b : Δ m) (F G : Evaluator m (n+1) M) :
    coneEval b (F-G) = coneEval b F - coneEval b G := rfl

lemma boundaryEval_sub {m n : ℕ} {M : Type*} [AddCommGroup M]
    (F G : Evaluator m n M) :
    boundaryEval (F-G) = boundaryEval F - boundaryEval G := by
  funext v
  simp [boundaryEval, zsmul_sub, Finset.sum_sub_distrib]

lemma boundaryEval_zero {m n : ℕ} {M : Type*} [AddCommGroup M] :
    boundaryEval (0 : Evaluator m n M) = 0 := by
  funext v
  simp [boundaryEval]

lemma boundaryEval_squared {m n : ℕ} {M : Type*} [AddCommGroup M]
    (F : Evaluator m n M) (v : Tuple m (n+2)) :
    boundaryEval (boundaryEval F) v = 0 := by
  unfold boundaryEval
  simp_rw [Finset.smul_sum, ← mul_smul]
  exact doubleDelete_sum_zero v F

lemma coneEval_boundary {m n : ℕ} {M : Type*} [AddCommGroup M]
    (b : Δ m) (F : Evaluator m (n+1) M) :
    coneEval b (boundaryEval F) = F - boundaryEval (coneEval b F) := by
  funext w
  exact eval_boundary_cone_succ b w F

lemma evalSubdivision_sub {m n : ℕ} {M : Type*} [AddCommGroup M]
    (v : Tuple m n) (F G : Evaluator m n M) :
    evalSubdivision n v (F-G) = evalSubdivision n v F - evalSubdivision n v G :=
  eval_sub v F G

lemma evalSubdivision_boundary {m n : ℕ} {M : Type*} [AddCommGroup M]
    (v : Tuple m (n+1)) (F : Evaluator m n M) :
    evalSubdivision (n+1) v (boundaryEval F) =
      boundaryEval (fun w => evalSubdivision n w F) v :=
  eval_boundary_subdivision n v F

/-- Recursive finite evaluation of the usual affine cone homotopy:
T_0=0; T_{n+1}(v)=C_{center(v)}(S(v)-v-T_n(∂v)).
The function type of F ensures that all pieces lie in the same
ambient simplex, possibly with repeated vertices. -/
def evalT {m : ℕ} {M : Type*} [AddCommGroup M] :
    (n : ℕ) → Tuple m n → Evaluator m (n+1) M → M
  | 0, _, _ => 0
  | n+1, v, F =>
    evalSubdivision (n+1) v (coneEval (center v) F) -
      coneEval (center v) F v -
      boundaryEval (fun w => evalT n w (coneEval (center v) F)) v

lemma evalT_zero {m : ℕ} {M : Type*} [AddCommGroup M]
    (v : Tuple m 0) (F : Evaluator m 1 M) : evalT 0 v F = 0 := rfl

lemma evalT_succ {m n : ℕ} {M : Type*} [AddCommGroup M]
    (v : Tuple m (n+1)) (F : Evaluator m (n+2) M) :
    evalT (n+1) v F =
      evalSubdivision (n+1) v (coneEval (center v) F) -
        coneEval (center v) F v -
        boundaryEval (fun w => evalT n w (coneEval (center v) F)) v := rfl

theorem evalT_sub {m : ℕ} {M : Type*} [AddCommGroup M] :
    ∀ (n : ℕ) (v : Tuple m n) (F G : Evaluator m (n+1) M),
      evalT n v (F-G) = evalT n v F - evalT n v G := by
  intro n
  induction n with
  | zero =>
    intro v F G
    simp [evalT_zero]
  | succ n ih =>
    intro v F G
    rw [evalT_succ, evalT_succ, evalT_succ, coneEval_sub, evalSubdivision_sub]
    have h : (fun w => evalT n w (coneEval (center v) F - coneEval (center v) G)) =
        (fun w => evalT n w (coneEval (center v) F)) -
          (fun w => evalT n w (coneEval (center v) G)) := by
      funext w
      exact ih w _ _
    rw [h, boundaryEval_sub]
    simp only [Pi.sub_apply]
    abel

/-- A universal additive homomorphism commutes with subdivision evaluation. -/
lemma evalSubdivision_map {m n : ℕ} {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    (v : Tuple m n) (F : Evaluator m n M) (L : M →+ N) :
    L (evalSubdivision n v F) = evalSubdivision n v (L ∘ F) := by
  simp [evalSubdivision, map_sum, map_zsmul, Function.comp_def]

lemma boundaryEval_map {m n : ℕ} {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    (F : Evaluator m n M) (L : M →+ N) (v : Tuple m (n+1)) :
    L (boundaryEval F v) = boundaryEval (L ∘ F) v := by
  simp [boundaryEval, map_sum, map_zsmul, Function.comp_def]

theorem evalT_map {m : ℕ} {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    (L : M →+ N) :
    ∀ (n : ℕ) (v : Tuple m n) (F : Evaluator m (n+1) M),
      L (evalT n v F) = evalT n v (L ∘ F) := by
  intro n
  induction n with
  | zero =>
    intro v F
    simp [evalT_zero]
  | succ n ih =>
    intro v F
    rw [evalT_succ, evalT_succ, map_sub, map_sub, evalSubdivision_map,
      boundaryEval_map]
    have h : L ∘ (fun w => evalT n w (coneEval (center v) F)) =
        (fun w => evalT n w (coneEval (center v) (L ∘ F))) := by
      funext w
      exact ih w _
    rw [h] <;> rfl

/-- The cone boundary gives the desired homotopy expression minus
a single remaining coned boundary expression. -/
lemma evalT_boundary_rec {m n : ℕ} {M : Type*} [AddCommGroup M]
    (v : Tuple m (n+1)) (F : Evaluator m (n+1) M) :
    evalT (n+1) v (boundaryEval F) =
      (evalSubdivision (n+1) v F - F v - boundaryEval (fun w => evalT n w F) v) -
      (evalSubdivision (n+1) v (boundaryEval (coneEval (center v) F)) -
        boundaryEval (coneEval (center v) F) v -
        boundaryEval (fun w => evalT n w
          (boundaryEval (coneEval (center v) F))) v) := by
  rw [evalT_succ, coneEval_boundary, evalSubdivision_sub]
  have h : (fun w => evalT n w (F - boundaryEval (coneEval (center v) F))) =
      (fun w => evalT n w F) -
        (fun w => evalT n w (boundaryEval (coneEval (center v) F))) := by
    funext w
    exact evalT_sub n w _ _
  rw [h, boundaryEval_sub]
  simp only [Pi.sub_apply]
  abel

/-- Universal all-degree homotopy in positive degrees for the actual
recursive finite affine evaluation. The induction's coned remainder
vanishes by the all-degree subdivision boundary, then ∂²=0 before
evaluation. -/
theorem evalT_boundary_succ {m : ℕ} {M : Type*} [AddCommGroup M] :
    ∀ (n : ℕ) (v : Tuple m (n+1)) (F : Evaluator m (n+1) M),
      evalT (n+1) v (boundaryEval F) =
        evalSubdivision (n+1) v F - F v - boundaryEval (fun w => evalT n w F) v := by
  intro n
  induction n with
  | zero =>
    intro v F
    rw [evalT_boundary_rec, evalSubdivision_boundary]
    simp only [eval_zero, evalT_zero]
    simp [boundaryEval]
  | succ n ih =>
    intro v F
    rw [evalT_boundary_rec, evalSubdivision_boundary]
    let G := coneEval (center v) F
    have h : (fun w => evalT (n+1) w (boundaryEval G)) =
        (fun w => evalSubdivision (n+1) w G) - G -
          boundaryEval (fun u => evalT n u G) := by
      funext w
      exact ih w G
    change _ - (boundaryEval (fun w => evalSubdivision (n+1) w G) v -
      boundaryEval G v - boundaryEval (fun w => evalT (n+1) w (boundaryEval G)) v) = _
    rw [h, boundaryEval_sub, boundaryEval_sub]
    simp only [Pi.sub_apply]
    rw [boundaryEval_squared]
    abel

/-- Actual singular affine-cone homotopy evaluation. -/
def affineHomotopy {m : ℕ} {X : TopCat} (σ : C(Δ m, X))
    (n : ℕ) (v : Tuple m n) : Coeff ⟶ Ch X (n+1) :=
  evalT n v (fun w => gen (realizeSingular σ w))

lemma affineHomotopy_zero {m : ℕ} {X : TopCat} (σ : C(Δ m, X)) (v : Tuple m 0) :
    affineHomotopy σ 0 v = 0 := rfl

/-- Actual singular generator homotopy equation in every positive
dimension, before the canonical global linear extension. -/
theorem affineHomotopy_boundary {m n : ℕ} {X : TopCat}
    (σ : C(Δ m, X)) (v : Tuple m (n+1)) :
    affineHomotopy σ (n+1) v ≫ (chains X).d (n+2) (n+1) =
      subdividedChain σ (n+1) v - gen (realizeSingular σ v) -
        ∑ j : Fin (n+2), (-1 : ℤ)^j.val • affineHomotopy σ n (deleteVertex v j) := by
  let L : (Coeff ⟶ Ch X (n+2)) →+ (Coeff ⟶ Ch X (n+1)) :=
    { toFun := fun f => f ≫ (chains X).d (n+2) (n+1)
      map_zero' := by simp
      map_add' := by simp [Preadditive.add_comp] }
  change L (evalT (n+1) v (fun w => gen (realizeSingular σ w))) = _
  rw [evalT_map]
  have h : L ∘ (fun w : Tuple m (n+2) => gen (realizeSingular σ w)) =
      boundaryEval (fun w : Tuple m (n+1) => gen (realizeSingular σ w)) := by
    funext w
    change gen (realizeSingular σ w) ≫ (chains X).d (n+2) (n+1) = _
    unfold gen boundaryEval
    rw [SSet.ιChainComplex_d]
    simp only [actual_affine_face]
  rw [h, evalT_boundary_succ] <;> rfl

#print axioms coneEval_sub
#print axioms boundaryEval_sub
#print axioms boundaryEval_squared
#print axioms coneEval_boundary
#print axioms evalT
#print axioms evalT_zero
#print axioms evalT_succ
#print axioms evalT_sub
#print axioms evalSubdivision_map
#print axioms boundaryEval_map
#print axioms evalT_map
#print axioms evalT_boundary_rec
#print axioms evalT_boundary_succ
#print axioms affineHomotopy_zero
#print axioms affineHomotopy_boundary

end
end WST.Hodge.AffineSubdivisionHomotopy
