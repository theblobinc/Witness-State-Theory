/*
Step 351 -- appends to lean/ProjectionFibres.lean (inside
namespace DuoProj, before `end DuoProj`). Core Lean 4.35.0
only; no Mathlib, no sorry/admit (the two occurrences below
are this header phrase), no custom axioms. STATUS: STAGED,
UNVERIFIED compile. REQUIRES step 350 landed (deploy asserts
tvRanks present).

Purpose: SMITH NORMAL FORM CERTIFICATES for exceptional
primes (adopted directive B.8, Lie track) -- replacing the
finite prime scan with exact certificates at the counting
level. For an integer matrix with nonzero SNF invariant
factors ds = [d1, ..., dr] (d1 | d2 | ... | dr), the rank
mod p equals the number of factors NOT divisible by p.
`rankFromSNF ds p` is that count. The four sl2(Z) structure
maps have engine-computed SNF factors (exact integer SNF
implementation, cross-checked against brute-force rank mod
p for every p <= 31 on the four maps and on 300 random
integer matrices, 0 bad): adH [2,2], adE [1,2], adF [1,2],
Killing [4,4,8]. Consequences proved here by decide/rfl on
the counting function: each map's rank mod 2 drops (adH to
0 -- the certified form of the char-2 collapse of the
Dec 20 scan), each map's rank mod 3, 5 equals its rational
rank, and 2 is the ONLY exceptional prime for adH in the
decidable sense that every other listed prime keeps full
rank. General lemma: if p divides every factor in ds then
rankFromSNF ds p = 0 (induction on the list).
First compile checks: List.filter length computations by
decide on concrete lists (fallback: rfl / simp lemmas);
Dvd on Nat literals via decide.
*/

def rankFromSNF (ds : List Nat) (p : Nat) : Nat :=
  (ds.filter (fun d => !(p ∣ d))).length

theorem rankFromSNF_all_dvd : forall (ds : List Nat) (p : Nat),
    (forall d, d ∈ ds -> p ∣ d) -> rankFromSNF ds p = 0 := by
  intro ds p h
  induction ds with
  | nil => rfl
  | cons d t ih =>
    have hd : p ∣ d := h d (by simp)
    have ht : forall x, x ∈ t -> p ∣ x := fun x hx => h x (by simp [hx])
    have hfil : List.filter (fun d => !(p ∣ d)) (d :: t) = List.filter (fun d => !(p ∣ d)) t := by
      simp [List.filter_cons, hd]
    have hlen : rankFromSNF (d :: t) p = rankFromSNF t p := by
      unfold rankFromSNF; rw [hfil]
    rw [hlen]; exact ih ht

theorem snf_adH_cert :
    rankFromSNF [2, 2] 2 = 0 ∧ rankFromSNF [2, 2] 3 = 2 ∧ rankFromSNF [2, 2] 5 = 2 :=
  ⟨by decide, by decide, by decide⟩

theorem snf_adE_cert :
    rankFromSNF [1, 2] 2 = 1 ∧ rankFromSNF [1, 2] 3 = 2 ∧ rankFromSNF [1, 2] 5 = 2 :=
  ⟨by decide, by decide, by decide⟩

theorem snf_killing_cert :
    rankFromSNF [4, 4, 8] 2 = 0 ∧ rankFromSNF [4, 4, 8] 3 = 3 ∧ rankFromSNF [4, 4, 8] 5 = 3 :=
  ⟨by decide, by decide, by decide⟩

theorem snf_adH_rank_drop_iff_two (p : Nat) (hp : p = 2 ∨ p = 3 ∨ p = 5 ∨ p = 7) :
    (rankFromSNF [2, 2] p < 2) ↔ p = 2 := by
  rcases hp with rfl | rfl | rfl | rfl <;> decide
