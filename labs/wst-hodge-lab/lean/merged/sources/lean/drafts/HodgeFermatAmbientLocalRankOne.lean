import HodgeFermatChartLinearizationHomology
import HodgeCubeLocalRankOne
import HodgeFermatNormalRelativeIso
import HodgeCubeRadialHomotopy

/-! Actual full complex four-space punctured at the origin retracts as a
pair onto the centered ordered real eight-cube. Complex coordinates are
ordered Re z0, Im z0, ..., Re z3, Im z3. The actual signed cube orientation
therefore gives a generator of the actual ambient relative H8.
No general chart-transition compatibility is claimed here. -/
namespace WST.Hodge.FermatAmbientLocalRankOne
open Set Metric CategoryTheory Convexity
open WST.Hodge.FermatChartLinearizationHomology
open WST.Hodge.AffineSimplex WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.GeneralPrismFaces WST.Hodge.GeneralPrismRelative
open WST.Hodge.FermatNormalRelativeIso
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubeLocalRankOne WST.Hodge.CubePuncturePrimitive
noncomputable section
set_option maxHeartbeats 2000000

def coord (z : W) : Fin 8 → ℝ :=
  ![(z 0).re,(z 0).im,(z 1).re,(z 1).im,(z 2).re,(z 2).im,(z 3).re,(z 3).im]

def decode (u : Fin 8 → ℝ) : W :=
  ![(u 0 : ℂ)+(u 1 : ℂ)*Complex.I,(u 2 : ℂ)+(u 3 : ℂ)*Complex.I,
    (u 4 : ℂ)+(u 5 : ℂ)*Complex.I,(u 6 : ℂ)+(u 7 : ℂ)*Complex.I]

theorem coord_decode (u : Fin 8 → ℝ) : coord (decode u) = u := by
  funext i
  fin_cases i <;> simp [coord,decode,Complex.mul_re,Complex.mul_im]

theorem decode_coord (z : W) : decode (coord z) = z := by
  funext i
  fin_cases i <;> apply Complex.ext <;>
    simp [coord,decode,Complex.mul_re,Complex.mul_im]

theorem coord_continuous : Continuous coord := by
  apply continuous_pi
  intro i
  fin_cases i <;> first
    | exact Complex.continuous_re.comp (continuous_apply _)
    | exact Complex.continuous_im.comp (continuous_apply _)

theorem decode_continuous : Continuous decode := by
  apply continuous_pi
  intro i
  fin_cases i <;> simp only [decode,Matrix.cons_val_zero,Matrix.cons_val_succ] <;> fun_prop

def eightRealHomeo : W ≃ₜ (Fin 8 → ℝ) where
  toFun := coord
  invFun := decode
  left_inv := decode_coord
  right_inv := coord_decode
  continuous_toFun := coord_continuous
  continuous_invFun := decode_continuous

theorem coord_zero : coord (0 : W) = 0 := by
  funext i
  fin_cases i <;> simp [coord]

theorem coord_smul (r : ℝ) (z : W) (i : Fin 8) :
    coord (r • z) i = r * coord z i := by
  fin_cases i <;> simp [coord,Complex.real_smul,Complex.mul_re,Complex.mul_im]

