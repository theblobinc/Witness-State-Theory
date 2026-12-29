import Mathlib.GroupTheory.QuotientGroup.Defs
import Mathlib.Algebra.Group.Subgroup.Ker
import Mathlib.Tactic.Abel

/-! The explicit connecting homology isomorphism of a short exact
additive chain segment. Middle exactness at the two adjacent degrees
is assumed; no long exact sequence or singular-chain comparison is
assumed. Degree labels 2,1,0,minus denote consecutive degrees
n+1,n,n-1,n-2, including augmented negative-degree segments. -/
namespace WST.Hodge.AdditiveConnecting
open Function
noncomputable section

section Basic
variable {P A B : Type*} [AddCommGroup P] [AddCommGroup A] [AddCommGroup B]

def boundaryCycles (prev : P →+ A) (d : A →+ B)
    (dd : ∀ p, d (prev p) = 0) : P →+ d.ker where
  toFun p := ⟨prev p, dd p⟩
  map_zero' := Subtype.ext prev.map_zero
  map_add' p q := Subtype.ext (prev.map_add p q)

abbrev Homology (prev : P →+ A) (d : A →+ B)
    (dd : ∀ p, d (prev p) = 0) := d.ker ⧸ (boundaryCycles prev d dd).range

def classOf (prev : P →+ A) (d : A →+ B)
    (dd : ∀ p, d (prev p) = 0) : d.ker →+ Homology prev d dd :=
  QuotientAddGroup.mk' _

theorem class_eq_of_diff (prev : P →+ A) (d : A →+ B) (dd : ∀ p, d (prev p) = 0)
    (x y : d.ker) (p : P) (hp : prev p = x.val-y.val) :
    classOf prev d dd x = classOf prev d dd y :=
  QuotientAddGroup.eq_iff_sub_mem.mpr ⟨p,Subtype.ext hp⟩

theorem class_zero_iff (prev : P →+ A) (d : A →+ B) (dd : ∀ p, d (prev p) = 0)
    (x : d.ker) : classOf prev d dd x = 0 ↔ ∃ p, prev p = x.val := by
  constructor
  · intro hx
    obtain ⟨p,hp⟩ := (QuotientAddGroup.eq_zero_iff (N := (boundaryCycles prev d dd).range) x).mp hx
    exact ⟨p,congrArg Subtype.val hp⟩
  · rintro ⟨p,hp⟩
    exact (QuotientAddGroup.eq_zero_iff (N := (boundaryCycles prev d dd).range) x).mpr ⟨p,Subtype.ext hp⟩

end Basic

section Segment
variable (I1 I0 Im M2 M1 M0 Mm L2 L1 L0 : Type*)
  [AddCommGroup I1] [AddCommGroup I0] [AddCommGroup Im]
  [AddCommGroup M2] [AddCommGroup M1] [AddCommGroup M0] [AddCommGroup Mm]
  [AddCommGroup L2] [AddCommGroup L1] [AddCommGroup L0]

structure Segment where
  di1 : I1 →+ I0
  di0 : I0 →+ Im
  dm2 : M2 →+ M1
  dm1 : M1 →+ M0
  dm0 : M0 →+ Mm
  dl2 : L2 →+ L1
  dl1 : L1 →+ L0
  i1 : I1 →+ M1
  i0 : I0 →+ M0
  im : Im →+ Mm
  p2 : M2 →+ L2
  p1 : M1 →+ L1
  p0 : M0 →+ L0
  ddi : ∀ x, di0 (di1 x) = 0
  ddm2 : ∀ x, dm1 (dm2 x) = 0
  ddm1 : ∀ x, dm0 (dm1 x) = 0
  ddl : ∀ x, dl1 (dl2 x) = 0
  commI1 : ∀ x, dm1 (i1 x) = i0 (di1 x)
  commI0 : ∀ x, dm0 (i0 x) = im (di0 x)
  commP2 : ∀ x, p1 (dm2 x) = dl2 (p2 x)
  commP1 : ∀ x, p0 (dm1 x) = dl1 (p1 x)
  injI0 : Injective i0
  injIm : Injective im
  exact1 : ∀ x, p1 x = 0 ↔ ∃ y, i1 y = x
  exact0 : ∀ x, p0 x = 0 ↔ ∃ y, i0 y = x
  surjP2 : Surjective p2
  surjP1 : Surjective p1
  middleExact1 : ∀ x, dm1 x = 0 → ∃ y, dm2 y = x
  middleExact0 : ∀ x, dm0 x = 0 → ∃ y, dm1 y = x

