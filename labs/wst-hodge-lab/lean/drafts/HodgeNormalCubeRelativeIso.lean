import HodgeNormalCubeRetraction

/-! Actual normal-ball/closed-cube point-relative deformation retract.
The homotopy scales each normal vector by a strictly positive scalar
at most one; therefore the open ball and puncture are preserved.
The qualified general signed prism gives the resulting relative homology iso. -/
namespace WST.Hodge.NormalCubeRelativeIso
open Set Metric CategoryTheory Convexity
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalPairPointwise
open WST.Hodge.FermatNormalRelativeData WST.Hodge.FermatNormalRelativeIso
open WST.Hodge.NormalCubeCoordinates WST.Hodge.NormalCubeRetraction
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.AffineSimplex WST.Hodge.RelativePairMap WST.Hodge.RelativeSingularCohomology
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
noncomputable section

def scale (e : ℝ) (z : Normal) : ℝ := (e/4)/(denom e z)

theorem scale_pos (e : ℝ) (he : 0 < e) (z : Normal) : 0 < scale e z :=
  div_pos (by linarith) (denom_pos e he z)

theorem scale_le_one (e : ℝ) (he : 0 < e) (z : Normal) : scale e z ≤ 1 :=
  (div_le_one (denom_pos e he z)).2 (le_max_left _ _)

theorem scale_continuous (e : ℝ) (he : 0 < e) : Continuous (scale e) :=
  continuous_const.div (denom_continuous e) (fun z => ne_of_gt (denom_pos e he z))

theorem coord_smul (c : ℝ) (z : Normal) (i : Fin 4) :
    coord (c • z) i = c * coord z i := by
  fin_cases i <;> simp [coord,Complex.real_smul,Complex.mul_re,Complex.mul_im]

theorem cube_clip_val (e : ℝ) (he : 0 < e) (z : NormalBall e) :
    (cubeIntoBall e he (ballToCube e he z)).val = scale e z.val • z.val := by
  apply normalRealHomeomorph.injective
  change coord (cubeIntoBall e he (ballToCube e he z)).val = coord (scale e z.val • z.val)
  rw [cubeIntoBall_coord]
  funext i
  rw [cubeCoords,ballToCube_centered,coord_smul]
  unfold scale
  ring

def factor (e : ℝ) (t : Δ 1) (z : Normal) : ℝ :=
  (1-t.weights 1)+t.weights 1*scale e z

theorem factor_pos (e : ℝ) (he : 0 < e) (t : Δ 1) (z : Normal) :
    0 < factor e t z := by
  have h1 := StdSimplex.weights_apply_le_one t 1
  have h0 : 0 ≤ t.weights 1 := StdSimplex.weights_nonneg 1
  by_cases h : t.weights 1 = 0
  · simp [factor,h]
  · exact add_pos_of_nonneg_of_pos (sub_nonneg.mpr h1)
      (mul_pos (lt_of_le_of_ne h0 (Ne.symm h)) (scale_pos e he z))

theorem factor_le_one (e : ℝ) (he : 0 < e) (t : Δ 1) (z : Normal) :
    factor e t z ≤ 1 := by
  unfold factor
  have h := mul_le_mul_of_nonneg_left (scale_le_one e he z) (show 0 ≤ t.weights 1 from StdSimplex.weights_nonneg 1)
  linarith

def clipHomotopy (e : ℝ) (he : 0 < e) (t : Δ 1) (z : NormalBall e) : NormalBall e :=
  ⟨factor e t z.val • z.val, by
    rw [Metric.mem_ball,dist_zero_right,norm_smul,Real.norm_of_nonneg (factor_pos e he t z.val).le]
    have hz := z.property
    change z.val ∈ Metric.ball (0 : Normal) e at hz
    rw [Metric.mem_ball,dist_zero_right] at hz
    calc
      factor e t z.val * ‖z.val‖ ≤ 1 * ‖z.val‖ :=
        mul_le_mul_of_nonneg_right (factor_le_one e he t z.val) (norm_nonneg _)
      _ < e := by simpa using hz⟩

theorem clipHomotopy_continuous (e : ℝ) (he : 0 < e) :
    Continuous (fun p : Δ 1 × NormalBall e => clipHomotopy e he p.1 p.2) := by
  apply Continuous.subtype_mk
  have ht : Continuous (fun t : Δ 1 => t.weights 1) :=
    (continuous_apply 1).comp ((StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin 2)).continuous)
  have ht' : Continuous (fun p : Δ 1 × NormalBall e => p.1.weights 1) := ht.comp continuous_fst
  have hz : Continuous (fun p : Δ 1 × NormalBall e => p.2.val) :=
    continuous_subtype_val.comp continuous_snd
  have hf : Continuous (fun p : Δ 1 × NormalBall e => factor e p.1 p.2.val) :=
    (continuous_const.sub ht').add (ht'.mul ((scale_continuous e he).comp hz))
  exact hf.smul hz

