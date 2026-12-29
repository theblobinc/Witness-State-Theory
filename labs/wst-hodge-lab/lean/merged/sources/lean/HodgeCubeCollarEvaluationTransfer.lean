import HodgeCubeCollarComparisonTransport

/-! Transfer any closed integral degree-(d+1) collar-sum functional
to the genuine full collar-union relative pair along the actual inverse
comparison. Chain homotopy preserves its evaluation on the actual
ordered cube cycle. The explicit existence of a unit-evaluating collar
cocycle is a separate construction. -/

namespace WST.Hodge.CubeCollarEvaluationTransfer
open CategoryTheory CategoryTheory.Limits
open WST.Hodge.AffineSingularBoundary
open WST.Hodge.RelativeSingularCohomology
open WST.Hodge.CubeCollarCycle WST.Hodge.CubeCollarComparison
open WST.Hodge.CubeCollarFamilyKernel WST.Hodge.CubeCollarComparisonTransport
noncomputable section

/-- In positive degree, a genuine homotopy gives the same integral
evaluation on an actual cycle and closed target functional. -/
theorem homotopy_evaluation {C D : ChainComplex (ModuleCat.{0} ℤ) ℕ}
    {f g : C ⟶ D} (h : Homotopy f g) (n : ℕ)
    (z : Coeff ⟶ C.X (n+1)) (φ : D.X (n+1) ⟶ Coeff)
    (hz : z ≫ C.d (n+1) n = 0)
    (hφ : D.d (n+2) (n+1) ≫ φ = 0) :
    z ≫ f.f (n+1) ≫ φ = z ≫ g.f (n+1) ≫ φ := by
  have hh := h.comm (n+1)
  rw [Homotopy.dNext_succ_chainComplex,Homotopy.prevD_chainComplex] at hh
  have hleft :
      z ≫ (C.d (n+1) n ≫ h.hom n (n+1)) ≫ φ = 0 := by
    calc
      _ = (z ≫ C.d (n+1) n) ≫ h.hom n (n+1) ≫ φ := by simp only [Category.assoc]
      _ = 0 := by rw [hz,zero_comp]
  have hright :
      z ≫ (h.hom (n+1) (n+2) ≫ D.d (n+2) (n+1)) ≫ φ = 0 := by
    calc
      _ = z ≫ h.hom (n+1) (n+2) ≫ (D.d (n+2) (n+1) ≫ φ) := by simp only [Category.assoc]
      _ = 0 := by rw [hφ,comp_zero,comp_zero]
  rw [hh]
  simp only [Preadditive.add_comp,Preadditive.comp_add,hleft,hright,zero_add,add_zero]

def pairFunctional (d : ℕ) (ε : ℝ)
    (φ : (collarComplex (d+1) ε).X (d+1) ⟶ Coeff) :
    (relativeComplex (X d) (B d ε)).X (d+1) ⟶ Coeff :=
  (actualCollarComparison d ε).inv.f (d+1) ≫ φ

theorem pairFunctional_closed (d : ℕ) (ε : ℝ)
    (φ : (collarComplex (d+1) ε).X (d+1) ⟶ Coeff)
    (hφ : (collarComplex (d+1) ε).d (d+2) (d+1) ≫ φ = 0) :
    (relativeComplex (X d) (B d ε)).d (d+2) (d+1) ≫ pairFunctional d ε φ = 0 := by
  rw [pairFunctional,← Category.assoc,← (actualCollarComparison d ε).inv.comm,
    Category.assoc,hφ,comp_zero]

theorem pairFunctional_evaluation (d : ℕ) (ε : ℝ) (hε : 0 < ε)
    (φ : (collarComplex (d+1) ε).X (d+1) ⟶ Coeff)
    (hφ : (collarComplex (d+1) ε).d (d+2) (d+1) ≫ φ = 0) :
    cubePairGenerator d ε ≫ pairFunctional d ε φ = cubeCollarGenerator d ε ≫ φ := by
  rw [← cubePairGenerator_natural,pairFunctional]
  change (cubeCollarGenerator d ε ≫ (actualCollarComparison d ε).hom.f (d+1)) ≫
    (actualCollarComparison d ε).inv.f (d+1) ≫ φ = _
  calc
    _ = cubeCollarGenerator d ε ≫
        ((actualCollarComparison d ε).hom ≫ (actualCollarComparison d ε).inv).f (d+1) ≫ φ := by
      simp only [HomologicalComplex.comp_f,Category.assoc]
    _ = cubeCollarGenerator d ε ≫ (𝟙 (collarComplex (d+1) ε)).f (d+1) ≫ φ :=
      homotopy_evaluation (actualCollarComparison d ε).homotopyHomInvId d
        (cubeCollarGenerator d ε) φ (cubeCollarGenerator_cycle d ε hε) hφ
    _ = _ := by simp

/-- An actual unit-evaluating integral closed functional on the
collar-sum complex gives a genuine full relative pair cocycle with
the same evaluation on its actual ordered cube generator. -/
theorem pairFunctional_unit (d : ℕ) (ε : ℝ) (hε : 0 < ε)
    (φ : (collarComplex (d+1) ε).X (d+1) ⟶ Coeff)
    (hφ : (collarComplex (d+1) ε).d (d+2) (d+1) ≫ φ = 0)
    (heval : φ (cubeCollarGenerator d ε 1) = 1) :
    pairFunctional d ε φ (cubePairGenerator d ε 1) = 1 :=
  (congrArg (fun f : Coeff ⟶ Coeff => f 1)
    (pairFunctional_evaluation d ε hε φ hφ)).trans heval

#print axioms homotopy_evaluation
#print axioms pairFunctional_closed
#print axioms pairFunctional_evaluation
#print axioms pairFunctional_unit
end
end WST.Hodge.CubeCollarEvaluationTransfer
