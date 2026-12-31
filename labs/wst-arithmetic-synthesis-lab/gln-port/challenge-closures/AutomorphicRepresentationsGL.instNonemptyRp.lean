import Mathlib

set_option autoImplicit false
set_option maxSynthPendingDepth 3
set_option maxHeartbeats 4000000
set_option synthInstance.maxHeartbeats 400000
set_option linter.all false

section
open Lean Meta
open private Match.matcherExt from Lean.Meta.Match.Match
open private sparseCasesOnCacheExt from Lean.Meta.Constructions.SparseCasesOn

elab "new_file" m:(ppSpace ident)? : command => do
  if let some m := m then modifyEnv (·.setMainModule m.getId)
  modifyEnv (auxLemmasExt.setState · {})
  modifyEnv (Match.matcherExt.setState · {})
  modifyEnv (sparseCasesOnCacheExt.setState · {})
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open NumberField IsDedekindDomain Matrix

noncomputable section

namespace AdelicSymplecticBasics

variable (F : Type) [Field F] [NumberField F] [IsTotallyReal F]

abbrev Pl := HeightOneSpectrum (𝓞 F)

abbrev Fv (v : Pl F) := v.adicCompletion F

end AdelicSymplecticBasics

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open Complex MeasureTheory MvPolynomial

namespace LocalFactorsTheory

def IsLaurentPolynomialInPower (q : ℝ) (f : ℂ → ℂ) : Prop :=
  ∃ (P : Polynomial ℂ) (N : ℕ), ∀ s, f s * ((q : ℂ) ^ s) ^ N = P.eval ((q : ℂ) ^ s)

end LocalFactorsTheory

end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open NumberField IsDedekindDomain Matrix MeasureTheory Filter
open scoped RestrictedProduct
set_option linter.unusedSectionVars false

noncomputable section

namespace SymplecticTransfer

open AdelicSymplecticBasics

section gen

variable {A : Type} [CommRing A] {n : ℕ}

instance (priority := high) glMeas {ι : Type} [Fintype ι] [DecidableEq ι] [TopologicalSpace A] :
    MeasurableSpace (GL ι A) := borel _

def normalizedHaar (H : Type) [Group H] [TopologicalSpace H] [MeasurableSpace H] (B : Set H) : Measure H :=
  Classical.epsilon fun μ : Measure H => μ.IsHaarMeasure ∧ μ B = 1

def normalizedAddHaar (H : Type) [AddGroup H] [TopologicalSpace H] [MeasurableSpace H] (B : Set H) : Measure H :=
  Classical.epsilon fun μ : Measure H => μ.IsAddHaarMeasure ∧ μ B = 1

def dg (t : Fin n → Aˣ) : GL (Fin n) A :=
  ⟨diagonal fun i => (t i).val, diagonal fun i => ((t i)⁻¹).val, by simp, by simp⟩

def Rad {ι : Type} [DecidableEq ι] (wt : ι → ℤ) (g : Matrix ι ι A) : Prop :=
  ∀ a b, wt a ≤ wt b → g a b = (1 : Matrix ι ι A) a b

def unipotentRadicalGL {ι : Type} [Fintype ι] [DecidableEq ι] (wt : ι → ℤ) (A : Type) [CommRing A] :
    Subgroup (GL ι A) := Subgroup.closure {g | Rad wt g.val}

def supA {ι : Type} [Fintype ι] [LinearOrder ι] (u : Matrix ι ι A) : A :=
  open Classical in ∑ i, ∑ j, if i ⋖ j then u i j else 0

def eA (n : ℕ) (A : Type) [CommRing A] : Fin n → A := fun i => if (i : ℕ) + 1 = n then 1 else 0

def UniT {ι : Type} [Fintype ι] [LinearOrder ι] (u : GL ι A) : Prop :=
  ∀ i j, j ≤ i → u.val i j = (1 : Matrix ι ι A) i j

def starGL (a : GL (Fin n) A) : GL (Fin n) A :=
  ⟨(a⁻¹).valᵀ.submatrix Fin.rev Fin.rev, a.valᵀ.submatrix Fin.rev Fin.rev,
    by
      refine (submatrix_mul_equiv _ _ Fin.rev Fin.revPerm Fin.rev).trans ?_
      rw [← Matrix.transpose_mul]; simp [submatrix_one_equiv Fin.revPerm, ← Fin.revPerm_apply]; exact submatrix_one_equiv Fin.revPerm,
    by
      refine (submatrix_mul_equiv _ _ Fin.rev Fin.revPerm Fin.rev).trans ?_
      rw [← Matrix.transpose_mul]; simp [submatrix_one_equiv Fin.revPerm, ← Fin.revPerm_apply]; exact submatrix_one_equiv Fin.revPerm⟩

