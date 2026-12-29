import HodgeProjectiveCycleSection
import HodgeAdjacentChainContraction

/-! All degrees of an explicitly exact bounded-below projective integral chain
complex. This provides a chosen contraction, not geometric acyclicity. -/
namespace WST.Hodge.ProjectiveExactContraction

open WST.Hodge
open WST.Hodge.AdjacentChainContraction

variable (C : ℕ → Type) [∀ n, AddCommGroup (C n)]
  [∀ n, Module.Projective ℤ (C n)]
  (d : ∀ n, C (n+1) →ₗ[ℤ] C n)
  (h0 : Function.Surjective (d 0))
  (he : ∀ n, LinearMap.range (d (n+1)) = LinearMap.ker (d n))

omit [∀ n, Module.Projective ℤ (C n)] in
include he in
theorem chain_zero (n : ℕ) (x : C (n+2)) : d n (d (n+1) x) = 0 := by
  have hx : d (n+1) x ∈ (d n).ker := by rw [← he n]; exact ⟨x, rfl⟩
  exact hx

/-- Convert the actual additive kernel into the actual linear kernel. -/
def addKerToLinKer {A B : Type} [AddCommGroup A] [AddCommGroup B]
    (f : A →ₗ[ℤ] B) : f.toAddMonoidHom.ker →+ f.ker where
  toFun z := ⟨z.val, z.property⟩
  map_zero' := rfl
  map_add' _ _ := rfl

noncomputable def sectionAdd (n : ℕ) : (d n).toAddMonoidHom.ker →+ C (n+2) :=
  (chosenCycleSection C d h0 he n).toAddMonoidHom.comp (addKerToLinKer (d n))

theorem sectionAdd_identity (n : ℕ) (z : (d n).toAddMonoidHom.ker) :
    d (n+1) (sectionAdd C d h0 he n z) = z.val := by
  have h := LinearMap.congr_fun (chosenCycleSection_identity C d h0 he n)
    (addKerToLinKer (d n) z)
  exact congrArg Subtype.val h

noncomputable def bottomAdd : C 0 →+ C 1 :=
  (Classical.choose (bottom_section C d h0)).toAddMonoidHom

theorem bottomAdd_identity (x : C 0) : d 0 (bottomAdd C d h0 x) = x :=
  LinearMap.congr_fun (Classical.choose_spec (bottom_section C d h0)) x

noncomputable def bottomKerAdd : (0 : C 0 →+ C 0).ker →+ C 1 :=
  (bottomAdd C d h0).comp (0 : C 0 →+ C 0).ker.subtype

theorem bottomKerAdd_identity (z : (0 : C 0 →+ C 0).ker) :
    d 0 (bottomKerAdd C d h0 z) = z.val :=
  bottomAdd_identity C d h0 z.val

/-- Degree zero is the bottom section; degree one uses the actual kernel of
d_0 and the zero lower map; higher degrees use adjacent projective sections. -/
noncomputable def contraction : (n : ℕ) → C n →+ C (n+1)
  | 0 => bottomAdd C d h0
  | 1 => homotopy (0 : C 0 →+ C 0) (d 0).toAddMonoidHom (fun _ => rfl)
      (bottomKerAdd C d h0) (bottomKerAdd_identity C d h0) (sectionAdd C d h0 he 0)
  | n+2 => homotopy (d n).toAddMonoidHom (d (n+1)).toAddMonoidHom
      (chain_zero C d he n) (sectionAdd C d h0 he n)
      (sectionAdd_identity C d h0 he n) (sectionAdd C d h0 he (n+1))

theorem contraction_bottom (x : C 0) : d 0 (contraction C d h0 he 0 x) = x :=
  bottomAdd_identity C d h0 x

