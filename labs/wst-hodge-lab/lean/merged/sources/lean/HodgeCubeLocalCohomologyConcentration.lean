import HodgeProjectiveHomologyDual

/-! Actual integral point-support cohomology of every positive-dimensional
cube is concentrated in its dimension, with the top group infinite
cyclic. The actual dual of the relative singular chain complex is used;
degreewise projectivity and actual homology concentration allow a
qualified chain homotopy splitting, not an assumed universal coefficient
theorem. No global Thom class or global geometric theorem is asserted. -/
namespace WST.Hodge.CubeLocalCohomologyConcentration
open CategoryTheory Limits
open WST.Hodge.ModuleCatConnecting WST.Hodge.ProjectiveHomologySplitting
open WST.Hodge.ProjectiveHomologyDual WST.Hodge.SmallRelativeIntegralCochains
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubePuncturePairSupport WST.Hodge.CubeRadialHomotopy
open WST.Hodge.CubeLocalConcentration WST.Hodge.SphereRankOne
open WST.Hodge.CubeRadialPair WST.Hodge.CubeSimplexGeometry
noncomputable section
set_option maxHeartbeats 6000000
set_option maxRecDepth 10000

abbrev C (n : ℕ) := relativeComplex (X n) (puncturedSet n)

def localRankOne (n : ℕ) : (C n).homology (n+1) ≃+ ℤ :=
  (cubeLocalSphereEquivAny n n).trans (sphereRankOne n)

theorem homology_projective (n k : ℕ) : Module.Projective ℤ ((C n).homology k) := by
  by_cases hk : k = n+1
  · subst k
    let e : (C n).homology (n+1) ≃ₗ[ℤ] ℤ := (localRankOne n).toIntLinearEquiv
    exact Module.Projective.of_split e.toLinearMap e.symm.toLinearMap (by
      ext x
      exact e.symm_apply_apply x)
  · have hz := cubeLocal_off_top n k hk
    exact Module.Projective.of_split (0 : (C n).homology k →ₗ[ℤ] ℤ)
      (0 : ℤ →ₗ[ℤ] (C n).homology k) (by
        ext x
        have hx := congrArg (fun f : (C n).homology k ⟶ (C n).homology k => f x)
          ((IsZero.iff_id_eq_zero _).mp hz)
        exact hx.symm)

def localDualIso (n k : ℕ) :
    (dualComplex (C n)).homology k ≅ dualObj ((C n).homology k) :=
  actualCohomologyDualIso (C n) (relative_degree_projective (X n) (puncturedSet n))
    (homology_projective n) k

theorem dual_isZero_of_isZero (M : ModuleCat.{0} ℤ) (hM : IsZero M) :
    IsZero (dualObj M) := by
  apply (IsZero.iff_id_eq_zero _).mpr
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro φ
  apply LinearMap.ext
  intro x
  have hx := congrArg (fun f : M ⟶ M => f x) ((IsZero.iff_id_eq_zero _).mp hM)
  change x = 0 at hx
  change φ x = 0
  rw [hx,map_zero]

theorem localCohomology_off_top (n k : ℕ) (h : k ≠ n+1) :
    IsZero ((dualComplex (C n)).homology k) :=
  (dual_isZero_of_isZero _ (cubeLocal_off_top n k h)).of_iso (localDualIso n k)

def dualIntEquiv {M : ModuleCat.{0} ℤ} (e : M ≃ₗ[ℤ] ℤ) :
    (M →ₗ[ℤ] ℤ) ≃ₗ[ℤ] ℤ where
  toFun f := f (e.symm 1)
  invFun a := a • e.toLinearMap
  left_inv f := by
    apply LinearMap.ext
    intro x
    change f (e.symm 1) • e x = f x
    have hx : e x • e.symm 1 = x := by
      have h := e.symm.toLinearMap.toAddMonoidHom.map_zsmul (e x) (1 : ℤ)
      change e.symm (e x • (1 : ℤ)) = e x • e.symm 1 at h
      rw [zsmul_eq_mul,mul_one] at h
      change e.symm (e x) = e x • e.symm 1 at h
      exact h.symm.trans (e.symm_apply_apply x)
    have hf := f.toAddMonoidHom.map_zsmul (e x) (e.symm 1)
    change f (e x • e.symm 1) = e x • f (e.symm 1) at hf
    rw [hx] at hf
    rw [hf,zsmul_eq_mul,zsmul_eq_mul,mul_comm]
    simp
  right_inv a := by
    change a • e (e.symm 1) = a
    rw [e.apply_symm_apply]
    simp [zsmul_eq_mul]
  map_add' f g := rfl
  map_smul' a f := rfl

def localCohomology_top_equiv (n : ℕ) :
    (dualComplex (C n)).homology (n+1) ≃ₗ[ℤ] ℤ :=
  ((isoAddEquiv (localDualIso n (n+1))).toIntLinearEquiv).trans
    (dualIntEquiv (localRankOne n).toIntLinearEquiv)

#print axioms localRankOne
#print axioms homology_projective
#print axioms localDualIso
#print axioms dual_isZero_of_isZero
#print axioms localCohomology_off_top
#print axioms dualIntEquiv
#print axioms localCohomology_top_equiv
end
end WST.Hodge.CubeLocalCohomologyConcentration
