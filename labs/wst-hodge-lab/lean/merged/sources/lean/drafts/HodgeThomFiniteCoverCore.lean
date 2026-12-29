import Lean

/-! Finite gluing adapter for the global Thom construction.

The objects and restriction/fibre maps are parameters. The two-open
Mayer–Vietoris consequences and naturality are explicit hypotheses.
This file is not an actual singular cohomology or Thom-isomorphism
construction; it isolates the finite-cover induction from those inputs. -/
namespace WST.Hodge.ThomFiniteCoverCore


universe u
variable {X : Type u}

abbrev Pred (X : Type u) := X → Prop
def Sub (U V : Pred X) := ∀ ⦃x⦄, U x → V x
def union (U V : Pred X) : Pred X := fun x => U x ∨ V x
def inter (U V : Pred X) : Pred X := fun x => U x ∧ V x
def empty : Pred X := fun _ => False
theorem subUnionLeft {U V : Pred X} : Sub U (union U V) := fun _ h => Or.inl h
theorem subUnionRight {U V : Pred X} : Sub V (union U V) := fun _ h => Or.inr h
theorem interSubLeft {U V : Pred X} : Sub (inter U V) U := fun _ h => h.1
theorem interSubRight {U V : Pred X} : Sub (inter U V) V := fun _ h => h.2

structure Data (X : Type u) (d : Nat) where
  H : Pred X → Nat → Type
  zero : ∀ U n, H U n
  res : ∀ {U V : Pred X}, Sub V U → ∀ n, H U n → H V n
  Fibre : X → Type
  fibre : ∀ U x, U x → H U d → Fibre x
  fibre_res : ∀ {U V : Pred X} (h : Sub V U) (x : X)
    (hx : V x) (a : H U d),
    fibre V x hx (res h d a) = fibre U x (h hx) a

variable {d : Nat} (S : Data X d)

def Low (U : Pred X) : Prop :=
  ∀ n, n < d → ∀ z : S.H U n, z = S.zero U n

def Detect (U : Pred X) : Prop :=
  ∀ a b : S.H U d, (∀ x (hx : U x), S.fibre U x hx a = S.fibre U x hx b) → a = b

def Good (U : Pred X) : Prop := Low S U ∧ Detect S U

def Oriented (o : ∀ x, S.Fibre x) (U : Pred X) (a : S.H U d) : Prop :=
  ∀ x (hx : U x), S.fibre U x hx a = o x

theorem oriented_restrict (o : ∀ x, S.Fibre x) {U V : Pred X}
    (h : Sub V U) {a : S.H U d} (ha : Oriented S o U a) :
    Oriented S o V (S.res h d a) := by
  intro x hx
  rw [S.fibre_res h x hx a, ha x (h hx)]

theorem oriented_unique (o : ∀ x, S.Fibre x) {U : Pred X}
    (g : Good S U) {a b : S.H U d}
    (ha : Oriented S o U a) (hb : Oriented S o U b) : a = b :=
  g.2 a b (fun x hx => (ha x hx).trans (hb x hx).symm)

/- The following three hypotheses are exactly the two-open relative
MV consequences needed: below-degree vanishing, top-degree detection
from restriction, and compatible-pair lifting. Their genuine geometric
instantiation requires the actual open-pair exact sequence. -/
structure PairGluing (S : Data X d) (Op : Pred X → Prop) where
  lowUnion : ∀ U V : Pred X, Op U → Op V →
    Low S U → Low S V → Low S (inter U V) → Low S (union U V)
  detectUnion : ∀ U V : Pred X, Op U → Op V →
    Low S (inter U V) → ∀ a b : S.H (union U V) d,
    S.res subUnionLeft d a = S.res subUnionLeft d b →
    S.res subUnionRight d a = S.res subUnionRight d b → a = b
  liftPair : ∀ U V : Pred X, Op U → Op V →
    ∀ a : S.H U d, ∀ b : S.H V d,
    S.res interSubLeft d a = S.res interSubRight d b →
    ∃ z : S.H (union U V) d,
      S.res subUnionLeft d z = a ∧ S.res subUnionRight d z = b


variable {Op : Pred X → Prop} (M : PairGluing S Op)

include M in
theorem union_good (U V : Pred X) (hU : Op U) (hV : Op V)
    (gU : Good S U) (gV : Good S V) (gI : Good S (inter U V)) :
    Good S (union U V) := by
  refine ⟨M.lowUnion U V hU hV gU.1 gV.1 gI.1, ?_⟩
  intro a b he
  apply M.detectUnion U V hU hV gI.1 a b
  · apply gU.2
    intro x hx
    rw [S.fibre_res subUnionLeft x hx a,
        S.fibre_res subUnionLeft x hx b]
    exact he x (subUnionLeft hx)
  · apply gV.2
    intro x hx
    rw [S.fibre_res subUnionRight x hx a,
        S.fibre_res subUnionRight x hx b]
    exact he x (subUnionRight hx)

include M in
theorem union_oriented (o : ∀ x, S.Fibre x) (U V : Pred X)
    (hU : Op U) (hV : Op V) (gI : Good S (inter U V))
    (a : S.H U d) (b : S.H V d)
    (ha : Oriented S o U a) (hb : Oriented S o V b) :
    ∃ z : S.H (union U V) d, Oriented S o (union U V) z := by
  have hagree : S.res interSubLeft d a = S.res interSubRight d b :=
    oriented_unique S o gI
      (oriented_restrict S o interSubLeft ha)
      (oriented_restrict S o interSubRight hb)
  obtain ⟨z,hza,hzb⟩ := M.liftPair U V hU hV a b hagree
  refine ⟨z,?_⟩
  intro x hx
  rcases hx with hx | hx
  · rw [← S.fibre_res subUnionLeft x hx z,hza]
    exact ha x hx
  · rw [← S.fibre_res subUnionRight x hx z,hzb]
    exact hb x hx

