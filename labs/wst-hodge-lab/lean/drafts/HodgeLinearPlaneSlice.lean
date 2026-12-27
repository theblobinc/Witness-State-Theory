import Mathlib

/-! Linear plane coordinate map for a single Fermat matching, and the
basis-independent pairing implication. The map is an actual split
surjective map of polynomial rings annihilating the sextic. The projective
scheme and fundamental-class API are not supplied by these definitions. -/
namespace WST.Hodge.LinearPlaneSlice
variable (K : Type*) [CommRing K]

abbrev P := MvPolynomial (Fin 6) K
abbrev Q := MvPolynomial (Fin 3) K

noncomputable def fermat : P K := ∑ i : Fin 6, MvPolynomial.X i ^ 6

noncomputable def planeCoords (a b c : K) (i : Fin 6) : Q K :=
  if i=0 then MvPolynomial.C a * MvPolynomial.X 0 else
  if i=1 then MvPolynomial.X 0 else
  if i=2 then MvPolynomial.C b * MvPolynomial.X 1 else
  if i=3 then MvPolynomial.X 1 else
  if i=4 then MvPolynomial.C c * MvPolynomial.X 2 else MvPolynomial.X 2

noncomputable def planeMap (a b c : K) : P K →+* Q K :=
  MvPolynomial.eval₂Hom MvPolynomial.C (planeCoords K a b c)

noncomputable def sectionMap : Q K →+* P K :=
  MvPolynomial.eval₂Hom MvPolynomial.C
    (fun i : Fin 3 => if i=0 then MvPolynomial.X 1 else
      if i=1 then MvPolynomial.X 3 else MvPolynomial.X 5)

theorem kills_fermat (a b c : K) (ha : a^6 = -1)
    (hb : b^6 = -1) (hc : c^6 = -1) :
    planeMap K a b c (fermat K) = 0 := by
  simp [fermat,Fin.sum_univ_succ,planeMap,planeCoords,mul_pow,
    ← map_pow,ha,hb,hc]

theorem section_identity (a b c : K) :
    (planeMap K a b c).comp (sectionMap K) = RingHom.id (Q K) := by
  apply MvPolynomial.hom_ext
  · intro r
    simp [planeMap,sectionMap]
  · intro i
    fin_cases i <;> simp [planeMap,sectionMap,planeCoords]

theorem plane_surjective (a b c : K) : Function.Surjective (planeMap K a b c) := by
  intro y
  exact ⟨sectionMap K y, DFunLike.congr_fun (section_identity K a b c) y⟩

noncomputable def planeOnFermat (a b c : K) (ha : a^6 = -1)
    (hb : b^6 = -1) (hc : c^6 = -1) :
    (P K ⧸ Ideal.span ({fermat K} : Set (P K))) →+* Q K :=
  Ideal.Quotient.lift _ (planeMap K a b c) (by
    intro r hr
    have hle : Ideal.span ({fermat K} : Set (P K)) ≤
        RingHom.ker (planeMap K a b c) := by
      rw [Ideal.span_le]
      intro x hx
      rw [Set.mem_singleton_iff] at hx
      subst x
      exact kills_fermat K a b c ha hb hc
    exact hle hr)

theorem planeOnFermat_surjective (a b c : K) (ha : a^6 = -1)
    (hb : b^6 = -1) (hc : c^6 = -1) :
    Function.Surjective (planeOnFermat K a b c ha hb hc) := by
  intro y
  obtain ⟨x,hx⟩ := plane_surjective K a b c y
  exact ⟨Ideal.Quotient.mk _ x,hx⟩

section Pairing
variable {F V : Type*} [Field F] [AddCommGroup V] [Module F V]

theorem distinct_characters_orthogonal
    (B : V →ₗ[F] V →ₗ[F] F) (g : V →ₗ[F] V)
    (preserves : ∀ x y, B (g x) (g y) = B x y)
    (x y : V) (a b : F) (hx : g x = a • x) (hy : g y = b • y)
    (h : a*b ≠ 1) : B x y = 0 := by
  have he := preserves x y
  rw [hx,hy] at he
  simp only [map_smul,LinearMap.smul_apply,smul_eq_mul] at he
  have hz : (a*b-1)*B x y = 0 := by linear_combination he
  exact (mul_eq_zero.mp hz).resolve_left (sub_ne_zero.mpr h)

theorem nonzero_of_pairing (B : V →ₗ[F] V →ₗ[F] F)
    (x y : V) (h : B x y ≠ 0) : x≠0 := by
  intro hx
  subst x
  simpa using h

end Pairing

-- Exact Chern coefficient arithmetic for clean intersections of planes
-- with k common phases (m=k-1). The excess theorem itself is classical.
def intersection (k : Nat) : Int :=
  if k=0 then 0 else if k=1 then 1 else if k=2 then -4 else 21

theorem excess_values :
    intersection 0 = 0 ∧ intersection 1 = 1 ∧
    intersection 2 = 2-6 ∧ intersection 3 = 3-3*6+36 := by decide

theorem self_pairing_primitive : (21 : ℚ) - 1/6 = 125/6 := by norm_num

theorem rational_block_det :
    (5184 : ℤ)*5184 - (-2592)*(-2592) = 20155392 := by decide

#print axioms kills_fermat
#print axioms section_identity
#print axioms plane_surjective
#print axioms planeOnFermat
#print axioms planeOnFermat_surjective
#print axioms distinct_characters_orthogonal
#print axioms nonzero_of_pairing
#print axioms excess_values
#print axioms self_pairing_primitive
#print axioms rational_block_det
end WST.Hodge.LinearPlaneSlice
