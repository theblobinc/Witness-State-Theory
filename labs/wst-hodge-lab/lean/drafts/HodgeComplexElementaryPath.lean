import HodgeFermatNormalTransition

/-! Explicit puncture-preserving continuous paths for elementary complex
coordinate operations. Finite products can run simultaneously. No claim
that an arbitrary invertible matrix has been factored, or that a local
homology generator is preserved. -/
namespace WST.Hodge.ComplexElementaryPath
open WST.Hodge.FermatNormalTransition
open Set Function Topology
noncomputable section

abbrev Vec (n : ℕ) := Fin n → ℂ

variable {n : ℕ}

def rowAdd (i j : Fin n) (c : ℂ) (x : Vec n) : Vec n :=
  fun k => if k=i then x i + c*x j else x k

theorem rowAdd_zero (i j : Fin n) (x : Vec n) : rowAdd i j 0 x = x := by
  funext k
  by_cases hki : k=i
  · subst k
    simp [rowAdd]
  · simp [rowAdd,hki]

theorem rowAdd_inverse {i j : Fin n} (hij : i ≠ j) (c : ℂ) (x : Vec n) :
    rowAdd i j (-c) (rowAdd i j c x) = x := by
  funext k
  by_cases hki : k=i
  · subst k
    simp [rowAdd,Ne.symm hij]
  · simp [rowAdd,hki]

theorem rowAdd_ne_zero {i j : Fin n} (hij : i ≠ j) (c : ℂ) {x : Vec n}
    (hx : x ≠ 0) : rowAdd i j c x ≠ 0 := by
  intro he
  apply hx
  rw [← rowAdd_inverse hij c x, he]
  funext k
  by_cases hki : k=i <;> simp [rowAdd,hki]

def rowAddPath (i j : Fin n) (c : ℂ) (p : ℝ × Vec n) : Vec n :=
  rowAdd i j ((p.1 : ℂ)*c) p.2

theorem rowAddPath_continuous (i j : Fin n) (c : ℂ) :
    Continuous (rowAddPath i j c) := by
  apply continuous_pi
  intro k
  by_cases hki : k=i
  · simp only [rowAddPath,rowAdd,if_pos hki]
    exact ((continuous_apply i).comp continuous_snd).add
      (((Complex.continuous_ofReal.comp continuous_fst).mul continuous_const).mul
        ((continuous_apply j).comp continuous_snd))
  · simp only [rowAddPath,rowAdd,if_neg hki]
    exact (continuous_apply k).comp continuous_snd

theorem rowAddPath_start (i j : Fin n) (c : ℂ) (x : Vec n) :
    rowAddPath i j c (0,x) = x := by simp [rowAddPath,rowAdd_zero]

theorem rowAddPath_finish (i j : Fin n) (c : ℂ) (x : Vec n) :
    rowAddPath i j c (1,x) = rowAdd i j c x := by simp [rowAddPath]

theorem rowAddPath_ne_zero {i j : Fin n} (hij : i ≠ j) (c : ℂ) (t : ℝ)
    {x : Vec n} (hx : x ≠ 0) : rowAddPath i j c (t,x) ≠ 0 :=
  rowAdd_ne_zero hij _ hx

theorem rowAddPath_center (i j : Fin n) (c : ℂ) (t : ℝ) :
    rowAddPath i j c (t,0) = 0 := by
  funext k
  by_cases hki : k=i <;> simp [rowAddPath,rowAdd,hki]

def rowScale (i : Fin n) (c : ℂ) (x : Vec n) : Vec n :=
  fun k => if k=i then c*x i else x k

theorem rowScale_one (i : Fin n) (x : Vec n) : rowScale i 1 x = x := by
  funext k
  by_cases hki : k=i
  · subst k
    simp [rowScale]
  · simp [rowScale,hki]

theorem rowScale_inverse (i : Fin n) {c : ℂ} (hc : c ≠ 0) (x : Vec n) :
    rowScale i c⁻¹ (rowScale i c x) = x := by
  funext k
  by_cases hki : k=i
  · subst k
    simp [rowScale,← mul_assoc, inv_mul_cancel₀ hc]
  · simp [rowScale,hki]

theorem rowScale_ne_zero (i : Fin n) {c : ℂ} (hc : c ≠ 0)
    {x : Vec n} (hx : x ≠ 0) : rowScale i c x ≠ 0 := by
  intro he
  apply hx
  rw [← rowScale_inverse i hc x, he]
  funext k
  by_cases hki : k=i <;> simp [rowScale,hki]

