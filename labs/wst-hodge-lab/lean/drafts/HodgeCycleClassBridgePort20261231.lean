import Mathlib

/- PORT (Dec 31, 2026; work_id hodge-cycleclassbridge-port-20261231).
Statement-preserving port of the peer draft HodgeCycleClassBridge.lean
(sha256 37e49668048c12b8c7fcbf6e261e843e1feac9d753b23ed998375ede630de6aa),
applying fix F1 of docs/CHOW-TO-BETTI-OBLIGATION-20261231.md (sections
3.3-3.4) to the two failing proof scripts of the representatives half
(prime_power_representatives, integral_representatives): the closing
abel steps are replaced by the explicit nsmul arithmetic verified in
the ChowBettiSexticSkeleton module. No statement is changed; the peer
original is untouched. -/
/-! Abstract cycle-class factorization and naturality.
Cycle groups, rational-equivalence subgroups, the geometric push/pull
maps and the correspondence square are inputs. This is NOT a definition
of the Chow group of a scheme or a proof of geometric cycle-class
functoriality. It specifies precisely the quotient certificate needed.
-/
namespace WST.Hodge.CycleClassBridge

variable {C D A B : Type*}
  [AddCommGroup C] [AddCommGroup D] [AddCommGroup A] [AddCommGroup B]

def trivialOnRelations (R : AddSubgroup C) (cl : C →+ A) : Prop :=
  R ≤ cl.ker

theorem relation_invariance (R : AddSubgroup C) (cl : C →+ A)
    (h : trivialOnRelations R cl) (x y : C) (hr : x-y ∈ R) :
    cl x = cl y := by
  have hz : cl (x-y) = 0 := h hr
  rw [map_sub, sub_eq_zero] at hz
  exact hz

def descend (R : AddSubgroup C) (cl : C →+ A)
    (h : trivialOnRelations R cl) : C ⧸ R →+ A :=
  QuotientAddGroup.lift R cl h

theorem descend_mk (R : AddSubgroup C) (cl : C →+ A)
    (h : trivialOnRelations R cl) (x : C) :
    descend R cl h (QuotientAddGroup.mk x) = cl x := by rfl

-- Agreement on actual cycles and rational-equivalence invariance
-- suffices for agreement on quotient classes; no rational coefficients.
theorem quotient_naturality (R : AddSubgroup C) (S : AddSubgroup D)
    (clC : C →+ A) (clD : D →+ B)
    (hC : trivialOnRelations R clC) (hD : trivialOnRelations S clD)
    (f : C →+ D) (g : A →+ B)
    (square : ∀ x, clD (f x) = g (clC x))
    (q : C ⧸ R →+ D ⧸ S)
    (hq : ∀ x, q (QuotientAddGroup.mk x) = QuotientAddGroup.mk (f x)) :
    ∀ z : C ⧸ R, descend S clD hD (q z) =
      g (descend R clC hC z) := by
  intro z
  refine Quotient.inductionOn z ?_
  intro x
  rw [hq,descend_mk,descend_mk,square]


-- Direct construction of an integral cycle representative from a bounded
-- prime-support annihilator + modular lifting. This gives a single
-- conditional endpoint of the final spanning proof without quotient
-- finrank APIs or an appeal to an unstated algebraic closure theorem.
theorem prime_power_representatives (cl : C →+ A) (p n : ℕ)
    (lift : ∀ a : A, ∃ c : C, ∃ b : A, a = cl c + p • b) :
    ∀ a : A, ∃ c : C, ∃ b : A, a = cl c + (p^n) • b := by
  induction n with
  | zero =>
    intro a
    exact ⟨0,a,by simp⟩
  | succ n ih =>
    intro a
    obtain ⟨c,b,hb⟩ := lift a
    obtain ⟨d,z,hz⟩ := ih b
    refine ⟨c + p • d, z, ?_⟩
    rw [map_add, map_nsmul, hb, hz, nsmul_add, ← mul_nsmul, pow_succ',
      Nat.mul_comm (p ^ n) p, add_assoc]

theorem integral_representatives (cl : C →+ A) (a b : ℕ)
    (kill : ∀ x : A, ∃ c : C, cl c = (2^a*3^b : ℕ) • x)
    (lift2 : ∀ x : A, ∃ c : C, ∃ y : A, x = cl c + (2 : ℕ) • y)
    (lift3 : ∀ x : A, ∃ c : C, ∃ y : A, x = cl c + (3 : ℕ) • y) :
    Function.Surjective cl := by
  intro x
  obtain ⟨c,y,hy⟩ := prime_power_representatives cl 2 a lift2 x
  obtain ⟨d,z,hz⟩ := prime_power_representatives cl 3 b lift3 y
  obtain ⟨e,he⟩ := kill z
  refine ⟨c + (2 ^ a) • d + e, ?_⟩
  rw [map_add, map_add, map_nsmul, he, mul_nsmul, hy, hz, nsmul_add,
    ← mul_nsmul, ← mul_nsmul, Nat.mul_comm (3 ^ b) (2 ^ a), add_assoc]

theorem final_chow_surjection (R : AddSubgroup C) (cl : C →+ A)
    (h : trivialOnRelations R cl) (a b : ℕ)
    (kill : ∀ x : A, ∃ c : C, cl c = (2^a*3^b : ℕ) • x)
    (lift2 : ∀ x : A, ∃ c : C, ∃ y : A, x = cl c + (2 : ℕ) • y)
    (lift3 : ∀ x : A, ∃ c : C, ∃ y : A, x = cl c + (3 : ℕ) • y) :
    Function.Surjective (descend R cl h) := by
  intro x
  obtain ⟨c,hc⟩ := integral_representatives cl a b kill lift2 lift3 x
  exact ⟨QuotientAddGroup.mk c, by rw [descend_mk,hc]⟩

#print axioms prime_power_representatives
#print axioms integral_representatives
#print axioms final_chow_surjection
#print axioms relation_invariance
#print axioms descend
#print axioms descend_mk
#print axioms quotient_naturality
end WST.Hodge.CycleClassBridge
