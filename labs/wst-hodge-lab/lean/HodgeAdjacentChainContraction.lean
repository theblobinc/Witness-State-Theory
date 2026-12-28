import Mathlib.Algebra.Group.Subgroup.Ker
import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Tactic.Abel
/-! Adjacent-degree contraction from explicit additive sections
of boundaries onto cycles, over arbitrary additive abelian groups.
This formalizes the algebraic step in a bounded-below split acyclic
chain complex, using the actual kernels of adjacent differentials.
It does not assert acyclicity, freeness, projectivity, the existence
of sections, singular-chain comparison or a topological realization.
Dual contraction is by precomposition with additive functionals. -/
namespace WST.Hodge.AdjacentChainContraction

variable {A B C D W G : Type} [AddCommGroup A] [AddCommGroup B]
  [AddCommGroup C] [AddCommGroup D] [AddCommGroup W] [AddCommGroup G]

def toCycles (d : B →+ A) (e : C →+ B) (he : ∀ x, d (e x)=0) : C →+ d.ker where
  toFun x := ⟨e x,by simpa only [AddMonoidHom.mem_ker] using he x⟩
  map_zero' := Subtype.ext (map_zero e)
  map_add' x y := Subtype.ext (map_add e x y)

theorem toCycles_value (d : B →+ A) (e : C →+ B) (he : ∀ x, d (e x)=0) (x : C) :
    ((toCycles d e he x : d.ker) : B)=e x := rfl

def projectionValue (d : B →+ A) (e : C →+ B) (he : ∀ x, d (e x)=0)
    (s : d.ker →+ C) (x : C) : C :=
  x-s (toCycles d e he x)

theorem projection_cycle (d : B →+ A) (e : C →+ B) (he : ∀ x, d (e x)=0)
    (s : d.ker →+ C) (hs : ∀ z, e (s z)=(z:B)) (x : C) :
    e (projectionValue d e he s x)=0 := by
  unfold projectionValue
  rw [map_sub,hs,toCycles_value,sub_self]

def projectToCycles (d : B →+ A) (e : C →+ B) (he : ∀ x, d (e x)=0)
    (s : d.ker →+ C) (hs : ∀ z, e (s z)=(z:B)) : C →+ e.ker where
  toFun x := ⟨projectionValue d e he s x,by
    simpa only [AddMonoidHom.mem_ker] using projection_cycle d e he s hs x⟩
  map_zero' := by
    apply Subtype.ext
    change projectionValue d e he s 0=0
    simp [projectionValue]
  map_add' x y := by
    apply Subtype.ext
    change projectionValue d e he s (x+y)=projectionValue d e he s x+projectionValue d e he s y
    simp only [projectionValue,map_add]
    abel

theorem project_value (d : B →+ A) (e : C →+ B) (he : ∀ x, d (e x)=0)
    (s : d.ker →+ C) (hs : ∀ z, e (s z)=(z:B)) (x : C) :
    ((projectToCycles d e he s hs x : e.ker) : C)=projectionValue d e he s x := rfl

theorem projection_on_cycle (d : B →+ A) (e : C →+ B) (he : ∀ x, d (e x)=0)
    (s : d.ker →+ C) (hs : ∀ z, e (s z)=(z:B)) (x : C) (hx : e x=0) :
    projectToCycles d e he s hs x=⟨x,by simpa only [AddMonoidHom.mem_ker] using hx⟩ := by
  apply Subtype.ext
  change projectionValue d e he s x=x
  have hz : toCycles d e he x=0 := Subtype.ext hx
  simp [projectionValue,hz]

def homotopy (d : B →+ A) (e : C →+ B) (he : ∀ x, d (e x)=0)
    (s : d.ker →+ C) (hs : ∀ z, e (s z)=(z:B)) (t : e.ker →+ D) : C →+ D :=
  t.comp (projectToCycles d e he s hs)

theorem homotopy_value (d : B →+ A) (e : C →+ B) (he : ∀ x, d (e x)=0)
    (s : d.ker →+ C) (hs : ∀ z, e (s z)=(z:B)) (t : e.ker →+ D)
    (x : C) : homotopy d e he s hs t x=t (projectToCycles d e he s hs x) := rfl

section Adjacent
variable (d0 : A →+ W) (d1 : B →+ A) (d2 : C →+ B) (d3 : D →+ C)
variable (h01 : ∀ x, d0 (d1 x)=0) (h12 : ∀ x, d1 (d2 x)=0)
variable (s0 : d0.ker →+ B) (s1 : d1.ker →+ C) (s2 : d2.ker →+ D)
variable (hs0 : ∀ z, d1 (s0 z)=(z:A)) (hs1 : ∀ z, d2 (s1 z)=(z:B))
variable (hs2 : ∀ z, d3 (s2 z)=(z:C))

include hs2

theorem adjacent_contraction (x : C) :
    d3 (homotopy d1 d2 h12 s1 hs1 s2 x) +
      homotopy d0 d1 h01 s0 hs0 s1 (d2 x)=x := by
  simp only [homotopy_value,hs2]
  rw [projection_on_cycle d0 d1 h01 s0 hs0 (d2 x) (h12 x)]
  change (x-s1 (toCycles d1 d2 h12 x))+s1 (toCycles d1 d2 h12 x)=x
  exact sub_add_cancel _ _

theorem dual_contraction (phi : C →+ G) (x : C) :
    ((phi.comp d3).comp (homotopy d1 d2 h12 s1 hs1 s2)) x +
      ((phi.comp (homotopy d0 d1 h01 s0 hs0 s1)).comp d2) x=phi x := by
  change phi (d3 (homotopy d1 d2 h12 s1 hs1 s2 x))+
    phi (homotopy d0 d1 h01 s0 hs0 s1 (d2 x))=phi x
  rw [← map_add,adjacent_contraction d0 d1 d2 d3 h01 h12 s0 s1 s2 hs0 hs1 hs2]

end Adjacent

#print axioms toCycles_value
#print axioms projection_cycle
#print axioms project_value
#print axioms projection_on_cycle
#print axioms homotopy_value
#print axioms adjacent_contraction
#print axioms dual_contraction
end WST.Hodge.AdjacentChainContraction