def rowScalePath (i : Fin n) (c : ℂ) (p : ℝ × Vec n) : Vec n :=
  rowScale i (scalarPath c p.1) p.2

theorem rowScalePath_continuous (i : Fin n) (c : ℂ) :
    Continuous (rowScalePath i c) := by
  apply continuous_pi
  intro k
  by_cases hki : k=i
  · simp only [rowScalePath,rowScale,if_pos hki]
    exact ((scalarPath_continuous c).comp continuous_fst).mul ((continuous_apply i).comp continuous_snd)
  · simp only [rowScalePath,rowScale,if_neg hki]
    exact (continuous_apply k).comp continuous_snd

theorem rowScalePath_start (i : Fin n) (c : ℂ) (x : Vec n) :
    rowScalePath i c (0,x) = x := by simp [rowScalePath,scalarPath_start,rowScale_one]

theorem rowScalePath_finish (i : Fin n) {c : ℂ} (hc : c ≠ 0) (x : Vec n) :
    rowScalePath i c (1,x) = rowScale i c x := by simp [rowScalePath,scalarPath_finish hc]

theorem rowScalePath_ne_zero (i : Fin n) (c : ℂ) (t : ℝ)
    {x : Vec n} (hx : x ≠ 0) : rowScalePath i c (t,x) ≠ 0 :=
  rowScale_ne_zero i (scalarPath_ne_zero c t) hx

theorem rowScalePath_center (i : Fin n) (c : ℂ) (t : ℝ) :
    rowScalePath i c (t,0) = 0 := by
  funext k
  by_cases hki : k=i <;> simp [rowScalePath,rowScale,hki]

def rowSwap (i j : Fin n) (x : Vec n) : Vec n :=
  fun k => if k=i then x j else if k=j then x i else x k

theorem rowSwap_factor {i j : Fin n} (hij : i ≠ j) (x : Vec n) :
    rowScale j (-1) (rowAdd i j 1 (rowAdd j i (-1) (rowAdd i j 1 x))) = rowSwap i j x := by
  funext k
  by_cases hki : k=i
  · subst k
    simp [rowScale,rowAdd,rowSwap,hij,Ne.symm hij] <;> ring
  · by_cases hkj : k=j
    · subst k
      simp [rowScale,rowAdd,rowSwap,hij,Ne.symm hij]
    · simp [rowScale,rowAdd,rowSwap,hki,hkj]

def pathProduct (fs : List (ℝ × Vec n → Vec n)) (p : ℝ × Vec n) : Vec n :=
  match fs with
  | [] => p.2
  | f :: rest => f (p.1,pathProduct rest p)

theorem pathProduct_continuous (fs : List (ℝ × Vec n → Vec n))
    (hf : ∀ f ∈ fs, Continuous f) : Continuous (pathProduct fs) := by
  induction fs with
  | nil => exact continuous_snd
  | cons f rest ih =>
    have hf' : Continuous f := hf f (List.mem_cons_self)
    have hr : Continuous (pathProduct rest) := ih (fun g hg => hf g (List.mem_cons_of_mem f hg))
    exact hf'.comp (continuous_fst.prodMk hr)

theorem pathProduct_ne_zero (fs : List (ℝ × Vec n → Vec n))
    (hf : ∀ f ∈ fs, ∀ (t : ℝ) (x : Vec n), x ≠ 0 → f (t,x) ≠ 0)
    (t : ℝ) (x : Vec n) (hx : x ≠ 0) : pathProduct fs (t,x) ≠ 0 := by
  induction fs with
  | nil => exact hx
  | cons f rest ih =>
    exact hf f List.mem_cons_self t _ (ih (fun g hg => hf g (List.mem_cons_of_mem f hg)))

theorem pathProduct_start (fs : List (ℝ × Vec n → Vec n))
    (hf : ∀ f ∈ fs, ∀ x : Vec n, f (0,x) = x) (x : Vec n) : pathProduct fs (0,x) = x := by
  induction fs with
  | nil => rfl
  | cons f rest ih =>
    change f (0,pathProduct rest (0,x)) = x
    rw [ih (fun g hg => hf g (List.mem_cons_of_mem f hg)),hf f List.mem_cons_self]

