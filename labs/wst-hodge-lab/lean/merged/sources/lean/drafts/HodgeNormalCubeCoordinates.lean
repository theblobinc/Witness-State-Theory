import HodgeFermatNormalRelativeIso
import HodgeCubeRadialHomotopy

/-! Literal real coordinate chart on the actual complex two-dimensional
normal vector space. The centered genuine cube embeds into every positive
open normal ball, with centre detection and explicit radial clipping coordinates.
This is the pointwise geometry gate, not homology transport yet. -/
namespace WST.Hodge.NormalCubeCoordinates
open Set Metric CategoryTheory Convexity
open WST.Hodge.FermatNormalBox WST.Hodge.FermatNormalDeformation WST.Hodge.FermatNormalPairPointwise
open WST.Hodge.CubeSimplexGeometry WST.Hodge.CubeRadialPair WST.Hodge.CubeRadialHomotopy
noncomputable section

def coord (z : Normal) : Fin 4 → ℝ :=
  ![z.1.re,z.1.im,z.2.re,z.2.im]

def decode (u : Fin 4 → ℝ) : Normal :=
  ((u 0 : ℂ) + (u 1 : ℂ)*Complex.I,
   (u 2 : ℂ) + (u 3 : ℂ)*Complex.I)

theorem coord_decode (u : Fin 4 → ℝ) : coord (decode u) = u := by
  funext i
  fin_cases i <;> simp [coord,decode,Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im]

theorem decode_coord (z : Normal) : decode (coord z) = z := by
  apply Prod.ext <;> apply Complex.ext <;>
    simp [coord,decode,Complex.add_re,Complex.add_im,Complex.mul_re,Complex.mul_im]

theorem coord_continuous : Continuous coord := by
  apply continuous_pi
  intro i
  fin_cases i
  · simpa [coord,Function.comp_def] using Complex.continuous_re.comp (continuous_fst : Continuous fun z : Normal => z.1)
  · simpa [coord,Function.comp_def] using Complex.continuous_im.comp (continuous_fst : Continuous fun z : Normal => z.1)
  · simpa [coord,Function.comp_def] using Complex.continuous_re.comp (continuous_snd : Continuous fun z : Normal => z.2)
  · simpa [coord,Function.comp_def] using Complex.continuous_im.comp (continuous_snd : Continuous fun z : Normal => z.2)

theorem decode_continuous : Continuous decode := by
  unfold decode
  fun_prop

def normalRealHomeomorph : Normal ≃ₜ (Fin 4 → ℝ) where
  toFun := coord
  invFun := decode
  left_inv := decode_coord
  right_inv := coord_decode
  continuous_toFun := coord_continuous
  continuous_invFun := decode_continuous

theorem decode_bound (u : Fin 4 → ℝ) (r : ℝ)
    (h : ∀ i, |u i| ≤ r) : ‖decode u‖ ≤ r+r := by
  rw [Prod.norm_def,max_le_iff]
  constructor
  · calc
      ‖(decode u).1‖ ≤ |u 0|+|u 1| := by
        simpa [decode,Complex.norm_real,Real.norm_eq_abs,norm_mul] using
          norm_add_le (u 0 : ℂ) ((u 1 : ℂ)*Complex.I)
      _ ≤ r+r := add_le_add (h 0) (h 1)
  · calc
      ‖(decode u).2‖ ≤ |u 2|+|u 3| := by
        simpa [decode,Complex.norm_real,Real.norm_eq_abs,norm_mul] using
          norm_add_le (u 2 : ℂ) ((u 3 : ℂ)*Complex.I)
      _ ≤ r+r := add_le_add (h 2) (h 3)

def cubeCoords (e : ℝ) (x : Cube 4) : Fin 4 → ℝ :=
  fun i => (e/4)*centered (x i)

theorem cubeCoords_bound (e : ℝ) (he : 0 < e) (x : Cube 4) (i : Fin 4) :
    |cubeCoords e x i| ≤ e/4 := by
  rw [cubeCoords,abs_mul,abs_of_pos (by linarith : 0 < e/4)]
  simpa only [mul_one] using mul_le_mul_of_nonneg_left (centered_bound (x i))
    (by linarith : 0 ≤ e/4)

def cubeIntoBall (e : ℝ) (he : 0 < e) (x : Cube 4) : NormalBall e :=
  ⟨decode (cubeCoords e x),by
    rw [Metric.mem_ball,dist_zero_right]
    have h := decode_bound (cubeCoords e x) (e/4) (cubeCoords_bound e he x)
    linarith⟩

theorem cubeIntoBall_continuous (e : ℝ) (he : 0 < e) : Continuous (cubeIntoBall e he) := by
  apply Continuous.subtype_mk
  apply decode_continuous.comp
  apply continuous_pi
  intro i
  exact continuous_const.mul (centered_continuous.comp (continuous_apply i))

theorem cubeIntoBall_coord (e : ℝ) (he : 0 < e) (x : Cube 4) :
    coord (cubeIntoBall e he x).val = cubeCoords e x := coord_decode _

theorem cubeIntoBall_injective (e : ℝ) (he : 0 < e) : Function.Injective (cubeIntoBall e he) := by
  intro x y h
  have hh := congrArg (fun z : NormalBall e => coord z.val) h
  rw [cubeIntoBall_coord,cubeIntoBall_coord] at hh
  funext i
  apply centered_injective
  have hi := congrFun hh i
  unfold cubeCoords at hi
  exact mul_left_cancel₀ (by linarith : e/4 ≠ 0) hi

#print axioms normalRealHomeomorph
#print axioms cubeIntoBall
#print axioms cubeIntoBall_continuous
#print axioms cubeIntoBall_injective
end
end WST.Hodge.NormalCubeCoordinates
