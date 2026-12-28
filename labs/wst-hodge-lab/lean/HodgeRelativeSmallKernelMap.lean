import HodgeRelativeOpenCoverProjectors
import HodgeSupportLongExact

/-! Canonical inclusion maps of actual small relative singular kernels,
constructed by the categorical kernel universal property. -/
namespace WST.Hodge.RelativeSmallKernelMap
open CategoryTheory Limits
open WST.Hodge.RelativeSingularCohomology WST.Hodge.RelativePairMap
open WST.Hodge.SmallRelativeDeformationRetract WST.Hodge.RelativeOpenCoverProjectors
noncomputable section
variable (X : TopCat.{0}) (A U V S T : Set X)
variable (hle : ∀ n, K X A U V n ≤ K X A S T n)

include hle in
theorem comp_zero (n : ℕ) :
    iAt X A U V n ≫ qAt X A S T n = 0 := by
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  exact LinearMap.mem_ker.mp (hle n x.property)

include hle in
def smallMapAt (n : ℕ) : (smallRelativeComplex X A U V).X n ⟶
    (smallRelativeComplex X A S T).X n :=
  (ModuleCat.kernelIsLimit (qAt X A S T n)).lift
    (KernelFork.ofι (iAt X A U V n) (comp_zero X A U V S T hle n))

theorem smallMapAt_beta (n : ℕ) :
    smallMapAt X A U V S T hle n ≫ iAt X A S T n = iAt X A U V n :=
  (ModuleCat.kernelIsLimit (qAt X A S T n)).fac
    (KernelFork.ofι (iAt X A U V n) (comp_zero X A U V S T hle n)) WalkingParallelPair.zero

theorem inclAt_mono (n : ℕ) : Mono (iAt X A S T n) :=
  (ModuleCat.mono_iff_injective _).mpr (fun _ _ h => Subtype.ext h)

include hle in
def smallMap : smallRelativeComplex X A U V ⟶ smallRelativeComplex X A S T where
  f := smallMapAt X A U V S T hle
  comm' i j _ := by
    letI := inclAt_mono X A S T j
    apply (cancel_mono (iAt X A S T j)).mp
    rw [Category.assoc,show (smallRelativeComplex X A S T).d i j ≫ iAt X A S T j =
      iAt X A S T i ≫ (relativeComplex X A).d i j from (incl X A S T).comm i j]
    rw [← Category.assoc,smallMapAt_beta,Category.assoc,smallMapAt_beta]
    exact (incl X A U V).comm i j

theorem smallMap_incl :
    smallMap X A U V S T hle ≫ incl X A S T = incl X A U V := by
  apply HomologicalComplex.hom_f_injective
  funext n
  exact smallMapAt_beta X A U V S T hle n

#print axioms smallMapAt_beta
#print axioms inclAt_mono
#print axioms smallMap_incl
end
end WST.Hodge.RelativeSmallKernelMap
