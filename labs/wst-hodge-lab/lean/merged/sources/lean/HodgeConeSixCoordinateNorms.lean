import HodgeIntegerProfileTransport
import HodgeSignedConeSurfaceNorms
import HodgeSignedConeProfileBinding
/-! Exact six-coordinate norm and common-shift laws of the explicit
cone integer profile. The four qualified surface directions lift
through the first-difference formula, including the sixth homogeneous
coordinate's negative diagonal reindexing. No dense source evaluation,
geometry, field action or projected-rank claim. -/
namespace WST.Hodge.ConeSixCoordinateNorms
open WST.Hodge.IntegerProfileTransport (Label6 AxisNorm CommonInvariant residues setLabel phase_sum neg_phase_sum sum_mul)
open WST.Hodge.ConeFirstDifferenceLift (plus minus indexOf surfaceIndex pairDifference localSign lift commonShift lift_common_invariant local_left_norm local_right_norm index_exact)
open WST.Hodge.SignedConeSurfaceArithmetic (encode signedSurfaceAt)
open WST.Hodge.SignedConeSurfaceNorms (surfaceValue surface_norm0 surface_norm1 surface_norm2 surface_diagonal_norm)
open WST.Hodge.SignedConeProfileBinding (coneProfile)
set_option maxRecDepth 12000
set_option maxHeartbeats 6000000

def u (a b : Fin 6) : Fin 6 := plus (minus a b) 1
def profile (g : Label6) : Int :=
  surfaceValue (u (g 0) (g 5)) (u (g 1) (g 5)) (u (g 2) (g 5)) *
    localSign (minus (g 4) (g 3))

theorem index_binding (a b c : Fin 6) : indexOf a b c = encode (a,b,c) := by
  apply Fin.ext
  rw [index_exact]
  rfl

theorem profile_binding (g : Label6) : coneProfile g = profile g := by
  unfold coneProfile lift surfaceIndex pairDifference profile surfaceValue u
  rw [index_binding]

theorem u_axis : ∀ a b : Fin 6, u a b = plus a (u 0 b) := by decide
theorem u_diagonal : ∀ a b : Fin 6, u a b = plus (plus a 1) (minus 0 b) := by decide

theorem surface_axis0 (b c r : Fin 6) :
    (residues.map (fun t => surfaceValue (u t r) b c)).sum = 0 := by
  have he : (fun t : Fin 6 => surfaceValue (u t r) b c) = (fun t => surfaceValue (plus t (u 0 r)) b c) := by
    funext t
    rw [u_axis t r]
  rw [he]
  exact (phase_sum (fun t => surfaceValue t b c) (u 0 r)).trans (surface_norm0 b c)

theorem surface_axis1 (a c r : Fin 6) :
    (residues.map (fun t => surfaceValue a (u t r) c)).sum = 0 := by
  have he : (fun t : Fin 6 => surfaceValue a (u t r) c) = (fun t => surfaceValue a (plus t (u 0 r)) c) := by
    funext t
    rw [u_axis t r]
  rw [he]
  exact (phase_sum (fun t => surfaceValue a t c) (u 0 r)).trans (surface_norm1 a c)

theorem surface_axis2 (a b r : Fin 6) :
    (residues.map (fun t => surfaceValue a b (u t r))).sum = 0 := by
  have he : (fun t : Fin 6 => surfaceValue a b (u t r)) = (fun t => surfaceValue a b (plus t (u 0 r))) := by
    funext t
    rw [u_axis t r]
  rw [he]
  exact (phase_sum (fun t => surfaceValue a b t) (u 0 r)).trans (surface_norm2 a b)

theorem surface_axis5 (a b c : Fin 6) :
    (residues.map (fun t => surfaceValue (u a t) (u b t) (u c t))).sum = 0 := by
  simp only [u_diagonal]
  exact (neg_phase_sum (fun t => surfaceValue (plus (plus a 1) t) (plus (plus b 1) t) (plus (plus c 1) t))).trans
    (surface_diagonal_norm (plus a 1) (plus b 1) (plus c 1))

theorem pair_norm3 (a : Fin 6) : (residues.map (fun t => localSign (minus a t))).sum = 0 := by
  simpa [residues,List.map_ofFn] using local_right_norm a

theorem pair_norm4 (a : Fin 6) : (residues.map (fun t => localSign (minus t a))).sum = 0 := by
  simpa [residues,List.map_ofFn] using local_left_norm a

theorem scaled_zero (f F : Fin 6 → Int) (c : Int) (h : ∀ t, F t = c*f t)
    (hf : (residues.map f).sum = 0) : (residues.map F).sum = 0 := by
  rw [funext h,sum_mul,hf,Int.mul_zero]

theorem index_cases : ∀ i : Fin 6, i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by decide

theorem profile_norm : AxisNorm profile := by
  intro i g
  rcases index_cases i with h|h|h|h|h|h <;> subst i
  · refine scaled_zero (fun t => surfaceValue (u t (g 5)) (u (g 1) (g 5)) (u (g 2) (g 5))) _
      (localSign (minus (g 4) (g 3))) ?_ (surface_axis0 _ _ _)
    intro t
    simp [profile,setLabel,Int.mul_comm]
  · refine scaled_zero (fun t => surfaceValue (u (g 0) (g 5)) (u t (g 5)) (u (g 2) (g 5))) _
      (localSign (minus (g 4) (g 3))) ?_ (surface_axis1 _ _ _)
    intro t
    simp [profile,setLabel,Int.mul_comm]
  · refine scaled_zero (fun t => surfaceValue (u (g 0) (g 5)) (u (g 1) (g 5)) (u t (g 5))) _
      (localSign (minus (g 4) (g 3))) ?_ (surface_axis2 _ _ _)
    intro t
    simp [profile,setLabel,Int.mul_comm]
  · refine scaled_zero (fun t => localSign (minus (g 4) t)) _
      (surfaceValue (u (g 0) (g 5)) (u (g 1) (g 5)) (u (g 2) (g 5))) ?_ (pair_norm3 _)
    intro t
    simp [profile,setLabel]
  · refine scaled_zero (fun t => localSign (minus t (g 3))) _
      (surfaceValue (u (g 0) (g 5)) (u (g 1) (g 5)) (u (g 2) (g 5))) ?_ (pair_norm4 _)
    intro t
    simp [profile,setLabel]
  · refine scaled_zero (fun t => surfaceValue (u (g 0) t) (u (g 1) t) (u (g 2) t)) _
      (localSign (minus (g 4) (g 3))) ?_ (surface_axis5 _ _ _)
    intro t
    simp [profile,setLabel,Int.mul_comm]

theorem cone_norm : AxisNorm coneProfile := by
  rw [funext profile_binding]
  exact profile_norm

theorem cone_common : CommonInvariant coneProfile :=
  lift_common_invariant signedSurfaceAt

#print axioms index_binding
#print axioms profile_binding
#print axioms u_axis
#print axioms u_diagonal
#print axioms surface_axis0
#print axioms surface_axis1
#print axioms surface_axis2
#print axioms surface_axis5
#print axioms pair_norm3
#print axioms pair_norm4
#print axioms scaled_zero
#print axioms index_cases
#print axioms profile_norm
#print axioms cone_norm
#print axioms cone_common
end WST.Hodge.ConeSixCoordinateNorms
