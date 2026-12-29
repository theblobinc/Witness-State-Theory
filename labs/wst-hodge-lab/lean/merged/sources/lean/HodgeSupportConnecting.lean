import HodgeSupportCochainGluing

/-! Explicit connecting cocycle and exactness for the actual supported
cochain row. The lift is the degreewise simplex-projector section, not a
cochain map. The connecting relation is independent of the lift modulo
actual coboundaries. No global geometric class is assumed. -/
noncomputable section
namespace WST.Hodge.SupportConnecting
open CategoryTheory
open WST.Hodge.SupportMayerVietoris WST.Hodge.SupportCochainGluing
open WST.Hodge.SmallRelativeIntegralCochains

abbrev CC := CochainComplex (ModuleCat.{0} ℤ) ℕ

section Generic
variable {A B C : CC} (f : A ⟶ B) (g : B ⟶ C)
  (hf : ∀ n, Function.Injective (f.f n))
  (hg : ∀ n, Function.Surjective (g.f n))
  (he : ∀ n (b : B.X n), g.f n b = 0 ↔ ∃ a : A.X n, f.f n a = b)

def d (K : CC) (n : ℕ) := K.d n (n+1)

theorem d_sq (K : CC) (n : ℕ) (x : K.X n) :
    d K (n+1) (d K n x) = 0 :=
  congrArg (fun h : K.X n ⟶ K.X (n+2) => h x) (K.d_comp_d n (n+1) (n+2))

theorem d_map {K M : CC} (h : K ⟶ M) (n : ℕ) (x : K.X n) :
    d M n (h.f n x) = h.f (n+1) (d K n x) :=
  congrArg (fun a : K.X n ⟶ M.X (n+1) => a x) (h.comm n (n+1))

def IsCycle (K : CC) (n : ℕ) (x : K.X n) : Prop := d K n x = 0

def IsBoundary (K : CC) (n : ℕ) (x : K.X (n+1)) : Prop :=
  ∃ b : K.X n, d K n b = x

def Connect (n : ℕ) (c : C.X n) (a : A.X (n+1)) : Prop :=
  ∃ b : B.X n, g.f n b = c ∧ f.f (n+1) a = d B n b

include hg he in
theorem connect_exists (n : ℕ) (c : C.X n) (hc : IsCycle C n c) :
    ∃ a : A.X (n+1), Connect f g n c a := by
  obtain ⟨b,hb⟩ := hg n c
  have hz : g.f (n+1) (d B n b) = 0 := by
    rw [← d_map g,hb]; exact hc
  obtain ⟨a,ha⟩ := (he (n+1) _).mp hz
  exact ⟨a,b,hb,ha⟩

include hf in
theorem connect_cocycle (n : ℕ) (c : C.X n) (a : A.X (n+1))
    (h : Connect f g n c a) : IsCycle A (n+1) a := by
  obtain ⟨b,_,hb⟩ := h
  apply hf (n+2)
  rw [map_zero,← d_map f,hb,d_sq]

