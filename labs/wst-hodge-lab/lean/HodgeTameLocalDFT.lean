import Std

/-! The cyclic tame transforms on F4 and F3, in the exact coefficient
encodings used by the Python certificates. The finite table facts use
kernel decide, not native_decide. No Mathlib or old packed checker. -/
namespace HodgeTameLocalDFT

def f4 (n : Nat) : Fin 4 := ⟨n % 4, by omega⟩
def f3 (n : Nat) : Fin 3 := ⟨n % 3, by omega⟩
def f2 (n : Nat) : Fin 2 := ⟨n % 2, by omega⟩
def add4 (a b : Fin 4) : Fin 4 := f4 (a.val ^^^ b.val)
def mul4 (a b : Fin 4) : Fin 4 :=
  f4 (if a.val = 0 || b.val = 0 then 0
      else if a.val = 1 then b.val
      else if b.val = 1 then a.val
      else if a.val = 2 && b.val = 2 then 3
      else if a.val = 3 && b.val = 3 then 2
      else 1)
def add3 (a b : Fin 3) : Fin 3 := f3 (a.val + b.val)
def mul3 (a b : Fin 3) : Fin 3 := f3 (a.val * b.val)
def root4 (n : Nat) : Fin 4 := f4 (if n % 3 = 0 then 1 else if n % 3 = 1 then 2 else 3)
def root3 (n : Nat) : Fin 3 := f3 (if n % 2 = 0 then 1 else 2)
def triple (x y z : Fin 4) (i : Fin 3) : Fin 4 :=
  if i.val = 0 then x else if i.val = 1 then y else z
def pair (x y : Fin 3) (i : Fin 2) : Fin 3 :=
  if i.val = 0 then x else y

def forward4 (v : Fin 3 → Fin 4) (a : Fin 3) : Fin 4 :=
  add4 (add4 (v 0) (mul4 (root4 (2*a.val)) (v 1)))
       (mul4 (root4 a.val) (v 2))
def inverse4 (v : Fin 3 → Fin 4) (t : Fin 3) : Fin 4 :=
  add4 (add4 (v 0) (mul4 (root4 t.val) (v 1)))
       (mul4 (root4 (2*t.val)) (v 2))
def forward3 (v : Fin 2 → Fin 3) (a : Fin 2) : Fin 3 :=
  add3 (v 0) (mul3 (root3 a.val) (v 1))
def inverse3 (v : Fin 2 → Fin 3) (t : Fin 2) : Fin 3 :=
  mul3 (f3 2) (add3 (v 0) (mul3 (root3 t.val) (v 1)))

-- The finite coefficient tables, including the nontrivial normalization.
theorem inverse4_table : ∀ x y z : Fin 4, ∀ t : Fin 3,
    inverse4 (forward4 (triple x y z)) t = triple x y z t := by decide
theorem inverse3_table : ∀ x y : Fin 3, ∀ t : Fin 2,
    inverse3 (forward3 (pair x y)) t = pair x y t := by decide

theorem triple_eta (v : Fin 3 → Fin 4) : triple (v 0) (v 1) (v 2) = v := by
  funext t
  have ht : t.val = 0 ∨ t.val = 1 ∨ t.val = 2 := by omega
  rcases ht with h | h | h
  · have e : t = 0 := Fin.ext h
    subst t; rfl
  · have e : t = 1 := Fin.ext h
    subst t; rfl
  · have e : t = 2 := Fin.ext h
    subst t; rfl

theorem pair_eta (v : Fin 2 → Fin 3) : pair (v 0) (v 1) = v := by
  funext t
  have ht : t.val = 0 ∨ t.val = 1 := by omega
  rcases ht with h | h
  · have e : t = 0 := Fin.ext h
    subst t; rfl
  · have e : t = 1 := Fin.ext h
    subst t; rfl

theorem inverse4_forward4 (v : Fin 3 → Fin 4) : inverse4 (forward4 v) = v := by
  calc
    inverse4 (forward4 v) = inverse4 (forward4 (triple (v 0) (v 1) (v 2))) :=
      congrArg (fun w => inverse4 (forward4 w)) (triple_eta v).symm
    _ = triple (v 0) (v 1) (v 2) := funext (inverse4_table (v 0) (v 1) (v 2))
    _ = v := triple_eta v

theorem inverse3_forward3 (v : Fin 2 → Fin 3) : inverse3 (forward3 v) = v := by
  calc
    inverse3 (forward3 v) = inverse3 (forward3 (pair (v 0) (v 1))) :=
      congrArg (fun w => inverse3 (forward3 w)) (pair_eta v).symm
    _ = pair (v 0) (v 1) := funext (inverse3_table (v 0) (v 1))
    _ = v := pair_eta v

-- Positive argument translation multiplies the negative-exponent transform
-- by the positive character. Check explicitly with the actual encodings.
theorem translation4_table : ∀ x y z : Fin 4, ∀ j a : Fin 3,
    forward4 (fun t => triple x y z (f3 (t.val + j.val))) a =
      mul4 (root4 (a.val*j.val)) (forward4 (triple x y z) a) := by decide
theorem translation3_table : ∀ x y : Fin 3, ∀ j a : Fin 2,
    forward3 (fun t => pair x y (f2 (t.val + j.val))) a =
      mul3 (root3 (a.val*j.val)) (forward3 (pair x y) a) := by decide

theorem translation4 (v : Fin 3 → Fin 4) (j a : Fin 3) :
    forward4 (fun t => v (f3 (t.val + j.val))) a =
      mul4 (root4 (a.val*j.val)) (forward4 v a) := by
  exact (triple_eta v) ▸ translation4_table (v 0) (v 1) (v 2) j a

theorem translation3 (v : Fin 2 → Fin 3) (j a : Fin 2) :
    forward3 (fun t => v (f2 (t.val + j.val))) a =
      mul3 (root3 (a.val*j.val)) (forward3 v a) := by
  exact (pair_eta v) ▸ translation3_table (v 0) (v 1) j a

-- Fiberwise transform along an arbitrary coordinate: the one-coordinate
-- inverse suffices, and may be iterated across five tame coordinates.
theorem fiberInverse4 {ι : Type} (v : ι → Fin 3 → Fin 4) :
    (fun i => inverse4 (forward4 (v i))) = v :=
  funext fun i => inverse4_forward4 (v i)
theorem fiberInverse3 {ι : Type} (v : ι → Fin 2 → Fin 3) :
    (fun i => inverse3 (forward3 (v i))) = v :=
  funext fun i => inverse3_forward3 (v i)

#print axioms inverse4_table
#print axioms inverse3_table
#print axioms triple_eta
#print axioms pair_eta
#print axioms inverse4_forward4
#print axioms inverse3_forward3
#print axioms translation4_table
#print axioms translation3_table
#print axioms translation4
#print axioms translation3
#print axioms fiberInverse4
#print axioms fiberInverse3
end HodgeTameLocalDFT
