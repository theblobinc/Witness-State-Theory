import HodgeCubePuncturePrimitive

/-! UNQUALIFIED DRAFT: VM1 compile admission and receipt read timed out.
Rank-one gate for actual puncture orientation. The already
qualified integral left inverse of the ordered class map becomes an
actual two-sided isomorphism once the actual homology is known
additively isomorphic to ℤ. The chosen orientation functional is
the forward map, not an arbitrary sign choice. Rank one is an
explicit hypothesis of this module, not claimed here. -/

namespace WST.Hodge.CubePunctureOrientedRankOne
open CategoryTheory
open WST.Hodge.AffineSingularBoundary
open WST.Hodge.CubePunctureChainOrientation WST.Hodge.CubePuncturePrimitive
noncomputable section

theorem int_rank_one_split_bijective {H : Type*} [AddCommGroup H]
    (e : H ≃+ ℤ) (f : H →+ ℤ) (g : ℤ →+ H)
    (hfg : ∀ z : ℤ, f (g z) = z) :
    Function.Bijective f := by
  have hform (x : H) : f x = e x * f (e.symm 1) := by
    have hx : x = e x • e.symm (1 : ℤ) := by
      apply e.injective
      rw [map_zsmul,e.apply_symm_apply]
      simp
    calc
      f x = f (e x • e.symm 1) := congrArg f hx
      _ = e x • f (e.symm 1) := f.map_zsmul _ _
      _ = _ := by simp
  have ht : f (e.symm 1) ≠ 0 := by
    intro h
    have hu := hfg 1
    rw [hform,h,mul_zero] at hu
    exact zero_ne_one hu
  refine ⟨?_,fun z => ⟨g z,hfg z⟩⟩
  intro x y hxy
  apply e.injective
  rw [hform x,hform y] at hxy
  exact mul_right_cancel₀ ht hxy

/-- The actual homology orientation is bijective provided actual local
rank one is independently established. -/
theorem punctureOrientation_bijective (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)
    (rankOne : (punctureC n).homology (n+1) ≃+ ℤ) :
    Function.Bijective (punctureHomologyOrientation n ε hp hε) := by
  let f : (punctureC n).homology (n+1) →+ ℤ :=
    (punctureHomologyOrientation n ε hp hε).hom.toAddMonoidHom
  let g : ℤ →+ (punctureC n).homology (n+1) :=
    (punctureClassMap n ε hp hε).hom.toAddMonoidHom
  have hfg : ∀ z : ℤ, f (g z) = z := by
    intro z
    exact congrArg (fun u : Coeff ⟶ Coeff => u z) (punctureClass_split_unit n ε hp hε)
  exact int_rank_one_split_bijective rankOne f g hfg

/-- The actual previously qualified left inverse is also a right
inverse when the actual puncture homology has rank one. -/
theorem punctureOrientation_inv (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)
    (rankOne : (punctureC n).homology (n+1) ≃+ ℤ) :
    punctureHomologyOrientation n ε hp hε ≫ punctureClassMap n ε hp hε = 𝟙 _ := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  apply (punctureOrientation_bijective n ε hp hε rankOne).1
  change punctureHomologyOrientation n ε hp hε
      (punctureClassMap n ε hp hε (punctureHomologyOrientation n ε hp hε x)) =
      punctureHomologyOrientation n ε hp hε x
  exact congrArg (fun u : Coeff ⟶ Coeff => u (punctureHomologyOrientation n ε hp hε x))
    (punctureClass_split_unit n ε hp hε)

/-- The canonical oriented isomorphism itself, with the actual
functional as forward map and the actual ordered cube class map inverse. -/
def punctureOrientedIso (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)
    (rankOne : (punctureC n).homology (n+1) ≃+ ℤ) :
    (punctureC n).homology (n+1) ≅ Coeff where
  hom := punctureHomologyOrientation n ε hp hε
  inv := punctureClassMap n ε hp hε
  hom_inv_id := punctureOrientation_inv n ε hp hε rankOne
  inv_hom_id := punctureClass_split_unit n ε hp hε

theorem punctureOrientedIso_unit (n : ℕ) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2)
    (rankOne : (punctureC n).homology (n+1) ≃+ ℤ) :
    (punctureOrientedIso n ε hp hε rankOne).hom (punctureClass n ε hp hε) = 1 :=
  congrArg (fun u : Coeff ⟶ Coeff => u 1) (punctureClass_split_unit n ε hp hε)

#print axioms int_rank_one_split_bijective
#print axioms punctureOrientation_bijective
#print axioms punctureOrientation_inv
#print axioms punctureOrientedIso
#print axioms punctureOrientedIso_unit
end
end WST.Hodge.CubePunctureOrientedRankOne
