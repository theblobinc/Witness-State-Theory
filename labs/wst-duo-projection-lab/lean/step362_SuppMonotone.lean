/-
Step 362: canonical supplementary sets are monotone along the
observability chain — the bridge between step 360 (prefix monotonicity
of canonical pivots: pivots(O_k) subset pivots(O_{k+1})) and step 361
(the supplementary construction at canonical pivots). Engine
(step362_engine_counts.json, exact rational): on 300 random chains
every adjacent pair has pivot inclusion, supplementary-set reverse
inclusion, and non-increasing D_unresolved; the canonical supplement
reconstructs exactly at every k; an empty supplement stays empty.
Formal content: the counterexample chains A (supp constant [1]) and B
(supp [0] then [] then []), with the subset relations as decidable
Bool checks. No sorry/admit, no custom axioms.
First compile checks: decide on the Bool subset function.
-/
def supp362 (n : Nat) (pivots : List Nat) : List Nat :=
  (List.range n).filter (fun c => !(pivots.contains c))

def subsetB (a b : List Nat) : Bool := a.all (fun c => b.contains c)

/-- B chain: supp at k=1 is [0] (canonical pivots [1] for P = [0 1]). -/
theorem step362_cexB_supp_k1 : supp362 2 [1] = [0] := by decide
/-- B chain: supp at k=2 is [] (canonical pivots [0,1] for the swap stack). -/
theorem step362_cexB_supp_k2 : supp362 2 [0, 1] = [] := by decide
/-- B chain monotonicity: supp(k=2) subset supp(k=1), and D drops 1 -> 0. -/
theorem step362_cexB_mono : subsetB (supp362 2 [0, 1]) (supp362 2 [1]) = true /\ (supp362 2 [0, 1]).length <= (supp362 2 [1]).length := by decide
/-- A chain: supp constant [1] at every k (pivots stay [0]); D constant 1. -/
theorem step362_cexA_const : supp362 2 [0] = [1] /\ subsetB (supp362 2 [0]) (supp362 2 [0]) = true := by decide
/-- Terminal: the empty supplement is a subset of every supplement. -/
theorem step362_empty_terminal : subsetB ([] : List Nat) (supp362 2 [1]) = true /\ subsetB ([] : List Nat) (supp362 3 []) = true := by decide