theorem contraction_positive (n : ℕ) (x : C (n+1)) :
    d (n+1) (contraction C d h0 he (n+1) x) +
      contraction C d h0 he n (d n x) = x := by
  cases n with
  | zero =>
    change d 1 (homotopy (0 : C 0 →+ C 0) (d 0).toAddMonoidHom (fun _ => rfl)
      (bottomKerAdd C d h0) (bottomKerAdd_identity C d h0) (sectionAdd C d h0 he 0) x) +
      bottomAdd C d h0 (d 0 x) = x
    let z := projectToCycles (0 : C 0 →+ C 0) (d 0).toAddMonoidHom (fun _ => rfl)
      (bottomKerAdd C d h0) (bottomKerAdd_identity C d h0) x
    change d 1 (sectionAdd C d h0 he 0 z) + bottomAdd C d h0 (d 0 x) = x
    calc
      _ = z.val + bottomAdd C d h0 (d 0 x) :=
        congrArg (fun y => y + bottomAdd C d h0 (d 0 x)) (sectionAdd_identity C d h0 he 0 z)
      _ = x := by
        change x - bottomAdd C d h0 (d 0 x) + bottomAdd C d h0 (d 0 x) = x
        exact sub_add_cancel _ _
  | succ n =>
    cases n with
    | zero =>
      exact adjacent_contraction (0 : C 0 →+ C 0) (d 0).toAddMonoidHom
        (d 1).toAddMonoidHom (d 2).toAddMonoidHom (fun _ => rfl)
        (chain_zero C d he 0) (bottomKerAdd C d h0) (sectionAdd C d h0 he 0)
        (sectionAdd C d h0 he 1) (bottomKerAdd_identity C d h0)
        (sectionAdd_identity C d h0 he 0) (sectionAdd_identity C d h0 he 1) x
    | succ n =>
      exact adjacent_contraction (d n).toAddMonoidHom (d (n+1)).toAddMonoidHom
        (d (n+2)).toAddMonoidHom (d (n+3)).toAddMonoidHom
        (chain_zero C d he n) (chain_zero C d he (n+1))
        (sectionAdd C d h0 he n) (sectionAdd C d h0 he (n+1))
        (sectionAdd C d h0 he (n+2)) (sectionAdd_identity C d h0 he n)
        (sectionAdd_identity C d h0 he (n+1)) (sectionAdd_identity C d h0 he (n+2)) x

/-- The very same contraction is integral-linear. -/
noncomputable def contractionLinear (n : ℕ) : C n →ₗ[ℤ] C (n+1) :=
  (contraction C d h0 he n).toIntLinearMap

theorem contractionLinear_bottom :
    (d 0).comp (contractionLinear C d h0 he 0) = LinearMap.id := by
  ext x
  exact contraction_bottom C d h0 he x

theorem contractionLinear_positive (n : ℕ) :
    (d (n+1)).comp (contractionLinear C d h0 he (n+1)) +
      (contractionLinear C d h0 he n).comp (d n) = LinearMap.id := by
  ext x
  exact contraction_positive C d h0 he n x

variable {G : Type} [AddCommGroup G]

/-- Dual contraction at the bottom degree, by precomposition. -/
theorem dual_bottom (phi : C 0 →+ G) (x : C 0) :
    ((phi.comp (d 0).toAddMonoidHom).comp (contraction C d h0 he 0)) x = phi x := by
  change phi (d 0 (contraction C d h0 he 0 x)) = phi x
  rw [contraction_bottom]

/-- Dual contraction in every positive degree, for arbitrary additive functionals. -/
theorem dual_positive (n : ℕ) (phi : C (n+1) →+ G) (x : C (n+1)) :
    ((phi.comp (d (n+1)).toAddMonoidHom).comp (contraction C d h0 he (n+1))) x +
    ((phi.comp (contraction C d h0 he n)).comp (d n).toAddMonoidHom) x = phi x := by
  change phi (d (n+1) (contraction C d h0 he (n+1) x)) +
    phi (contraction C d h0 he n (d n x)) = phi x
  rw [← map_add, contraction_positive]

end WST.Hodge.ProjectiveExactContraction