def denom (z : W) : ℝ :=
  max 1 (Finset.univ.sup' Finset.univ_nonempty (fun i : Fin 8 => |coord z i|))

theorem denom_pos (z : W) : 0 < denom z :=
  lt_of_lt_of_le zero_lt_one (le_max_left _ _)

theorem coord_abs_le_denom (z : W) (i : Fin 8) : |coord z i| ≤ denom z :=
  (Finset.le_sup' (fun i : Fin 8 => |coord z i|) (Finset.mem_univ i)).trans (le_max_right _ _)

theorem denom_continuous : Continuous denom := by
  unfold denom
  have hc (i : Fin 8) : Continuous (fun z => coord z i) :=
    (continuous_apply i).comp coord_continuous
  exact continuous_const.max (Continuous.finset_sup'_apply Finset.univ_nonempty (fun i _ => (hc i).abs))

def clip (z : W) (i : Fin 8) : SignedInterval :=
  ⟨coord z i / denom z,abs_le.mp (by
    rw [abs_div,abs_of_pos (denom_pos z)]
    exact (div_le_one (denom_pos z)).2 (coord_abs_le_denom z i))⟩

def toCube (z : W) : Cube 8 := fun i => signedPoint (clip z i)
def fromCube (x : Cube 8) : W := decode (fun i => centered (x i))

theorem toCube_continuous : Continuous toCube := by
  apply continuous_pi
  intro i
  apply signedPoint_continuous.comp
  apply Continuous.subtype_mk
  exact (((continuous_apply i).comp coord_continuous).div denom_continuous
    (fun z => ne_of_gt (denom_pos z)))

theorem fromCube_continuous : Continuous fromCube := by
  apply decode_continuous.comp
  apply continuous_pi
  intro i
  exact centered_continuous.comp (continuous_apply i)

theorem toCube_coord (z : W) (i : Fin 8) :
    centered (toCube z i) = coord z i / denom z := signedPoint_centered _

theorem fromCube_coord (x : Cube 8) : coord (fromCube x) = fun i => centered (x i) :=
  coord_decode _

theorem denom_cube (x : Cube 8) : denom (fromCube x) = 1 := by
  unfold denom
  rw [fromCube_coord]
  apply max_eq_left
  apply Finset.sup'_le
  intro i _
  exact centered_bound (x i)

theorem to_from (x : Cube 8) : toCube (fromCube x) = x := by
  funext i
  apply centered_injective
  rw [toCube_coord,denom_cube,fromCube_coord]
  simp

theorem from_to (z : W) : fromCube (toCube z) = (1 / denom z) • z := by
  apply eightRealHomeo.injective
  change coord (fromCube (toCube z)) = coord ((1 / denom z) • z)
  funext i
  rw [fromCube_coord,coord_smul]
  change centered (toCube z i) = _
  rw [toCube_coord]
  ring

theorem fromCube_center_iff (x : Cube 8) : fromCube x = 0 ↔ x = centerCube 7 := by
  constructor
  · intro h
    have hh := congrArg coord h
    rw [fromCube_coord,coord_zero] at hh
    funext i
    apply centered_injective
    rw [centered_centerCube]
    exact congrFun hh i
  · intro h
    apply eightRealHomeo.injective
    change coord (fromCube x) = coord 0
    rw [fromCube_coord,coord_zero]
    funext i
    subst x
    simp [centered_centerCube]

theorem toCube_center_iff (z : W) : toCube z = centerCube 7 ↔ z = 0 := by
  constructor
  · intro h
    apply eightRealHomeo.injective
    change coord z = coord 0
    rw [coord_zero]
    funext i
    have hi := congrArg (fun x : Cube 8 => centered (x i)) h
    rw [toCube_coord,centered_centerCube] at hi
    exact (div_eq_zero_iff.mp hi).resolve_right (ne_of_gt (denom_pos z))
  · intro h
    funext i
    apply centered_injective
    rw [toCube_coord,centered_centerCube,h,coord_zero]
    simp

def toCubePair : PairMap ambientTop ambientPuncture (cubeTop 8) (puncturedSet 7) :=
  ⟨TopCat.ofHom ⟨toCube,toCube_continuous⟩, fun z hz => by
    rw [punctured_eq_compl_center]
    exact fun hc => hz ((toCube_center_iff z).mp hc)⟩

def fromCubePair : PairMap (cubeTop 8) (puncturedSet 7) ambientTop ambientPuncture :=
  ⟨TopCat.ofHom ⟨fromCube,fromCube_continuous⟩,fun x hx => by
    rw [punctured_eq_compl_center] at hx
    exact fun h0 => hx ((fromCube_center_iff x).mp h0)⟩

theorem strict_pair_retract : PairMap.comp fromCubePair toCubePair =
    PairMap.id (cubeTop 8) (puncturedSet 7) := by
  apply PairMap.ext_hom
  ext x : 1
  exact to_from x

def factor (t : Δ 1) (z : W) : ℝ :=
  (1-t.weights 1)+t.weights 1*(1/denom z)

theorem factor_pos (t : Δ 1) (z : W) : 0 < factor t z := by
  have h1 := StdSimplex.weights_apply_le_one t 1
  have h0 : 0 ≤ t.weights 1 := StdSimplex.weights_nonneg 1
  by_cases h : t.weights 1 = 0
  · simp [factor,h]
  · exact add_pos_of_nonneg_of_pos (sub_nonneg.mpr h1)
      (mul_pos (lt_of_le_of_ne h0 (Ne.symm h)) (div_pos zero_lt_one (denom_pos z)))

def clipH : C(Δ 1 × ambientTop,ambientTop) := by
  refine ⟨fun p => factor p.1 p.2 • p.2,?_⟩
  have ht : Continuous (fun t : Δ 1 => t.weights 1) :=
    (continuous_apply 1).comp ((StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin 2)).continuous)
  have ht' : Continuous (fun p : Δ 1 × ambientTop => p.1.weights 1) := ht.comp continuous_fst
  have hd : Continuous (fun p : Δ 1 × ambientTop => 1/denom p.2) :=
    continuous_const.div (denom_continuous.comp continuous_snd) (fun p => ne_of_gt (denom_pos p.2))
  exact ((continuous_const.sub ht').add (ht'.mul hd)).smul continuous_snd

theorem clipH_support (t : Δ 1) (z : ambientTop) (hz : z ∈ ambientPuncture) :
    clipH (t,z) ∈ ambientPuncture :=
  smul_ne_zero (ne_of_gt (factor_pos t z)) hz

theorem clipH_bottom : endpointPair clipH clipH_support time0 =
    PairMap.id ambientTop ambientPuncture := by
  apply PairMap.ext_hom
  ext z : 1
  change factor time0 z • z = z
  simp [factor,time0,Finsupp.single_apply]

theorem clipH_top : endpointPair clipH clipH_support time1 =
    PairMap.comp toCubePair fromCubePair := by
  apply PairMap.ext_hom
  ext z : 1
  change factor time1 z • z = fromCube (toCube z)
  rw [from_to]
  simp [factor,time1,Finsupp.single_apply]

def clipChainHomotopy : Homotopy (relativeChainMap (PairMap.comp toCubePair fromCubePair))
    (relativeChainMap (PairMap.id ambientTop ambientPuncture)) := by
  have h := actualRelativeHomotopy clipH clipH_support
  rw [clipH_top,clipH_bottom] at h
  exact h

def ambientCubeIso (n : ℕ) :
    relativeHomology ambientTop ambientPuncture n ≅
      relativeHomology (cubeTop 8) (puncturedSet 7) n :=
  pairRetractionHomologyIso toCubePair fromCubePair strict_pair_retract clipChainHomotopy n

def ambientOrientedIso (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology ambientTop ambientPuncture 8 ≅ Coeff :=
  ambientCubeIso 8 ≪≫ actualLocalOrientedIso 7 ε hp hε

def ambientOrientedClass (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology ambientTop ambientPuncture 8 :=
  (ambientCubeIso 8).inv (punctureClass 7 ε hp hε)

theorem ambientOrientedClass_cube (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (ambientCubeIso 8).hom (ambientOrientedClass ε hp hε) = punctureClass 7 ε hp hε := by
  unfold ambientOrientedClass
  exact congrArg (fun f => f (punctureClass 7 ε hp hε)) (ambientCubeIso 8).inv_hom_id

theorem ambientOrientedClass_unit (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (ambientOrientedIso ε hp hε).hom (ambientOrientedClass ε hp hε) = 1 := by
  change (actualLocalOrientedIso 7 ε hp hε).hom
    ((ambientCubeIso 8).hom (ambientOrientedClass ε hp hε)) = 1
  rw [ambientOrientedClass_cube,actualLocalOrientedIso_unit]

#print axioms eightRealHomeo
#print axioms denom_continuous
#print axioms toCube_continuous
#print axioms fromCube_continuous
#print axioms to_from
#print axioms from_to
#print axioms fromCube_center_iff
#print axioms toCube_center_iff
#print axioms strict_pair_retract
#print axioms clipH_support
#print axioms clipChainHomotopy
#print axioms ambientCubeIso
#print axioms ambientOrientedIso
#print axioms ambientOrientedClass
#print axioms ambientOrientedClass_cube
#print axioms ambientOrientedClass_unit
end
end WST.Hodge.FermatAmbientLocalRankOne