theorem pathProduct_center (fs : List (ℝ × Vec n → Vec n))
    (hf : ∀ f ∈ fs, ∀ t : ℝ, f (t,0) = 0) (t : ℝ) : pathProduct fs (t,0) = 0 := by
  induction fs with
  | nil => rfl
  | cons f rest ih =>
    change f (t,pathProduct rest (t,0)) = 0
    rw [ih (fun g hg => hf g (List.mem_cons_of_mem f hg)), hf f List.mem_cons_self]

theorem pathProduct_finish (fs : List (ℝ × Vec n → Vec n)) (x : Vec n) :
    pathProduct fs (1,x) = fs.foldr (fun f y => f (1,y)) x := by
  induction fs with
  | nil => rfl
  | cons f rest ih =>
    change f (1,pathProduct rest (1,x)) = f (1,rest.foldr (fun g y => g (1,y)) x)
    rw [ih]

def swapPath (i j : Fin n) : ℝ × Vec n → Vec n :=
  pathProduct [rowScalePath j (-1),rowAddPath i j 1,rowAddPath j i (-1),rowAddPath i j 1]

theorem swapPath_continuous (i j : Fin n) : Continuous (swapPath i j) := by
  apply pathProduct_continuous
  intro f hf
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hf
  rcases hf with rfl|rfl|rfl|rfl
  · exact rowScalePath_continuous _ _
  · exact rowAddPath_continuous _ _ _
  · exact rowAddPath_continuous _ _ _
  · exact rowAddPath_continuous _ _ _

theorem swapPath_start (i j : Fin n) (x : Vec n) : swapPath i j (0,x) = x := by
  apply pathProduct_start
  intro f hf y
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hf
  rcases hf with rfl|rfl|rfl|rfl
  · exact rowScalePath_start _ _ _
  · exact rowAddPath_start _ _ _ _
  · exact rowAddPath_start _ _ _ _
  · exact rowAddPath_start _ _ _ _

theorem swapPath_finish {i j : Fin n} (hij : i ≠ j) (x : Vec n) :
    swapPath i j (1,x) = rowSwap i j x := by
  unfold swapPath
  rw [pathProduct_finish]
  simp only [List.foldr_cons,List.foldr_nil,rowAddPath_finish,rowScalePath_finish j (by norm_num : (-1:ℂ) ≠ 0)]
  exact rowSwap_factor hij x

theorem swapPath_ne_zero {i j : Fin n} (hij : i ≠ j) (t : ℝ) {x : Vec n}
    (hx : x ≠ 0) : swapPath i j (t,x) ≠ 0 := by
  apply pathProduct_ne_zero _ _ t x hx
  intro f hf s y hy
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hf
  rcases hf with rfl|rfl|rfl|rfl
  · exact rowScalePath_ne_zero _ _ _ hy
  · exact rowAddPath_ne_zero hij _ _ hy
  · exact rowAddPath_ne_zero (Ne.symm hij) _ _ hy
  · exact rowAddPath_ne_zero hij _ _ hy

theorem swapPath_center (i j : Fin n) (t : ℝ) : swapPath i j (t,0) = 0 := by
  apply pathProduct_center
  intro f hf t'
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hf
  rcases hf with rfl|rfl|rfl|rfl
  · exact rowScalePath_center _ _ _
  · exact rowAddPath_center _ _ _ _
  · exact rowAddPath_center _ _ _ _
  · exact rowAddPath_center _ _ _ _

#print axioms rowAdd_inverse
#print axioms rowAddPath_start
#print axioms rowAddPath_finish
#print axioms rowAddPath_center
#print axioms rowScalePath_start
#print axioms rowScalePath_finish
#print axioms rowScalePath_center
#print axioms pathProduct_center
#print axioms swapPath_center
#print axioms rowAddPath_continuous
#print axioms rowAddPath_ne_zero
#print axioms rowScale_inverse
#print axioms rowScalePath_continuous
#print axioms rowScalePath_ne_zero
#print axioms rowSwap_factor
#print axioms pathProduct_continuous
#print axioms pathProduct_ne_zero
#print axioms pathProduct_start
#print axioms pathProduct_finish
#print axioms swapPath_continuous
#print axioms swapPath_start
#print axioms swapPath_finish
#print axioms swapPath_ne_zero
end
end WST.Hodge.ComplexElementaryPath
