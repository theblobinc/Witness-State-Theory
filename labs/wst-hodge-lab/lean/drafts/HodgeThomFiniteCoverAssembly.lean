import Mathlib.Data.Set.Lattice
import Mathlib.Data.List.Basic
import Mathlib.Tactic

/-! Finite gluing adapter for the global Thom construction.

The objects and restriction/fibre maps are parameters. The two-open
Mayer–Vietoris consequences and naturality are explicit hypotheses.
This file is not an actual singular cohomology or Thom-isomorphism
construction; it isolates the finite-cover induction from those inputs. -/
namespace WST.Hodge.ThomFiniteCoverAssembly

open Set

variable {X : Type*}

structure Data (X : Type*) (d : ℕ) where
  H : Set X → ℕ → Type
  zero : ∀ U n, H U n
  res : ∀ {U V : Set X}, V ⊆ U → ∀ n, H U n → H V n
  Fibre : X → Type
  fibre : ∀ U x, x ∈ U → H U d → Fibre x
  fibre_res : ∀ {U V : Set X} (h : V ⊆ U) (x : X)
    (hx : x ∈ V) (a : H U d),
    fibre V x hx (res h d a) = fibre U x (h hx) a

variable {d : ℕ} (S : Data X d)

def Low (U : Set X) : Prop :=
  ∀ n, n < d → ∀ z : S.H U n, z = S.zero U n

def Detect (U : Set X) : Prop :=
  ∀ a b : S.H U d, (∀ x (hx : x ∈ U), S.fibre U x hx a = S.fibre U x hx b) → a = b

def Good (U : Set X) : Prop := Low S U ∧ Detect S U

def Oriented (o : ∀ x, S.Fibre x) (U : Set X) (a : S.H U d) : Prop :=
  ∀ x (hx : x ∈ U), S.fibre U x hx a = o x

theorem oriented_restrict (o : ∀ x, S.Fibre x) {U V : Set X}
    (h : V ⊆ U) {a : S.H U d} (ha : Oriented S o U a) :
    Oriented S o V (S.res h d a) := by
  intro x hx
  rw [S.fibre_res h x hx a, ha x (h hx)]

theorem oriented_unique (o : ∀ x, S.Fibre x) {U : Set X}
    (g : Good S U) {a b : S.H U d}
    (ha : Oriented S o U a) (hb : Oriented S o U b) : a = b :=
  g.2 a b (fun x hx => (ha x hx).trans (hb x hx).symm)

/- The following three hypotheses are exactly the two-open relative
MV consequences needed: below-degree vanishing, top-degree detection
from restriction, and compatible-pair lifting. Their genuine geometric
instantiation requires the actual open-pair exact sequence. -/
structure PairGluing (S : Data X d) (Op : Set X → Prop) where
  lowUnion : ∀ U V : Set X, Op U → Op V →
    Low S U → Low S V → Low S (U ∩ V) → Low S (U ∪ V)
  detectUnion : ∀ U V : Set X, Op U → Op V →
    Low S (U ∩ V) → ∀ a b : S.H (U ∪ V) d,
    S.res Set.subset_union_left d a = S.res Set.subset_union_left d b →
    S.res Set.subset_union_right d a = S.res Set.subset_union_right d b → a = b
  liftPair : ∀ U V : Set X, Op U → Op V →
    ∀ a : S.H U d, ∀ b : S.H V d,
    S.res Set.inter_subset_left d a = S.res Set.inter_subset_right d b →
    ∃ z : S.H (U ∪ V) d,
      S.res Set.subset_union_left d z = a ∧ S.res Set.subset_union_right d z = b


variable {Op : Set X → Prop} (M : PairGluing S Op)

theorem union_good (U V : Set X) (hU : Op U) (hV : Op V)
    (gU : Good S U) (gV : Good S V) (gI : Good S (U ∩ V)) :
    Good S (U ∪ V) := by
  refine ⟨M.lowUnion U V hU hV gU.1 gV.1 gI.1, ?_⟩
  intro a b he
  apply M.detectUnion U V hU hV gI.1 a b
  · apply gU.2
    intro x hx
    rw [S.fibre_res Set.subset_union_left x hx a,
        S.fibre_res Set.subset_union_left x hx b]
    exact he x (Set.subset_union_left hx)
  · apply gV.2
    intro x hx
    rw [S.fibre_res Set.subset_union_right x hx a,
        S.fibre_res Set.subset_union_right x hx b]
    exact he x (Set.subset_union_right hx)

