import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Ring
import HodgeNonlinearSixJacobianTerms
/-! Mathlib Matrix.det factorization for the actual split nonlinear
Jacobian matrix structure, over any commutative coefficient ring,
including formal polynomial rings. The two mixed derivative rows are
s+i*t and c*(s-i*t). The four actual layouts reindex by even
permutations, so the determinant is -2*i*c times the product of
the two block determinants. This independent matrix argument does
not compute dense polynomial expansions, geometric residue or rank. -/
namespace WST.Hodge.NonlinearSixJacobianMatrix
open WST.Hodge.NonlinearSixJacobianTerms (Layout layout standard aokiOrder cyclicOrder cubicScale)
open WST.Hodge.NonlinearFamilyProfiles (Family)
open Matrix Equiv
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000

abbrev Index := Fin 3 ⊕ Fin 3

def sRow : Index := .inl 2
def pRow : Index := .inr 0
def hRow : Index := .inr 1
def tRow : Index := .inr 2

theorem rows_ne : sRow ≠ tRow := by decide

def firstMix {R : Type} [CommRing R] (B : Matrix Index Index R) (I : R) :
    Matrix Index Index R := B.updateRow sRow (B sRow+I • B tRow)

def mixed {R : Type} [CommRing R] (B : Matrix Index Index R) (I c : R) :
    Matrix Index Index R :=
  let A := firstMix B I
  A.updateRow tRow (c • (A sRow+(-2*I) • A tRow))

theorem firstMix_det {R : Type} [CommRing R] (B : Matrix Index Index R) (I : R) :
    (firstMix B I).det=B.det := Matrix.det_updateRow_add_smul_self B rows_ne I

theorem mixed_det {R : Type} [CommRing R] (B : Matrix Index Index R) (I c : R) :
    (mixed B I c).det=(-2*I*c)*B.det := by
  let A := firstMix B I
  change (A.updateRow tRow (c • (A sRow+(-2*I) • A tRow))).det=_
  rw [Matrix.det_updateRow_smul,Matrix.det_updateRow_add,
    Matrix.det_updateRow_eq_zero rows_ne,Matrix.det_updateRow_smul]
  simp only [zero_add,Matrix.updateRow_eq_self]
  rw [show A.det=B.det from firstMix_det B I]
  ring

theorem mixed_s_entry {R : Type} [CommRing R] (B : Matrix Index Index R) (I c : R)
    (j : Index) : mixed B I c sRow j=B sRow j+I*B tRow j := by
  simp only [mixed,Matrix.updateRow_ne rows_ne,firstMix,Matrix.updateRow_self,Pi.add_apply,Pi.smul_apply,smul_eq_mul]

theorem mixed_t_entry {R : Type} [CommRing R] (B : Matrix Index Index R) (I c : R)
    (j : Index) : mixed B I c tRow j=c*(B sRow j-I*B tRow j) := by
  simp only [mixed,Matrix.updateRow_self,firstMix,Matrix.updateRow_ne (Ne.symm rows_ne),Pi.smul_apply,Pi.add_apply,smul_eq_mul]
  ring

theorem mixed_other_entry {R : Type} [CommRing R] (B : Matrix Index Index R) (I c : R)
    (r j : Index) (hs : r≠sRow) (ht : r≠tRow) :
    mixed B I c r j=B r j := by
  simp only [mixed,Matrix.updateRow_ne ht,firstMix,Matrix.updateRow_ne hs]

def standardRowPerm : Perm Index :=
  (Equiv.swap sRow pRow).trans (Equiv.swap pRow hRow)
def aokiRowPerm : Perm Index :=
  (Equiv.swap hRow tRow).trans (Equiv.swap pRow hRow)
def cyclicColPerm : Perm Index :=
  (Equiv.swap pRow hRow).trans (Equiv.swap hRow tRow)

def rowPerm (l : Layout) : Perm Index :=
  if l.reordered then aokiRowPerm else standardRowPerm
def colPerm (l : Layout) : Perm Index :=
  if l.cyclic then cyclicColPerm else Equiv.refl _

theorem standard_sign : Perm.sign standardRowPerm=1 := by
  rw [standardRowPerm,Perm.sign_trans,Perm.sign_swap (by decide : pRow≠hRow),
    Perm.sign_swap (by decide : sRow≠pRow)]
  decide

theorem aoki_sign : Perm.sign aokiRowPerm=1 := by
  rw [aokiRowPerm,Perm.sign_trans,Perm.sign_swap (by decide : pRow≠hRow),
    Perm.sign_swap (by decide : hRow≠tRow)]
  decide

theorem cyclic_sign : Perm.sign cyclicColPerm=1 := by
  rw [cyclicColPerm,Perm.sign_trans,Perm.sign_swap (by decide : hRow≠tRow),
    Perm.sign_swap (by decide : pRow≠hRow)]
  decide

theorem row_sign (l : Layout) : Perm.sign (rowPerm l)=1 := by
  cases l with
  | mk r cy sc => cases r <;> simp [rowPerm,standard_sign,aoki_sign]
theorem col_sign (l : Layout) : Perm.sign (colPerm l)=1 := by
  cases l with
  | mk r cy sc => cases cy <;> simp [colPerm,cyclic_sign]

def base {R : Type} [CommRing R] (L H : Matrix (Fin 3) (Fin 3) R) :
    Matrix Index Index R := Matrix.fromBlocks L 0 0 H

def actualMatrix {R : Type} [CommRing R] (l : Layout)
    (L H : Matrix (Fin 3) (Fin 3) R) (I : R) : Matrix Index Index R :=
  (mixed (base L H) I (l.secondScale : R)).reindex (rowPerm l) (colPerm l)

theorem actual_matrix_det {R : Type} [CommRing R] (l : Layout)
    (L H : Matrix (Fin 3) (Fin 3) R) (I : R) :
    (actualMatrix l L H I).det=(-2*I*(l.secondScale : R))*L.det*H.det := by
  unfold actualMatrix
  rw [Matrix.det_reindex,Perm.sign_trans,Perm.sign_symm,row_sign,col_sign]
  simp only [mul_one,one_mul,Units.val_one,Int.cast_one]
  rw [mixed_det]
  unfold base
  rw [Matrix.det_fromBlocks_zero₂₁]
  ring

theorem family_matrix_det {R : Type} [CommRing R] (f : Family)
    (L H : Matrix (Fin 3) (Fin 3) R) (I : R) :
    (actualMatrix (layout f) L H I).det=
      (-2*I*((layout f).secondScale : R))*L.det*H.det :=
  actual_matrix_det _ _ _ _

#print axioms rows_ne
#print axioms firstMix_det
#print axioms mixed_det
#print axioms mixed_s_entry
#print axioms mixed_t_entry
#print axioms mixed_other_entry
#print axioms standard_sign
#print axioms aoki_sign
#print axioms cyclic_sign
#print axioms row_sign
#print axioms col_sign
#print axioms actual_matrix_det
#print axioms family_matrix_det
end WST.Hodge.NonlinearSixJacobianMatrix
