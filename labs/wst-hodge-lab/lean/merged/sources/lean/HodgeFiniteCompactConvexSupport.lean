import HodgeFiniteSupportGluing
import HodgeCompactConvexSupport

/-! Finite unions of genuine compact convex subsets of a real normed
space: above-top homology vanishing and pointwise injectivity follow
from the actual point-support concentration hypothesis. The canonical
single convex-piece point restriction is the qualified radial pair
homotopy equivalence, not an abstract isomorphic carrier. -/
noncomputable section
namespace WST.Hodge.FiniteCompactConvexSupport
open CategoryTheory Set
open WST.Hodge.FiniteSupportGluing WST.Hodge.SupportHomologyGluing
open WST.Hodge.SupportHomologyComparison
open WST.Hodge.CompactConvexSupport WST.Hodge.NestedRelativeComparison
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairDegreewiseExact

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

local instance zMod (K : CC) (n : ℕ) : Module ℤ (Z K n) := (Z K n).module
local instance hMod (K : CC) (n : ℕ) : Module ℤ (H K n) :=
  Submodule.Quotient.module (Bnd K n)

theorem compactConvexPointChain (K : Set E) (hK : Convex ℝ K) (hc : IsCompact K)
    (x : E) (hx : x ∈ K) :
    (compactConvexSupportEquiv K hK hc x hx).hom =
      restrict (X E) (singleton_subset_iff.mpr hx) := by
  rw [compactConvexSupport_hom]
  apply HomologicalComplex.hom_f_injective
  funext n
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  obtain ⟨a,rfl⟩ := (imageSub (X E) (outside K) n).mkQ_surjective z
  rfl

def compactConvexPointEquiv (K : Set E) (hK : Convex ℝ K) (hc : IsCompact K)
    (x : E) (hx : x ∈ K) (n : ℕ) :
    supportH (X E) K n ≃ₗ[ℤ] supportH (X E) ({x} : Set E) n :=
  mapHEquiv (compactConvexSupportEquiv K hK hc x hx) n

theorem compactConvexPointEquiv_hom (K : Set E) (hK : Convex ℝ K) (hc : IsCompact K)
    (x : E) (hx : x ∈ K) (n : ℕ) :
    (compactConvexPointEquiv K hK hc x hx n).toLinearMap = pointRestr (X E) hx n := by
  change mapH (compactConvexSupportEquiv K hK hc x hx).hom n = _
  rw [compactConvexPointChain]
  rfl

theorem compactConvexGood (D : ℕ) (K : Set E) (hK : Convex ℝ K) (hc : IsCompact K)
    (pointAbove : ∀ x : E, ∀ n, D < n →
      ∀ z : supportH (X E) ({x} : Set E) n, z = 0) :
    Good (X E) D K := by
  by_cases hn : K.Nonempty
  · obtain ⟨x,hx⟩ := hn
    constructor
    · intro n hd z
      let e := compactConvexPointEquiv K hK hc x hx n
      exact e.injective ((pointAbove x n hd (e z)).trans (map_zero e).symm)
    · intro z hz
      let e := compactConvexPointEquiv K hK hc x hx D
      have h : e z = 0 := by
        change (compactConvexPointEquiv K hK hc x hx D).toLinearMap z = 0
        rw [compactConvexPointEquiv_hom]
        exact hz x hx
      exact e.injective (h.trans (map_zero e).symm)
  · rw [Set.not_nonempty_iff_eq_empty.mp hn]
    exact good_empty _ _

theorem finiteCompactConvexGood (D : ℕ) (ks : List (Set E))
    (hk : ∀ K ∈ ks, Convex ℝ K ∧ IsCompact K)
    (pointAbove : ∀ x : E, ∀ n, D < n →
      ∀ z : supportH (X E) ({x} : Set E) n, z = 0) :
    Good (X E) D (unionList (X E) ks) :=
  finite_good (X E) D (fun K => Convex ℝ K ∧ IsCompact K)
    (fun K h => h.2.isClosed)
    (fun K L hK hL => ⟨hK.1.inter hL.1,hK.2.inter_right hL.2.isClosed⟩)
    (fun K h => compactConvexGood D K h.1 h.2 pointAbove) ks hk

#print axioms compactConvexPointChain
#print axioms compactConvexPointEquiv
#print axioms compactConvexPointEquiv_hom
#print axioms compactConvexGood
#print axioms finiteCompactConvexGood
end WST.Hodge.FiniteCompactConvexSupport
