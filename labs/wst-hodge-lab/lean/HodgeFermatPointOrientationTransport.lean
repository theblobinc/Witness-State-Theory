import HodgeFermatChartOverlapHomology

/-! A canonical chart-independent identification of integral relative
point homology on the actual Fermat fourfold with ambient centered C⁴
relative homology. Any fixed ordered ambient homology class transports
to every point independently of actual chart choice. This is a
pointwise family, not yet a locally constant section or a global
fundamental class. -/
namespace WST.Hodge.FermatPointOrientationTransport
open CategoryTheory Limits AlgebraicTopology
open WST.Hodge.AffineSingularBoundary WST.Hodge.RelativeSingularCohomology
open WST.Hodge.FermatChartLinearizationHomology
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatCenteredChartNaturality
open WST.Hodge.FermatChartOverlapHomology
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.FermatChartTransition
noncomputable section

structure ChartAt (x : fermatTop) where
  j : Fin 6
  k : Fin 6
  a : ℂ
  hjk : j ≠ k
  ha : a ≠ 0
  hx : x ∈ fermatLocalOpen j k a

theorem chartAt_nonempty (x : fermatTop) : Nonempty (ChartAt x) := by
  obtain ⟨j,k,a,hjk,ha,_,hx,_⟩ := fermat_local_four_cover x
  exact ⟨⟨j,k,a,hjk,ha,hx⟩⟩

def ChartAt.localPoint {x : fermatTop} (c : ChartAt x) :
    FermatLocal c.j c.k c.a := ⟨x,c.hx⟩

def ChartAt.pointIso {x : fermatTop} (c : ChartAt x) (n : ℕ) :
    relativeHomology fermatTop (pointComplement fermatTop x) n ≅
      relativeHomology ambientTop ambientPuncture n :=
  centeredChartIso c.hjk c.ha c.localPoint n

theorem centeredHom_heq {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    {p q : FermatLocal j k a} (h : p = q) (n : ℕ) :
    HEq (centeredChartIso hjk ha p n).hom (centeredChartIso hjk ha q n).hom := by
  cases h
  rfl

theorem ChartAt.pointIso_eq {x : fermatTop} (c d : ChartAt x) (n : ℕ) :
    c.pointIso n = d.pointIso n := by
  apply Iso.ext
  let e := fermatOpenFourHomeomorph c.hjk c.ha
  let v := e c.localPoint
  have hsrc : e.symm v = c.localPoint := e.symm_apply_apply c.localPoint
  have hv : (e.symm v).val ∈ fermatLocalOpen d.j d.k d.a := by
    rw [hsrc]
    exact d.hx
  have htgt : overlapPoint c.hjk c.ha v hv = d.localPoint := by
    apply Subtype.ext
    change (e.symm v).val = x
    exact congrArg (fun p : FermatLocal c.j c.k c.a => p.val) hsrc
  have he := actualChart_centered_hom_eq c.hjk c.ha v hv d.hjk d.ha n
  exact eq_of_heq ((centeredHom_heq c.hjk c.ha hsrc n).symm.trans
    ((heq_of_eq he).trans (centeredHom_heq d.hjk d.ha htgt n)))

def pointIso (x : fermatTop) (n : ℕ) :
    relativeHomology fermatTop (pointComplement fermatTop x) n ≅
      relativeHomology ambientTop ambientPuncture n :=
  (Classical.choice (chartAt_nonempty x)).pointIso n

theorem pointIso_eq_chart {x : fermatTop} (c : ChartAt x) (n : ℕ) :
    pointIso x n = c.pointIso n :=
  ChartAt.pointIso_eq _ c n

def pointClass (x : fermatTop) (n : ℕ)
    (z : Coeff ⟶ relativeHomology ambientTop ambientPuncture n) :
    Coeff ⟶ relativeHomology fermatTop (pointComplement fermatTop x) n :=
  z ≫ (pointIso x n).inv

theorem pointClass_chart {x : fermatTop} (c : ChartAt x) (n : ℕ)
    (z : Coeff ⟶ relativeHomology ambientTop ambientPuncture n) :
    pointClass x n z = z ≫ (c.pointIso n).inv := by
  unfold pointClass
  rw [pointIso_eq_chart c n]

theorem pointClass_eval (x : fermatTop) (n : ℕ)
    (z : Coeff ⟶ relativeHomology ambientTop ambientPuncture n) :
    pointClass x n z ≫ (pointIso x n).hom = z := by
  unfold pointClass
  rw [Category.assoc,Iso.inv_hom_id,Category.comp_id]

#print axioms chartAt_nonempty
#print axioms ChartAt.pointIso_eq
#print axioms pointIso_eq_chart
#print axioms pointClass_chart
#print axioms pointClass_eval
end
end WST.Hodge.FermatPointOrientationTransport
