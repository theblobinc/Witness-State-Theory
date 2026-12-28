import HodgeFiniteCompactConvexSupport
import HodgeSupportHomologyCategorical
import HodgeFermatAmbientPointOrientation

/-! Actual finite compact convex support pointwise injectivity and
above-eight-dimensional vanishing in the complex four-dimensional
ambient coordinate space, via the qualified point concentration
and explicit-to-categorical homology comparison. -/
noncomputable section
namespace WST.Hodge.FermatFiniteCompactConvexSupport
open CategoryTheory Set
open WST.Hodge.FiniteSupportGluing WST.Hodge.FiniteCompactConvexSupport
open WST.Hodge.SupportHomologyGluing WST.Hodge.SupportHomologyCategorical
open WST.Hodge.CompactConvexSupport
open WST.Hodge.FermatAmbientPointOrientation WST.Hodge.FermatChartLinearizationHomology

theorem ambientPointAbove (x : W) (n : ℕ) (hn : 7 < n)
    (z : supportH (X W) ({x} : Set W) n) : z = 0 := by
  apply explicitHomology_zero_of_isZero
  exact atPoint_off_top x (n+1) (by omega)

theorem ambientFiniteCompactConvexGood (ks : List (Set W))
    (hk : ∀ K ∈ ks, Convex ℝ K ∧ IsCompact K) :
    Good (X W) 7 (unionList (X W) ks) :=
  finiteCompactConvexGood 7 ks hk ambientPointAbove

theorem ambientFiniteCompactConvexAbove (ks : List (Set W))
    (hk : ∀ K ∈ ks, Convex ℝ K ∧ IsCompact K)
    (n : ℕ) (hn : 7 < n) (z : supportH (X W) (unionList (X W) ks) n) :
    z = 0 :=
  (ambientFiniteCompactConvexGood ks hk).1 n hn z

theorem ambientFiniteCompactConvexPointwise (ks : List (Set W))
    (hk : ∀ K ∈ ks, Convex ℝ K ∧ IsCompact K)
    (z : supportH (X W) (unionList (X W) ks) 7)
    (hz : ∀ x (hx : x ∈ unionList (X W) ks), pointRestr (X W) hx 7 z = 0) :
    z = 0 :=
  (ambientFiniteCompactConvexGood ks hk).2 z hz

#print axioms ambientPointAbove
#print axioms ambientFiniteCompactConvexGood
#print axioms ambientFiniteCompactConvexAbove
#print axioms ambientFiniteCompactConvexPointwise
end WST.Hodge.FermatFiniteCompactConvexSupport
