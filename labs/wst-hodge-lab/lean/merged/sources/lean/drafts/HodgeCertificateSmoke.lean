import HodgeCertificateInterpreter

/-! Small executable kernel examples. They deliberately do not use
native_decide. Success here would qualify the scalar checker on tiny
explicit cases, not qualify the 1752×1752 concrete matrices. -/
namespace WST.Hodge.CertificateSmoke
open WST.Hodge.CertificateInterpreter

def sample2 : Rows (ZMod 2) (Fin 2) (Fin 2) :=
  fun i j => if i=1 ∧ j=1 then 0 else 1

def ops2 : List (Op (ZMod 2) (Fin 2)) :=
  [.clear 0 (fun i => if i=1 then 1 else 0) (by decide),
   .clear 1 (fun i => if i=0 then 1 else 0) (by decide)]

theorem terminal2_pointwise :
    ∀ i j, run sample2 ops2 i j = identity i j := by decide

theorem terminal2 : run sample2 ops2 = identity := by
  funext i j
  exact terminal2_pointwise i j

theorem zero_kernel2 (x : Fin 2 → ZMod 2) :
    Solves sample2 x ↔ x=0 :=
  accepted_zero_kernel sample2 ops2 terminal2 x

def sample3 : Rows (ZMod 3) (Fin 2) (Fin 2) :=
  fun i j => if i=1 ∧ j=1 then 0 else 1

def twoUnit : (ZMod 3)ˣ where
  val := 2
  inv := 2
  val_inv := by decide
  inv_val := by decide

def ops3 : List (Op (ZMod 3) (Fin 2)) :=
  [.clear 0 (fun i => if i=1 then 2 else 0) (by decide),
   .scale (fun i => if i=1 then twoUnit else 1),
   .clear 1 (fun i => if i=0 then 2 else 0) (by decide)]

theorem terminal3_pointwise :
    ∀ i j, run sample3 ops3 i j = identity i j := by decide

theorem terminal3 : run sample3 ops3 = identity := by
  funext i j
  exact terminal3_pointwise i j

theorem zero_kernel3 (x : Fin 2 → ZMod 3) :
    Solves sample3 x ↔ x=0 :=
  accepted_zero_kernel sample3 ops3 terminal3 x

#print axioms terminal2_pointwise
#print axioms terminal2
#print axioms zero_kernel2
#print axioms terminal3_pointwise
#print axioms terminal3
#print axioms zero_kernel3
end WST.Hodge.CertificateSmoke