end Segment

variable {I1 I0 Im M2 M1 M0 Mm L2 L1 L0 : Type*}
  [AddCommGroup I1] [AddCommGroup I0] [AddCommGroup Im]
  [AddCommGroup M2] [AddCommGroup M1] [AddCommGroup M0] [AddCommGroup Mm]
  [AddCommGroup L2] [AddCommGroup L1] [AddCommGroup L0]

variable (S : Segment I1 I0 Im M2 M1 M0 Mm L2 L1 L0)

abbrev SourceH := Homology S.dl2 S.dl1 S.ddl
abbrev TargetH := Homology S.di1 S.di0 S.ddi

def liftCycle (z : S.dl1.ker) : M1 := Classical.choose (S.surjP1 z.val)

theorem liftCycle_spec (z : S.dl1.ker) : S.p1 (liftCycle S z) = z.val :=
  Classical.choose_spec (S.surjP1 z.val)

theorem cycleBoundary_in_image (z : S.dl1.ker) :
    ∃ a, S.i0 a = S.dm1 (liftCycle S z) := by
  apply (S.exact0 _).mp
  rw [S.commP1,liftCycle_spec]
  exact z.property

def connectRaw (z : S.dl1.ker) : I0 := Classical.choose (cycleBoundary_in_image S z)

theorem connectRaw_spec (z : S.dl1.ker) :
    S.i0 (connectRaw S z) = S.dm1 (liftCycle S z) :=
  Classical.choose_spec (cycleBoundary_in_image S z)

theorem connectRaw_cycle (z : S.dl1.ker) : S.di0 (connectRaw S z) = 0 := by
  apply S.injIm
  rw [← S.commI0,connectRaw_spec,S.ddm1,map_zero]

def connectCycle (z : S.dl1.ker) : S.di0.ker := ⟨connectRaw S z, connectRaw_cycle S z⟩

def connectRep (z : S.dl1.ker) : TargetH S :=
  classOf S.di1 S.di0 S.ddi (connectCycle S z)

theorem connect_independent (z : S.dl1.ker) (m : M1) (a : S.di0.ker)
    (hm : S.p1 m = z.val) (ha : S.i0 a.val = S.dm1 m) :
    connectRep S z = classOf S.di1 S.di0 S.ddi a := by
  have hz : S.p1 (liftCycle S z - m) = 0 := by
    rw [map_sub,liftCycle_spec,hm,sub_self]
  obtain ⟨t,ht⟩ := (S.exact1 _).mp hz
  have he : S.di1 t = (connectCycle S z).val-a.val := by
    apply S.injI0
    rw [← S.commI1,ht,map_sub,map_sub]
    change S.dm1 (liftCycle S z)-S.dm1 m = S.i0 (connectRaw S z)-S.i0 a.val
    rw [connectRaw_spec,ha]
  exact class_eq_of_diff S.di1 S.di0 S.ddi _ _ t he

theorem connectRep_zero : connectRep S 0 = 0 := by
  have he := connect_independent S (0 : S.dl1.ker) (0:M1) (0:S.di0.ker)
    (by simp) (by simp)
  simpa using he

