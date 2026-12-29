import HodgeFermatLocalRootCore

/-! Open local graph of the actual Fermat slice, via relative continuity
on the already-qualified slit-plane parameter domain. This is a
topological parameter chart, not a smoothness/orientation theorem. -/
namespace WST.Hodge.FermatLocalGraph
open WST.Hodge.FermatCoordinateChart WST.Hodge.FermatLocalRootCore
open Set Function Topology
noncomputable section

def ratioParam (j k : Fin 6) (a : ℂ) : LocalParam j k a → ℂ :=
  fun v => g v.val / a^6

theorem ratioParam_continuous (j k : Fin 6) (a : ℂ) : Continuous (ratioParam j k a) :=
  ((g_continuous j k).comp continuous_subtype_val).div_const _

def localRootOn (j k : Fin 6) (a : ℂ) : LocalParam j k a → ℂ :=
  fun v => localRoot a v.val

theorem localRootOn_continuous (j k : Fin 6) (a : ℂ) : Continuous (localRootOn j k a) := by
  have hlog : Continuous (fun v : LocalParam j k a => Complex.log (ratioParam j k a v)) :=
    (ratioParam_continuous j k a).clog (fun v => v.property)
  have hr : Continuous (fun v : LocalParam j k a =>
      Complex.exp (Complex.log (ratioParam j k a v) / 6)) :=
    Complex.continuous_exp.comp (hlog.div_const 6)
  exact continuous_const.mul hr

def graphDomain (j k : Fin 6) (a : ℂ) : Set (Slice j) :=
  drop j k ⁻¹' parameterOpen j k a

theorem graphDomain_isOpen (j k : Fin 6) (a : ℂ) : IsOpen (graphDomain j k a) :=
  (parameterOpen_isOpen j k a).preimage (drop_continuous j k)

