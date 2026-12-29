import HodgeFermatAmbientLocalRankOne
import HodgeFermatPointOrientationTransport
import HodgeCubeLocalConcentration

/-! Actual integral ambient point homology is concentrated in degree eight.
Translation gives an ordered class at each ambient point. The chart-independent
actual Fermat point iso transports the same rank and ordered generator to every
fourfold point. Local constancy and global fundamental class remain separate. -/
namespace WST.Hodge.FermatAmbientPointOrientation
open Set CategoryTheory Limits
open WST.Hodge.AffineSingularBoundary WST.Hodge.RelativeSingularCohomology
open WST.Hodge.FermatChartLinearizationHomology WST.Hodge.FermatChartLocalHomology
open WST.Hodge.FermatCenteredChartNaturality WST.Hodge.FermatAmbientLocalRankOne
open WST.Hodge.FermatPointChartHomology WST.Hodge.FermatPointOrientationTransport
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatFourCharts
open WST.Hodge.CubeLocalConcentration
noncomputable section
set_option maxHeartbeats 2000000

theorem ambient_off_top (n : ℕ) (hn : n ≠ 8) :
    IsZero (relativeHomology ambientTop ambientPuncture n) :=
  (cubeLocal_off_top 7 n hn).of_iso (ambientCubeIso n)

def atPointOrientedIso (v : W) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology ambientTop (pointComplement ambientTop v) 8 ≅ Coeff :=
  centerIso v 8 ≪≫ ambientOrientedIso ε hp hε

def atPointOrientedClass (v : W) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology ambientTop (pointComplement ambientTop v) 8 :=
  (centerIso v 8).inv (ambientOrientedClass ε hp hε)

theorem atPointOrientedClass_center (v : W) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (centerIso v 8).hom (atPointOrientedClass v ε hp hε) = ambientOrientedClass ε hp hε :=
  congrArg (fun g => g (ambientOrientedClass ε hp hε)) (centerIso v 8).inv_hom_id

theorem atPointOrientedClass_unit (v : W) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (atPointOrientedIso v ε hp hε).hom (atPointOrientedClass v ε hp hε) = 1 := by
  change (ambientOrientedIso ε hp hε).hom
    ((centerIso v 8).hom (atPointOrientedClass v ε hp hε)) = 1
  rw [atPointOrientedClass_center,ambientOrientedClass_unit]

theorem atPoint_off_top (v : W) (n : ℕ) (hn : n ≠ 8) :
    IsZero (relativeHomology ambientTop (pointComplement ambientTop v) n) :=
  (ambient_off_top n hn).of_iso (centerIso v n)

def fermatPointOrientedIso (x : fermatTop) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology fermatTop (pointComplement fermatTop x) 8 ≅ Coeff :=
  pointIso x 8 ≪≫ ambientOrientedIso ε hp hε

def fermatPointOrientedClass (x : fermatTop) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    relativeHomology fermatTop (pointComplement fermatTop x) 8 :=
  (pointIso x 8).inv (ambientOrientedClass ε hp hε)

theorem fermatPointOrientedClass_center (x : fermatTop) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (pointIso x 8).hom (fermatPointOrientedClass x ε hp hε) =
      ambientOrientedClass ε hp hε :=
  congrArg (fun g => g (ambientOrientedClass ε hp hε)) (pointIso x 8).inv_hom_id

theorem fermatPointOrientedClass_unit (x : fermatTop) (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    (fermatPointOrientedIso x ε hp hε).hom (fermatPointOrientedClass x ε hp hε) = 1 := by
  change (ambientOrientedIso ε hp hε).hom
    ((pointIso x 8).hom (fermatPointOrientedClass x ε hp hε)) = 1
  rw [fermatPointOrientedClass_center,ambientOrientedClass_unit]

theorem fermatPoint_off_top (x : fermatTop) (n : ℕ) (hn : n ≠ 8) :
    IsZero (relativeHomology fermatTop (pointComplement fermatTop x) n) :=
  (ambient_off_top n hn).of_iso (pointIso x n)

theorem fermatPointOrientedClass_chart (x : fermatTop) (c : ChartAt x)
    (ε : ℝ) (hp : 0 < ε) (hε : ε < 1/2) :
    fermatPointOrientedClass x ε hp hε =
      (c.pointIso 8).inv (ambientOrientedClass ε hp hε) := by
  unfold fermatPointOrientedClass
  rw [pointIso_eq_chart c 8]

#print axioms ambient_off_top
#print axioms atPointOrientedIso
#print axioms atPointOrientedClass
#print axioms atPointOrientedClass_center
#print axioms atPointOrientedClass_unit
#print axioms atPoint_off_top
#print axioms fermatPointOrientedIso
#print axioms fermatPointOrientedClass
#print axioms fermatPointOrientedClass_center
#print axioms fermatPointOrientedClass_unit
#print axioms fermatPoint_off_top
#print axioms fermatPointOrientedClass_chart
end
end WST.Hodge.FermatAmbientPointOrientation
