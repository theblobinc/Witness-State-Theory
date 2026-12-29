import HodgeTameTensorDFT
import HodgeTameTraceDual

/-! Five-axis covariance and character separation on the actual encoded
finite DFT used by the signed-source pilot. No geometric action assumed. -/
namespace HodgeTameFiveAction
open HodgeTameLocalDFT HodgeTameTensorDFT HodgeTameTraceDual
set_option maxRecDepth 10000
set_option maxHeartbeats 15000000

theorem scalar4 (c : Fin 4) (v : Fin 3 → Fin 4) (a : Fin 3) :
    forward4 (fun t => mul4 c (v t)) a = mul4 c (forward4 v a) := by
  exact (triple_eta v) ▸ scalar4_table (v 0) (v 1) (v 2) c a

theorem mul4_comm : ∀ x y : Fin 4, mul4 x y = mul4 y x := by decide
theorem mul4_zero : ∀ x : Fin 4, mul4 x (f4 0) = f4 0 := by decide
theorem zero_mul4 : ∀ x : Fin 4, mul4 (f4 0) x = f4 0 := by decide
theorem mul4_one : ∀ x : Fin 4, mul4 x (f4 1) = x := by decide
theorem one_mul4 : ∀ x : Fin 4, mul4 (f4 1) x = x := by decide
theorem scalar4_right (c : Fin 4) (v : Fin 3 → Fin 4) (a : Fin 3) :
    forward4 (fun t => mul4 (v t) c) a = mul4 (forward4 v a) c := by
  calc
      forward4 (fun t => mul4 (v t) c) a =
          forward4 (fun t => mul4 c (v t)) a := by
            rw [show (fun t => mul4 (v t) c) = (fun t => mul4 c (v t)) from
                funext fun t => mul4_comm (v t) c]
      _ = mul4 c (forward4 v a) := scalar4 c v a
      _ = mul4 (forward4 v a) c := mul4_comm _ _


def phase4 (a0 a1 a2 a3 a4 j0 j1 j2 j3 j4 : Fin 3) : Fin 4 :=
  mul4 (root4 (a0.val*j0.val)) (mul4 (root4 (a1.val*j1.val)) (mul4 (root4 (a2.val*j2.val)) (mul4 (root4 (a3.val*j3.val)) (root4 (a4.val*j4.val)))))

def char4 (j0 j1 j2 j3 j4 : Fin 3) : Five (Fin 3) (Fin 4) :=
  fun t0 t1 t2 t3 t4 => phase4 j0 j1 j2 j3 j4 t0 t1 t2 t3 t4

def shift4 (v : Five (Fin 3) (Fin 4)) (j0 j1 j2 j3 j4 : Fin 3) : Five (Fin 3) (Fin 4) :=
  fun t0 t1 t2 t3 t4 => v (f3 (t0.val+j0.val)) (f3 (t1.val+j1.val)) (f3 (t2.val+j2.val)) (f3 (t3.val+j3.val)) (f3 (t4.val+j4.val))

theorem five_translation4 (v : Five (Fin 3) (Fin 4)) (a0 a1 a2 a3 a4 j0 j1 j2 j3 j4 : Fin 3) :
    forwardFive forward4 (shift4 v j0 j1 j2 j3 j4) a0 a1 a2 a3 a4 =
      mul4 (phase4 a0 a1 a2 a3 a4 j0 j1 j2 j3 j4) (forwardFive forward4 v a0 a1 a2 a3 a4) := by
  simp only [shift4, forwardFive, axis0, axis1, axis2, axis3, axis4,
    translation4, scalar4, phase4, mul4_assoc]

theorem five_character_product4 (a0 a1 a2 a3 a4 j0 j1 j2 j3 j4 : Fin 3) :
    forwardFive forward4 (char4 j0 j1 j2 j3 j4) a0 a1 a2 a3 a4 =
      mul4 ((if a0 = j0 then f4 1 else f4 0)) (mul4 ((if a1 = j1 then f4 1 else f4 0)) (mul4 ((if a2 = j2 then f4 1 else f4 0)) (mul4 ((if a3 = j3 then f4 1 else f4 0)) ((if a4 = j4 then f4 1 else f4 0))))) := by
  simp only [char4, phase4, forwardFive, axis0, axis1, axis2, axis3, axis4,
    scalar4_right, scalar4, orthogonality4, mul4_assoc]

theorem five_character4 (a0 a1 a2 a3 a4 j0 j1 j2 j3 j4 : Fin 3) :
    forwardFive forward4 (char4 j0 j1 j2 j3 j4) a0 a1 a2 a3 a4 =
      if a0 = j0 ∧ a1 = j1 ∧ a2 = j2 ∧ a3 = j3 ∧ a4 = j4 then f4 1 else f4 0 := by
  rw [five_character_product4]
  by_cases h0 : a0 = j0 <;> by_cases h1 : a1 = j1 <;>
    by_cases h2 : a2 = j2 <;> by_cases h3 : a3 = j3 <;> by_cases h4 : a4 = j4 <;>
    simp [h0, h1, h2, h3, h4, mul4_zero, zero_mul4, mul4_one, one_mul4]
  <;> decide

#print axioms scalar4
#print axioms mul4_comm
#print axioms mul4_zero
#print axioms zero_mul4
#print axioms mul4_one
#print axioms one_mul4
#print axioms scalar4_right
#print axioms five_translation4
#print axioms five_character_product4
#print axioms five_character4