theorem clipHomotopy_support (e : ℝ) (he : 0 < e) (t : Δ 1) (z : NormalBall e)
    (hz : z.val ≠ 0) : (clipHomotopy e he t z).val ≠ 0 :=
  smul_ne_zero (ne_of_gt (factor_pos e he t z.val)) hz

theorem clipHomotopy_bottom (e : ℝ) (he : 0 < e) (z : NormalBall e) :
    clipHomotopy e he time0 z = z := by
  apply Subtype.ext
  change factor e time0 z.val • z.val = z.val
  simp [factor,time0,Finsupp.single_apply]

theorem clipHomotopy_top (e : ℝ) (he : 0 < e) (z : NormalBall e) :
    clipHomotopy e he time1 z = cubeIntoBall e he (ballToCube e he z) := by
  apply Subtype.ext
  change factor e time1 z.val • z.val = (cubeIntoBall e he (ballToCube e he z)).val
  rw [cube_clip_val]
  simp [factor,time1,Finsupp.single_apply]

def normalToCubePair (e : ℝ) (he : 0 < e) :
    PairMap (NormalT e) (markedNormal e) (cubeTop 4) (puncturedSet 3) :=
  ⟨TopCat.ofHom ⟨ballToCube e he,ballToCube_continuous e he⟩,fun z hz => by
    rw [punctured_eq_compl_center]
    exact fun hc => hz ((ballToCube_center_iff e he z).mp hc)⟩

def cubeToNormalPair (e : ℝ) (he : 0 < e) :
    PairMap (cubeTop 4) (puncturedSet 3) (NormalT e) (markedNormal e) :=
  ⟨TopCat.ofHom ⟨cubeIntoBall e he,cubeIntoBall_continuous e he⟩,fun x hx => by
    rw [punctured_eq_compl_center] at hx
    exact fun h0 => hx ((cubeIntoBall_center_iff e he x).mp h0)⟩

theorem strict_pair_retract (e : ℝ) (he : 0 < e) :
    PairMap.comp (cubeToNormalPair e he) (normalToCubePair e he) =
      PairMap.id (cubeTop 4) (puncturedSet 3) := by
  apply PairMap.ext_hom
  ext x : 1
  exact strict_retract e he x

def actualClipH (e : ℝ) (he : 0 < e) : C(Δ 1 × NormalT e,NormalT e) :=
  ⟨fun p => clipHomotopy e he p.1 p.2,clipHomotopy_continuous e he⟩

theorem actualClipH_support (e : ℝ) (he : 0 < e) (t : Δ 1) (z : NormalT e)
    (hz : z ∈ markedNormal e) : actualClipH e he (t,z) ∈ markedNormal e :=
  clipHomotopy_support e he t z hz

theorem actualClipH_bottom (e : ℝ) (he : 0 < e) :
    endpointPair (actualClipH e he) (actualClipH_support e he) time0 =
      PairMap.id (NormalT e) (markedNormal e) := by
  apply PairMap.ext_hom
  ext z : 1
  exact clipHomotopy_bottom e he z

theorem actualClipH_top (e : ℝ) (he : 0 < e) :
    endpointPair (actualClipH e he) (actualClipH_support e he) time1 =
      PairMap.comp (normalToCubePair e he) (cubeToNormalPair e he) := by
  apply PairMap.ext_hom
  ext z : 1
  exact clipHomotopy_top e he z

def actualClipChainHomotopy (e : ℝ) (he : 0 < e) :
    Homotopy (relativeChainMap (PairMap.comp (normalToCubePair e he) (cubeToNormalPair e he)))
      (relativeChainMap (PairMap.id (NormalT e) (markedNormal e))) := by
  have h := actualRelativeHomotopy (actualClipH e he) (actualClipH_support e he)
  rw [actualClipH_top,actualClipH_bottom] at h
  exact h

def normalCubeRelativeIso (e : ℝ) (he : 0 < e) (n : ℕ) :
    relativeHomology (NormalT e) (markedNormal e) n ≅
      relativeHomology (cubeTop 4) (puncturedSet 3) n :=
  pairRetractionHomologyIso (normalToCubePair e he) (cubeToNormalPair e he)
    (strict_pair_retract e he) (actualClipChainHomotopy e he) n

#print axioms cube_clip_val
#print axioms clipHomotopy_continuous
#print axioms clipHomotopy_support
#print axioms strict_pair_retract
#print axioms actualClipChainHomotopy
#print axioms normalCubeRelativeIso
end
end WST.Hodge.NormalCubeRelativeIso
