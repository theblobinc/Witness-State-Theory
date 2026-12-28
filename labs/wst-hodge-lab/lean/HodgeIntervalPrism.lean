import HodgeRelativeIntervalConnecting
import Mathlib.Tactic.Abel

/-! Actual low-degree prism for the convex real standard interval.
The two triangles are literal continuous maps of the real simplex into
the interval, even for arbitrary nonaffine singular edges. This proves
the required ambient degree-one chain exactness, not general homotopy
invariance or higher-dimensional local orientation. -/
namespace WST.Hodge.IntervalPrism
open CategoryTheory Limits AlgebraicTopology Convexity
open scoped Simplicial BigOperators
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativeSimplexCycle
open WST.Hodge.IntervalBoundary WST.Hodge.RelativeIntervalConnecting
noncomputable section

abbrev v0 : Δ 1 := StdSimplex.single 0
abbrev v1 : Δ 1 := StdSimplex.single 1
def two (x y : Δ 1) : Fin 2 → Δ 1 := Fin.cons x (fun _ => y)
def three (x y z : Δ 1) : Fin 3 → Δ 1 := Fin.cons x (two y z)

theorem two_same (x : Δ 1) : two x x = fun _ => x := by
  funext i
  rcases finTwo_cases i with rfl|rfl <;> rfl

theorem affine_const_two (x : Δ 1) (w : Δ 1) :
    affineMap (two x x) w = x := by
  rw [two_same]
  change iConvexComb w (fun _ => x) = x
  exact iConvexComb_const w x

theorem affine_id_two (w : Δ 1) : affineMap (two v0 v1) w = w := by
  apply StdSimplex.ext
  ext j
  change (iConvexComb w (two v0 v1)).weights j = w.weights j
  rw [affine_coord,Fin.sum_univ_two]
  rcases finTwo_cases j with rfl|rfl <;> simp [two,v0,v1]

def homotopy (σ : C(Δ 1,Δ 1)) : C(Δ 1 × Δ 1,Δ 1) where
  toFun p := iConvexComb p.1 (two (σ p.2) v0)
  continuous_toFun := by
    rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin 2)).continuous_iff]
    unfold Function.comp
    refine continuous_pi (fun j => ?_)
    simp only [affine_coord,two]
    fun_prop

theorem homotopy_bottom (σ : C(Δ 1,Δ 1)) (w : Δ 1) :
    homotopy σ (v0,w) = σ w := by
  change iConvexComb v0 (two (σ w) v0) = σ w
  simp [v0,two]

theorem homotopy_top (σ : C(Δ 1,Δ 1)) (w : Δ 1) :
    homotopy σ (v1,w) = v0 := by
  change iConvexComb v1 (two (σ w) v0) = v0
  simp [v1,two]

def prismRep {n : ℕ} (σ : C(Δ 1,Δ 1)) (ts xs : Fin (n+1) → Δ 1) : C(Δ n,Δ 1) :=
  (homotopy σ).comp ⟨fun w => (affineMap ts w,affineMap xs w),
    (affineMap ts).continuous.prodMk (affineMap xs).continuous⟩

theorem prismRep_face {n : ℕ} (σ : C(Δ 1,Δ 1)) (ts xs : Fin (n+2) → Δ 1)
    (j : Fin (n+2)) :
    (prismRep σ ts xs).comp (faceEmbedding j) =
      prismRep σ (deleteVertex ts j) (deleteVertex xs j) := by
  ext w : 1
  change homotopy σ (affineMap ts (faceEmbedding j w),affineMap xs (faceEmbedding j w)) =
    homotopy σ (affineMap (deleteVertex ts j) w,affineMap (deleteVertex xs j) w)
  exact congrArg (homotopy σ) (Prod.ext
    (congrArg (fun f : C(Δ n,Δ 1) => f w) (affine_face ts j))
    (congrArg (fun f : C(Δ n,Δ 1) => f w) (affine_face xs j)))

def rep {n : ℕ} (s : SingularSimplex T n) : C(Δ n,Δ 1) :=
  TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n)) s
def ofRep {n : ℕ} (σ : C(Δ n,Δ 1)) : SingularSimplex T n :=
  (TopCat.toSSetObjEquiv T (Opposite.op (SimplexCategory.mk n))).symm σ

theorem rep_ofRep {n : ℕ} (σ : C(Δ n,Δ 1)) : rep (ofRep σ) = σ :=
  Equiv.apply_symm_apply _ _
theorem ofRep_rep {n : ℕ} (s : SingularSimplex T n) : ofRep (rep s) = s :=
  Equiv.symm_apply_apply _ _

def prism {n : ℕ} (σ : C(Δ 1,Δ 1)) (ts xs : Fin (n+1) → Δ 1) : SingularSimplex T n :=
  ofRep (prismRep σ ts xs)

theorem prism_face {n : ℕ} (σ : C(Δ 1,Δ 1)) (ts xs : Fin (n+2) → Δ 1) (j : Fin (n+2)) :
    (singularSet T).δ j (prism σ ts xs) =
      prism σ (deleteVertex ts j) (deleteVertex xs j) := by
  rw [← representativeFace_eq_delta]
  change ofRep ((rep (ofRep (prismRep σ ts xs))).comp (faceEmbedding j)) = _
  rw [rep_ofRep,prismRep_face]
  rfl