theorem scalar3 (c : Fin 3) (v : Fin 2 → Fin 3) (a : Fin 2) :
    forward3 (fun t => mul3 c (v t)) a = mul3 c (forward3 v a) := by
  exact (pair_eta v) ▸ scalar3_table (v 0) (v 1) c a

theorem mul3_comm : ∀ x y : Fin 3, mul3 x y = mul3 y x := by decide
theorem mul3_zero : ∀ x : Fin 3, mul3 x (f3 0) = f3 0 := by decide
theorem zero_mul3 : ∀ x : Fin 3, mul3 (f3 0) x = f3 0 := by decide
theorem mul3_one : ∀ x : Fin 3, mul3 x (f3 1) = x := by decide
theorem one_mul3 : ∀ x : Fin 3, mul3 (f3 1) x = x := by decide
theorem scalar3_right (c : Fin 3) (v : Fin 2 → Fin 3) (a : Fin 2) :
    forward3 (fun t => mul3 (v t) c) a = mul3 (forward3 v a) c := by
  calc
      forward3 (fun t => mul3 (v t) c) a =
          forward3 (fun t => mul3 c (v t)) a := by
            rw [show (fun t => mul3 (v t) c) = (fun t => mul3 c (v t)) from
                funext fun t => mul3_comm (v t) c]
      _ = mul3 c (forward3 v a) := scalar3 c v a
      _ = mul3 (forward3 v a) c := mul3_comm _ _

theorem mul3_assoc : ∀ a b c : Fin 3, mul3 (mul3 a b) c = mul3 a (mul3 b c) := by decide

def phase3 (a0 a1 a2 a3 a4 j0 j1 j2 j3 j4 : Fin 2) : Fin 3 :=
  mul3 (root3 (a0.val*j0.val)) (mul3 (root3 (a1.val*j1.val)) (mul3 (root3 (a2.val*j2.val)) (mul3 (root3 (a3.val*j3.val)) (root3 (a4.val*j4.val)))))

def char3 (j0 j1 j2 j3 j4 : Fin 2) : Five (Fin 2) (Fin 3) :=
  fun t0 t1 t2 t3 t4 => phase3 j0 j1 j2 j3 j4 t0 t1 t2 t3 t4

def shift3 (v : Five (Fin 2) (Fin 3)) (j0 j1 j2 j3 j4 : Fin 2) : Five (Fin 2) (Fin 3) :=
  fun t0 t1 t2 t3 t4 => v (f2 (t0.val+j0.val)) (f2 (t1.val+j1.val)) (f2 (t2.val+j2.val)) (f2 (t3.val+j3.val)) (f2 (t4.val+j4.val))

theorem five_translation3 (v : Five (Fin 2) (Fin 3)) (a0 a1 a2 a3 a4 j0 j1 j2 j3 j4 : Fin 2) :
    forwardFive forward3 (shift3 v j0 j1 j2 j3 j4) a0 a1 a2 a3 a4 =
      mul3 (phase3 a0 a1 a2 a3 a4 j0 j1 j2 j3 j4) (forwardFive forward3 v a0 a1 a2 a3 a4) := by
  simp only [shift3, forwardFive, axis0, axis1, axis2, axis3, axis4,
    translation3, scalar3, phase3, mul3_assoc]

theorem five_character_product3 (a0 a1 a2 a3 a4 j0 j1 j2 j3 j4 : Fin 2) :
    forwardFive forward3 (char3 j0 j1 j2 j3 j4) a0 a1 a2 a3 a4 =
      mul3 ((if a0 = j0 then f3 2 else f3 0)) (mul3 ((if a1 = j1 then f3 2 else f3 0)) (mul3 ((if a2 = j2 then f3 2 else f3 0)) (mul3 ((if a3 = j3 then f3 2 else f3 0)) ((if a4 = j4 then f3 2 else f3 0))))) := by
  simp only [char3, phase3, forwardFive, axis0, axis1, axis2, axis3, axis4,
    scalar3_right, scalar3, orthogonality3, mul3_assoc]

theorem five_character3 (a0 a1 a2 a3 a4 j0 j1 j2 j3 j4 : Fin 2) :
    forwardFive forward3 (char3 j0 j1 j2 j3 j4) a0 a1 a2 a3 a4 =
      if a0 = j0 ∧ a1 = j1 ∧ a2 = j2 ∧ a3 = j3 ∧ a4 = j4 then f3 2 else f3 0 := by
  rw [five_character_product3]
  by_cases h0 : a0 = j0 <;> by_cases h1 : a1 = j1 <;>
    by_cases h2 : a2 = j2 <;> by_cases h3 : a3 = j3 <;> by_cases h4 : a4 = j4 <;>
    simp [h0, h1, h2, h3, h4, mul3_zero, zero_mul3, mul3_one, one_mul3]
  <;> decide

#print axioms scalar3
#print axioms mul3_comm
#print axioms mul3_zero
#print axioms zero_mul3
#print axioms mul3_one
#print axioms one_mul3
#print axioms scalar3_right
#print axioms five_translation3
#print axioms five_character_product3
#print axioms five_character3
#print axioms mul3_assoc
end HodgeTameFiveAction