def unionList : List (Pred X) → Pred X
  | [] => empty
  | U :: us => union U (unionList us)

theorem inter_unionList (U : Pred X) (us : List (Pred X)) :
    inter U (unionList us) = unionList (us.map (inter U)) := by
  induction us with
  | nil => funext x; apply propext; simp [unionList,empty,inter]
  | cons V vs ih =>
    simp only [unionList,List.map_cons, ← ih]
    funext x
    apply propext
    change U x ∧ (V x ∨ unionList vs x) ↔
      (U x ∧ V x) ∨ (U x ∧ unionList vs x)
    constructor
    · rintro ⟨hU,hV | hW⟩
      · exact Or.inl ⟨hU,hV⟩
      · exact Or.inr ⟨hU,hW⟩
    · rintro (⟨hU,hV⟩ | ⟨hU,hW⟩)
      · exact ⟨hU,Or.inl hV⟩
      · exact ⟨hU,Or.inr hW⟩

theorem unionList_open (opEmpty : Op empty)
    (opUnion : ∀ U V, Op U → Op V → Op (union U V))
    (us : List (Pred X)) (ho : ∀ U ∈ us, Op U) : Op (unionList us) := by
  induction us with
  | nil => exact opEmpty
  | cons U vs ih =>
    exact opUnion U (unionList vs) (ho U (by simp))
      (ih (fun V hV => ho V (by simp [hV])))

include M in
theorem finite_good (P : Pred X → Prop)
    (pOpen : ∀ U, P U → Op U)
    (pInter : ∀ U V, P U → P V → P (inter U V))
    (pGood : ∀ U, P U → Good S U)
    (emptyGood : Good S empty) (opEmpty : Op empty)
    (opUnion : ∀ U V, Op U → Op V → Op (union U V))
    (us : List (Pred X)) (hp : ∀ U ∈ us, P U) :
    Good S (unionList us) := by
  have h : ∀ n : Nat, ∀ vs : List (Pred X), vs.length = n →
      (∀ V ∈ vs, P V) → Good S (unionList vs) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro vs hv hvs
      cases vs with
      | nil => exact emptyGood
      | cons U ws =>
        have hU := hvs U (by simp)
        have hws : ∀ V ∈ ws, P V := fun V hV => hvs V (by simp [hV])
        have hlt : ws.length < n := by
          rw [← hv]
          simp
        have gW := ih ws.length hlt ws rfl hws
        have hMapped : ∀ V ∈ ws.map (inter U), P V := by
          intro V hV
          obtain ⟨T,hT,rfl⟩ := List.mem_map.mp hV
          exact pInter U T hU (hws T hT)
        have hm : (ws.map (inter U)).length < n := by simpa using hlt
        have gI := ih (ws.map (inter U)).length hm _ rfl hMapped
        rw [← inter_unionList U ws] at gI
        exact union_good S M U (unionList ws) (pOpen U hU)
          (unionList_open opEmpty opUnion ws (fun V hV => pOpen V (hws V hV)))
          (pGood U hU) gW gI
  exact h us.length us rfl hp

include M in
theorem finite_oriented (P : Pred X → Prop)
    (pOpen : ∀ U, P U → Op U)
    (pInter : ∀ U V, P U → P V → P (inter U V))
    (pGood : ∀ U, P U → Good S U)
    (emptyGood : Good S empty) (opEmpty : Op empty)
    (opUnion : ∀ U V, Op U → Op V → Op (union U V))
    (o : ∀ x, S.Fibre x) (us : List (Pred X)) (hp : ∀ U ∈ us, P U)
    (hor : ∀ U ∈ us, ∃ a : S.H U d, Oriented S o U a) :
    ∃ z : S.H (unionList us) d, Oriented S o (unionList us) z ∧
      ∀ w : S.H (unionList us) d, Oriented S o (unionList us) w → w = z := by
  have ex : ∃ z : S.H (unionList us) d, Oriented S o (unionList us) z := by
    induction us with
    | nil => exact ⟨S.zero empty d, fun _ hx => False.elim hx⟩
    | cons U ws ih =>
      have hU := hp U (by simp)
      have hws : ∀ V ∈ ws, P V := fun V hV => hp V (by simp [hV])
      obtain ⟨a,ha⟩ := hor U (by simp)
      obtain ⟨b,hb⟩ := ih hws (fun V hV => hor V (by simp [hV]))
      have hMapped : ∀ V ∈ ws.map (inter U), P V := by
        intro V hV
        obtain ⟨T,hT,rfl⟩ := List.mem_map.mp hV
        exact pInter U T hU (hws T hT)
      have gI := finite_good S M P pOpen pInter pGood emptyGood opEmpty opUnion
        (ws.map (inter U)) hMapped
      rw [← inter_unionList U ws] at gI
      exact union_oriented S M o U (unionList ws) (pOpen U hU)
        (unionList_open opEmpty opUnion ws (fun V hV => pOpen V (hws V hV)))
        gI a b ha hb
  obtain ⟨z,hz⟩ := ex
  have g := finite_good S M P pOpen pInter pGood emptyGood opEmpty opUnion us hp
  exact ⟨z,hz,fun w hw => oriented_unique S o g hw hz⟩

#print axioms oriented_restrict
#print axioms oriented_unique
#print axioms union_good
#print axioms union_oriented
#print axioms inter_unionList
#print axioms unionList_open
#print axioms finite_good
#print axioms finite_oriented

end WST.Hodge.ThomFiniteCoverCore
