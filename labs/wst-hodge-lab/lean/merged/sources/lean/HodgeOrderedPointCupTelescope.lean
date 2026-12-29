import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
/-! Uniform finite alternating deletion identity for arbitrary
integer point-value arrays. The product of consecutive differences
is a cocycle under ordered vertex deletion. This is purely finite
algebra, independent of singular chains. -/
namespace WST.Hodge.OrderedPointCupTelescope
open scoped BigOperators
set_option maxHeartbeats 5000000

def deleteIndex (j k : ℕ) : ℕ := if k<j then k else k+1

def faceProd (d : ℕ) (F : ℕ → ℕ → ℤ) (j : ℕ) : ℤ :=
  ∏ i ∈ Finset.range d, (F i (deleteIndex j (i+1))-F i (deleteIndex j i))

theorem faceProd_succ (d : ℕ) (F : ℕ → ℕ → ℤ) (j : ℕ) :
    faceProd (d+1) F j = faceProd d F j *
      (F d (deleteIndex j (d+1))-F d (deleteIndex j d)) := by
  unfold faceProd
  rw [Finset.prod_range_succ]

theorem faceProd_stable (d : ℕ) (F : ℕ → ℕ → ℤ) (j k : ℕ)
    (hj : d<j) (hk : d<k) :
    faceProd d F j=faceProd d F k := by
  unfold faceProd
  apply Finset.prod_congr rfl
  intro i hi
  have h : i<d := Finset.mem_range.mp hi
  simp [deleteIndex,show i+1<j by omega,show i<j by omega,
    show i+1<k by omega,show i<k by omega]

theorem faceProd_early (d : ℕ) (F : ℕ → ℕ → ℤ) (j : ℕ) (h : j≤d) :
    faceProd (d+1) F j=faceProd d F j*(F d (d+2)-F d (d+1)) := by
  rw [faceProd_succ]
  simp [deleteIndex,show ¬ d+1<j by omega,show ¬ d<j by omega]

theorem faceProd_bridge (d : ℕ) (F : ℕ → ℕ → ℤ) :
    faceProd (d+1) F (d+1)=faceProd d F (d+1)*(F d (d+2)-F d d) := by
  rw [faceProd_succ]
  simp [deleteIndex]

theorem faceProd_final (d : ℕ) (F : ℕ → ℕ → ℤ) :
    faceProd (d+1) F (d+2)=faceProd d F (d+1)*(F d (d+1)-F d d) := by
  rw [faceProd_succ,faceProd_stable d F (d+2) (d+1) (by omega) (by omega)]
  simp [deleteIndex,show d+1<d+2 by omega,show d<d+2 by omega]

theorem alternating_deletion (d : ℕ) (F : ℕ → ℕ → ℤ) :
    ∑ j ∈ Finset.range (d+2), (-1 : ℤ)^j * faceProd d F j=0 := by
  induction d with
  | zero =>
    simp [faceProd,Finset.sum_range_succ]
  | succ d ih =>
    rw [Finset.sum_range_succ,Finset.sum_range_succ]
    have hsum : (∑ j ∈ Finset.range (d+1), (-1 : ℤ)^j * faceProd (d+1) F j)=
        (∑ j ∈ Finset.range (d+1), (-1 : ℤ)^j * faceProd d F j) *
        (F d (d+2)-F d (d+1)) := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro j hj
      rw [faceProd_early d F j (Nat.lt_succ_iff.mp (Finset.mem_range.mp hj))]
      ring
    rw [Finset.sum_range_succ] at ih
    have hs : (∑ j ∈ Finset.range (d+1), (-1 : ℤ)^j * faceProd d F j)=
        -((-1 : ℤ)^(d+1)*faceProd d F (d+1)) := by omega
    rw [hsum,hs,faceProd_bridge,faceProd_final]
    simp only [pow_succ]
    ring

#print axioms faceProd_succ
#print axioms faceProd_stable
#print axioms faceProd_early
#print axioms faceProd_bridge
#print axioms faceProd_final
#print axioms alternating_deletion
end WST.Hodge.OrderedPointCupTelescope