abbrev GraphDomain (j k : Fin 6) (a : ℂ) := {x : Slice j // x ∈ graphDomain j k a}

def domainParam (j k : Fin 6) (a : ℂ) (x : GraphDomain j k a) : LocalParam j k a :=
  ⟨drop j k x.val, x.property⟩

theorem domainParam_continuous (j k : Fin 6) (a : ℂ) :
    Continuous (domainParam j k a) :=
  ((drop_continuous j k).comp continuous_subtype_val).subtype_mk _

def domainPair (j k : Fin 6) (a : ℂ) (x : GraphDomain j k a) : ℂ × ℂ :=
  (x.val.val.val k, localRootOn j k a (domainParam j k a x))

theorem domainPair_continuous (j k : Fin 6) (a : ℂ) :
    Continuous (domainPair j k a) := by
  have hs : Continuous (fun x : Slice j => x.val.val) :=
    continuous_subtype_val.comp continuous_subtype_val
  have hv : Continuous (fun x : GraphDomain j k a => x.val.val.val) :=
    hs.comp continuous_subtype_val
  have hk : Continuous (fun x : GraphDomain j k a => x.val.val.val k) :=
    (continuous_apply k).comp hv
  have hr : Continuous (fun x : GraphDomain j k a =>
      localRootOn j k a (domainParam j k a x)) :=
    (localRootOn_continuous j k a).comp (domainParam_continuous j k a)
  exact hk.prodMk hr

def factorPair (p : ℂ × ℂ) : ℂ := factor6 p.1 p.2

theorem factorPair_continuous : Continuous factorPair := by
  unfold factorPair factor6
  fun_prop

def domainFactor (j k : Fin 6) (a : ℂ) (x : GraphDomain j k a) : ℂ :=
  factorPair (domainPair j k a x)

theorem domainFactor_continuous (j k : Fin 6) (a : ℂ) :
    Continuous (domainFactor j k a) :=
  factorPair_continuous.comp (domainPair_continuous j k a)

def nonzeroFactor (j k : Fin 6) (a : ℂ) : Set (GraphDomain j k a) :=
  {x | domainFactor j k a x ≠ 0}

theorem nonzeroFactor_isOpen (j k : Fin 6) (a : ℂ) :
    IsOpen (nonzeroFactor j k a) :=
  isOpen_ne_fun (domainFactor_continuous j k a) continuous_const

theorem graphMatch_image (j k : Fin 6) (a : ℂ) :
    graphMatch j k a = ((↑) : GraphDomain j k a → Slice j) '' nonzeroFactor j k a := by
  ext x
  constructor
  · intro hx
    exact ⟨⟨x, hx.1⟩, hx.2, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨y.property, hy⟩

theorem graphMatch_isOpen (j k : Fin 6) (a : ℂ) : IsOpen (graphMatch j k a) := by
  rw [graphMatch_image]
  exact (graphDomain_isOpen j k a).isOpenMap_subtype_val _
    (nonzeroFactor_isOpen j k a)

theorem graphPoint_continuous {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0) :
    Continuous (graphPoint hjk ha) := by
  have hr : Continuous (fun v : LocalParam j k a => localRoot a v.val) :=
    localRootOn_continuous j k a
  have hv : Continuous (fun v : LocalParam j k a => v.val.val) :=
    continuous_subtype_val.comp continuous_subtype_val
  apply Continuous.subtype_mk
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases hi : i = j
  · simp only [graphPoint, insertVector, if_pos hi]
    exact continuous_const
  · by_cases hi' : i = k
    · simp only [graphPoint, insertVector, if_neg hi, if_pos hi']
      exact hr
    · simp only [graphPoint, insertVector, if_neg hi, if_neg hi']
      exact (continuous_apply i).comp hv

abbrev LocalGraph (j k : Fin 6) (a : ℂ) := {x : Slice j // x ∈ graphMatch j k a}

def graphToParam (j k : Fin 6) (a : ℂ) (x : LocalGraph j k a) : LocalParam j k a :=
  ⟨drop j k x.val, x.property.1⟩

def paramToGraph {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0)
    (v : LocalParam j k a) : LocalGraph j k a := ⟨graphPoint hjk ha v, graphPoint_mem hjk ha v⟩

theorem graphToParam_continuous (j k : Fin 6) (a : ℂ) : Continuous (graphToParam j k a) :=
  ((drop_continuous j k).comp continuous_subtype_val).subtype_mk _

theorem paramToGraph_continuous {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0) :
    Continuous (paramToGraph hjk ha) := (graphPoint_continuous hjk ha).subtype_mk _

def graphHomeomorph {j k : Fin 6} {a : ℂ} (hjk : j ≠ k) (ha : a ≠ 0) :
    LocalGraph j k a ≃ₜ LocalParam j k a where
  toFun := graphToParam j k a
  invFun := paramToGraph hjk ha
  left_inv := by
    intro x
    apply Subtype.ext
    apply Subtype.ext
    apply Subtype.ext
    change insertVector j k (drop j k x.val) (localRoot a (drop j k x.val)) = x.val.val.val
    rw [← graph_root_eq hjk ha x.property, insert_drop hjk]
  right_inv := by
    intro v
    apply Subtype.ext
    exact drop_graphPoint hjk ha v
  continuous_toFun := graphToParam_continuous j k a
  continuous_invFun := paramToGraph_continuous hjk ha

theorem local_open_graph_cover (j : Fin 6) (x : Slice j) :
    ∃ k : Fin 6, j ≠ k ∧ x.val.val k ≠ 0 ∧
      IsOpen (graphMatch j k (x.val.val k)) ∧ x ∈ graphMatch j k (x.val.val k) := by
  obtain ⟨k, hjk, ha, hx⟩ := local_graph_cover j x
  exact ⟨k, hjk, ha, graphMatch_isOpen j k _, hx⟩

#print axioms localRootOn_continuous
#print axioms graphDomain_isOpen
#print axioms graphMatch_image
#print axioms graphMatch_isOpen
#print axioms graphPoint_continuous
#print axioms graphHomeomorph
#print axioms local_open_graph_cover
end
end WST.Hodge.FermatLocalGraph