end gen

section rep

variable {H : Type} [Group H] [TopologicalSpace H] {V : Type} [AddCommGroup V] [Module ℂ V]

def Smooth (π : Representation ℂ H V) : Prop := ∀ ξ, IsOpen {h | π h ξ = ξ}

def Irred (π : Representation ℂ H V) : Prop := Nontrivial V ∧
  ∀ W : Submodule ℂ V, (∀ h, ∀ ξ ∈ W, π h ξ ∈ W) → W = ⊥ ∨ W = ⊤

def Admis (π : Representation ℂ H V) : Prop := Smooth π ∧ ∀ J : Subgroup H, IsOpen (J : Set H) →
  ∃ W : Submodule ℂ V, FiniteDimensional ℂ W ∧ ∀ ξ, (∀ j ∈ J, π j ξ = ξ) → ξ ∈ W

def rt {X : Type} (h : H) (f : H → X) : H → X := fun g => f (g * h)

def IsRightInvariantSpace {X : Type} [AddCommGroup X] [Module ℂ X] (𝒲 : Submodule ℂ (H → X)) : Prop :=
  ∀ h, ∀ f ∈ 𝒲, rt h f ∈ 𝒲

def FSmooth {X : Type} (f : H → X) : Prop := IsOpen {h | rt h f = f}

end rep

section aut

variable {H : Type} [Group H] [TopologicalSpace H] [MeasurableSpace H]

def IsQ (Γ U : Subgroup H) (ν : Measure U) (E : Set U) : Prop :=
  ν.IsHaarMeasure ∧ IsFundamentalDomain (Γ.subgroupOf U) E ν ∧ ν E = 1 ∧ ∃ K, IsCompact K ∧ E ⊆ K

def Cuspidal (Γ : Subgroup H) (𝒩 : Set (Subgroup H)) (φ : H → ℂ) : Prop :=
  ∀ U ∈ 𝒩, ∀ ν E, IsQ Γ U ν E → ∀ g, ∫ u in E, φ (u.1 * g) ∂ν = 0

def C2 (Γ : Subgroup H) (𝒩 : Set (Subgroup H)) (μ : Measure H) (D : Set H) : Set (H → ℂ) :=
  {φ | Continuous φ ∧ (∀ γ ∈ Γ, ∀ g, φ (γ * g) = φ g) ∧ MemLp φ 2 (μ.restrict D) ∧ Cuspidal Γ 𝒩 φ}

def ClosedInv (Γ : Subgroup H) (𝒩 : Set (Subgroup H)) (μ : Measure H) (D : Set H)
    (σ : Submodule ℂ (H → ℂ)) : Prop := (σ : Set (H → ℂ)) ⊆ C2 Γ 𝒩 μ D ∧ IsRightInvariantSpace σ ∧
  ∀ φ ∈ C2 Γ 𝒩 μ D, (∀ ε : ENNReal, 0 < ε → ∃ φ' ∈ σ, eLpNorm (φ - φ') 2 (μ.restrict D) < ε) → φ ∈ σ

def CuspRep (Γ : Subgroup H) (𝒩 : Set (Subgroup H)) (μ : Measure H) (D : Set H)
    (σ : Submodule ℂ (H → ℂ)) : Prop := ClosedInv Γ 𝒩 μ D σ ∧ σ ≠ ⊥ ∧
  ∀ σ' ≤ σ, ClosedInv Γ 𝒩 μ D σ' → σ' = ⊥ ∨ σ' = σ

structure URep (H : Type) [Group H] [TopologicalSpace H] where
  E : Type
  [nac : NormedAddCommGroup E]
  [innerProductStructure : InnerProductSpace ℂ E]
  [cpl : CompleteSpace E]
  ρ : H →* (E ≃ₗᵢ[ℂ] E)
  cont : ∀ x, Continuous fun g => ρ g x
  nontriv : Nontrivial E
  irr : ∀ W : Submodule ℂ E, IsClosed (W : Set E) → (∀ g, ∀ x ∈ W, ρ g x ∈ W) → W = ⊥ ∨ W = ⊤

attribute [instance] URep.nac URep.innerProductStructure URep.cpl

def URep.IsKFiniteVector (σ : URep H) (K : Set H) (u : σ.E) : Prop :=
  FiniteDimensional ℂ (Submodule.span ℂ ((fun k => σ.ρ k u) '' K))