theorem union_oriented (o : ∀ x, S.Fibre x) (U V : Set X)
    (hU : Op U) (hV : Op V) (gI : Good S (U ∩ V))
    (a : S.H U d) (b : S.H V d)
    (ha : Oriented S o U a) (hb : Oriented S o V b) :
    ∃ z : S.H (U ∪ V) d, Oriented S o (U ∪ V) z := by
  have hagree : S.res Set.inter_subset_left d a = S.res Set.inter_subset_right d b :=
    oriented_unique S o gI
      (oriented_restrict S o Set.inter_subset_left ha)
      (oriented_restrict S o Set.inter_subset_right hb)
  obtain ⟨z,hza,hzb⟩ := M.liftPair U V hU hV a b hagree
  refine ⟨z,?_⟩
  intro x hx
  rcases hx with hx | hx
  · rw [← S.fibre_res Set.subset_union_left x hx z,hza]
    exact ha x hx
  · rw [← S.fibre_res Set.subset_union_right x hx z,hzb]
    exact hb x hx

def unionList : List (Set X) → Set X
  | [] => ∅
  | U :: us => U ∪ unionList us

theorem inter_unionList (U : Set X) (us : List (Set X)) :
    U ∩ unionList us = unionList (us.map (U ∩ ·)) := by
  induction us with
  | nil => simp [unionList]
  | cons V vs ih => simp [unionList, Set.inter_union_distrib_left, ih]

theorem unionList_open (opEmpty : Op ∅)
    (opUnion : ∀ U V, Op U → Op V → Op (U ∪ V))
    (us : List (Set X)) (ho : ∀ U ∈ us, Op U) : Op (unionList us) := by
  induction us with
  | nil => exact opEmpty
  | cons U vs ih =>
    exact opUnion U (unionList vs) (ho U (by simp))
      (ih (fun V hV => ho V (by simp [hV])))

theorem finite_good (P : Set X → Prop)
    (pOpen : ∀ U, P U → Op U)
    (pInter : ∀ U V, P U → P V → P (U ∩ V))
    (pGood : ∀ U, P U → Good S U)
    (emptyGood : Good S ∅) (opEmpty : Op ∅)
    (opUnion : ∀ U V, Op U → Op V → Op (U ∪ V))
    (us : List (Set X)) (hp : ∀ U ∈ us, P U) :
    Good S (unionList us) := by
  have h : ∀ n : ℕ, ∀ vs : List (Set X), vs.length = n →
      (∀ V ∈ vs, P V) → Good S (unionList vs) := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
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
        have hMapped : ∀ V ∈ ws.map (U ∩ ·), P V := by
          intro V hV
          obtain ⟨T,hT,rfl⟩ := List.mem_map.mp hV
          exact pInter U T hU (hws T hT)
        have hm : (ws.map (U ∩ ·)).length < n := by simpa using hlt
        have gI := ih (ws.map (U ∩ ·)).length hm _ rfl hMapped
        rw [← inter_unionList U ws] at gI
        exact union_good S M U (unionList ws) (pOpen U hU)
          (unionList_open opEmpty opUnion ws (fun V hV => pOpen V (hws V hV)))
          (pGood U hU) gW gI
  exact h us.length us rfl hp

theorem finite_oriented (P : Set X → Prop)
    (pOpen : ∀ U, P U → Op U)
    (pInter : ∀ U V, P U → P V → P (U ∩ V))
    (pGood : ∀ U, P U → Good S U)
    (emptyGood : Good S ∅) (opEmpty : Op ∅)
    (opUnion : ∀ U V, Op U → Op V → Op (U ∪ V))
    (o : ∀ x, S.Fibre x) (us : List (Set X)) (hp : ∀ U ∈ us, P U)
    (hor : ∀ U ∈ us, ∃ a : S.H U d, Oriented S o U a) :
    ∃! z : S.H (unionList us) d, Oriented S o (unionList us) z := by
  have ex : ∃ z : S.H (unionList us) d, Oriented S o (unionList us) z := by
    induction us with
    | nil => exact ⟨S.zero ∅ d, fun x hx => hx.elim⟩
    | cons U ws ih =>
      have hU := hp U (by simp)
      have hws : ∀ V ∈ ws, P V := fun V hV => hp V (by simp [hV])
      obtain ⟨a,ha⟩ := hor U (by simp)
      obtain ⟨b,hb⟩ := ih hws (fun V hV => hor V (by simp [hV]))
      have hMapped : ∀ V ∈ ws.map (U ∩ ·), P V := by
        intro V hV
        obtain ⟨T,hT,rfl⟩ := List.mem_map.mp hV
        exact pInter U T hU (hws T hT)
      have gI := finite_good S M P pOpen pInter pGood emptyGood opEmpty opUnion
        (ws.map (U ∩ ·)) hMapped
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

end WST.Hodge.ThomFiniteCoverAssembly
