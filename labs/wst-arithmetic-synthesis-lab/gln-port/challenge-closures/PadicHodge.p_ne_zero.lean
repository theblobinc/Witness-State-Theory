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

instance instNonemptyRp {H : Type} [Group H] : Nonempty (AutomorphicComparison.Rp H) := sorry

def Cusp.loc (π : Cusp K ι) (v : Pl K) : AutomorphicComparison.Rp (AutomorphicComparison.GLv ι v) := Classical.epsilon (π.IsLoc v)

def Cusp.IsCC (π : Cusp K ι) (ω : Hecke K) : Prop := ∀ φ ∈ π.1, ∀ z g, φ (scA z * g) = ω.χ z * φ g

def mulFn {X : Type} (c : X → ℂ) : (X → ℂ) →ₗ[ℂ] (X → ℂ) where
  toFun f x := c x * f x
  map_add' f g := by ext; simp [mul_add]
  map_smul' a f := by ext; simp [mul_left_comm]

def Cusp.tw (π : Cusp K ι) (χ : Hecke K) : Cusp K ι :=
  π.orElse (π.1.map (mulFn fun g => χ.χ (adelicDet g)))

def Cusp.twAbs (π : Cusp K ι) (z : ℂ) : Cusp K ι :=
  π.orElse (π.1.map (mulFn fun g => (abI (adelicDet g) : ℂ) ^ z))

def adelicOuterInvolution {n : ℕ} (g : GA K (Fin n)) : GA K (Fin n) :=
  ((fun w => SymplecticTransfer.starGL (g.1.1 w), fun w => SymplecticTransfer.starGL (g.1.2 w)), SymplecticTransfer.starGL g.2)

def Cusp.dual {n : ℕ} (π : Cusp K (Fin n)) : Cusp K (Fin n) :=
  π.orElse (π.1.map (LinearMap.funLeft ℂ ℂ adelicOuterInvolution))

section conj

variable {L : Type} [Field L] [NumberField L]

def Along (σ : K ≃+* L) (e : GA K ι ≃ₜ* GA L ι) : Prop :=
  (∀ γ, e ((rationalToAdelicGL₄ K ι γ).1, 1) = ((rationalToAdelicGL₄ L ι (GeneralLinearGroup.map σ.toRingHom γ)).1, 1)) ∧
  ∃ c : FiniteAdeles₄ K ≃+* FiniteAdeles₄ L, Continuous c ∧ (∀ a, c (algebraMap K _ a) = algebraMap L _ (σ a)) ∧
    ∀ h, e (1, h) = (1, GeneralLinearGroup.map c.toRingHom h)

def IsConj (σ : K ≃+* L) (π' : Cusp K ι) (π : Cusp L ι) : Prop :=
  ∃ e, Along σ e ∧ π'.1 = π.1.map (LinearMap.funLeft ℂ ℂ e)

open Classical in
def Cusp.cj (π : Cusp K ι) (σ : K ≃+* K) : Cusp K ι :=
  if h : ∃ π', IsConj σ π' π then h.choose else π

end conj

end AutomorphicRepresentationsGL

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

section gk

variable {𝕜 : Type} [RCLike 𝕜] {ι : Type} [Fintype ι] [DecidableEq ι]

def matrixExpGL (X : Matrix ι ι 𝕜) (t : ℝ) : GL ι 𝕜 := (Matrix.isUnit_exp ((t : 𝕜) • X)).unit

def UnitaryMaximalCompact (𝕜 : Type) [RCLike 𝕜] (ι : Type) [Fintype ι] [DecidableEq ι] : Subgroup (GL ι 𝕜) :=
  Subgroup.closure {k | k.valᴴ * k.val = 1}

def lieDerivativeAlong {H : Type} [Group H] (j : GL ι 𝕜 →* H) (X : Matrix ι ι 𝕜) (f : H → ℂ) (g : H) : ℂ :=
  deriv (fun t : ℝ => f (g * j (matrixExpGL X t))) 0

def SmoothG (f : GL ι 𝕜 → ℂ) : Prop := ∃ F : (ι → ι → 𝕜) → ℂ,
  ContDiffOn ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) F {x | (Matrix.of x).det ≠ 0} ∧ ∀ g, f g = F fun a b => g.val a b

def IsRightTranslationFinite {H : Type} [Group H] (S : Set H) (f : H → ℂ) : Prop :=
  FiniteDimensional ℂ (Submodule.span ℂ ((fun k => SymplecticTransfer.rt k f) '' S))

def IsGKModuleMap {H : Type} [Group H] (j : GL ι 𝕜 →* H) (P : Submodule ℂ (GL ι 𝕜 → ℂ))
    (V : Submodule ℂ (H → ℂ)) (T : (GL ι 𝕜 → ℂ) →ₗ[ℂ] (H → ℂ)) : Prop := ∀ f ∈ P, T f ∈ V ∧
  (∀ k ∈ UnitaryMaximalCompact 𝕜 ι, T (SymplecticTransfer.rt k f) = SymplecticTransfer.rt (j k) (T f)) ∧ ∀ X g,
    HasDerivAt (fun t : ℝ => T f (g * j (matrixExpGL X t))) (T (lieDerivativeAlong (MonoidHom.id _) X f) g) 0

def Maps {H : Type} [Group H] (j : GL ι 𝕜 →* H) (P : Submodule ℂ (GL ι 𝕜 → ℂ))
    (V : Submodule ℂ (H → ℂ)) : Prop := ∃ T, IsGKModuleMap j P V T ∧ ∃ f ∈ P, T f ≠ 0

variable {n : ℕ}

def rhoB (n : ℕ) (a : Fin n) : ℂ := ((n : ℂ) - 1) / 2 - a

def principalSeriesKFinite (χ : Fin n → 𝕜 → ℂ) : Set (GL (Fin n) 𝕜 → ℂ) := {f | SmoothG f ∧ IsRightTranslationFinite (UnitaryMaximalCompact 𝕜 (Fin n)) f ∧
  ∀ b g : GL (Fin n) 𝕜, b.val.BlockTriangular id → f (b * g) =
    (∏ a, χ a (b.val a a) * (‖b.val a a‖ : ℂ) ^ ((Module.finrank ℝ 𝕜 : ℂ) * rhoB n a)) * f g}

end gk

section std

variable {n : ℕ}

def chR (e : ℕ) (u : ℂ) (x : ℝ) : ℂ := ((SignType.sign x : ℝ) : ℂ) ^ e * (|x| : ℝ) ^ u

def chC (k : ℤ) (u : ℂ) (z : ℂ) : ℂ := (z / ‖z‖) ^ k * (‖z‖ : ℂ) ^ (2 * u)

def IsRot (a b : Fin n) (θ : ℝ) (r : GL (Fin n) ℝ) : Prop := ∀ i j, r.val i j =
  if i = a ∧ j = b then Real.sin θ else if i = b ∧ j = a then -Real.sin θ else
  if i = j then (if i = a ∨ i = b then Real.cos θ else 1) else 0

open Classical in
def realInducingCharacter (β : SymplecticTransfer.Blocks n) (φ : Fin β.r → SymmetricPowerDeduction.RI × ℝ) (ε : Fin β.r → ℕ) (a : Fin n) : ℝ → ℂ :=
  match φ (β.blk a) with
  | (.inl c, x) => chR c.1.toNat (x + c.2 * Complex.I)
  | (.inr c, x) => if ∃ b, a < b ∧ β.blk b = β.blk a then
      chR ((c.1 : ℕ) + 1 + ε (β.blk a)) (x + c.2 * Complex.I + ((c.1 : ℕ) : ℂ) / 2)
    else chR (ε (β.blk a)) (x + c.2 * Complex.I - ((c.1 : ℕ) : ℂ) / 2)

def realStandardModule (β : SymplecticTransfer.Blocks n) (φ : Fin β.r → SymmetricPowerDeduction.RI × ℝ) (ε : Fin β.r → ℕ) : Submodule ℂ (GL (Fin n) ℝ → ℂ) :=
  Submodule.span ℂ {f | f ∈ principalSeriesKFinite (realInducingCharacter β φ ε) ∧ ∀ a b c x, a < b → β.blk a = β.blk b →
    φ (β.blk a) = (.inr c, x) → ∀ r : ℝ → GL (Fin n) ℝ, (∀ θ, IsRot a b θ (r θ)) →
    ∀ (m : ℤ) g, |m| ≤ (c.1 : ℕ) →
      ∫ θ in (0 : ℝ)..2 * Real.pi, f (r θ * g) * Complex.exp (-(m * θ * Complex.I)) = 0}

def HasRealParameter {H : Type} [Group H] (j : GL (Fin n) ℝ →* H) (V : Submodule ℂ (H → ℂ))
    (φ : Multiset (SymmetricPowerDeduction.RI × ℝ)) : Prop := ∃ (β : SymplecticTransfer.Blocks n) (a : Fin β.r → SymmetricPowerDeduction.RI × ℝ) (ε : Fin β.r → ℕ),
  (∀ i, Fintype.card (β.B i) = (a i).1.dim) ∧ (Antitone fun i => (a i).2) ∧
  φ = Finset.univ.val.map a ∧ Maps j (realStandardModule β a ε) V

