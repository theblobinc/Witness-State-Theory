import HodgeCompactConvexSupport
import Mathlib.Topology.Order.Compact
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! Actual closed rectangular boxes in finite real coordinate space:
compactness and convexity are supplied from the actual interval product,
including collapsed coordinate intervals. The canonical support restriction
is literally the induced homology map of the identity ambient pair map. -/
namespace WST.Hodge.CompactBoxSupport
open CategoryTheory Set
open WST.Hodge.RelativePairMap WST.Hodge.RelativeSingularCohomology
open WST.Hodge.NestedRelativeComparison WST.Hodge.CompactConvexSupport
noncomputable section

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

def pointRestriction (K : Set E) (x : E) (hx : x ∈ K) :
    PairMap (X E) (outside K) (X E) (punctureSet x) :=
  ⟨𝟙 _, fun y hy => outside_subset_puncture hx hy⟩

theorem rightChains_pointRestriction (K : Set E) (x : E) (hx : x ∈ K) :
    rightChains (X E) (punctureSet x) (outside K) (outside_subset_puncture hx) =
      relativeChainMap (pointRestriction K x hx) := by
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  obtain ⟨a,rfl⟩ := (imageSub (X E) (outside K) n).mkQ_surjective z
  change (imageSub (X E) (punctureSet x) n).mkQ a =
      relativeMapDegree (pointRestriction K x hx) n ((imageSub (X E) (outside K) n).mkQ a)
  rw [relativeMap_mkQ]
  symm
  exact congrArg ((imageSub (X E) (punctureSet x) n).mkQ)
    (congrArg (fun g : absC (X E) ⟶ absC (X E) => g.f n a) (singularF.map_id (X E)))

theorem compactConvexSupportHomologyIso_hom (K : Set E) (hK : Convex ℝ K)
    (hc : IsCompact K) (x : E) (hx : x ∈ K) (n : ℕ) :
    (compactConvexSupportHomologyIso K hK hc x hx n).hom =
      relativeHomologyMap (pointRestriction K x hx) n := by
  change HomologicalComplex.homologyMap (compactConvexSupportEquiv K hK hc x hx).hom n = _
  rw [compactConvexSupport_hom,rightChains_pointRestriction]
  rfl

theorem compactConvexRestriction_isIso (K : Set E) (hK : Convex ℝ K)
    (hc : IsCompact K) (x : E) (hx : x ∈ K) (n : ℕ) :
    IsIso (relativeHomologyMap (pointRestriction K x hx) n) := by
  rw [← compactConvexSupportHomologyIso_hom K hK hc x hx n]
  infer_instance

abbrev Coord (d : ℕ) := Fin d → ℝ
def closedBox {d : ℕ} (a b : Coord d) : Set (Coord d) := Icc a b

theorem closedBox_convex {d : ℕ} (a b : Coord d) : Convex ℝ (closedBox a b) := by
  exact convex_Icc a b

theorem closedBox_compact {d : ℕ} (a b : Coord d) : IsCompact (closedBox a b) := by
  exact isCompact_Icc

def closedBoxPointHomologyIso {d : ℕ} (a b x : Coord d) (hx : x ∈ closedBox a b) (n : ℕ) :
    (relativeComplex (X (Coord d)) (outside (closedBox a b))).homology n ≅
      (relativeComplex (X (Coord d)) (punctureSet x)).homology n :=
  compactConvexSupportHomologyIso _ (closedBox_convex a b) (closedBox_compact a b) x hx n

theorem closedBoxPointHomologyIso_hom {d : ℕ} (a b x : Coord d) (hx : x ∈ closedBox a b) (n : ℕ) :
    (closedBoxPointHomologyIso a b x hx n).hom =
      relativeHomologyMap (pointRestriction (closedBox a b) x hx) n :=
  compactConvexSupportHomologyIso_hom _ (closedBox_convex a b) (closedBox_compact a b) x hx n

#print axioms rightChains_pointRestriction
#print axioms compactConvexSupportHomologyIso_hom
#print axioms compactConvexRestriction_isIso
#print axioms closedBox_convex
#print axioms closedBox_compact
#print axioms closedBoxPointHomologyIso
#print axioms closedBoxPointHomologyIso_hom
end
end WST.Hodge.CompactBoxSupport
