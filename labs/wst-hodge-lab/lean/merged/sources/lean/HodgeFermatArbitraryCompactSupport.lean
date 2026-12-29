import HodgeFermatFiniteCompactConvexSupport
import HodgeArbitraryCompactSupport

/-! Actual above-dimension vanishing and degree-eight pointwise joint
injectivity for every compact subset of the ambient complex four-space.
No convexity, finite union, or geometric support-shape assumption remains. -/
noncomputable section
namespace WST.Hodge.FermatArbitraryCompactSupport
open Set CategoryTheory
open WST.Hodge.FiniteSupportGluing WST.Hodge.FiniteCompactConvexSupport
open WST.Hodge.FermatFiniteCompactConvexSupport
open WST.Hodge.ArbitraryCompactSupport WST.Hodge.CompactConvexSupport
open WST.Hodge.FermatChartLinearizationHomology

theorem ambientCompactGood (K : Set W) (hK : IsCompact K) :
    Good (TopCat.of W) 7 K :=
  compact_good 7 (fun L hc hL => compactConvexGood 7 L hL hc ambientPointAbove) K hK

theorem ambientCompactAbove (K : Set W) (hK : IsCompact K)
    (n : ℕ) (hn : 7 < n) (z : supportH (TopCat.of W) K n) :
    z = 0 :=
  (ambientCompactGood K hK).1 n hn z

theorem ambientCompactPointwise (K : Set W) (hK : IsCompact K)
    (z : supportH (TopCat.of W) K 7)
    (hz : ∀ x (hx : x ∈ K), pointRestr (TopCat.of W) hx 7 z = 0) :
    z = 0 :=
  (ambientCompactGood K hK).2 z hz

#print axioms ambientCompactGood
#print axioms ambientCompactAbove
#print axioms ambientCompactPointwise
end WST.Hodge.FermatArbitraryCompactSupport