def HasComplexParameter {H : Type} [Group H] (j : GL (Fin n) ℂ →* H) (V : Submodule ℂ (H → ℂ))
    (φ : Multiset (ℤ × ℂ)) : Prop := ∃ a : Fin n → ℤ × ℂ, (Antitone fun i => (a i).2.re) ∧
  φ = Finset.univ.val.map a ∧ Maps j (Submodule.span ℂ (principalSeriesKFinite fun i => chC (a i).1 (a i).2)) V

def restrictRealParameterToComplex (φ : Multiset (SymmetricPowerDeduction.RI × ℝ)) : Multiset (ℤ × ℂ) := φ.bind fun a =>
  match a.1 with
  | .inl c => {(0, a.2 + c.2 * Complex.I)}
  | .inr c => {(((c.1 : ℕ) : ℤ), a.2 + c.2 * Complex.I), (-((c.1 : ℕ) : ℤ), a.2 + c.2 * Complex.I)}

def pz (φ : Multiset (ℤ × ℂ)) : Multiset ℂ := φ.map fun a => a.2 + (a.1 : ℂ) / 2

def antiholomorphicExponents (φ : Multiset (ℤ × ℂ)) : Multiset ℂ := φ.map fun a => a.2 - (a.1 : ℂ) / 2

end std

variable {K : Type} [Field K] [NumberField K] {n : ℕ}

def Cusp.parR (π : Cusp K (Fin n)) (w : RP K) : Multiset (SymmetricPowerDeduction.RI × ℝ) :=
  Classical.epsilon (HasRealParameter (jR w) π.1)

def Cusp.parC (π : Cusp K (Fin n)) (w : CP K) : Multiset (ℤ × ℂ) := Classical.epsilon (HasComplexParameter (jC w) π.1)

open Classical in
def Cusp.inf (π : Cusp K (Fin n)) (τ : K →+* ℂ) : Multiset ℂ :=
  if h : (InfinitePlace.mk τ).IsReal then pz (restrictRealParameterToComplex (π.parR ⟨_, h⟩)) else
  if τ = (InfinitePlace.mk τ).embedding then
    pz (π.parC ⟨_, InfinitePlace.not_isReal_iff_isComplex.1 h⟩)
  else antiholomorphicExponents (π.parC ⟨_, InfinitePlace.not_isReal_iff_isComplex.1 h⟩)

def Cusp.Wt (π : Cusp K (Fin n)) (a : (K →+* ℂ) → Fin n → ℤ) : Prop := ∀ τ, Antitone (a τ) ∧
  π.inf τ = Finset.univ.val.map fun i => -((a τ i : ℂ) + rhoB n i)

def Cusp.IsRegularAlgebraic (π : Cusp K (Fin n)) : Prop := ∃ a, π.Wt a

def StandardMaximalCompactAdelic (K : Type) [Field K] [NumberField K] (n : ℕ) : Subgroup (GA K (Fin n)) := Subgroup.closure
  {g | (∀ w, g.1.1 w ∈ UnitaryMaximalCompact ℝ _) ∧ (∀ w, g.1.2 w ∈ UnitaryMaximalCompact ℂ _) ∧
    ∀ v, GeneralLinearGroup.map (ev v) g.2 ∈ SymplecticTransfer.IntegralGLSubgroup v (Fin n)}

def Cusp.fin (π : Cusp K (Fin n)) : Set (GA K (Fin n) → ℂ) := {φ | φ ∈ π.1 ∧ IsRightTranslationFinite (StandardMaximalCompactAdelic K n) φ}

end AutomorphicRepresentationsGL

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
open AutomorphicComparison (Rp GLv)
variable {K : Type} [Field K] [NumberField K] {v : Pl K}

section gen

variable {H : Type} [Group H]