theorem delete_three0 (x y z : Δ 1) : deleteVertex (three x y z) 0 = two y z := by
  funext i
  rcases finTwo_cases i with rfl|rfl <;> rfl
theorem delete_three1 (x y z : Δ 1) : deleteVertex (three x y z) 1 = two x z := by
  funext i
  rcases finTwo_cases i with rfl|rfl <;> rfl
theorem delete_three2 (x y z : Δ 1) : deleteVertex (three x y z) 2 = two x y := by
  funext i
  rcases finTwo_cases i with rfl|rfl <;> rfl

def constS (n : ℕ) : SingularSimplex T n := ofRep (ContinuousMap.const _ v0)
def vertical (s : SingularSimplex T 0) : SingularSimplex T 1 :=
  ofRep (affineMap (two (rep s (StdSimplex.single 0)) v0))

theorem edge_face_vertex (s : SingularSimplex T 1) (j : Fin 2) :
    rep ((singularSet T).δ j s) (StdSimplex.single 0) =
      rep s (StdSimplex.single (j.succAbove (0 : Fin 1))) := by
  rw [← representativeFace_eq_delta]
  change rep (ofRep ((rep s).comp (faceEmbedding j))) (StdSimplex.single 0) = _
  rw [rep_ofRep]
  change rep s ((StdSimplex.single (R := ℝ) (0 : Fin 1)).map j.succAbove) = _
  rw [StdSimplex.map_single]

theorem prism_top (σ : C(Δ 1,Δ 1)) :
    prism σ (two v1 v1) (two v0 v1) = constS 1 := by
  unfold prism constS
  congr 1
  ext w : 1
  change homotopy σ (affineMap (two v1 v1) w,affineMap (two v0 v1) w) = v0
  rw [affine_const_two, homotopy_top]

theorem prism_bottom (s : SingularSimplex T 1) :
    prism (rep s) (two v0 v0) (two v0 v1) = s := by
  calc
    prism (rep s) (two v0 v0) (two v0 v1) = ofRep (rep s) := ?_
    _ = s := ofRep_rep s
  unfold prism
  congr 1
  ext w : 1
  change homotopy (rep s) (affineMap (two v0 v0) w,affineMap (two v0 v1) w) = rep s w
  rw [affine_const_two,affine_id_two,homotopy_bottom]

theorem prism_vertical (s : SingularSimplex T 1) (j : Fin 2) :
    prism (rep s) (two v0 v1)
      (two (StdSimplex.single (j.succAbove (0 : Fin 1)))
           (StdSimplex.single (j.succAbove (0 : Fin 1)))) =
      vertical ((singularSet T).δ j s) := by
  unfold prism vertical
  rw [edge_face_vertex]
  congr 1
  ext w : 1
  change homotopy (rep s) (affineMap (two v0 v1) w,affineMap (two _ _) w) = _
  rw [affine_id_two,affine_const_two]
  rfl

def triA (s : SingularSimplex T 1) : SingularSimplex T 2 :=
  prism (rep s) (three v0 v1 v1) (three v0 v0 v1)
def triB (s : SingularSimplex T 1) : SingularSimplex T 2 :=
  prism (rep s) (three v0 v0 v1) (three v0 v1 v1)

theorem triA_face0 (s : SingularSimplex T 1) : (singularSet T).δ 0 (triA s) = constS 1 := by
  simp only [triA,prism_face,delete_three0,prism_top]
theorem triA_face1 (s : SingularSimplex T 1) :
    (singularSet T).δ 1 (triA s) = (singularSet T).δ 1 (triB s) := by
  simp only [triA,triB,prism_face,delete_three1]
theorem triA_face2 (s : SingularSimplex T 1) :
    (singularSet T).δ 2 (triA s) = vertical ((singularSet T).δ 1 s) := by
  simp only [triA,prism_face,delete_three2]
  exact prism_vertical s 1
theorem triB_face0 (s : SingularSimplex T 1) :
    (singularSet T).δ 0 (triB s) = vertical ((singularSet T).δ 0 s) := by
  simp only [triB,prism_face,delete_three0]
  exact prism_vertical s 0
theorem triB_face2 (s : SingularSimplex T 1) : (singularSet T).δ 2 (triB s) = s := by
  simp only [triB,prism_face,delete_three2,prism_bottom]

theorem constant_face (n : ℕ) (j : Fin (n+2)) :
    (singularSet T).δ j (constS (n+1)) = constS n := by
  rw [← representativeFace_eq_delta]
  change ofRep ((rep (ofRep (ContinuousMap.const _ v0))).comp (faceEmbedding j)) = _
  rw [rep_ofRep]
  rfl

def prism1 : (absC T).X 1 ⟶ (absC T).X 2 :=
  Sigma.desc (fun s : SingularSimplex T 1 => absGen (triA s) - absGen (triB s))
def prism0 : (absC T).X 0 ⟶ (absC T).X 1 :=
  Sigma.desc (fun s : SingularSimplex T 0 => absGen (vertical s))