theorem connectRep_add (z w : S.dl1.ker) :
    connectRep S (z+w) = connectRep S z + connectRep S w := by
  have hm : S.p1 (liftCycle S z+liftCycle S w) = (z+w).val := by
    rw [map_add,liftCycle_spec,liftCycle_spec]
    rfl
  have ha : S.i0 (connectCycle S z+connectCycle S w).val =
      S.dm1 (liftCycle S z+liftCycle S w) := by
    change S.i0 (connectRaw S z+connectRaw S w) = _
    rw [map_add,connectRaw_spec,connectRaw_spec,map_add]
  exact (connect_independent S (z+w) _ _ hm ha).trans
    ((classOf S.di1 S.di0 S.ddi).map_add _ _)

def connectHom : S.dl1.ker →+ TargetH S where
  toFun := connectRep S
  map_zero' := connectRep_zero S
  map_add' := connectRep_add S

theorem connect_boundary (u : L2) :
    connectRep S (boundaryCycles S.dl2 S.dl1 S.ddl u) = 0 := by
  obtain ⟨m,hm⟩ := S.surjP2 u
  have hp : S.p1 (S.dm2 m) = (boundaryCycles S.dl2 S.dl1 S.ddl u).val := by
    rw [S.commP2,hm]
    rfl
  have hi : S.i0 (0 : S.di0.ker).val = S.dm1 (S.dm2 m) := by
    simp [S.ddm2]
  simpa using connect_independent S _ _ 0 hp hi

theorem connect_ker_eq_boundaries :
    (boundaryCycles S.dl2 S.dl1 S.ddl).range = (connectHom S).ker := by
  ext z
  constructor
  · rintro ⟨u,rfl⟩
    exact connect_boundary S u
  · intro hz
    change connectRep S z = 0 at hz
    obtain ⟨t,ht⟩ := (class_zero_iff S.di1 S.di0 S.ddi (connectCycle S z)).mp hz
    have hmid : S.dm1 (liftCycle S z - S.i1 t) = 0 := by
      rw [map_sub,S.commI1,ht]
      change S.dm1 (liftCycle S z) - S.i0 (connectRaw S z) = 0
      rw [connectRaw_spec,sub_self]
    obtain ⟨m,hm⟩ := S.middleExact1 _ hmid
    have hi : S.p1 (S.i1 t) = 0 := (S.exact1 _).mpr ⟨t,rfl⟩
    refine ⟨S.p2 m, Subtype.ext ?_⟩
    change S.dl2 (S.p2 m) = z.val
    rw [← S.commP2,hm,map_sub,liftCycle_spec,hi,sub_zero]

theorem connect_surjective : Surjective (connectHom S) := by
  intro q
  obtain ⟨a,rfl⟩ := QuotientAddGroup.mk'_surjective (boundaryCycles S.di1 S.di0 S.ddi).range q
  have hmid : S.dm0 (S.i0 a.val) = 0 := by
    rw [S.commI0]
    have h : S.di0 a.val = 0 := a.property
    rw [h,map_zero]
  obtain ⟨m,hm⟩ := S.middleExact0 _ hmid
  have hz : S.dl1 (S.p1 m) = 0 := by
    rw [← S.commP1,hm]
    exact (S.exact0 _).mpr ⟨a.val,rfl⟩
  let z : S.dl1.ker := ⟨S.p1 m,hz⟩
  exact ⟨z,connect_independent S z m a rfl hm.symm⟩

def connectingIso : SourceH S ≃+ TargetH S :=
  QuotientAddGroup.liftEquiv _ (connect_surjective S) (connect_ker_eq_boundaries S)

theorem connectingIso_class (z : S.dl1.ker) :
    connectingIso S (classOf S.dl2 S.dl1 S.ddl z) = connectRep S z := by
  rfl

#print axioms boundaryCycles
#print axioms class_eq_of_diff
#print axioms class_zero_iff
#print axioms connect_independent
#print axioms connectHom
#print axioms connect_boundary
#print axioms connect_ker_eq_boundaries
#print axioms connect_surjective
#print axioms connectingIso
#print axioms connectingIso_class
end
end WST.Hodge.AdditiveConnecting
