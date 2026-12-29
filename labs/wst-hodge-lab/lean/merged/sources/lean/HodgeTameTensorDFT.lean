import HodgeTameLocalDFT

namespace HodgeTameTensorDFT
set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
open HodgeTameLocalDFT

def Profile (I R : Type) : Nat → Type
  | 0 => R
  | n+1 => I → Profile I R n

def transform {I R : Type} (fwd : (I → R) → I → R) :
    (n : Nat) → Profile I R n → Profile I R n
  | 0, v => v
  | 1, v => fwd v
  | n+2, v => fun a => transform fwd (n+1) (v a)

-- Axis lifting theorem: an invertible transform on scalar fibers gives an
-- invertible transform in any external index set. A separate coordinate
-- permutation can move any axis to the final position.
theorem transform_inverse {I R : Type} (fwd inv : (I → R) → I → R)
    (h : ∀ v, inv (fwd v) = v) :
    ∀ (n : Nat) (v : Profile I R n), transform inv n (transform fwd n v) = v
  | 0, _ => rfl
  | 1, v => h v
  | n+2, v => funext fun a => transform_inverse fwd inv h (n+1) (v a)

-- A coordinate action at ANY position can be lifted by currying. More
-- generally, arbitrary finite-dimensional coordinate orderings can be
-- composed as reversible functions without needing to prove commutativity.
theorem composition_inverse {α : Type} (f g fi gi : α → α)
    (hf : ∀ v, fi (f v) = v) (hg : ∀ v, gi (g v) = v) (v : α) :
    fi (gi (g (f v))) = v := by rw [hg, hf]

theorem orthogonality4 : ∀ a b : Fin 3,
    forward4 (fun t => root4 (b.val*t.val)) a = if a = b then f4 1 else f4 0 := by decide
theorem orthogonality3 : ∀ a b : Fin 2,
    forward3 (fun t => root3 (b.val*t.val)) a = if a = b then f3 2 else f3 0 := by decide

theorem add4_assoc : ∀ a b c : Fin 4, add4 (add4 a b) c = add4 a (add4 b c) := by decide
theorem mul4_assoc : ∀ a b c : Fin 4, mul4 (mul4 a b) c = mul4 a (mul4 b c) := by decide
theorem mul4_add4 : ∀ a b c : Fin 4, mul4 a (add4 b c) = add4 (mul4 a b) (mul4 a c) := by decide
theorem frobenius4_table : ∀ x y z : Fin 4, ∀ a : Fin 3,
    forward4 (fun t => mul4 (triple x y z t) (triple x y z t)) (f3 (2*a.val)) =
      mul4 (forward4 (triple x y z) a) (forward4 (triple x y z) a) := by decide

theorem frobenius4 (v : Fin 3 → Fin 4) (a : Fin 3) :
    forward4 (fun t => mul4 (v t) (v t)) (f3 (2*a.val)) =
      mul4 (forward4 v a) (forward4 v a) := by
  exact (triple_eta v) ▸ frobenius4_table (v 0) (v 1) (v 2) a

-- Every one-axis transform is additive and commutes with scalar action.
theorem scalar4_table : ∀ x y z c : Fin 4, ∀ a : Fin 3,
    forward4 (fun t => mul4 c (triple x y z t)) a =
      mul4 c (forward4 (triple x y z) a) := by decide
theorem additive3_table : ∀ x y x' y' : Fin 3, ∀ a : Fin 2,
    forward3 (fun t => add3 (pair x y t) (pair x' y' t)) a =
      add3 (forward3 (pair x y) a) (forward3 (pair x' y') a) := by decide
theorem scalar3_table : ∀ x y c : Fin 3, ∀ a : Fin 2,
    forward3 (fun t => mul3 c (pair x y t)) a =
      mul3 c (forward3 (pair x y) a) := by decide

-- The actual five cyclic coordinates, not just scalar fibers.
def Five (I R : Type) := I → I → I → I → I → R
def axis0 {I R : Type} (f : (I → R) → I → R) (v : Five I R) : Five I R :=
  fun a b c d e => f (fun t => v t b c d e) a