def URep.co (σ : URep H) (u u' : σ.E) (g : H) : ℂ := inner ℂ u' (σ.ρ g u)

end aut

section loc

variable {F : Type} [Field F] [NumberField F] (n : ℕ) (v : Pl F)

instance (priority := high) fvMeas : MeasurableSpace (Fv F v) := borel _

def qv : ℝ := Ideal.absNorm v.asIdeal

def unif : (Fv F v)ˣ := Classical.epsilon fun x => ‖x.val‖ = (qv v)⁻¹

def IsIntegralMatrix₃ {ι κ : Type} (g : Matrix ι κ (Fv F v)) : Prop := ∀ i j, ‖g i j‖ ≤ 1

def IntegralGLSubgroup (ι : Type) [Fintype ι] [DecidableEq ι] : Subgroup (GL ι (Fv F v)) :=
  Subgroup.closure {g | IsIntegralMatrix₃ v g.val ∧ IsIntegralMatrix₃ v (g⁻¹).val}

def tμ (μ : Fin n → ℤ) : GL (Fin n) (Fv F v) := dg fun i => unif v ^ μ i

def SchwartzBruhatSpace : Submodule ℂ ((Fin n → Fv F v) → ℂ) where
  carrier := {Φ | IsLocallyConstant Φ ∧ HasCompactSupport Φ}
  zero_mem' := ⟨IsLocallyConstant.const 0, HasCompactSupport.zero⟩
  add_mem' := fun a b => ⟨a.1.add b.1, a.2.add b.2⟩
  smul_mem' := fun c _ a => ⟨a.1.comp (c • ·), a.2.smul_left⟩

def integralVectorHaar : Measure (Fin n → Fv F v) := normalizedAddHaar _ {x | ‖x‖ ≤ 1}

end loc

structure Blocks (n : ℕ) where
  r : ℕ
  blk : Fin n → Fin r
  mono : Monotone blk
  surj : Function.Surjective blk

abbrev Blocks.B {n : ℕ} (β : Blocks n) (i : Fin β.r) := {a : Fin n // β.blk a = i}

def Blocks.HasLeviComponent {n : ℕ} (β : Blocks n) {A : Type} [CommRing A] (l : ∀ i, GL (β.B i) A)
    (p : GL (Fin n) A) : Prop := (∀ a b, β.blk b < β.blk a → p.val a b = 0) ∧
  ∀ i (a b : β.B i), p.val a.1 b.1 = (l i).val a b

def Blocks.rho {n : ℕ} (β : Blocks n) (i : Fin β.r) : ℂ :=
  (((Finset.univ.filter fun a => i < β.blk a).card : ℂ) - (Finset.univ.filter fun a => β.blk a < i).card) / 2

def Ind {n : ℕ} (β : Blocks n) {A : Type} [CommRing A] [TopologicalSpace A] (ab : A → ℝ) {Y : Type}
    [AddCommGroup Y] [Module ℂ Y] (ρ : (∀ i, GL (β.B i) A) → Module.End ℂ Y) (z : Fin β.r → ℂ) :
    Set (GL (Fin n) A → Y) := {φ | FSmooth φ ∧ ∀ l p g, β.HasLeviComponent l p →
      φ (p * g) = (∏ i, (ab (l i).val.det : ℂ) ^ (z i + β.rho i)) • ρ l (φ g)}

end SymplecticTransfer

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open NumberField IsDedekindDomain Matrix MeasureTheory Filter
open scoped RestrictedProduct
set_option linter.unusedSectionVars false

noncomputable section

namespace SymplecticTransfer

open AdelicSymplecticBasics
variable (F : Type) [Field F] [NumberField F] [IsTotallyReal F] (S0 : Finset (Pl F)) (n : ℕ)
variable {F S0 n}

def IsSubgroupFundamentalDomain {H : Type} [Group H] [MeasurableSpace H] (Γ : Subgroup H) (D : Set H) (μ : Measure H) : Prop :=
  IsFundamentalDomain Γ D μ

end SymplecticTransfer

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open NumberField IsDedekindDomain Matrix MeasureTheory Filter
set_option linter.unusedSectionVars false

noncomputable section

namespace SymplecticTransfer

open AdelicSymplecticBasics
variable {F : Type} [Field F] [NumberField F] [IsTotallyReal F] {S0 : Finset (Pl F)} {n : ℕ} {b0 κ : ℝ}

def δnh (v : Pl F) (μ : Fin n → ℤ) : ℝ := ∏ i : Fin n, qv v ^ (-(((n : ℝ) - 1) / 2 - i) * μ i)

end SymplecticTransfer

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open NumberField IsDedekindDomain Matrix MeasureTheory Filter
set_option linter.unusedSectionVars false

noncomputable section

namespace SymplecticTransfer

open AdelicSymplecticBasics

section loc

variable {F : Type} [Field F] [NumberField F] {n : ℕ} {v : Pl F} {ψ : AddChar (Fv F v) Circle}

def Jn (n : ℕ) (A : Type) [CommRing A] : GL (Fin n) A :=
  Classical.epsilon fun g => ∀ i j, g.val i j = if j = i.rev then 1 else 0

end loc

end SymplecticTransfer

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open NumberField IsDedekindDomain Filter

namespace SymmetricPowerDeduction

structure Loc where
  Irr : Type
  dim : Irr → ℕ
  one : Irr
  dual : Irr → Irr
  ten : Irr → Irr → Multiset Irr
  cu : Irr → Irr
  len : Irr → ℕ
  unr : Irr → Prop
  ev : Irr → ℂ
  q : ℝ
  Linv : Irr → ℂ → ℂ
  eps : Irr → ℂ → ℂ

namespace Loc

variable {l : Loc}

abbrev Par (l : Loc) : Type := Multiset (l.Irr × ℝ)

def tenP (φ ψ : l.Par) : l.Par :=
  φ.bind fun a => ψ.bind fun b => (l.ten a.1 b.1).map fun c => (c, a.2 + b.2)

def dualP (φ : l.Par) : l.Par := φ.map fun a => (l.dual a.1, -a.2)

def parameterDim (φ : l.Par) : ℕ := (φ.map fun a => l.dim a.1).sum

def shift (x : ℝ) (φ : l.Par) : l.Par := φ.map fun a => (a.1, a.2 + x)

noncomputable def sup (φ : l.Par) : l.Par := φ.bind fun a =>
  (Multiset.range (l.len a.1)).map fun j : ℕ => (l.cu a.1, a.2 + (((l.len a.1 : ℝ) - 1) / 2 - j))

noncomputable def ParameterLFactorInv (φ : l.Par) (s : ℂ) : ℂ := (φ.map fun a => l.Linv a.1 (s + a.2)).prod

noncomputable def parameterEpsilon (φ : l.Par) (s : ℂ) : ℂ := (φ.map fun a => l.eps a.1 (s + a.2)).prod

def Unr (φ : l.Par) : Prop := ∀ a ∈ φ, l.unr a.1

noncomputable def sat (φ : l.Par) : Multiset ℂ :=
  φ.map fun a => l.ev a.1 * (l.q : ℂ) ^ (-(a.2 : ℂ))

def ZelevinskySegmentPrecedes (a b : l.Irr × ℝ) : Prop := l.cu a.1 = l.cu b.1 ∧ ∃ k : ℕ, 1 ≤ k ∧ k ≤ l.len a.1 ∧
  b.2 - ((l.len b.1 : ℝ) - 1) / 2 = a.2 - ((l.len a.1 : ℝ) - 1) / 2 + k ∧ l.len a.1 < k + l.len b.1

structure Laws (l : Loc) : Prop where
  tensorComm₂ : ∀ φ ψ : l.Par, tenP φ ψ = tenP ψ φ
  tensorAssoc₂ : ∀ φ ψ χ : l.Par, tenP (tenP φ ψ) χ = tenP φ (tenP ψ χ)
  oneTensor : ∀ a, l.ten l.one a = {a}
  dimTensor : ∀ a b, ((l.ten a b).map l.dim).sum = l.dim a * l.dim b
  dim_one : l.dim l.one = 1
  dual_one : l.dual l.one = l.one
  dual_dual : ∀ a, l.dual (l.dual a) = a
  dim_dual : ∀ a, l.dim (l.dual a) = l.dim a
  dual_tensor₂ : ∀ a b, (l.ten a b).map l.dual = l.ten (l.dual a) (l.dual b)
  frob : ∀ a b c, c ∈ l.ten a b → b ∈ l.ten (l.dual a) c
  len_pos : ∀ a, 1 ≤ l.len a
  len_le : ∀ a, l.len a ≤ l.dim a
  length_cuspidalPart : ∀ a, l.len (l.cu a) = 1
  cuspidalPart_eq_self : ∀ a, l.len a = 1 → l.cu a = a
  supTensor : ∀ φ ψ : l.Par, sup (tenP φ ψ) = tenP (sup φ) (sup ψ)
  sup_dual : ∀ φ : l.Par, sup (dualP φ) = dualP (sup φ)
  L_diff : ∀ a, Differentiable ℂ (l.Linv a) ∧ ∃ s, l.Linv a s ≠ 0
  eps_diff : ∀ a, Differentiable ℂ (l.eps a) ∧ ∀ s, l.eps a s ≠ 0
  gam : ∀ (φ : l.Par) s, parameterEpsilon φ s * ParameterLFactorInv φ s * ParameterLFactorInv (dualP (sup φ)) (1 - s)
    = parameterEpsilon (sup φ) s * ParameterLFactorInv (sup φ) s * ParameterLFactorInv (dualP φ) (1 - s)
  unr_dim : ∀ a, l.unr a → l.dim a = 1 ∧ ‖l.ev a‖ = 1
  unramifiedTensor₂ : ∀ a b, l.unr a → l.unr b → ∃ c, l.ten a b = {c} ∧ l.unr c ∧ l.ev c = l.ev a * l.ev b
  unr_dual : ∀ a, l.unr a → l.unr (l.dual a) ∧ l.ev (l.dual a) = (l.ev a)⁻¹

end Loc

abbrev RI : Type := (Bool × ℝ) ⊕ (ℕ+ × ℝ)

def RI.D (k : ℕ) (t : ℝ) : Multiset RI :=
  if h : 0 < k then {.inr (⟨k, h⟩, t)} else {.inl (false, t), .inl (true, t)}

def RI.realWeilTensorDecomposition : RI → RI → Multiset RI
  | .inl a, .inl b => {.inl (xor a.1 b.1, a.2 + b.2)}
  | .inl a, .inr b => {.inr (b.1, a.2 + b.2)}
  | .inr a, .inl b => {.inr (a.1, a.2 + b.2)}
  | .inr a, .inr b => RI.D (a.1 + b.1) (a.2 + b.2) + RI.D (((a.1 : ℕ) : ℤ) - (b.1 : ℕ)).natAbs (a.2 + b.2)

def RI.dual : RI → RI := Sum.map (fun a => (a.1, -a.2)) (fun a => (a.1, -a.2))

def RI.dim : RI → ℕ := Sum.elim (fun _ => 1) (fun _ => 2)

noncomputable def RI.RealWeilLFactorInv : RI → ℂ → ℂ
  | .inl a, s => (Complex.Gammaℝ (s + a.2 * Complex.I + a.1.toNat))⁻¹
  | .inr a, s => (Complex.Gammaℂ (s + a.2 * Complex.I + ((a.1 : ℕ) : ℂ) / 2))⁻¹

def detSign (φ : Multiset (RI × ℝ)) : ZMod 2 :=
  (φ.map fun a => Sum.elim (fun c => (c.1.toNat : ZMod 2)) (fun c => ((c.1 : ℕ) : ZMod 2) + 1) a.1).sum

abbrev Om : Type := AlgebraicClosure ℚ

structure TotallyRealSubfield where
  K : IntermediateField ℚ Om
  fd : FiniteDimensional ℚ K
  tr : IsTotallyReal K

instance instNumberFieldSubtypeOmMemIntermediateFieldRatK (F : TotallyRealSubfield) : NumberField F.K := sorry

noncomputable instance instPreorderTotallyRealSubfield : Preorder TotallyRealSubfield := Preorder.lift TotallyRealSubfield.K

abbrev TotallyRealFieldFinitePlace (F : TotallyRealSubfield) : Type := HeightOneSpectrum (𝓞 F.K)

abbrev TotallyRealFieldInfinitePlace (F : TotallyRealSubfield) : Type := InfinitePlace F.K

abbrev Pl (F : TotallyRealSubfield) : Type := TotallyRealFieldFinitePlace F ⊕ TotallyRealFieldInfinitePlace F

noncomputable def incl {F K : TotallyRealSubfield} (h : F ≤ K) : F.K →+* K.K :=
  (IntermediateField.inclusion (show F.K ≤ K.K from h)).toRingHom

noncomputable def finitePlaceBelow {F K : TotallyRealSubfield} (h : F ≤ K) (w : TotallyRealFieldFinitePlace K) : TotallyRealFieldFinitePlace F :=
  letI := (incl h).toAlgebra
  w.under (𝓞 F.K)

noncomputable def qv {F : TotallyRealSubfield} (v : TotallyRealFieldFinitePlace F) : ℕ := Ideal.absNorm v.asIdeal

noncomputable def placeRamificationIdx {F K : TotallyRealSubfield} (h : F ≤ K) (w : TotallyRealFieldFinitePlace K) : ℕ :=
  sSup {n | (finitePlaceBelow h w).asIdeal.map (RingOfIntegers.mapRingHom (incl h)) ≤ w.asIdeal ^ n}

noncomputable def placeResidueDeg {F K : TotallyRealSubfield} (h : F ≤ K) (w : TotallyRealFieldFinitePlace K) : ℕ := Nat.log (qv (finitePlaceBelow h w)) (qv w)

noncomputable def deg {F K : TotallyRealSubfield} (h : F ≤ K) : Pl K → ℕ :=
  Sum.elim (fun w => placeRamificationIdx h w * placeResidueDeg h w) fun _ => 1

noncomputable abbrev GG (F : TotallyRealSubfield) : Subgroup (Om ≃ₐ[ℚ] Om) := F.K.fixingSubgroup

structure PrimeWithPadicComplexIso where
  l : ℕ
  pr : Fact l.Prime
  e : @PadicAlgCl l pr ≃+* ℂ

instance instFactPrimeL (ι : PrimeWithPadicComplexIso) : Fact ι.l.Prime := sorry

abbrev PrimeWithPadicComplexIso.k (ι : PrimeWithPadicComplexIso) : Type := PadicAlgCl ι.l

structure MatrixGaloisRep (ι : PrimeWithPadicComplexIso) (F : TotallyRealSubfield) where
  n : ℕ
  ρ : GG F →* Matrix (Fin n) (Fin n) ι.k

namespace MatrixGaloisRep

variable {ι : PrimeWithPadicComplexIso} {F K : TotallyRealSubfield}

def IsContinuousRep (r : MatrixGaloisRep ι F) : Prop := Continuous r.ρ

def Iso (r r' : MatrixGaloisRep ι F) : Prop := ∃ (A : Matrix (Fin r.n) (Fin r'.n) ι.k)
  (B : Matrix (Fin r'.n) (Fin r.n) ι.k), A * B = 1 ∧ B * A = 1 ∧ ∀ g, r.ρ g * A = A * r'.ρ g

end MatrixGaloisRep

end SymmetricPowerDeduction

end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open NumberField IsDedekindDomain Matrix Filter
open scoped TensorProduct
set_option linter.unusedSectionVars false

noncomputable section

namespace AutomorphicComparison

open SymmetricPowerDeduction SymmetricPowerDeduction.Loc

structure Rp (H : Type) [Group H] where
  Y : Type
  [addCommGroup₂ : AddCommGroup Y]
  [mod : Module ℂ Y]
  π : Representation ℂ H Y

attribute [instance] Rp.addCommGroup₂ Rp.mod

section rep

variable {H X : Type} [Group H] [AddCommGroup X] [Module ℂ X]

def Rp.Good [TopologicalSpace H] (ρ : Rp H) : Prop := SymplecticTransfer.Smooth ρ.π ∧ SymplecticTransfer.Irred ρ.π

def Quo (A : Submodule ℂ (H → X)) (ρ : Rp H) : Prop := ∃ T : (H → X) →ₗ[ℂ] ρ.Y,
  A.map T = ⊤ ∧ ∀ g, ∀ f ∈ A, T (SymplecticTransfer.rt g f) = ρ.π g (T f)

def IsSubquotientRep (P : Submodule ℂ (H → X)) (ρ : Rp H) : Prop := ∃ A ≤ P, SymplecticTransfer.IsRightInvariantSpace A ∧ Quo A ρ

end rep

section loc

variable {F : Type} [Field F] [NumberField F] {v : AdelicSymplecticBasics.Pl F} {ι : Type} [Fintype ι] [DecidableEq ι]

abbrev GLv (ι : Type) [Fintype ι] [DecidableEq ι] (v : AdelicSymplecticBasics.Pl F) := GL ι (AdelicSymplecticBasics.Fv F v)

def Rp.tw (ρ : Rp (GLv ι v)) (z : ℂ) : Rp (GLv ι v) where
  Y := ρ.Y
  π := { toFun := fun g => (‖g.val.det‖ : ℂ) ^ z • ρ.π g
         map_one' := by simp
         map_mul' := fun g h => by
           simp only [Units.val_mul, det_mul, norm_mul, map_mul, Complex.ofReal_mul,
             Complex.mul_cpow_ofReal_nonneg (norm_nonneg _) (norm_nonneg _), smul_mul_smul_comm] }

def Rp.Sph (ρ : Rp (GLv ι v)) : Prop := ∃ y : ρ.Y, y ≠ 0 ∧ ∀ k ∈ SymplecticTransfer.IntegralGLSubgroup v ι, ρ.π k y = y

def ParabolicInducedSpace {n : ℕ} (β : SymplecticTransfer.Blocks n) (π : ∀ i, Rp (GLv (β.B i) v)) (z : Fin β.r → ℂ) :
    Submodule ℂ (GLv (Fin n) v → ⨂[ℂ] i, (π i).Y) :=
  Submodule.span ℂ (SymplecticTransfer.Ind β (fun x => ‖x‖) (fun l => PiTensorProduct.map fun i => (π i).π (l i)) z)

end loc

end AutomorphicComparison

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open NumberField IsDedekindDomain Matrix MeasureTheory Filter
set_option linter.unusedSectionVars false

noncomputable section

namespace AutomorphicRepresentationsGL

open AdelicSymplecticBasics (Pl Fv)
variable (K : Type) [Field K] [NumberField K]

abbrev RP := {w : InfinitePlace K // w.IsReal}

abbrev CP := {w : InfinitePlace K // w.IsComplex}

abbrev FiniteAdeles₄ := FiniteAdeleRing (𝓞 K) K

variable {K}

def ev (v : Pl K) : FiniteAdeles₄ K →+* Fv K v where
  toFun a := a v
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

theorem ext_ev {a b : FiniteAdeles₄ K} (h : ∀ v, ev v a = ev v b) : a = b := sorry

instance instFintypeRP : Fintype (RP K) := Fintype.ofFinite _

instance instFintypeCP : Fintype (CP K) := Fintype.ofFinite _

def reE (w : RP K) : K →+* ℝ := InfinitePlace.embedding_of_isReal w.2

def coE (w : CP K) : K →+* ℂ := w.1.embedding

variable (K)

abbrev IdeleGroup₃ := ((RP K → ℝˣ) × (CP K → ℂˣ)) × (FiniteAdeles₄ K)ˣ

def principalIdele₂ : Kˣ →* IdeleGroup₃ K :=
  ((MonoidHom.pi fun w => Units.map (reE w).toMonoidHom).prod
    (MonoidHom.pi fun w => Units.map (coE w).toMonoidHom)).prod (FiniteAdeleRing.unitEmbedding (𝓞 K) K)

structure Hecke where
  χ : IdeleGroup₃ K →* ℂˣ
  cont : Continuous χ
  triv : ∀ a, χ (principalIdele₂ K a) = 1

variable {K}

def abI (x : IdeleGroup₃ K) : ℝ := (∏ w, |(x.1.1 w : ℝ)|) * (∏ w, ‖(x.1.2 w : ℂ)‖ ^ 2) * ∏ᶠ v, ‖ev v x.2.val‖

open Classical in
def upd (v : Pl K) (a : FiniteAdeles₄ K) (x : Fv K v) : FiniteAdeles₄ K := ⟨Function.update (fun w => a w) v x, by
  filter_upwards [a.2, (Set.finite_singleton v).eventually_cofinite_notMem] with w h h'
  rw [Function.update_of_ne h']; exact h⟩

theorem ev_update_self (v : Pl K) (a : FiniteAdeles₄ K) (x : Fv K v) : ev v (upd v a x) = x := sorry

theorem ev_update_ne {v w : Pl K} (h : w ≠ v) (a : FiniteAdeles₄ K) (x : Fv K v) : ev w (upd v a x) = ev w a := sorry

variable {ι : Type} [Fintype ι] [DecidableEq ι]

def jM (v : Pl K) : Matrix ι ι (Fv K v) →* Matrix ι ι (FiniteAdeles₄ K) where
  toFun g := of fun a b => upd v ((1 : Matrix ι ι (FiniteAdeles₄ K)) a b) (g a b)
  map_one' := by
    refine Matrix.ext fun a b => ext_ev fun w => ?_
    by_cases h : w = v
    · subst h; simp [ev_update_self, one_apply, apply_ite (ev w)]
    · simp [ev_update_ne h]
  map_mul' g g' := by
    refine Matrix.ext fun a b => ext_ev fun w => ?_
    by_cases h : w = v
    · subst h; simp [ev_update_self, mul_apply]
    · simp [ev_update_ne h, mul_apply, one_apply, apply_ite (ev w)]

def localIdeleEmbedding₂ (v : Pl K) (x : (Fv K v)ˣ) : IdeleGroup₃ K := (1, ⟨upd v 1 x.val, upd v 1 x⁻¹.val,
  ext_ev fun w => by
    by_cases h : w = v
    · subst h; simp [ev_update_self]
    · simp [ev_update_ne h],
  ext_ev fun w => by
    by_cases h : w = v
    · subst h; simp [ev_update_self]
    · simp [ev_update_ne h]⟩)

variable (K ι)

abbrev GA := ((RP K → GL ι ℝ) × (CP K → GL ι ℂ)) × GL ι (FiniteAdeles₄ K)

def rationalToAdelicGL₄ : GL ι K →* GA K ι :=
  ((MonoidHom.pi fun w => GeneralLinearGroup.map (reE w)).prod
    (MonoidHom.pi fun w => GeneralLinearGroup.map (coE w))).prod
    (GeneralLinearGroup.map (algebraMap K (FiniteAdeles₄ K)))

variable {K ι}

def adelicDet (g : GA K ι) : IdeleGroup₃ K :=
  ((fun w => GeneralLinearGroup.det (g.1.1 w), fun w => GeneralLinearGroup.det (g.1.2 w)),
    GeneralLinearGroup.det g.2)

def scA (z : IdeleGroup₃ K) : GA K ι :=
  ((fun w => GeneralLinearGroup.scalar ι (z.1.1 w), fun w => GeneralLinearGroup.scalar ι (z.1.2 w)),
    GeneralLinearGroup.scalar ι z.2)

def aI (t : ℝ) : IdeleGroup₃ K := ((fun _ => Units.mk0 (Real.exp t) (Real.exp_ne_zero t),
  fun _ => Units.mk0 (Complex.exp t) (Complex.exp_ne_zero t)), 1)

def finitePlaceEmbeddingGL (v : Pl K) : GL ι (Fv K v) →* GA K ι := (MonoidHom.inr _ _).comp (Units.map (jM v))

open Classical in
def jR (w : RP K) : GL ι ℝ →* GA K ι :=
  (MonoidHom.inl _ _).comp ((MonoidHom.inl _ _).comp (MonoidHom.mulSingle (fun _ => GL ι ℝ) w))

open Classical in
def jC (w : CP K) : GL ι ℂ →* GA K ι :=
  (MonoidHom.inl _ _).comp ((MonoidHom.inr _ _).comp (MonoidHom.mulSingle (fun _ => GL ι ℂ) w))

variable (K ι)

def G1 : Subgroup (GA K ι) := Subgroup.closure {g | abI (adelicDet g) = 1}

instance (priority := high) g1Meas : MeasurableSpace (G1 K ι) := borel _

def Γ1 : Subgroup (G1 K ι) := (rationalToAdelicGL₄ K ι).range.subgroupOf _

def adelicUnipotentRadical (wt : ι → ℤ) : Subgroup (GA K ι) := Subgroup.closure
  {g | (∀ w, SymplecticTransfer.Rad wt (g.1.1 w).val) ∧ (∀ w, SymplecticTransfer.Rad wt (g.1.2 w).val) ∧ SymplecticTransfer.Rad wt g.2.val}

variable [LinearOrder ι]

def 𝒩 : Set (Subgroup (G1 K ι)) := {U | ∃ c : ι, (∃ b, c < b) ∧
  U = (adelicUnipotentRadical K ι fun a => if a ≤ c then 1 else 0).subgroupOf _}

variable {K ι}

def res1 : (GA K ι → ℂ) →ₗ[ℂ] (G1 K ι → ℂ) := LinearMap.funLeft ℂ ℂ Subtype.val

def Cen (V : Submodule ℂ (GA K ι → ℂ)) (s : ℂ) : Prop :=
  ∀ φ ∈ V, ∀ (t : ℝ) g, φ (scA (aI t) * g) = Complex.exp (s * t) * φ g

def IsCusp (V : Submodule ℂ (GA K ι → ℂ)) : Prop := (∃ s, Cen V s) ∧
  ∃ (μ : Measure (G1 K ι)) (D : Set (G1 K ι)), μ.IsHaarMeasure ∧ SymplecticTransfer.IsSubgroupFundamentalDomain (Γ1 K ι) D μ ∧
    SymplecticTransfer.CuspRep (Γ1 K ι) (𝒩 K ι) μ D (V.map res1)

def Cusp (K : Type) [Field K] [NumberField K] (ι : Type) [Fintype ι] [DecidableEq ι] [LinearOrder ι] :
    Type := {V : Submodule ℂ (GA K ι → ℂ) // IsCusp V}

open Classical in
def Cusp.orElse (π : Cusp K ι) (V : Submodule ℂ (GA K ι → ℂ)) : Cusp K ι :=
  if h : IsCusp V then ⟨V, h⟩ else π

def Cusp.Unitary (π : Cusp K ι) : Prop := ∃ s : ℂ, s.re = 0 ∧ Cen π.1 s

def Cusp.IsLoc (π : Cusp K ι) (v : Pl K) (ρ : AutomorphicComparison.Rp (AutomorphicComparison.GLv ι v)) : Prop := ρ.Good ∧
  ∃ j : ρ.Y →ₗ[ℂ] (GA K ι → ℂ), j ≠ 0 ∧ (∀ y, j y ∈ π.1) ∧ ∀ g y, j (ρ.π g y) = SymplecticTransfer.rt (finitePlaceEmbeddingGL v g) (j y)

instance instNonemptyRp {H : Type} [Group H] : Nonempty (AutomorphicComparison.Rp H) := ⟨{ Y := ℂ, π := 1 }⟩

#print axioms AutomorphicRepresentationsGL.instNonemptyRp
