
def strictInc358 : List Nat -> Prop
  | [] => True
  | x :: xs => (forall y, y ∈ xs -> x < y) /\ strictInc358 xs

theorem step358_A_block_leads_not_distinct : ¬ ([0, 0] : List Nat).Nodup := by decide
theorem step358_A_rref_pivots_ok : strictInc358 [0] ∧ ([0] : List Nat).Nodup :=
  ⟨⟨fun y hy => (List.not_mem_nil hy).elim, trivial⟩, by decide⟩
theorem step358_B_chrono_not_increasing : ¬ strictInc358 [1, 0] := by
  intro h
  have h10 : (1 : Nat) < 0 := h.1 0 (by decide)
  omega
theorem step358_B_rref_pivots_ok : strictInc358 [0, 1] ∧ ([0, 1] : List Nat).Nodup :=
  ⟨⟨fun y hy => by rw [List.mem_singleton] at hy; omega, ⟨fun y hy => (List.not_mem_nil hy).elim, trivial⟩⟩, by decide⟩
theorem step358_A_concat_len_gt_rank : [0, 0].length = 2 ∧ ¬ ([0,0] : List Nat).length = 1 := by decide
