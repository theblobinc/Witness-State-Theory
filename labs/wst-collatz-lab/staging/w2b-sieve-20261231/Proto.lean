
namespace W2BProto

def sieveStep (n : Nat) : Nat := if n % 2 = 0 then n / 2 else 3 * n + 1

def evens : Nat -> Nat -> Nat
  | 0, _ => 0
  | t + 1, n => (if n % 2 = 0 then 1 else 0) + evens t (sieveStep n)

def odds : Nat -> Nat -> Nat
  | 0, _ => 0
  | t + 1, n => (if n % 2 = 1 then 1 else 0) + odds t (sieveStep n)

theorem t1 : ([231, 383] : List Nat).Forall
    (fun r => evens 19 r = 12 ∧ odds 19 r = 7) := by
  decide +kernel

theorem t2 : (([231, 383] : List Nat).all
    (fun r => evens 19 r == 12 && odds 19 r == 7)) = true := by
  decide +kernel

theorem t3 (r : Nat) (hr : r ∈ ([231, 383] : List Nat)) :
    evens 19 r = 12 ∧ odds 19 r = 7 :=
  List.forall_iff_forall_mem.mp t1 r hr

end W2BProto