def IsIsomorphicRep (ρ ρ' : Rp H) : Prop := ∃ e : ρ.Y ≃ₗ[ℂ] ρ'.Y, ∀ g y, e (ρ.π g y) = ρ'.π g (e y)

def IsDual (ρ ρ' : Rp H) : Prop :=
  ∃ B : ρ.Y →ₗ[ℂ] ρ'.Y →ₗ[ℂ] ℂ, B ≠ 0 ∧ ∀ g y y', B (ρ.π g y) (ρ'.π g y') = B y y'

def twC (ρ : Rp H) (c : H →* ℂˣ) : Rp H where
  Y := ρ.Y
  π := { toFun := fun g => (c g : ℂ) • ρ.π g
         map_one' := by simp
         map_mul' := fun g h => by simp [smul_smul, mul_comm] }

def Fixes (ρ : Rp H) (J : Subgroup H) : Prop := ∃ y : ρ.Y, y ≠ 0 ∧ ∀ k ∈ J, ρ.π k y = y

end gen

variable {ι : Type} [Fintype ι] [DecidableEq ι]

def IsLocalCentralCharacter (ρ : Rp (GLv ι v)) (ω : (Fv K v)ˣ →* ℂˣ) : Prop :=
  ∀ z, ρ.π (GeneralLinearGroup.scalar ι z) = (ω z : ℂ) • 1

def centralCharacterNegOne (ρ : Rp (GLv ι v)) : ℂ :=
  Classical.epsilon fun c : ℂ => ρ.π (GeneralLinearGroup.scalar ι (-1)) = c • 1

def SCusp [LinearOrder ι] (ρ : Rp (GLv ι v)) : Prop := ∀ c : ι, (∃ b, c < b) → ∀ y : ρ.Y,
  y ∈ Submodule.span ℂ {x | ∃ u ∈ SymplecticTransfer.unipotentRadicalGL (fun a => if a ≤ c then 1 else 0) (Fv K v), ∃ y',
    x = ρ.π u y' - y'}

def Iw (v : Pl K) (n : ℕ) : Subgroup (GLv (Fin n) v) := Subgroup.closure
  {g | g ∈ SymplecticTransfer.IntegralGLSubgroup v (Fin n) ∧ ∀ a b, b < a → ‖g.val a b‖ < 1}

variable {n m : ℕ}

def Wh (ρ : Rp (GLv (Fin n) v)) (ψ : AddChar (Fv K v) Circle) : Set (GLv (Fin n) v → ℂ) :=
  {W | ∃ Λ : ρ.Y →ₗ[ℂ] ℂ, (∀ u, SymplecticTransfer.UniT u → ∀ y, Λ (ρ.π u y) = (ψ (SymplecticTransfer.supA u.val) : ℂ) * Λ y) ∧
    ∃ y, W = fun g => Λ (ρ.π g y)}

def Generic (ρ : Rp (GLv (Fin n) v)) (ψ : AddChar (Fv K v) Circle) : Prop := ∃ W ∈ Wh ρ ψ, W ≠ 0

def toGL {A : Type} [CommRing A] (M : Matrix (Fin n) (Fin n) A) : GL (Fin n) A :=
  Classical.epsilon fun g => g.val = M

def tilde (W : GLv (Fin n) v → ℂ) (g : GLv (Fin n) v) : ℂ := W (SymplecticTransfer.Jn n _ * toGL (g⁻¹).valᵀ)

def intN (f : GLv (Fin m) v → ℂ) : ℂ := ∑' μ : Fin m → ℤ, ((SymplecticTransfer.δnh v μ ^ 2)⁻¹ : ℝ) *
  ∫ k : SymplecticTransfer.IntegralGLSubgroup v (Fin m), f (SymplecticTransfer.tμ m v μ * k.1) ∂SymplecticTransfer.normalizedHaar (SymplecticTransfer.IntegralGLSubgroup v (Fin m)) Set.univ

def selfDualVolume₂ (ψ : AddChar (Fv K v) Circle) : ℝ :=
  (sSup {r : ℝ | ∃ x : Fv K v, ‖x‖ = r ∧ ∀ y, ‖y‖ ≤ r → ψ y = 1}) ^ (-1 / 2 : ℝ)

instance (priority := high) matrixMeasurableSpace {a b : ℕ} : MeasurableSpace (Fin a → Fin b → Fv K v) := borel _

def blk (n : ℕ) {j : ℕ} (h : GLv (Fin m) v) (x : Fin j → Fin m → Fv K v) : GLv (Fin n) v :=
  toGL (of fun a b => if hb : b.val < m then
      (if ha : a.val < m then h.val ⟨a, ha⟩ ⟨b, hb⟩ else
        if hj : a.val - m < j then x ⟨a - m, hj⟩ ⟨b, hb⟩ else 0)
    else if a = b then 1 else 0)

def partialLongWeylElement₂ (n m : ℕ) (v : Pl K) : GLv (Fin n) v := toGL (of fun a b =>
  if a.val < m then (if a = b then 1 else 0) else if a.val + b.val + 1 = n + m then 1 else 0)

def PsiJ (ψ : AddChar (Fv K v) Circle) (j : ℕ) (W : GLv (Fin n) v → ℂ) (W' : GLv (Fin m) v → ℂ)
    (s : ℂ) : ℂ := intN fun h => ((selfDualVolume₂ ψ ^ (j * m) : ℝ) *
      ∫ x : Fin j → Fin m → Fv K v, W (blk n h x) ∂SymplecticTransfer.normalizedAddHaar _ {x | ∀ a b, ‖x a b‖ ≤ 1}) * W' h *
    (‖h.val.det‖ : ℂ) ^ (s - ((n : ℂ) - m) / 2)

def PsiE (W W' : GLv (Fin n) v → ℂ) (Φ : (Fin n → Fv K v) → ℂ) (s : ℂ) : ℂ :=
  intN fun g => W g * W' g * Φ (SymplecticTransfer.eA n _ ᵥ* g.val) * (‖g.val.det‖ : ℂ) ^ s

def hat (ψ : AddChar (Fv K v) Circle) (Φ : (Fin n → Fv K v) → ℂ) (y : Fin n → Fv K v) : ℂ :=
  (selfDualVolume₂ ψ ^ n : ℝ) * ∫ x, Φ x * (ψ (x ⬝ᵥ y) : ℂ) ∂SymplecticTransfer.integralVectorHaar n v

def Quot (v : Pl K) (P : Polynomial ℂ) (Ψ e : ℂ → ℂ) : Prop := LocalFactorsTheory.IsLaurentPolynomialInPower (SymplecticTransfer.qv v) e ∧
  ∃ x₀ : ℝ, ∀ s : ℂ, x₀ < s.re → e s = Ψ s * P.eval ((SymplecticTransfer.qv v : ℂ) ^ (-s))

def GeneratesLFactorIdeal (v : Pl K) (𝓘 : Set (ℂ → ℂ)) (P : Polynomial ℂ) : Prop := P.eval 0 = 1 ∧
  (∀ Ψ ∈ 𝓘, ∃ e, Quot v P Ψ e) ∧ ∃ Ψ ∈ Submodule.span ℂ 𝓘, Quot v P Ψ 1

def LEpsilonFactorsOfLt (ρ : Rp (GLv (Fin n) v)) (ρ' : Rp (GLv (Fin m) v)) (ψ : AddChar (Fv K v) Circle)
    (P Pd : Polynomial ℂ) (ε : ℂ → ℂ) : Prop :=
  GeneratesLFactorIdeal v {Ψ | ∃ W ∈ Wh ρ ψ, ∃ W' ∈ Wh ρ' ψ⁻¹, Ψ = PsiJ ψ 0 W W'} P ∧
  GeneratesLFactorIdeal v {Ψ | ∃ W ∈ Wh ρ ψ, ∃ W' ∈ Wh ρ' ψ⁻¹, Ψ = PsiJ ψ 0 (tilde W) (tilde W')} Pd ∧
  ∀ W ∈ Wh ρ ψ, ∀ W' ∈ Wh ρ' ψ⁻¹, ∀ e e', Quot v P (PsiJ ψ 0 W W') e →
    Quot v Pd (PsiJ ψ (n - m - 1) (SymplecticTransfer.rt (partialLongWeylElement₂ n m v) (tilde W)) (tilde W')) e' →
    ∀ s, e' (1 - s) = centralCharacterNegOne ρ' ^ (n - 1) * ε s * e s

def LEpsilonFactorsOfEq (ρ ρ' : Rp (GLv (Fin n) v)) (ψ : AddChar (Fv K v) Circle)
    (P Pd : Polynomial ℂ) (ε : ℂ → ℂ) : Prop :=
  GeneratesLFactorIdeal v {Ψ | ∃ W ∈ Wh ρ ψ, ∃ W' ∈ Wh ρ' ψ⁻¹, ∃ Φ ∈ SymplecticTransfer.SchwartzBruhatSpace n v, Ψ = PsiE W W' Φ} P ∧
  GeneratesLFactorIdeal v {Ψ | ∃ W ∈ Wh ρ ψ, ∃ W' ∈ Wh ρ' ψ⁻¹, ∃ Φ ∈ SymplecticTransfer.SchwartzBruhatSpace n v, Ψ = PsiE (tilde W) (tilde W') Φ} Pd ∧
  ∀ W ∈ Wh ρ ψ, ∀ W' ∈ Wh ρ' ψ⁻¹, ∀ Φ ∈ SymplecticTransfer.SchwartzBruhatSpace n v, ∀ e e', Quot v P (PsiE W W' Φ) e →
    Quot v Pd (PsiE (tilde W) (tilde W') (hat ψ Φ)) e' →
    ∀ s, e' (1 - s) = centralCharacterNegOne ρ' ^ (n - 1) * ε s * e s

def HasPairLAndEpsilonFactors (ρ : Rp (GLv (Fin n) v)) (ρ' : Rp (GLv (Fin m) v)) (ψ : AddChar (Fv K v) Circle)
    (P Pd : Polynomial ℂ) (ε : ℂ → ℂ) : Prop :=
  (m < n ∧ LEpsilonFactorsOfLt ρ ρ' ψ P Pd ε) ∨ (n < m ∧ LEpsilonFactorsOfLt ρ' ρ ψ P Pd ε) ∨ ∃ h : m = n, LEpsilonFactorsOfEq ρ (h ▸ ρ') ψ P Pd ε

def triv (H : Type) [Group H] : Rp H := ⟨ℂ, 1⟩

def borel (n : ℕ) : SymplecticTransfer.Blocks n := ⟨n, id, monotone_id, Function.surjective_id⟩

end AutomorphicRepresentationsGL

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open scoped NumberField Pointwise
open IsDedekindDomain

namespace CharactersWithLocalConditions

abbrev Qb : Type := AlgebraicClosure ℚ

abbrev G : Type := Qb ≃ₐ[ℚ] Qb

abbrev Zb : Type := 𝓞 Qb

abbrev Fld : Type := IntermediateField ℚ Qb

noncomputable def Gal (k : Fld) : Subgroup G := k.fixingSubgroup

noncomputable def Dec (P : Ideal Zb) : Subgroup G := MulAction.stabilizer G P

noncomputable def Ine (P : Ideal Zb) : Subgroup G := P.inertia G

def GalOver (k N : Fld) : Prop := k ≤ N ∧ ∀ g ∈ Gal k, ∀ h ∈ Gal N, g * h * g⁻¹ ∈ Gal N

def IsFrob (k : Fld) (P : Ideal Zb) (g : G) : Prop :=
  g ∈ Gal k ∧ ∀ x : Zb, g • x - x ^ Nat.card (𝓞 k ⧸ P.under (𝓞 k)) ∈ P

end CharactersWithLocalConditions

end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open scoped NumberField Pointwise Matrix
open IsDedekindDomain CharactersWithLocalConditions

namespace AutomorphyLiftingStatement

abbrev Ql (l : ℕ) [Fact l.Prime] : Type := PadicAlgCl l

noncomputable abbrev Ol (l : ℕ) [Fact l.Prime] : ValuationSubring (Ql l) :=
  (Valued.v : Valuation (Ql l) NNReal).valuationSubring

abbrev kl (l : ℕ) [Fact l.Prime] : Type := IsLocalRing.ResidueField (Ol l)

abbrev Rep (m : ℕ) (A : Type) [CommRing A] : Type := G → GL (Fin m) A

section

variable {m l : ℕ} [Fact l.Prime] {A : Type}

noncomputable def gen (ρ : Rep m (Ol l)) : Rep m (Ql l) :=
  fun g => Matrix.GeneralLinearGroup.map (algebraMap (Ol l) (Ql l)) (ρ g)

def IsHom {M : Type} [Monoid M] (H : Subgroup G) (r : G → M) : Prop :=
  ∀ a ∈ H, ∀ b ∈ H, r (a * b) = r a * r b

def IsRep (H : Subgroup G) (ρ : Rep m (Ol l)) : Prop :=
  IsHom H ρ ∧ ContinuousOn (fun g => ((gen ρ g).val : Matrix (Fin m) (Fin m) (Ql l))) H

noncomputable def loc (k : Fld) (P : Ideal Zb) : Subgroup G := Dec P ⊓ Gal k

def Unram [CommRing A] (k : Fld) (P : Ideal Zb) (r : Rep m A) : Prop := ∀ g ∈ Ine P ⊓ Gal k, r g = 1

def Off (B : Finset ℕ) (P : Ideal Zb) : Prop := ∀ p ∈ B, p.Prime → (p : Zb) ∉ P

end

abbrev LocPred (m : ℕ) : Type := ∀ (l : ℕ) [Fact l.Prime], Fld → Ideal Zb → Rep m (Ol l) → Prop

end AutomorphyLiftingStatement

end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

section

open scoped NumberField Pointwise
open IsDedekindDomain

namespace CharactersWithLocalConditions

lemma Gal_anti {k k' : Fld} (h : k ≤ k') : Gal k' ≤ Gal k := sorry

end CharactersWithLocalConditions

end

end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open scoped NumberField Pointwise Matrix TensorProduct
open IsDedekindDomain CharactersWithLocalConditions AutomorphyLiftingStatement AlgebraicGeometry IsLocalRing

namespace GaloisComparison

variable {m : ℕ}

noncomputable def qq (k : Fld) (P : Ideal Zb) : ℕ := Nat.card (𝓞 k ⧸ P.under (𝓞 k))

end GaloisComparison

end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open scoped NumberField Pointwise Matrix Classical
open CharactersWithLocalConditions AutomorphyLiftingStatement

noncomputable section

namespace WeilDeligneTheory

def LocalInertiaGroup (k : Fld) (P : Ideal Zb) : Subgroup G := Ine P ⊓ Gal k

def IsDeg (k : Fld) (P : Ideal Zb) (g : G) (n : ℤ) : Prop :=
  g ∈ Gal k ∧ ∃ a b : ℕ, n = (a : ℤ) - b ∧
    ∀ x : Zb, (g • x) ^ GaloisComparison.qq k P ^ b - x ^ GaloisComparison.qq k P ^ a ∈ P

def WW (k : Fld) (P : Ideal Zb) : Subgroup G := Subgroup.closure {φ | IsFrob k P φ}

def deg (k : Fld) (P : Ideal Zb) (g : G) : ℤ := Classical.epsilon (IsDeg k P g)

def Phi (k : Fld) (P : Ideal Zb) : G := (Classical.epsilon (IsFrob k P))⁻¹

def nrm (k : Fld) (P : Ideal Zb) (s : ℂ) (g : G) : ℂ := (GaloisComparison.qq k P : ℂ) ^ ((deg k P g : ℂ) * s)

abbrev Mat (n : ℕ) (E : Type) : Type := Matrix (Fin n) (Fin n) E

section reps

variable {E : Type} [Field E] {n : ℕ}

def subgroupExtendByZero₃ {A : Type} [Zero A] {H : Subgroup G} (f : H → A) : G → A :=
  fun g => if h : g ∈ H then f ⟨g, h⟩ else 0

def ch {H : Subgroup G} (ρ : H →* Mat n E) : G → E := subgroupExtendByZero₃ fun g => (ρ g).trace

def Smooth {k : Fld} {P : Ideal Zb} (ρ : WW k P →* Mat n E) : Prop :=
  ∃ N : Fld, FiniteDimensional ℚ N ∧ ∀ g : WW k P, (g : G) ∈ LocalInertiaGroup k P → (g : G) ∈ Gal N → ρ g = 1

def Irred {H : Type} [Group H] (ρ : H →* Mat n E) : Prop := 0 < n ∧
  ∀ V : Submodule E (Fin n → E), (∀ g, ∀ v ∈ V, ρ g *ᵥ v ∈ V) → V = ⊥ ∨ V = ⊤

def Bdd {H : Type} [Group H] (ρ : H →* Mat n ℂ) : Prop := ∃ C : ℝ, ∀ g i j, ‖ρ g i j‖ ≤ C

def trOn (A : Mat n E) (U : Submodule E (Fin n → E)) : E :=
  if h : ∀ v ∈ U, A.mulVecLin v ∈ U then LinearMap.trace E U (A.mulVecLin.restrict h) else 0

def detOn (A : Mat n E) (U : Submodule E (Fin n → E)) : E :=
  if h : ∀ v ∈ U, A.mulVecLin v ∈ U then LinearMap.det (A.mulVecLin.restrict h) else 0

end reps

def IsCh (k : Fld) (P : Ideal Zb) (n : ℕ) (θ : G → ℂ) : Prop :=
  ∃ ρ : WW k P →* Mat n ℂ, Smooth ρ ∧ θ = ch ρ

def IsIrr (k : Fld) (P : Ideal Zb) (θ : G → ℂ) : Prop :=
  ∃ (n : ℕ) (ρ : WW k P →* Mat n ℂ), Smooth ρ ∧ Irred ρ ∧ Bdd ρ ∧ θ = ch ρ

def BoundedIrreducibleWeilCharacter (k : Fld) (P : Ideal Zb) : Type := {θ : G → ℂ // IsIrr k P θ}

def triv (H : Subgroup G) : G → ℂ := subgroupExtendByZero₃ fun _ : H => 1

theorem isIrr_triv (k : Fld) (P : Ideal Zb) : IsIrr k P (triv (WW k P)) := sorry

def trivialIrreducibleWeilCharacter (k : Fld) (P : Ideal Zb) : BoundedIrreducibleWeilCharacter k P := ⟨_, isIrr_triv k P⟩

def mk0 (k : Fld) (P : Ideal Zb) (θ : G → ℂ) : BoundedIrreducibleWeilCharacter k P := if h : IsIrr k P θ then ⟨θ, h⟩ else trivialIrreducibleWeilCharacter k P

def boundedConstituents (k : Fld) (P : Ideal Zb) (θ : G → ℂ) : Multiset (BoundedIrreducibleWeilCharacter k P) :=
  Classical.epsilon fun M => (M.map fun a => a.1).sum = θ

def dec (k : Fld) (P : Ideal Zb) (θ : G → ℂ) : Multiset (BoundedIrreducibleWeilCharacter k P × ℝ) :=
  Classical.epsilon fun M => (M.map fun a => a.1.1 * nrm k P a.2).sum = θ

def restrictConjCharacter (H : Subgroup G) (s : G) (θ : G → ℂ) : G → ℂ := subgroupExtendByZero₃ fun g : H => θ (s⁻¹ * g * s)

def induceCharacter (H H' : Subgroup G) (θ : G → ℂ) : G → ℂ :=
  subgroupExtendByZero₃ fun g : H => ∑ᶠ x : H ⧸ H'.subgroupOf H, θ ((x.out⁻¹ * g * x.out : H) : G)

def IsUnramifiedIrreducible {k : Fld} {P : Ideal Zb} (a : BoundedIrreducibleWeilCharacter k P) : Prop := ∀ g ∈ LocalInertiaGroup k P, a.1 g = 1

structure WeilDeligneRep₂ (k : Fld) (P : Ideal Zb) (E : Type) [Field E] (n : ℕ) where
  ρ : WW k P →* Mat n E
  N : Mat n E
  smooth : Smooth ρ
  nil : IsNilpotent N
  rel : ∀ w, ρ w * N = (GaloisComparison.qq k P : E) ^ deg k P w • (N * ρ w)

namespace WeilDeligneRep₂

variable {k : Fld} {P : Ideal Zb} {E : Type} [Field E] {n : ℕ}

instance instNonempty : Nonempty (WeilDeligneRep₂ k P E n) := sorry

def Iso (V V' : WeilDeligneRep₂ k P E n) : Prop :=
  ∃ X : GL (Fin n) E, X.val * V.N = V'.N * X.val ∧ ∀ w, X.val * V.ρ w = V'.ρ w * X.val

def IsFrobeniusSemisimple (V : WeilDeligneRep₂ k P E n) : Prop :=
  ∀ w : WW k P, (w : G) ∉ LocalInertiaGroup k P → Module.End.IsSemisimple (V.ρ w).mulVecLin

def IsFrobeniusSemisimplification (V V' : WeilDeligneRep₂ k P E n) : Prop := V'.N = V.N ∧ ∃ (F : WW k P) (u : GL (Fin n) E),
  IsFrob k P (F : G)⁻¹ ∧ IsNilpotent (u.val - 1) ∧ Commute u.val (V.ρ F) ∧
  Module.End.IsSemisimple (V'.ρ F).mulVecLin ∧ ∀ w, V'.ρ w = V.ρ w * (u ^ deg k P w).val

def map {E' : Type} [Field E'] (ι : E →+* E') (V : WeilDeligneRep₂ k P E n) : WeilDeligneRep₂ k P E' n where
  ρ := (RingHom.mapMatrix ι).toMonoidHom.comp V.ρ
  N := V.N.map ι
  smooth := V.smooth.imp fun _ h => ⟨h.1, fun g a b => by simp [h.2 g a b]⟩
  nil := V.nil.map (RingHom.mapMatrix ι)
  rel := fun w => by
    have := congrArg (RingHom.mapMatrix ι) (V.rel w)
    rw [map_mul] at this
    refine this.trans ?_
    ext i j; simp [Matrix.mul_apply]

def K (V : WeilDeligneRep₂ k P E n) (j : ℕ) : Submodule E (Fin n → E) :=
  LinearMap.ker V.N.mulVecLin ⊓ LinearMap.range (V.N ^ j).mulVecLin

def prim (V : WeilDeligneRep₂ k P E n) (j : ℕ) : G → E :=
  subgroupExtendByZero₃ fun w : WW k P => trOn (V.ρ w) (V.K j) - trOn (V.ρ w) (V.K (j + 1))

def par (V : WeilDeligneRep₂ k P ℂ n) : Multiset ((BoundedIrreducibleWeilCharacter k P × ℕ) × ℝ) :=
  ∑ j ∈ Finset.range n, (dec k P (V.prim j)).map fun c => ((c.1, j), c.2 - (j : ℝ) / 2)

def inv (V : WeilDeligneRep₂ k P E n) : Submodule E (Fin n → E) :=
  ⨅ σ : WW k P, ⨅ _ : (σ : G) ∈ LocalInertiaGroup k P, LinearMap.ker (V.ρ σ - 1).mulVecLin

def invN (V : WeilDeligneRep₂ k P E n) : Submodule E (Fin n → E) := V.inv ⊓ LinearMap.ker V.N.mulVecLin

def Fr (V : WeilDeligneRep₂ k P E n) : Mat n E := subgroupExtendByZero₃ (fun w => V.ρ w) (Phi k P)

def InverseLFactor₂ (V : WeilDeligneRep₂ k P ℂ n) (s : ℂ) : ℂ := detOn (1 - (GaloisComparison.qq k P : ℂ) ^ (-s) • V.Fr) V.invN

def IsSpecialUnramifiedTwist (V : WeilDeligneRep₂ k P E n) : Prop := ∃ (α : Eˣ) (X : GL (Fin n) E),
  X.val * V.N * X⁻¹.val = Matrix.of (fun i j : Fin n => if j.val = i.val + 1 then (1 : E) else 0) ∧
  ∀ w, X.val * V.ρ w * X⁻¹.val = Matrix.diagonal fun j : Fin n =>
    ((α ^ (-deg k P w) : Eˣ) : E) * (GaloisComparison.qq k P : E) ^ (-(deg k P w * j.val))

end WeilDeligneRep₂

section ladic

variable {l : ℕ} [Fact l.Prime] {n : ℕ}

def IsTameInertiaHom (k : Fld) (P : Ideal Zb) (t : G → Ql l) : Prop :=
  (∀ a ∈ LocalInertiaGroup k P, ∀ b ∈ LocalInertiaGroup k P, t (a * b) = t a + t b) ∧ ContinuousOn t (LocalInertiaGroup k P) ∧ ∃ a ∈ LocalInertiaGroup k P, t a ≠ 0

def IsAttachedWeilDeligne (k : Fld) (P : Ideal Zb) (r : G → Mat n (Ql l)) (V : WeilDeligneRep₂ k P (Ql l) n) : Prop :=
  ∃ (F : G) (t : G → Ql l), IsFrob k P F⁻¹ ∧ IsTameInertiaHom k P t ∧ ∀ (a : ℤ), ∀ σ ∈ LocalInertiaGroup k P, ∀ w : WW k P,
    (w : G) = F ^ a * σ → r w = V.ρ w * IsNilpotent.exp (t σ • V.N)

def wd (k : Fld) (P : Ideal Zb) (r : G → Mat n (Ql l)) : WeilDeligneRep₂ k P (Ql l) n :=
  Classical.epsilon (IsAttachedWeilDeligne k P r)

end ladic

end WeilDeligneTheory

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1
attribute [-instance] SymplecticTransfer.fvMeas SymplecticTransfer.glMeas

open scoped NumberField Pointwise Matrix Classical
open CharactersWithLocalConditions AutomorphyLiftingStatement IsDedekindDomain MeasureTheory NumberField

noncomputable section

namespace WeilDeligneTheory

structure Pt where
  k : Fld
  fd : FiniteDimensional ℚ k
  v : HeightOneSpectrum (𝓞 k)
  P : Ideal Zb
  max : P.IsMaximal
  ov : P.under (𝓞 k) = v.asIdeal

namespace Pt

instance instNumberFieldSubtypeQbMemFldK (x : Pt) : NumberField x.k := sorry

abbrev K (x : Pt) : Type := x.v.adicCompletion x.k

abbrev D (x : Pt) : Subgroup G := AutomorphyLiftingStatement.loc x.k x.P

abbrev W (x : Pt) : Subgroup G := WW x.k x.P

abbrev q (x : Pt) : ℕ := GaloisComparison.qq x.k x.P

instance instMeasurableSpaceK (x : Pt) : MeasurableSpace x.K := borel _

def IsLocalExtension (x y : Pt) : Prop := x.k ≤ y.k ∧ x.P = y.P

def IsExt (x y : Pt) (f : x.K →+* y.K) : Prop := Continuous f ∧ ∀ (a : x.k) (b : y.k),
  (a : Qb) = b → f (algebraMap x.k x.K a) = algebraMap y.k y.K b

def nm (x y : Pt) (b : y.K) : x.K :=
  if h : ∃ f, IsExt x y f then (letI := h.choose.toAlgebra; Algebra.norm x.K b) else 0

def tr (x y : Pt) (b : y.K) : x.K :=
  if h : ∃ f, IsExt x y f then (letI := h.choose.toAlgebra; Algebra.trace x.K y.K b) else 0

def LocalNormGroup (x y : Pt) : Set x.Kˣ := {a | ∃ b : y.Kˣ, (a : x.K) = nm x y b}

def Ab (x y : Pt) : Prop := IsLocalExtension x y ∧ ∀ a ∈ x.D, ∀ b ∈ x.D, a * b * a⁻¹ * b⁻¹ ∈ y.D

def Unif (x : Pt) (π : x.K) : Prop := Valued.v π = WithZero.exp (-1 : ℤ)

end Pt

abbrev Ab (H : Subgroup G) : Type := TopologicalAbelianization H

def toAb {H : Subgroup G} (g : H) : Ab H := QuotientGroup.mk g

def IsPhiL (x : Pt) (φ : x.Kˣ →* Ab x.D) : Prop :=
  (∀ (π : x.Kˣ) (g : x.D), x.Unif π → φ π = toAb g → IsFrob x.k x.P g) ∧
  ∀ y : Pt, x.Ab y → (∀ (a : x.Kˣ) (g : x.D), φ a = toAb g → ((g : G) ∈ y.D ↔ a ∈ x.LocalNormGroup y)) ∧
    ∀ g : x.D, ∃ (a : x.Kˣ) (g' : x.D), φ a = toAb g' ∧ (g' : G)⁻¹ * g ∈ y.D

def localArtinMap₂ (x : Pt) : x.Kˣ →* Ab x.D := Classical.epsilon (IsPhiL x)

def weilReciprocityMap (x : Pt) : x.W →* x.Kˣ := Classical.epsilon fun r =>
  ∀ (w : x.W) (g : x.D), (g : G) = w → localArtinMap₂ x (r w) = (toAb g)⁻¹

def chQ (x : Pt) (χ : x.Kˣ →* ℂˣ) : G → ℂ := subgroupExtendByZero₃ fun w : x.W => (χ (weilReciprocityMap x w) : ℂ)

def nPsi (x : Pt) (ψ : AddChar x.K Circle) : ℤ :=
  sSup {n : ℤ | ∀ y : x.K, Valued.v y ≤ WithZero.exp n → ψ y = 1}

def cond (x : Pt) (χ : x.Kˣ →* ℂˣ) : ℕ := sInf {m : ℕ | ∀ u : x.Kˣ, Valued.v (u : x.K) = 1 →
  Valued.v ((u : x.K) - 1) ≤ WithZero.exp (-(m : ℤ)) → χ u = 1}

def Pt.O (x : Pt) : Set x.K := {y | Valued.v y ≤ 1}

def tate (x : Pt) (χ : x.Kˣ →* ℂˣ) (ψ : AddChar x.K Circle) (dx : Measure x.K) : ℂ :=
  if cond x χ = 0 then
    ((χ (Classical.epsilon fun π : x.Kˣ => x.Unif π) : ℂ) * x.q) ^ nPsi x ψ * (dx.real x.O : ℝ)
  else ∫ y in {y : x.K | Valued.v y = WithZero.exp ((cond x χ : ℤ) + nPsi x ψ)},
    (if h : y = 0 then 0 else ((χ (Units.mk0 y h))⁻¹ : ℂˣ) * (ψ y : ℂ)) ∂dx

def GoodPsi (x : Pt) (ψ : AddChar x.K Circle) : Prop := Continuous ψ ∧ ψ ≠ 1

abbrev EpsFun : Type := ∀ x : Pt, AddChar x.K Circle → Measure x.K → (G → ℂ) → ℂ

structure IsEps (e : EpsFun) : Prop where
  ne : ∀ x ψ dx n θ, GoodPsi x ψ → dx.IsAddHaarMeasure → IsCh x.k x.P n θ → e x ψ dx θ ≠ 0
  iso : ∀ (x : Pt) P' hP' ho' ψ dx n θ, ∀ s ∈ Gal x.k, P' = s • x.P → GoodPsi x ψ →
    dx.IsAddHaarMeasure → IsCh x.k x.P n θ →
    e ⟨x.k, x.fd, x.v, P', hP', ho'⟩ ψ dx (restrictConjCharacter (WW x.k P') s θ) = e x ψ dx θ
  add : ∀ x ψ dx n n' θ θ', GoodPsi x ψ → dx.IsAddHaarMeasure → IsCh x.k x.P n θ →
    IsCh x.k x.P n' θ' → e x ψ dx (θ + θ') = e x ψ dx θ * e x ψ dx θ'
  meas : ∀ x ψ dx n θ (a : NNReal), GoodPsi x ψ → dx.IsAddHaarMeasure → IsCh x.k x.P n θ → a ≠ 0 →
    e x ψ (a • dx) θ = (a : ℝ) ^ n * e x ψ dx θ
  ind : ∀ (x y : Pt) ψ ψ' dx dy n θ θ', x.IsLocalExtension y → GoodPsi x ψ → (∀ b, ψ' b = ψ (x.tr y b)) →
    dx.IsAddHaarMeasure → dy.IsAddHaarMeasure → IsCh y.k y.P n θ → IsCh y.k y.P n θ' →
    e x ψ dx (induceCharacter x.W y.W θ) * e y ψ' dy θ' = e x ψ dx (induceCharacter x.W y.W θ') * e y ψ' dy θ
  one : ∀ x ψ dx (χ : x.Kˣ →* ℂˣ), GoodPsi x ψ → dx.IsAddHaarMeasure → Continuous χ →
    e x ψ dx (chQ x χ) = tate x χ ψ dx

def deligneEpsilon : EpsFun := Classical.epsilon IsEps

def IsStd (x : Pt) (ψ : AddChar x.K Circle) : Prop := (∀ y ∈ x.O, ψ y = 1) ∧ ∀ a : x.k,
  (∀ w : HeightOneSpectrum (𝓞 x.k), w ≠ x.v → w.valuation x.k a ≤ 1) →
    ψ (algebraMap x.k x.K a) = Circle.exp (-(2 * Real.pi * (Algebra.trace ℚ x.k a : ℚ)))

def psi (x : Pt) : AddChar x.K Circle := Classical.epsilon (IsStd x)

def sd (x : Pt) (ψ : AddChar x.K Circle) : Measure x.K := Classical.epsilon fun dx =>
  dx.IsAddHaarMeasure ∧ dx.real x.O = (x.q : ℝ) ^ (-(nPsi x ψ : ℝ) / 2)

def standardEpsilon (x : Pt) (θ : G → ℂ) : ℂ := deligneEpsilon x (psi x) (sd x (psi x)) θ

def WeilDeligneRep₂.eps (x : Pt) {n : ℕ} (V : WeilDeligneRep₂ x.k x.P ℂ n) (ψ : AddChar x.K Circle) (s : ℂ) : ℂ :=
  deligneEpsilon x ψ (sd x ψ) (ch V.ρ * nrm x.k x.P s) *
    (detOn (-(x.q : ℂ) ^ (-s) • V.Fr) V.inv / detOn (-(x.q : ℂ) ^ (-s) • V.Fr) V.invN)

abbrev IdeleGroup₄ (k : Type) [Field k] [NumberField k] : Type :=
  (({w : InfinitePlace k // w.IsReal} → ℝˣ) × ({w : InfinitePlace k // w.IsComplex} → ℂˣ)) ×
    (FiniteAdeleRing (𝓞 k) k)ˣ

section

variable {k : Type} [Field k] [NumberField k]

def IsLocalIdeleAtFinitePlace (v : HeightOneSpectrum (𝓞 k)) (b : (v.adicCompletion k)ˣ) (a : IdeleGroup₄ k) : Prop :=
  a.1 = 1 ∧ a.2.val v = b ∧ ∀ w, w ≠ v → a.2.val w = 1

def principalIdele₄ (k : Type) [Field k] [NumberField k] : kˣ →* IdeleGroup₄ k :=
  ((MonoidHom.pi fun w : {w : InfinitePlace k // w.IsReal} =>
      Units.map (InfinitePlace.embedding_of_isReal w.2).toMonoidHom).prod
    (MonoidHom.pi fun w : {w : InfinitePlace k // w.IsComplex} =>
      Units.map w.1.embedding.toMonoidHom)).prod (FiniteAdeleRing.unitEmbedding (𝓞 k) k)

end

def IsConjAt (k : Fld) (v : InfinitePlace k) (c : G) : Prop := ∃ φ : Qb →+* ℂ,
  InfinitePlace.mk (φ.comp (algebraMap k Qb)) = v ∧ ∀ z, φ (c z) = (starRingEnd ℂ) (φ z)

def NmI (k L : Fld) [NumberField k] : Set (IdeleGroup₄ k) := {a |
  (∀ v P hP ho (y : Pt), Pt.IsLocalExtension ⟨k, inferInstance, v, P, hP, ho⟩ y → y.k = L →
    ∃ b : y.Kˣ, a.2.val v = Pt.nm ⟨k, inferInstance, v, P, hP, ho⟩ y b) ∧
  ∀ v c, IsConjAt k v.1 c → c ∉ Gal L → 0 < (a.1.1 v : ℝ)}

def AbG (k L : Fld) : Prop := k ≤ L ∧ FiniteDimensional ℚ L ∧
  ∀ a ∈ Gal k, ∀ b ∈ Gal k, a * b * a⁻¹ * b⁻¹ ∈ Gal L

def IsPhiG (k : Fld) [NumberField k] (φ : IdeleGroup₄ k →* Ab (Gal k)) : Prop := Continuous φ ∧
  (∀ v P hP ho (b : (v.adicCompletion k)ˣ) a (g : AutomorphyLiftingStatement.loc k P), IsLocalIdeleAtFinitePlace v b a →
    localArtinMap₂ ⟨k, inferInstance, v, P, hP, ho⟩ b = toAb g → φ a = toAb ⟨g, g.2.2⟩) ∧
  (∀ v (b : ℝˣ), (0 < (b : ℝ) → φ ((Pi.mulSingle v b, 1), 1) = 1) ∧ ((b : ℝ) < 0 →
    ∀ c : Gal k, IsConjAt k v.1 c → φ ((Pi.mulSingle v b, 1), 1) = toAb c)) ∧
  ∀ z, φ ((1, z), 1) = 1

def globalArtinMap₂ (k : Fld) [NumberField k] : IdeleGroup₄ k →* Ab (Gal k) := Classical.epsilon (IsPhiG k)

def hecke (k : Fld) [NumberField k] {A : Type} [CommGroup A] (χ : Gal k →* A) : IdeleGroup₄ k →* A :=
  Classical.epsilon fun μ => ∀ (a : IdeleGroup₄ k) (g : Gal k), globalArtinMap₂ k a = toAb g → μ a = (χ g)⁻¹

end WeilDeligneTheory

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open scoped NumberField Pointwise Matrix Classical
open CharactersWithLocalConditions AutomorphyLiftingStatement IsDedekindDomain NumberField

noncomputable section

namespace WeilDeligneTheory

abbrev IrrF (x : Pt) : Type := BoundedIrreducibleWeilCharacter x.k x.P × ℕ

def seg (x : Pt) (j : ℕ) (s : ℂ) : G → ℂ := ∑ i ∈ Finset.range (j + 1), nrm x.k x.P (s + (j : ℂ) / 2 - i)

def indecomposableEpsilon (x : Pt) (ψ : AddChar x.K Circle) (a : IrrF x) (s : ℂ) : ℂ :=
  deligneEpsilon x ψ (sd x ψ) (a.1.1 * seg x a.2 s) * if IsUnramifiedIrreducible a.1 then
    ∏ i ∈ Finset.range a.2, -(a.1.1 (Phi x.k x.P) * (x.q : ℂ) ^ (-(s + (a.2 : ℂ) / 2 - (i + 1 : ℕ)))) else 1

def locOf (x : Pt) : SymmetricPowerDeduction.Loc where
  Irr := IrrF x
  dim a := ⌊(a.1.1 1).re⌋₊ * (a.2 + 1)
  one := (trivialIrreducibleWeilCharacter x.k x.P, 0)
  dual a := (mk0 x.k x.P fun g => a.1.1 g⁻¹, a.2)
  ten a b := (boundedConstituents x.k x.P (a.1.1 * b.1.1)).bind fun c =>
    (Multiset.range (min a.2 b.2 + 1)).map fun i => (c, a.2 + b.2 - 2 * i)
  cu a := (a.1, 0)
  len a := a.2 + 1
  unr a := a.2 = 0 ∧ IsUnramifiedIrreducible a.1
  ev a := a.1.1 (Phi x.k x.P)
  q := x.q
  Linv a s := if IsUnramifiedIrreducible a.1 then 1 - a.1.1 (Phi x.k x.P) * (x.q : ℂ) ^ (-(s + (a.2 : ℂ) / 2)) else 1
  eps := indecomposableEpsilon x (psi x)

abbrev Par (x : Pt) : Type := (locOf x).Par

def parameterOfCharacter (x : Pt) (θ : G → ℂ) : Par x := (dec x.k x.P θ).map fun c => ((c.1, 0), c.2)

def parameterOfQuasicharacter (x : Pt) (χ : x.Kˣ →* ℂˣ) : Par x := parameterOfCharacter x (chQ x χ)

def chP (x : Pt) (φ : Par x) : G → ℂ := (φ.map fun a => a.1.1.1 * seg x a.1.2 a.2).sum

def epsPsi (x : Pt) (ψ : AddChar x.K Circle) (φ : Par x) (s : ℂ) : ℂ :=
  (φ.map fun a => indecomposableEpsilon x ψ a.1 (s + a.2)).prod

def restrictIndecomposable (x y : Pt) (s : G) (a : IrrF x) : Multiset (IrrF y) :=
  (boundedConstituents y.k y.P (restrictConjCharacter y.W s a.1.1)).map fun c => (c, a.2)

def induceIndecomposable (x y : Pt) (s : G) (a : IrrF y) : Multiset (IrrF x) :=
  (boundedConstituents x.k x.P (restrictConjCharacter x.W s⁻¹ (induceCharacter (WW x.k y.P) y.W a.1.1))).map fun c => (c, a.2)

def mv (x y : Pt) : G := Classical.epsilon fun s => s ∈ Gal x.k ∧ y.P = s • x.P

def localLambdaFactor (x y : Pt) : ℂ :=
  standardEpsilon x (restrictConjCharacter x.W (mv x y)⁻¹ (induceCharacter (WW x.k y.P) y.W (triv y.W))) / standardEpsilon y (triv y.W)

def realEpsilon : SymmetricPowerDeduction.RI → ℂ → ℂ
  | .inl a, _ => Complex.I ^ a.1.toNat
  | .inr a, _ => Complex.I ^ ((a.1 : ℕ) + 1)

def locR : SymmetricPowerDeduction.Loc where
  Irr := SymmetricPowerDeduction.RI
  dim := SymmetricPowerDeduction.RI.dim
  one := .inl (false, 0)
  dual := SymmetricPowerDeduction.RI.dual
  ten := SymmetricPowerDeduction.RI.realWeilTensorDecomposition
  cu a := a
  len _ := 1
  unr _ := False
  ev _ := 0
  q := 0
  Linv := SymmetricPowerDeduction.RI.RealWeilLFactorInv
  eps := realEpsilon

theorem exists_over (k : Fld) [NumberField k] (v : HeightOneSpectrum (𝓞 k)) :
    ∃ P : Ideal Zb, P.IsMaximal ∧ P.under (𝓞 k) = v.asIdeal := sorry

def ptV (k : Fld) [NumberField k] (v : HeightOneSpectrum (𝓞 k)) : Pt :=
  ⟨k, inferInstance, v, (exists_over k v).choose, (exists_over k v).choose_spec.1,
    (exists_over k v).choose_spec.2⟩

def ptP (k : Fld) (fd : FiniteDimensional ℚ k) (P : Ideal Zb) (hP : P.IsMaximal) : Pt :=
  haveI : NumberField k := { to_finiteDimensional := fd }
  haveI : (P.under (𝓞 k)).IsMaximal := Ideal.isMaximal_under_of_isIntegral_of_isMaximal P
  ⟨k, fd, ⟨P.under (𝓞 k), inferInstance, Ring.ne_bot_of_isMaximal_of_not_isField inferInstance
    (RingOfIntegers.not_isField k)⟩, P, hP, rfl⟩

open SymmetricPowerDeduction

abbrev pt (K : TotallyRealSubfield) (v : TotallyRealFieldFinitePlace K) : Pt := ptV K.K v

end WeilDeligneTheory

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open NumberField IsDedekindDomain Matrix MeasureTheory Filter
open scoped Pointwise
set_option linter.unusedSectionVars false

noncomputable section

namespace AutomorphicRepresentationsGL

open AutomorphicComparison (Rp GLv)
open SymmetricPowerDeduction.Loc WeilDeligneTheory

def reidx {A : Type} [CommRing A] {ι ι' : Type} [Fintype ι] [DecidableEq ι] [Fintype ι'] [DecidableEq ι']
    (e : ι' ≃ ι) (ρ : Rp (GL ι A)) : Rp (GL ι' A) :=
  ⟨ρ.Y, ρ.π.comp (Units.map (Matrix.reindexAlgEquiv A A e).toMulEquiv.toMonoidHom)⟩

abbrev RecFun (x : Pt) : Type 1 :=
  ∀ (ι : Type) [Fintype ι] [DecidableEq ι], Rp (GLv ι x.v) → Par x

structure IsRec (x : Pt) (r : RecFun x) : Prop where
  iso : ∀ ι [Fintype ι] [DecidableEq ι] ι' [Fintype ι'] [DecidableEq ι'] (e : ι' ≃ ι) ρ ρ',
    Rp.Good ρ → IsIsomorphicRep (reidx e ρ) ρ' → r ι ρ = r ι' ρ'
  inj : ∀ ι [Fintype ι] [DecidableEq ι] ρ ρ', Rp.Good ρ → Rp.Good ρ' → r ι ρ = r ι ρ' → IsIsomorphicRep ρ ρ'
  dim : ∀ ι [Fintype ι] [DecidableEq ι] ρ, Rp.Good ρ → parameterDim (r ι ρ) = Fintype.card ι
  surj : ∀ ι [Fintype ι] [DecidableEq ι] (φ : Par x), parameterDim φ = Fintype.card ι →
    ∃ ρ, Rp.Good ρ ∧ r ι ρ = φ
  gl1 : ∀ χ : x.Kˣ →* ℂˣ, Continuous χ →
    r (Fin 1) (twC (triv _) (χ.comp GeneralLinearGroup.det)) = parameterOfQuasicharacter x χ
  pair : ∀ (n m : ℕ) (ρ : Rp (GLv (Fin n) x.v)) (ρ' : Rp (GLv (Fin m) x.v)) ψ P Pd ε, 0 < n → 0 < m →
    ρ.Good → ρ'.Good → GoodPsi x ψ → Generic ρ ψ → Generic ρ' ψ → HasPairLAndEpsilonFactors ρ ρ' ψ P Pd ε → ∀ s : ℂ,
      P.eval ((SymplecticTransfer.qv x.v : ℂ) ^ (-s)) = ParameterLFactorInv (tenP (r _ ρ) (r _ ρ')) s ∧
      Pd.eval ((SymplecticTransfer.qv x.v : ℂ) ^ (-s)) = ParameterLFactorInv (dualP (tenP (r _ ρ) (r _ ρ'))) s ∧
      ε s = epsPsi x ψ (tenP (r _ ρ) (r _ ρ')) s
  tw : ∀ ι [Fintype ι] [DecidableEq ι] ρ (χ : x.Kˣ →* ℂˣ), Rp.Good ρ → Continuous χ →
    r ι (twC ρ (χ.comp GeneralLinearGroup.det)) = tenP (r ι ρ) (parameterOfQuasicharacter x χ)
  cc : ∀ ι [Fintype ι] [DecidableEq ι] ρ ω (n : ℕ) (σ : x.W →* Mat n ℂ), Rp.Good ρ → IsLocalCentralCharacter ρ ω →
    Smooth σ → ch σ = chP x (r ι ρ) → ∀ w, (σ w).det = ω (weilReciprocityMap x w)
  dual : ∀ ι [Fintype ι] [DecidableEq ι] ρ ρ', Rp.Good ρ → Rp.Good ρ' → IsDual ρ ρ' →
    r ι ρ' = dualP (r ι ρ)
  sc : ∀ ι [Fintype ι] [DecidableEq ι] [LinearOrder ι] ρ, Nonempty ι → Rp.Good ρ →
    (SCusp ρ ↔ ∃ a t, r ι ρ = {((a, 0), t)})
  seg : ∀ (n : ℕ) (β : SymplecticTransfer.Blocks n) (π : ∀ i, Rp (GLv (β.B i) x.v)) a (t : ℝ) ρ, 0 < n →
    (∀ i, (π i).Good ∧ r _ (π i) = {((a, 0), t)}) → Rp.Good ρ →
    AutomorphicComparison.Quo (AutomorphicComparison.ParabolicInducedSpace β π fun i => -rhoB β.r i) ρ → r _ ρ = {((a, β.r - 1), t)}
  lang : ∀ (n : ℕ) (β : SymplecticTransfer.Blocks n) (π : ∀ i, Rp (GLv (β.B i) x.v)) (a : Fin β.r → IrrF x × ℝ) ρ,
    (∀ i, (π i).Good ∧ r _ (π i) = {a i}) → (∀ i j, i < j → ¬ ZelevinskySegmentPrecedes (l := locOf x) (a i) (a j)) →
    Rp.Good ρ → AutomorphicComparison.Quo (AutomorphicComparison.ParabolicInducedSpace β π 0) ρ → r _ ρ = ∑ i, {a i}

def resP (x y : Pt) (s : CharactersWithLocalConditions.G) (φ : Par x) : Par y :=
  φ.bind fun a => (restrictIndecomposable x y s a.1).map fun c => (c, a.2)

def IsRecs (r : ∀ x : Pt, RecFun x) : Prop := (∀ x, IsRec x (r x)) ∧
  ∀ (x y : Pt) (s : CharactersWithLocalConditions.G) (c : x.K ≃+* y.K), y.P = s • x.P → Continuous c →
    (∀ a : x.k, ∃ b : y.k, (b : CharactersWithLocalConditions.Qb) = s a ∧ c (algebraMap x.k x.K a) = algebraMap y.k y.K b) →
    (∀ b : y.k, ∃ a : x.k, (b : CharactersWithLocalConditions.Qb) = s a) →
    ∀ ι [Fintype ι] [DecidableEq ι] (ρ : Rp (GLv ι y.v)), ρ.Good →
      r y ι ρ = resP x y s (r x ι ⟨ρ.Y, ρ.π.comp (GeneralLinearGroup.map c.toRingHom)⟩)

def rec' : ∀ x : Pt, RecFun x := Classical.epsilon IsRecs

def JPSSRankinSelbergLocalFactors : Prop := ∀ (x : Pt) (n m : ℕ) (ρ : Rp (GLv (Fin n) x.v)) (ρ' : Rp (GLv (Fin m) x.v)) ψ,
  0 < n → 0 < m → ρ.Good → ρ'.Good → GoodPsi x ψ → Generic ρ ψ → Generic ρ' ψ →
  ∃ P Pd ε, HasPairLAndEpsilonFactors ρ ρ' ψ P Pd ε

def Cusp.par (x : Pt) {ι : Type} [Fintype ι] [DecidableEq ι] [LinearOrder ι] (π : Cusp x.k ι) : Par x :=
  rec' x ι (π.loc x.v)

variable {K : Type} [Field K] [NumberField K] {n : ℕ}

def FiniteAdelicGLAwayFrom (S : Finset (AdelicSymplecticBasics.Pl K)) (n : ℕ) : Subgroup (GL (Fin n) (FiniteAdeles₄ K)) :=
  ⨅ v ∈ S, (GeneralLinearGroup.map (ev v)).ker

end AutomorphicRepresentationsGL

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

open SymmetricPowerDeduction

section gen

variable {K : Type} [Field K] [NumberField K]

def chV (χ : Hecke K) : Submodule ℂ (GA K (Fin 1) → ℂ) := Submodule.span ℂ {fun g => (χ.χ (adelicDet g) : ℂ)}

def CharCusp : Prop := ∀ (K : Type) [Field K] [NumberField K] (χ : Hecke K), IsCusp (chV χ)

def Hecke.one (K : Type) [Field K] [NumberField K] : Hecke K := ⟨1, continuous_const, fun _ => rfl⟩

def Hecke.loc (χ : Hecke K) (v : AdelicSymplecticBasics.Pl K) : (AdelicSymplecticBasics.Fv K v)ˣ →* ℂˣ :=
  Classical.epsilon fun c => ∀ x, c x = χ.χ (localIdeleEmbedding₂ v x)

def IsArt {k : CharactersWithLocalConditions.Fld} [NumberField k] (χ : CharactersWithLocalConditions.Gal k →* ℂˣ) (c : Hecke k) : Prop :=
  ∀ a, c.χ a = WeilDeligneTheory.hecke k χ a

variable (K) in
def UC : Type := {p : Σ n : ℕ, Cusp K (Fin n) // 0 < p.1 ∧ p.2.Unitary}

variable [h : Fact CharCusp]

def Hecke.cusp (χ : Hecke K) : Cusp K (Fin 1) := ⟨chV χ, h.out K χ⟩

end gen

end AutomorphicRepresentationsGL

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open NumberField IsDedekindDomain MeasureTheory Filter
set_option linter.unusedSectionVars false

noncomputable section

namespace SymplecticTransfer

open AdelicSymplecticBasics
variable {F : Type} [Field F] [NumberField F] (v : Pl F)
variable {v}

theorem mem_int_iff (x : Fv F v) : x ∈ v.adicCompletionIntegers F ↔ ‖x‖ ≤ 1 := sorry

end SymplecticTransfer

end
end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

section

open NumberField IsDedekindDomain Matrix MeasureTheory Filter Topology
open scoped RestrictedProduct
set_option linter.unusedSectionVars false

noncomputable section

namespace SymplecticTransfer

open AdelicSymplecticBasics

section gen

variable {A : Type} [CommRing A] [TopologicalSpace A] {n : ℕ}
variable {ι κ : Type} [Fintype ι] [DecidableEq ι]

instance borelSpace_subgroup {G : Type} [Group G] [TopologicalSpace G] [MeasurableSpace G] [BorelSpace G]
    (H : Subgroup G) : BorelSpace H := sorry

end gen

end SymplecticTransfer

end

end

end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

section

open NumberField IsDedekindDomain Matrix MeasureTheory MeasureTheory.Measure Filter Topology
open scoped ENNReal NNReal
set_option linter.unusedSectionVars false

noncomputable section

namespace SymplecticTransfer

open AdelicSymplecticBasics
variable {F : Type} [Field F] [NumberField F] [IsTotallyReal F] {S0 : Finset (Pl F)} {n : ℕ}
omit [IsTotallyReal F]

instance infPl : Infinite (Pl F) := have := ‹NumberField F›; sorry

end SymplecticTransfer

end

end

end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

section

open NumberField IsDedekindDomain Matrix MeasureTheory Filter
open scoped Pointwise Classical

noncomputable section

namespace AutomorphicRepresentationsGL

open AutomorphicComparison (Rp GLv)
open CharactersWithLocalConditions AutomorphyLiftingStatement WeilDeligneTheory SymmetricPowerDeduction.Loc

section

variable {K : Type} [Field K] [NumberField K] {n : ℕ}

def Cusp.parameterAtEmbedding (π : Cusp K (Fin n)) (φ : K →+* ℂ) : Multiset (ℤ × ℂ) :=
  if h : (InfinitePlace.mk φ).IsReal then restrictRealParameterToComplex (π.parR ⟨_, h⟩) else
  if φ = (InfinitePlace.mk φ).embedding then π.parC ⟨_, InfinitePlace.not_isReal_iff_isComplex.1 h⟩
  else (π.parC ⟨_, InfinitePlace.not_isReal_iff_isComplex.1 h⟩).map fun a => (-a.1, a.2)

end

structure CycExt (k k' : Fld) [NumberField k] [NumberField k'] (d : ℕ) (s : G) (σ : k' ≃+* k')
    (η : Hecke k) : Prop where
  le : k ≤ k'
  mem : s ∈ Gal k
  res : ∀ a : k', (σ a : Qb) = s a
  hom : ∃ ξ : Gal k →* Multiplicative (ZMod d), (∀ g, ξ g = 1 ↔ (g : G) ∈ Gal k') ∧
    ξ ⟨s, mem⟩ = Multiplicative.ofAdd 1
  eta : ∃ χ : Gal k →* ℂˣ, (∀ g, χ g = 1 ↔ (g : G) ∈ Gal k') ∧ IsArt χ η

section

variable {k k' : Fld} [NumberField k] [NumberField k'] {n m : ℕ}

def incl (h : k ≤ k') : k →+* k' := (IntermediateField.inclusion h).toRingHom

end

end AutomorphicRepresentationsGL

end

end

end

section
new_file
set_option autoImplicit true
set_option maxSynthPendingDepth 1

open scoped TensorProduct NNReal
open Ideal

namespace PadicHodge

noncomputable section

section

variable {R S : Type} [CommRing R] [CommRing S] (I : Ideal R) (J : Ideal S) (f : R →+* S)
  (h : I ≤ J.comap f)

def compLev (n : ℕ) : AdicCompletion I R →+* S ⧸ J ^ n :=
  (Ideal.quotientMap (J ^ n) f ((Ideal.pow_right_mono h n).trans (Ideal.le_comap_pow f n))).comp
    (AdicCompletion.evalₐ I n).toRingHom

theorem factorPow_comp_completionLevel {m n : ℕ} (hle : m ≤ n) :
    (Ideal.Quotient.factorPow J hle).comp (compLev I J f h n) = compLev I J f h m := sorry

def compMap : AdicCompletion I R →+* AdicCompletion J S :=
  AdicCompletion.liftRingHom J (compLev I J f h) (factorPow_comp_completionLevel I J f h)

theorem compMap_of (x : R) : compMap I J f h (algebraMap R _ x) = algebraMap S _ (f x) := sorry

end

abbrev PadicCompletionRing₂ (p : ℕ) (R : Type) [CommRing R] : Type := AdicCompletion (span {(p : R)}) R

def padicCompletionMap₂ (p : ℕ) {R S : Type} [CommRing R] [CommRing S] (f : R →+* S) : PadicCompletionRing₂ p R →+* PadicCompletionRing₂ p S :=
  compMap _ _ f (by simp [span_le])

variable (p : ℕ) [Fact p.Prime]

abbrev Qp : Type := PadicAlgCl p

abbrev Γ : Type := PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p

abbrev PadicComplexIntegers₃ : Type := 𝓞_ℂ_[p]

variable {p}

theorem isometry_gal (g : Γ p) : Isometry g := sorry

def σC (g : Γ p) : ℂ_[p] →+* ℂ_[p] :=
  UniformSpace.Completion.mapRingHom (g : Qp p →+* Qp p) (isometry_gal g).continuous

theorem σC_coe (g : Γ p) (x : Qp p) : σC g (x : ℂ_[p]) = (g x : Qp p) := sorry

theorem norm_σC (g : Γ p) (x : ℂ_[p]) : ‖σC g x‖ = ‖x‖ := sorry

theorem mem_padicComplexInt_iff_norm_le_one₃ (x : ℂ_[p]) : x ∈ 𝓞_ℂ_[p] ↔ ‖x‖ ≤ 1 := sorry

def σO (g : Γ p) : PadicComplexIntegers₃ p →+* PadicComplexIntegers₃ p :=
  (σC g).restrict _ _ fun x hx => by
    rw [mem_padicComplexInt_iff_norm_le_one₃] at hx ⊢
    rwa [norm_σC]

theorem p_ne_zero : (p : ℂ_[p]) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero

#print axioms PadicHodge.p_ne_zero