def axis1 {I R : Type} (f : (I → R) → I → R) (v : Five I R) : Five I R :=
  fun a b c d e => f (fun t => v a t c d e) b
def axis2 {I R : Type} (f : (I → R) → I → R) (v : Five I R) : Five I R :=
  fun a b c d e => f (fun t => v a b t d e) c
def axis3 {I R : Type} (f : (I → R) → I → R) (v : Five I R) : Five I R :=
  fun a b c d e => f (fun t => v a b c t e) d
def axis4 {I R : Type} (f : (I → R) → I → R) (v : Five I R) : Five I R :=
  fun a b c d e => f (fun t => v a b c d t) e
theorem axis0_inverse {I R : Type} (f g : (I → R) → I → R)
    (h : ∀ v, g (f v) = v) (v : Five I R) : axis0 g (axis0 f v) = v := by
  funext a b c d e
  exact congrFun (h (fun t => v t b c d e)) a
theorem axis1_inverse {I R : Type} (f g : (I → R) → I → R)
    (h : ∀ v, g (f v) = v) (v : Five I R) : axis1 g (axis1 f v) = v := by
  funext a b c d e
  exact congrFun (h (fun t => v a t c d e)) b
theorem axis2_inverse {I R : Type} (f g : (I → R) → I → R)
    (h : ∀ v, g (f v) = v) (v : Five I R) : axis2 g (axis2 f v) = v := by
  funext a b c d e
  exact congrFun (h (fun t => v a b t d e)) c
theorem axis3_inverse {I R : Type} (f g : (I → R) → I → R)
    (h : ∀ v, g (f v) = v) (v : Five I R) : axis3 g (axis3 f v) = v := by
  funext a b c d e
  exact congrFun (h (fun t => v a b c t e)) d
theorem axis4_inverse {I R : Type} (f g : (I → R) → I → R)
    (h : ∀ v, g (f v) = v) (v : Five I R) : axis4 g (axis4 f v) = v := by
  funext a b c d e
  exact congrFun (h (fun t => v a b c d t)) e
def forwardFive {I R : Type} (f : (I → R) → I → R) (v : Five I R) : Five I R :=
  axis4 f (axis3 f (axis2 f (axis1 f (axis0 f v))))
def inverseFive {I R : Type} (g : (I → R) → I → R) (v : Five I R) : Five I R :=
  axis0 g (axis1 g (axis2 g (axis3 g (axis4 g v))))
theorem five_inverse {I R : Type} (f g : (I → R) → I → R)
    (h : ∀ v, g (f v) = v) (v : Five I R) :
    inverseFive g (forwardFive f v) = v := by
  unfold inverseFive forwardFive
  rw [axis4_inverse f g h, axis3_inverse f g h, axis2_inverse f g h,
      axis1_inverse f g h, axis0_inverse f g h]
theorem five_inverse4 (v : Five (Fin 3) (Fin 4)) :
    inverseFive inverse4 (forwardFive forward4 v) = v :=
  five_inverse forward4 inverse4 inverse4_forward4 v
theorem five_inverse3 (v : Five (Fin 2) (Fin 3)) :
    inverseFive inverse3 (forwardFive forward3 v) = v :=
  five_inverse forward3 inverse3 inverse3_forward3 v

#print axioms transform_inverse
#print axioms composition_inverse
#print axioms orthogonality4
#print axioms orthogonality3
#print axioms add4_assoc
#print axioms mul4_assoc
#print axioms mul4_add4
#print axioms frobenius4_table
#print axioms frobenius4
#print axioms scalar4_table
#print axioms additive3_table
#print axioms scalar3_table
#print axioms axis0_inverse
#print axioms axis1_inverse
#print axioms axis2_inverse
#print axioms axis3_inverse
#print axioms axis4_inverse
#print axioms five_inverse
#print axioms five_inverse4
#print axioms five_inverse3
end HodgeTameTensorDFT
