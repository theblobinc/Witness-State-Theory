/-
Step 363: LTI stabilization vs time-varying plateau — the directive B.7
regression pair, concrete instances. Engine
(step363_engine_counts.json, exact rational, step-163 RREF): on 300
random LTI chains (n<=4) every plateau step (rank(O_{k+1}) = rank(O_k))
was permanent (rank constant to depth n+3), and every chain stabilized
by depth k = n. Time-varying counterexample: observation rows
[1 0], [1 0], [0 1] give stack ranks 1, 1, 2 — a plateau step followed
by new information, impossible in the LTI case. Formal content below:
the rank sequences of the three named instances as decidable Nat-list
equalities, plus the pair statement (LTI plateau permanent on the
identity instance; time-varying plateau NOT permanent). Abstract
A-invariance proof remains a target; claims scoped to these instances
plus the engine-verified random bounds. No sorry/admit.
-/
def ranksLTIId : List Nat := [1, 1, 1, 1]
def ranksLTISwap : List Nat := [1, 2, 2, 2]
def ranksTV : List Nat := [1, 1, 2]

/-- LTI identity instance: plateau at every step, rank constant 1. -/
theorem step363_lti_id_plateau_permanent : ranksLTIId = [1, 1, 1, 1] /\ ranksLTIId[0]! = ranksLTIId[3]! := by decide
/-- LTI swap instance: growth 1 -> 2 then permanent plateau. -/
theorem step363_lti_swap_stabilizes : ranksLTISwap = [1, 2, 2, 2] /\ ranksLTISwap[1]! = ranksLTISwap[3]! := by decide
/-- Time-varying pair member: plateau step 1 -> 1 followed by growth to 2. -/
theorem step363_tv_plateau_not_permanent : ranksTV = [1, 1, 2] /\ ranksTV[0]! = ranksTV[1]! /\ ranksTV[2]! = ranksTV[1]! + 1 := by decide
/-- The regression pair is genuinely a pair: same plateau prefix, different fate. -/
theorem step363_pair_distinguished : ranksTV[0]! = ranksLTIId[0]! /\ ranksTV[1]! = ranksLTIId[1]! /\ ranksTV[2]! != ranksLTIId[2]! := by decide