def top1 : (absC T).X 1 ⟶ (absC T).X 1 :=
  Sigma.desc (fun _ : SingularSimplex T 1 => absGen (constS 1))
def top2 : (absC T).X 1 ⟶ (absC T).X 2 :=
  Sigma.desc (fun _ : SingularSimplex T 1 => absGen (constS 2))

theorem absGen_desc {n : ℕ} {M : ModuleCat ℤ} (g : SingularSimplex T n → (Coeff ⟶ M))
    (s : SingularSimplex T n) :
    absGen s ≫ (Sigma.desc g : (absC T).X n ⟶ M) = g s := by
  change (singularSet T).ιChainComplex s ≫ Sigma.desc g = g s
  rw [SSet.ιChainComplex,Sigma.ι_comp_desc]

theorem prism_chain_identity :
    prism1 ≫ (absC T).d 2 1 + (absC T).d 1 0 ≫ prism0 = top1 - 𝟙 _ := by
  apply SSet.chainComplex_hom_ext
  intro s
  change absGen s ≫ (prism1 ≫ (absC T).d 2 1 + (absC T).d 1 0 ≫ prism0) =
    absGen s ≫ (top1 - 𝟙 _)
  have hP1 : absGen s ≫ prism1 = absGen (triA s) - absGen (triB s) :=
    absGen_desc (fun q : SingularSimplex T 1 => absGen (triA q) - absGen (triB q)) s
  have hP0 (q : SingularSimplex T 0) : absGen q ≫ prism0 = absGen (vertical q) :=
    absGen_desc (fun q : SingularSimplex T 0 => absGen (vertical q)) q
  have hTop : absGen s ≫ top1 = absGen (constS 1) :=
    absGen_desc (fun _ : SingularSimplex T 1 => absGen (constS 1)) s
  have hD : absGen s ≫ (absC T).d 1 0 =
      absGen ((singularSet T).δ 0 s) - absGen ((singularSet T).δ 1 s) := by
    rw [absGen_boundary,Fin.sum_univ_two]
    simp [sub_eq_add_neg]
  have hA : absGen (triA s) ≫ (absC T).d 2 1 =
      absGen (constS 1) - absGen ((singularSet T).δ 1 (triB s)) +
        absGen (vertical ((singularSet T).δ 1 s)) := by
    rw [absGen_boundary,Fin.sum_univ_three]
    simp [triA_face0,triA_face1,triA_face2,sub_eq_add_neg]
  have hB : absGen (triB s) ≫ (absC T).d 2 1 =
      absGen (vertical ((singularSet T).δ 0 s)) -
        absGen ((singularSet T).δ 1 (triB s)) + absGen s := by
    rw [absGen_boundary,Fin.sum_univ_three]
    simp [triB_face0,triB_face2,sub_eq_add_neg]
  calc
    _ = (absGen s ≫ prism1) ≫ (absC T).d 2 1 +
        (absGen s ≫ (absC T).d 1 0) ≫ prism0 := by
          simp only [Preadditive.comp_add,Category.assoc]
    _ = absGen (constS 1) - absGen s := by
          rw [hP1,hD,Preadditive.sub_comp,hA,hB,Preadditive.sub_comp,hP0,hP0]
          abel
    _ = _ := by rw [Preadditive.comp_sub,hTop,Category.comp_id]


theorem top_chain_boundary : top2 ≫ (absC T).d 2 1 = top1 := by
  apply SSet.chainComplex_hom_ext
  intro s
  change absGen s ≫ top2 ≫ (absC T).d 2 1 = absGen s ≫ top1
  rw [← Category.assoc,top2,absGen_desc,absGen_boundary,top1,absGen_desc]
  simp [Fin.sum_univ_succ,Fin.sum_univ_two,constant_face]

theorem ambient_one_cycles_bound (x : (absC T).X 1) (hx : (absC T).d 1 0 x = 0) :
    ∃ y : (absC T).X 2, (absC T).d 2 1 y = x := by
  refine ⟨top2 x - prism1 x,?_⟩
  rw [map_sub]
  have hp := congrArg (fun f : (absC T).X 1 ⟶ (absC T).X 1 => f x) prism_chain_identity
  have ht := congrArg (fun f : (absC T).X 1 ⟶ (absC T).X 1 => f x) top_chain_boundary
  change (absC T).d 2 1 (prism1 x) + prism0 ((absC T).d 1 0 x) = top1 x - x at hp
  change (absC T).d 2 1 (top2 x) = top1 x at ht
  rw [hx,map_zero,add_zero] at hp
  rw [ht,hp]
  simp

#print axioms homotopy
#print axioms homotopy_bottom
#print axioms homotopy_top
#print axioms prismRep_face
#print axioms prism_face
#print axioms edge_face_vertex
#print axioms triA_face0
#print axioms triA_face1
#print axioms triA_face2
#print axioms triB_face0
#print axioms triB_face2
#print axioms constant_face
#print axioms prism_chain_identity
#print axioms top_chain_boundary
#print axioms ambient_one_cycles_bound
end
end WST.Hodge.IntervalPrism
