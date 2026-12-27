-- Unqualified draft. Exact finite and transport statements; no compilation receipt yet.
import HodgeTameLocalDFT
namespace HodgeTameCanonicalCRT
open HodgeTameLocalDFT
set_option maxHeartbeats 3000000

def six (n : Nat) : Fin 6 := ⟨n % 6, by omega⟩
-- Modulo 2: wild order 2, tame order 3; modulo 3: wild order 3, tame order 2.
def crt4 (w : Fin 2) (t : Fin 3) : Fin 6 := six (3*w.val+2*t.val)
def crt3 (w : Fin 3) (t : Fin 2) : Fin 6 := six (2*w.val+3*t.val)
def decode4 (g : Fin 6) : Fin 2 × Fin 3 := (f2 g.val, f3 (2*g.val))
def decode3 (g : Fin 6) : Fin 3 × Fin 2 := (f3 (2*g.val), f2 g.val)

theorem decode_crt4 : ∀ (w : Fin 2) (t : Fin 3), decode4 (crt4 w t) = (w,t) := by decide
theorem decode_crt3 : ∀ (w : Fin 3) (t : Fin 2), decode3 (crt3 w t) = (w,t) := by decide
theorem crt_decode4 : ∀ g : Fin 6, crt4 (decode4 g).1 (decode4 g).2 = g := by decide
theorem crt_decode3 : ∀ g : Fin 6, crt3 (decode3 g).1 (decode3 g).2 = g := by decide
theorem crt_add4 : ∀ (w w' : Fin 2) (t t' : Fin 3),
    six ((crt4 w t).val+(crt4 w' t').val) =
      crt4 (f2 (w.val+w'.val)) (f3 (t.val+t'.val)) := by decide
theorem crt_add3 : ∀ (w w' : Fin 3) (t t' : Fin 2),
    six ((crt3 w t).val+(crt3 w' t').val) =
      crt3 (f3 (w.val+w'.val)) (f2 (t.val+t'.val)) := by decide

-- Normalize the shifted base q*w+s into canonical q*u+p*r.
def base4 (w : Fin 2) (s : Fin 6) := decode4 (six (3*w.val+s.val))
def base3 (w : Fin 3) (s : Fin 6) := decode3 (six (2*w.val+s.val))

theorem canonical4_index : ∀ (w : Fin 2) (s : Fin 6) (t : Fin 3),
    six (3*w.val+2*t.val+s.val) =
      crt4 (base4 w s).1 (f3 (t.val+(base4 w s).2.val)) := by decide
theorem canonical3_index : ∀ (w : Fin 3) (s : Fin 6) (t : Fin 2),
    six (2*w.val+3*t.val+s.val) =
      crt3 (base3 w s).1 (f2 (t.val+(base3 w s).2.val)) := by decide

-- Positive phase retained by the canonical cache.
theorem canonical4_shift (v : Fin 6 → Fin 4) (w : Fin 2) (s : Fin 6) (a : Fin 3) :
    forward4 (fun t => v (six (3*w.val+2*t.val+s.val))) a =
      mul4 (root4 (a.val*(base4 w s).2.val))
        (forward4 (fun t => v (crt4 (base4 w s).1 t)) a) := by
  have h : (fun t : Fin 3 => v (six (3*w.val+2*t.val+s.val))) =
      (fun t : Fin 3 => v (crt4 (base4 w s).1 (f3 (t.val+(base4 w s).2.val)))) :=
    funext fun t => congrArg v (canonical4_index w s t)
  rw [h]
  exact translation4 (fun t => v (crt4 (base4 w s).1 t)) (base4 w s).2 a

theorem canonical3_shift (v : Fin 6 → Fin 3) (w : Fin 3) (s : Fin 6) (a : Fin 2) :
    forward3 (fun t => v (six (2*w.val+3*t.val+s.val))) a =
      mul3 (root3 (a.val*(base3 w s).2.val))
        (forward3 (fun t => v (crt3 (base3 w s).1 t)) a) := by
  have h : (fun t : Fin 2 => v (six (2*w.val+3*t.val+s.val))) =
      (fun t : Fin 2 => v (crt3 (base3 w s).1 (f2 (t.val+(base3 w s).2.val)))) :=
    funext fun t => congrArg v (canonical3_index w s t)
  rw [h]
  exact translation3 (fun t => v (crt3 (base3 w s).1 t)) (base3 w s).2 a

#print axioms decode_crt4
#print axioms decode_crt3
#print axioms crt_decode4
#print axioms crt_decode3
#print axioms crt_add4
#print axioms crt_add3
#print axioms canonical4_index
#print axioms canonical3_index
#print axioms canonical4_shift
#print axioms canonical3_shift
end HodgeTameCanonicalCRT