include hf he in
theorem connect_difference_boundary (n : ℕ) (c : C.X n) (a a' : A.X (n+1))
    (h : Connect f g n c a) (h' : Connect f g n c a') :
    IsBoundary A n (a-a') := by
  obtain ⟨b,hb,ha⟩ := h
  obtain ⟨b',hb',ha'⟩ := h'
  have hk : g.f n (b-b') = 0 := by rw [map_sub,hb,hb',sub_self]
  obtain ⟨z,hz⟩ := (he n _).mp hk
  refine ⟨z,hf (n+1) ?_⟩
  rw [← d_map f,hz,map_sub,map_sub,ha,ha']

include hg in
theorem connect_adjust_boundary (n : ℕ) (c : C.X (n+1)) (a : A.X (n+2))
    (y : C.X n) (h : Connect f g (n+1) c a) :
    Connect f g (n+1) (c+d C n y) a := by
  obtain ⟨b,hb,ha⟩ := h
  obtain ⟨w,hw⟩ := hg n y
  refine ⟨b+d B n w,?_,?_⟩
  · rw [map_add,← d_map g,hw,hb]
  · rw [map_add,d_sq,add_zero]; exact ha

theorem connect_add (n : ℕ) (c c' : C.X n) (a a' : A.X (n+1))
    (h : Connect f g n c a) (h' : Connect f g n c' a') :
    Connect f g n (c+c') (a+a') := by
  obtain ⟨b,hb,ha⟩ := h
  obtain ⟨b',hb',ha'⟩ := h'
  exact ⟨b+b',by rw [map_add,hb,hb'],by rw [map_add,map_add,ha,ha']⟩

include hf he in
/-- Exactness at C: connecting cocycle a is a coboundary iff c lifts
to a B cocycle. No division or rational coefficients. -/
theorem exact_C (n : ℕ) (c : C.X n) (a : A.X (n+1))
    (h : Connect f g n c a) :
    IsBoundary A n a ↔ ∃ b : B.X n, IsCycle B n b ∧ g.f n b = c := by
  obtain ⟨b,hb,ha⟩ := h
  constructor
  · rintro ⟨w,hw⟩
    refine ⟨b-f.f n w,?_,?_⟩
    · change d B n (b-f.f n w) = 0
      rw [map_sub,d_map f,hw,ha,sub_self]
    · rw [map_sub,hb,show g.f n (f.f n w) = 0 from (he n _).mpr ⟨w,rfl⟩,sub_zero]
  · rintro ⟨z,hz,hgz⟩
    have hk : g.f n (b-z) = 0 := by rw [map_sub,hb,hgz,sub_self]
    obtain ⟨w,hw⟩ := (he n _).mp hk
    refine ⟨w,hf (n+1) ?_⟩
    rw [← d_map f,hw,map_sub,ha,show d B n z = 0 from hz,sub_zero]

include he in
/-- Exactness at A: a cocycle maps to a B coboundary iff it is a
connecting cocycle of some cycle of C. -/
theorem exact_A (n : ℕ) (a : A.X (n+1)) :
    IsBoundary B n (f.f (n+1) a) ↔
      ∃ c : C.X n, IsCycle C n c ∧ Connect f g n c a := by
  constructor
  · rintro ⟨b,hb⟩
    refine ⟨g.f n b,?_,b,rfl,hb.symm⟩
    change d C n (g.f n b) = 0
    rw [d_map g,hb]
    exact (he (n+1) _).mpr ⟨a,rfl⟩
  · rintro ⟨c,_,b,_,hb⟩
    exact ⟨b,hb.symm⟩

include hf hg he in
/-- Exactness at B in positive degree: if g maps b to a coboundary,
then b differs by a coboundary from the image of an A cocycle. -/
theorem exact_B (n : ℕ) (b : B.X (n+1)) (hb : IsCycle B (n+1) b) :
    IsBoundary C n (g.f (n+1) b) ↔
      ∃ a : A.X (n+1), IsCycle A (n+1) a ∧ IsBoundary B n (b-f.f (n+1) a) := by
  constructor
  · rintro ⟨y,hy⟩
    obtain ⟨w,hw⟩ := hg n y
    have hz : g.f (n+1) (b-d B n w) = 0 := by
      rw [map_sub,← d_map g,hw,hy,sub_self]
    obtain ⟨a,ha⟩ := (he (n+1) _).mp hz
    refine ⟨a,?_,w,?_⟩
    · apply hf (n+2)
      rw [map_zero,← d_map f,ha,map_sub,d_sq,show d B (n+1) b = 0 from hb,sub_self]
    · rw [ha]; abel
  · rintro ⟨a,_,w,hw⟩
    refine ⟨g.f n w,?_⟩
    rw [d_map g,hw,map_sub,show g.f (n+1) (f.f (n+1) a)=0 from (he (n+1) _).mpr ⟨a,rfl⟩,sub_zero]

end Generic

variable (X : TopCat.{0}) (U V : Set X)
abbrev SA := dualComplex (R X U V)
abbrev SB := dualComplex (middle X U V)
abbrev SC := dualComplex (L X U V)
abbrev sf := dualMap (right X U V)
abbrev sg := dualMap (left X U V)

theorem supported_connect_exists (n : ℕ) (c : (SC X U V).X n)
    (hc : IsCycle (SC X U V) n c) :
    ∃ a : (SA X U V).X (n+1), Connect (sf X U V) (sg X U V) n c a :=
  connect_exists _ _ (dual_left_surjective X U V) (dual_exact_at X U V) n c hc

theorem supported_connect_cocycle (n : ℕ) (c : (SC X U V).X n)
    (a : (SA X U V).X (n+1)) (h : Connect (sf X U V) (sg X U V) n c a) :
    IsCycle (SA X U V) (n+1) a :=
  connect_cocycle _ _ (dual_right_injective X U V) n c a h

theorem supported_exact_C (n : ℕ) (c : (SC X U V).X n) (a : (SA X U V).X (n+1))
    (h : Connect (sf X U V) (sg X U V) n c a) :
    IsBoundary (SA X U V) n a ↔
      ∃ b : (SB X U V).X n, IsCycle (SB X U V) n b ∧ (sg X U V).f n b = c :=
  exact_C _ _ (dual_right_injective X U V) (dual_exact_at X U V) n c a h

theorem supported_exact_A (n : ℕ) (a : (SA X U V).X (n+1)) :
    IsBoundary (SB X U V) n ((sf X U V).f (n+1) a) ↔
      ∃ c : (SC X U V).X n, IsCycle (SC X U V) n c ∧
        Connect (sf X U V) (sg X U V) n c a :=
  exact_A _ _ (dual_exact_at X U V) n a

theorem supported_exact_B (n : ℕ) (b : (SB X U V).X (n+1))
    (hb : IsCycle (SB X U V) (n+1) b) :
    IsBoundary (SC X U V) n ((sg X U V).f (n+1) b) ↔
      ∃ a : (SA X U V).X (n+1), IsCycle (SA X U V) (n+1) a ∧
        IsBoundary (SB X U V) n (b-(sf X U V).f (n+1) a) :=
  exact_B _ _ (dual_right_injective X U V) (dual_left_surjective X U V)
    (dual_exact_at X U V) n b hb

#print axioms connect_exists
#print axioms connect_cocycle
#print axioms connect_difference_boundary
#print axioms connect_adjust_boundary
#print axioms connect_add
#print axioms exact_C
#print axioms exact_A
#print axioms exact_B
#print axioms supported_connect_exists
#print axioms supported_connect_cocycle
#print axioms supported_exact_C
#print axioms supported_exact_A
#print axioms supported_exact_B
end WST.Hodge.SupportConnecting
