import HodgeFermatSingularBetti

/-! UNQUALIFIED DRAFT. Actual singular middle-homology evaluation
covariance for a supplied diagonal action. This does not construct the
geometric action, the Pham generator, UCT, or cycle classes. -/
namespace WST.Hodge.ActualEvaluationCovariance
open CategoryTheory AlgebraicTopology
open WST.Hodge.FermatSingularBetti

variable {G : Type*} [AddGroup G]

noncomputable def action4 (D : G → (fermatTop ⟶ fermatTop)) (u : G) :
    integralHomology 4 ⟶ integralHomology 4 :=
  ((singularHomologyFunctor (ModuleCat ℤ) 4).obj (ModuleCat.of ℤ ℤ)).map (D u)

theorem action4_add (D : G → (fermatTop ⟶ fermatTop))
    (comp : ∀ g u, D g ≫ D u = D (g+u)) (g u : G) :
    action4 D (g+u) = action4 D g ≫ action4 D u := by
  let F := (singularHomologyFunctor (ModuleCat ℤ) 4).obj (ModuleCat.of ℤ ℤ)
  change F.map (D (g+u)) = F.map (D g) ≫ F.map (D u)
  rw [← F.map_comp, comp]

noncomputable def orbitGenerator (D : G → (fermatTop ⟶ fermatTop))
    (delta : integralHomology 4) (g : G) : integralHomology 4 :=
  action4 D g delta

-- This is the actual induced action on the integral evaluation dual,
-- defined by precomposition with the singular H4 map.
noncomputable def pullbackDual (D : G → (fermatTop ⟶ fermatTop))
    (u : G) (alpha : MiddleEvaluationDual) : MiddleEvaluationDual :=
  action4 D u ≫ alpha

theorem evaluation_shift (D : G → (fermatTop ⟶ fermatTop))
    (comp : ∀ g u, D g ≫ D u = D (g+u))
    (delta : integralHomology 4) (alpha : MiddleEvaluationDual) (g u : G) :
    pullbackDual D u alpha (orbitGenerator D delta g) =
      alpha (orbitGenerator D delta (g+u)) := by
  change alpha (action4 D u (action4 D g delta)) =
    alpha (action4 D (g+u) delta)
  rw [action4_add D comp g u] <;> rfl

-- The sign of the geometric action is deliberate:
-- inverse pushforward of cycles corresponds to positive pullback on
-- cohomological evaluation. This naturality premise is still geometric.
theorem inverse_cycle_positive_shift {C : Type*}
    (D : G → (fermatTop ⟶ fermatTop))
    (comp : ∀ g u, D g ≫ D u = D (g+u))
    (cycleEval : C → MiddleEvaluationDual) (cycleAct : G → C → C)
    (natural : ∀ u z, cycleEval (cycleAct (-u) z) = pullbackDual D u (cycleEval z))
    (delta : integralHomology 4) (z : C) (g u : G) :
    cycleEval (cycleAct (-u) z) (orbitGenerator D delta g) =
      cycleEval z (orbitGenerator D delta (g+u)) := by
  rw [natural]
  exact evaluation_shift D comp delta (cycleEval z) g u

#print axioms action4_add
#print axioms evaluation_shift
#print axioms inverse_cycle_positive_shift
end WST.Hodge.ActualEvaluationCovariance
