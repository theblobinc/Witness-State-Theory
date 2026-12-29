import HodgeFermatCommonSurface
import HodgeFermatCompact

/-! Compactness of the actual common hyperplane zero surface, by the
closed-subspace theorem for the already-qualified compact Fermat quotient. -/
namespace WST.Hodge.FermatCommonSurfaceCompact
open WST.Hodge.FermatSingularBetti WST.Hodge.FermatCompact
open WST.Hodge.FermatHyperplaneSquare WST.Hodge.FermatCommonSurface
open Set Topology

theorem commonZero_isCompact : IsCompact commonZero := by
  letI : CompactSpace FermatX := fermatX_compact
  exact commonZero_closed.isCompact

theorem commonSurface_compact : CompactSpace CommonSurface := by
  exact isCompact_iff_compactSpace.mp commonZero_isCompact

#print axioms commonZero_isCompact
#print axioms commonSurface_compact
end WST.Hodge.FermatCommonSurfaceCompact
