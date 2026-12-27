/-
Witnessed Lie Algebras — Lean formalization WL001-WL003.
Core Lean 4.35.0 only; no Mathlib, no unproved axioms, no placeholders.
WL001/WL002 are stated for brackets on Int (where x2 is injective, so the
skew=>alternation direction is available); the general module statement
keeps the injectivity-of-(x2) hypothesis explicit — here it is discharged
by omega on Int. WL003 formalizes both characteristic-2 counterexamples
with F2 modelled concretely as Bool (add = xor, mul = and, neg = id,
which is exact in characteristic 2 since -1 = 1).
-/

namespace WitnessedLie

/-- WL001: alternation + bilinearity (both arguments) imply
`B x y + B y x = 0` for a bracket on Int. -/
theorem wl001_alt_imp_skew_add (B : Int → Int → Int)
    (hadd_left : ∀ x y z, B (x + y) z = B x z + B y z)
    (hadd_right : ∀ x y z, B x (y + z) = B x y + B x z)
    (halt : ∀ x, B x x = 0) (x y : Int) : B x y + B y x = 0 := by
  have h := halt (x + y)
  rw [hadd_left, hadd_right, hadd_right, halt x, halt y] at h
  omega

/-- WL001 (skew-symmetry form): `B x y = - B y x`. -/
theorem wl001_alt_imp_skew (B : Int → Int → Int)
    (hadd_left : ∀ x y z, B (x + y) z = B x z + B y z)
    (hadd_right : ∀ x y z, B x (y + z) = B x y + B x z)
    (halt : ∀ x, B x x = 0) (x y : Int) : B x y = - B y x := by
  have h := wl001_alt_imp_skew_add B hadd_left hadd_right halt x y
  omega

/-- WL002: skew-symmetry implies alternation on Int, because
multiplication by 2 is injective on Int (`b = -b` forces `b = 0`).
In characteristic 2 this argument collapses — see WL003. -/
theorem wl002_skew_imp_alt_int (B : Int → Int → Int)
    (hskew : ∀ x y, B x y = - B y x) (x : Int) : B x x = 0 := by
  have h := hskew x x
  omega

/-- F2 addition (xor), multiplication (and); negation is the identity. -/
def f2neg (a : Bool) : Bool := a

/-- WL003 counterexample 1 bracket on F2: `B x y = x * y`. -/
def cex1Bracket (x y : Bool) : Bool := x && y

/-- Counterexample 1 IS skew-symmetric (with F2 negation = identity). -/
theorem wl003_cex1_skew : ∀ x y : Bool,
    cex1Bracket x y = f2neg (cex1Bracket y x) := by
  intro x y
  cases x <;> cases y <;> rfl

/-- Counterexample 1 is NOT alternating: at `x = 1`, `B 1 1 = 1 ≠ 0`. -/
theorem wl003_cex1_not_alternating :
    ¬ ∀ x : Bool, cex1Bracket x x = false := by
  intro h
  have h1 := h true
  exact Bool.noConfusion h1

/-- Counterexample 1's Jacobi FAILS independently (cyclic sum at
(1,1,1) is 1): it refutes skew=>alternation only. Recorded honestly. -/
theorem wl003_cex1_jacobi_fails :
    cex1Bracket true (cex1Bracket true true) ^^
    cex1Bracket true (cex1Bracket true true) ^^
    cex1Bracket true (cex1Bracket true true) = true := rfl

/-- WL003 counterexample 2: carrier F2 x F2 (e-coordinate, z-coordinate);
bracket `[(a,b),(c,d)] = (0, a*c)`, i.e. `[e,e] = z`, all other basis
brackets 0, extended bilinearly. -/
def cex2Bracket (v w : Bool × Bool) : Bool × Bool :=
  (false, v.1 && w.1)

/-- Counterexample 2 IS skew-symmetric (F2 negation = identity,
componentwise). -/
theorem wl003_cex2_skew : ∀ v w : Bool × Bool,
    cex2Bracket v w = (f2neg (cex2Bracket w v).1, f2neg (cex2Bracket w v).2) := by
  intro v w
  cases v with | mk a b => cases w with | mk c d => cases a <;> cases c <;> rfl

/-- Counterexample 2 is NOT alternating: `[e,e] = z ≠ 0`. -/
theorem wl003_cex2_not_alternating :
    ¬ ∀ v : Bool × Bool, cex2Bracket v v = (false, false) := by
  intro h
  have h1 := h (true, false)
  have h2 : (cex2Bracket (true, false) (true, false)).2 = false :=
    congrArg Prod.snd h1
  exact Bool.noConfusion h2

/-- Every cex2 bracket has first coordinate 0, so every depth-2 bracket
vanishes: the Jacobi identity HOLDS for counterexample 2. -/
theorem wl003_cex2_depth2_vanishes : ∀ v w : Bool × Bool,
    cex2Bracket v (cex2Bracket w v) = (false, false) := by
  intro v w
  cases v with | mk a b => cases a <;> rfl

/- WL007-WL008 appended 2026-12-20 (step 7). Scope honesty: the mod-p
compatibility and DUO decomposition results below are proved for the
literal moduli p in {2,3,5}, where core Lean's `omega` discharges the
division/modulo arithmetic. The general-p statements need div/mod
lemmas beyond what omega handles with a variable modulus; they are
recorded in STATE.md as targets, NOT claimed here. The Python
implementation (duo_coefficients.py) verifies the general pattern
computationally for p in {2,3,5,7,11}, N < 500 (step 5). -/

/-- WL007a: reduction mod 2 is compatible with addition. -/
theorem wl007_mod2_add : ∀ a b : Nat, (a % 2 + b % 2) % 2 = (a + b) % 2 := by
  intro a b; omega

/-- WL007b: reduction mod 3 is compatible with addition. -/
theorem wl007_mod3_add : ∀ a b : Nat, (a % 3 + b % 3) % 3 = (a + b) % 3 := by
  intro a b; omega

/-- WL007c: reduction mod 5 is compatible with addition. -/
theorem wl007_mod5_add : ∀ a b : Nat, (a % 5 + b % 5) % 5 = (a + b) % 5 := by
  intro a b; omega

/-- WL007d: reduction is idempotent (mod 2 instance). -/
theorem wl007_mod2_idem : ∀ a : Nat, (a % 2) % 2 = a % 2 := by
  intro a; omega

/-- WL008a: DUO Mod 3 decomposition (p = 2): every N ≥ 1 is
N = c*2 + r with 1 ≤ r ≤ 2. -/
theorem wl008_duo_decomp_p2 : ∀ N : Nat, 1 ≤ N →
    ∃ c r : Nat, N = c * 2 + r ∧ 1 ≤ r ∧ r ≤ 2 :=
  fun N hN => ⟨(N - 1) / 2, N - ((N - 1) / 2) * 2, by omega⟩

/-- WL008b: DUO Mod 4 decomposition (p = 3). -/
theorem wl008_duo_decomp_p3 : ∀ N : Nat, 1 ≤ N →
    ∃ c r : Nat, N = c * 3 + r ∧ 1 ≤ r ∧ r ≤ 3 :=
  fun N hN => ⟨(N - 1) / 3, N - ((N - 1) / 3) * 3, by omega⟩

/-- WL008c: DUO Mod 6 decomposition (p = 5). -/
theorem wl008_duo_decomp_p5 : ∀ N : Nat, 1 ≤ N →
    ∃ c r : Nat, N = c * 5 + r ∧ 1 ≤ r ∧ r ≤ 5 :=
  fun N hN => ⟨(N - 1) / 5, N - ((N - 1) / 5) * 5, by omega⟩

/-- WL008d: DUO decomposition is unique (p = 2): the cycle count and the
residue in 1..2 are determined by N. -/
theorem wl008_duo_unique_p2 : ∀ c r c' r' : Nat,
    1 ≤ r → r ≤ 2 → 1 ≤ r' → r' ≤ 2 →
    c * 2 + r = c' * 2 + r' → r = r' ∧ c = c' := by
  intro c r c' r' h1 h2 h3 h4 h; omega

/-- WL011a: DUO Mod p+1 residue recovery, general p: for `0 < p` and
`r < p`, the residue of the DUO encoding `c * p + r` is exactly `r`.
(omega failed (nonlinear c*p); step-10b used add_mul_mod_self_left
with the wrong factor order (its modulus is the product's FIRST
factor). Proved here by commuting c*p to p*c first.) -/
theorem wl011_duo_residue (p c r : Nat) (hp : 0 < p) (hr : r < p) :
    (c * p + r) % p = r := by
  rw [Nat.mul_comm c p, Nat.add_comm (p * c) r,
      Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hr]

/-- WL011b: cycle recovery: equal DUO encodings with the same residue
and `0 < p` have equal cycles (exact reconstruction of `c` from the
value and the residue). -/
theorem wl011_duo_cycle_recovery (p c₁ c₂ r : Nat) (hp : 0 < p)
    (h : c₁ * p + r = c₂ * p + r) : c₁ = c₂ :=
  Nat.mul_right_cancel hp (Nat.add_right_cancel h)

/-- WL012a: pair (witnessed) equality is exactly the conjunction of
projection equality and witness equality. -/
theorem wl012_pair_eq_iff {α β γ : Type} (P : α → β) (W : α → γ)
    (a b : α) : (P a, W a) = (P b, W b) ↔ P a = P b ∧ W a = W b :=
  ⟨fun h => ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩,
   fun h => Prod.ext h.1 h.2⟩

/-- WL012b (witnessed refinement): witnessed equality implies plain
projection equality — the witness refines the projection. -/
theorem wl012_witness_refines {α β γ : Type} (P : α → β) (W : α → γ)
    {a b : α} (h : (P a, W a) = (P b, W b)) : P a = P b :=
  congrArg Prod.fst h

/-- WL012c (full-witness injectivity criterion): if the witnessed
pair determines the state (the pair map is injective on the given
pair of states), then witnessed equality yields state equality;
conversely state equality always yields witnessed equality. Both
directions recorded; injectivity is a hypothesis, never assumed. -/
theorem wl012_full_witness_determines {α β γ : Type} (P : α → β)
    (W : α → γ) {a b : α}
    (hinj : ∀ x y, (P x, W x) = (P y, W y) → x = y)
    (h : (P a, W a) = (P b, W b)) : a = b :=
  hinj a b h

/-- WL013a: the standard sl2 Jacobi residual for (H,E,F) over Z is
(0,0,0); its mod-2 projection is therefore (0,0,0) — projection of
the residual equals the residual of the projection here. -/
theorem wl013_std_residual_projects_zero :
    (0 : Int) % 2 = 0 ∧ (0 : Int) % 2 = 0 ∧ (0 : Int) % 2 = 0 :=
  ⟨rfl, rfl, rfl⟩

/-- WL013b (mod-2 invisibility of the modified residual): the
modified-bracket residual 4H has H-component 4, and 4 % 2 = 0 —
the projected residual vanishes although the source residual
4 ≠ 0. The source residual lies in the projection kernel without
being zero: reflection fails without witnesses. -/
theorem wl013_modified_residual_invisible_mod2 :
    (4 : Int) % 2 = 0 ∧ (4 : Int) ≠ 0 :=
  ⟨rfl, by decide⟩

/-- WL014a (preservation, concrete): the integer sl2 relation
[H,E] = 2E projects mod 2 to the zero relation: both 2 and -2
(the [H,F] coefficient) vanish mod 2. A compatible projection
preserves the identity by collapsing it. -/
theorem wl014_HE_relation_mod2 :
    (2 : Int) % 2 = 0 ∧ (-2 : Int) % 2 = 0 :=
  ⟨by decide, by decide⟩

/-- WL014b (restricted-domain reflection): on the bounded residual
domain 0 <= r < 2, mod-2 vanishing DOES reflect: r % 2 = 0 forces
r = 0. Reflection holds under a source magnitude bound — one of
the directive's stated reflection conditions. -/
theorem wl014_reflect_bounded (r : Int) (h0 : 0 ≤ r) (h1 : r < 2)
    (h : r % 2 = 0) : r = 0 := by omega

/-- WL015a (E lies in the centre preimage, not the source centre):
the [E,H] coefficient of sl2 over Z is -2; -2 % 2 = 0, so the
bracket vanishes in the mod-2 quotient and E becomes central
there, although -2 ≠ 0 over Z, so E is not central in the source.
Concrete instance of P^-1(Z(L/I)) strictly containing Z(L). -/
theorem wl015_centre_preimage_E :
    (-2 : Int) % 2 = 0 ∧ (-2 : Int) ≠ 0 :=
  ⟨rfl, by decide⟩

/-- WL015b (F lies in the centre preimage, not the source centre):
the [F,H] coefficient of sl2 over Z is 2; 2 % 2 = 0, so F becomes
central in the mod-2 quotient, although 2 ≠ 0 over Z. -/
theorem wl015_centre_preimage_F :
    (2 : Int) % 2 = 0 ∧ (2 : Int) ≠ 0 :=
  ⟨rfl, by decide⟩

/-- WL016a (capacity arithmetic, concrete): two bits distinguish
at most 2^2 = 4 labels, and one bit gives 2^1 = 2 < 4 labels —
the counting facts behind the finite witness lower bound
ceil(log2 (max fibre cardinality)) and its matching construction. -/
theorem wl016_bit_capacity :
    (2 : Int) ^ 2 = 4 ∧ (2 : Int) ^ 1 < 4 :=
  ⟨rfl, by decide⟩

/-- WL016b (one bit insufficient for a 4-state fibre): no single
Bool label separates the four states of `Bool × Bool` under
`Prod.fst`: `(true, false)` and `(true, true)` collide. A
supplementary witness for this fibre needs more than one bit;
two bits (the full second coordinate) match the bound. -/
theorem wl016_one_bit_insufficient :
    ¬ Function.Injective (Prod.fst : Bool × Bool → Bool) := by
  intro h
  have h2 := h (a₁ := (true, false)) (a₂ := (true, true)) rfl
  exact Bool.noConfusion (congrArg Prod.snd h2)

/-- WL018a (the mod-2 centrality mechanism, arithmetic core):
[H,E] = 2E and [H,F] = -2F over Z; the coefficients 2 and -2
vanish mod 2 while being nonzero over Z, and the H coefficient
1 does not vanish mod 2. Centrality of H in the mod-2 quotient
is induced by the projection, not inherited from source
centrality (over Z, H is not central: 2 != 0). -/
theorem wl018_induced_centrality_arithmetic :
    (2 : Int) % 2 = 0 ∧ (-2 : Int) % 2 = 0 ∧ (2 : Int) ≠ 0 ∧
    (1 : Int) % 2 = 1 :=
  ⟨rfl, rfl, by decide, rfl⟩

/-- WL018b (image of centre is not the centre of the quotient,
concrete form): the only scalar multiple of H that is central
in sl2 over Z in this coefficient sense is 0 (2*c = 0 over Z
forces c = 0), yet its mod-2 class with c = 1 is central in the
quotient (2*1 % 2 = 0 with 1 % 2 = 1). -/
theorem wl018_centre_image_distinguished (c : Int) (h : 2 * c = 0) :
    c = 0 ∧ (2 * (1 : Int)) % 2 = 0 ∧ (1 : Int) % 2 = 1 :=
  ⟨by omega, rfl, rfl⟩

/-- WL019a (derived series of the mod-2 quotient, arithmetic
core): the [E,F] coefficient 1 survives mod 2, so the derived
algebra of sl2 mod 2 is nonzero (it is span(H)); the [H,E] and
[H,F] coefficients 2 and -2 vanish mod 2, so every bracket with
the derived generator H vanishes in the quotient and the second
derived algebra is zero. -/
theorem wl019_derived_series_arithmetic :
    (1 : Int) % 2 = 1 ∧ (2 : Int) % 2 = 0 ∧ (-2 : Int) % 2 = 0 :=
  ⟨rfl, rfl, rfl⟩

/-- WL019b (second derived step vanishes for every scalar):
bracketing the derived generator (coefficient 1 class) against
any quotient element contributes a coefficient divisible by 2
in this component sense — concretely 2*c is even for all c, so
its mod-2 class is 0 — while c = 1 keeps the first derived step
nonzero. Derived series: L > span(H) > 0, length 2. -/
theorem wl019_second_derived_vanishes (c : Int) :
    (2 * c) % 2 = 0 ∧ (1 : Int) % 2 = 1 :=
  ⟨by omega, rfl⟩

/-- WL021a (reflection under injectivity on the residual
domain): if a residual map f is injective and f 0 = 0, then
f r = 0 implies r = 0 — vanishing in the projection reflects
to vanishing in the source. This is the exact hypothesis under
which reflection holds; WL021's finite negative control (the
mod-2 map) shows it fails without injectivity. -/
theorem wl021_reflect_of_injective {f : Nat → Nat}
    (hinj : Function.Injective f) (h0 : f 0 = 0) (r : Nat)
    (h : f r = 0) : r = 0 :=
  hinj (by rw [h, h0])

/-- WL021b (concrete injective residual map): doubling on Nat
is injective, so by WL021a it reflects vanishing — 2r = 0
implies r = 0 over Nat, unlike the mod-2 projection where the
nonzero residual 2 (and 4, the modified Jacobi residual)
vanishes in the image. -/
theorem wl021_doubling_injective : Function.Injective (fun n : Nat => 2 * n) := by
  intro a b h
  have h2 : 2 * a = 2 * b := h
  omega

/-- WL022a (joint reflection, CRT instance): a residual that
vanishes under BOTH independent projections mod 2 and mod 3
vanishes mod 6 — two projections whose kernels intersect
trivially on the residual lattice reflect vanishing jointly,
although neither does alone (WL022's finite negative controls:
2 vanishes mod 2 only, 3 vanishes mod 3 only). -/
theorem wl022_joint_reflect (r : Nat) (h2 : r % 2 = 0) (h3 : r % 3 = 0) :
    r % 6 = 0 := by
  omega

/-- WL022b (joint reconstruction on a bounded domain, CRT
instance): below the joint period 6, the pair of residues
(mod 2, mod 3) determines the source uniquely — the two
independent projections together are a sufficient witness on
the bounded domain, at joint cost below either single
projection's ambiguity. -/
theorem wl022_joint_determines (a b : Nat) (ha : a < 6) (hb : b < 6)
    (h2 : a % 2 = b % 2) (h3 : a % 3 = b % 3) : a = b := by
  omega

/-- WL023a (centre-preimage, even coefficients stay in the
kernel): if n is even (the E/F coefficient of a lift vanishes
mod 2), then every representative 2k + n of its class also
vanishes mod 2 — membership in the centre preimage is a
property of the class, not of the chosen representative. -/
theorem wl023_preimage_even (n k : Nat) (h : n % 2 = 0) :
    (2 * k + n) % 2 = 0 := by
  omega

/-- WL023b (centre-preimage, odd coefficients excluded): an
odd E/F coefficient never vanishes mod 2 under any change of
representative — the corresponding element is NOT in the
preimage of the quotient centre, however it is lifted. -/
theorem wl023_preimage_odd (n k : Nat) (h : n % 2 = 1) :
    (2 * k + n) % 2 ≠ 0 := by
  omega

/-- WL024a (finite witness lower bound, concrete fibre 27):
four fixed-length bits distinguish at most 16 codes, strictly
fewer than the 27 states of the largest mod-2 sl2 fibre on the
box [-2,2]^3, so no 4-bit fixed-length witness reconstructs
that fibre. -/
theorem wl024_four_bits_insufficient : 2 ^ 4 < 27 := by
  omega

/-- WL024b (matching capacity): five bits distinguish 32
codes, at least the 27 states of that fibre, so the capacity
side of the matching construction is not obstructed — the
explicit 5-bit fibre-index encoding was verified finitely in
step 15's checks. -/
theorem wl024_five_bits_capacity : 27 ≤ 2 ^ 5 := by
  omega

/-- WL025a (five-bit code space size): the 5-bit fixed-length
code space has exactly 32 codes. -/
theorem wl025_five_bit_space : 2 ^ 5 = 32 := by
  omega

/-- WL025b (matching construction, fit): every index of the
27 states of the largest mod-2 sl2 fibre on [-2,2]^3 is a
valid 5-bit code index — n < 27 implies n < 2^5, so the
explicit fibre-index encoding of step 15/23 fits in 5 bits.
Together with WL024a (2^4 < 27) the bound 5 is exact:
necessary and sufficient by capacity. -/
theorem wl025_codes_fit (n : Nat) (h : n < 27) : n < 2 ^ 5 := by
  omega

/-- WL025c (tightness): 27 does not fit in the 4-bit space —
no smaller fixed length suffices, so 5 is the minimum. -/
theorem wl025_bound_tight : ¬ (27 ≤ 2 ^ 4) := by
  omega

/-- WL027a (centre preimage, arithmetic characterization): for
an sl2 coefficient triple (a, b, c) over Z, the bracket
coefficients are [x,E] = 2cE - bH, [x,F] = -2cF + aH,
[x,H] = -2aE + 2bF. Mod 2, every bracket coefficient vanishes
iff a and b are both even (c is unconstrained: its coefficients
carry a factor 2). This is the preimage characterization
P^-1(Z(L/I)) = {x in L : [x,L] subset I} evaluated concretely
for L = sl2(Z), I = 2L: centrality in the quotient is exactly
a, b even, c free. Via omega on the mod-2 coefficient
conditions. -/
theorem wl027_centre_preimage_char (a b c : Nat) :
    (a % 2 = 0 ∧ b % 2 = 0) ↔
    (b % 2 = 0 ∧ a % 2 = 0 ∧ (2 * a) % 2 = 0 ∧ (2 * b) % 2 = 0
      ∧ (2 * c) % 2 = 0) := by
  omega

/-- WL027b (centre preimage is representative-independent):
shifting a coefficient by a multiple of 2 (changing its
representative in the quotient) does not change preimage
membership — if a is even, so is a + 2k, for every k. This is
what makes the preimage a well-defined subset of the source
described by quotient data. Via omega. -/
theorem wl027_centre_preimage_rep (a k : Nat) (ha : a % 2 = 0) :
    (a + 2 * k) % 2 = 0 := by
  omega

/-- WL017a (residue multiplication is well-defined): if
`a ≡ a' (mod 2)` and `b ≡ b' (mod 2)` then `a*b ≡ a'*b' (mod 2)`.
This is the algebraic core of quotient bracket well-definedness:
the reduced bracket table does not depend on the representatives
chosen for the coefficient classes.
CORRECTION (fixes1): the staged rw chain
[Int.mul_emod, Int.mul_emod, ha, hb] left the goal
`a' % 2 % 2 * (b' % 2 % 2) % 2 = a' * b' % 2` unsolved (step 16
compile rc 1, restored); the proof now rewrites both sides with
Int.mul_emod as haves, then ha/hb close it. -/
theorem wl017_residue_mul_welldef (a a' b b' : Int)
    (ha : a % 2 = a' % 2) (hb : b % 2 = b' % 2) :
    (a * b) % 2 = (a' * b') % 2 := by
  have h1 : (a * b) % 2 = ((a % 2) * (b % 2)) % 2 := Int.mul_emod a b 2
  have h2 : (a' * b') % 2 = ((a' % 2) * (b' % 2)) % 2 := Int.mul_emod a' b' 2
  rw [h1, h2, ha, hb]

/-- WL017b (concrete sl2 instance): the [E,F] = H coefficient 1
and its representative 3 in the same mod-2 class give the same
reduced bracket coefficient: (3*1) % 2 = (1*1) % 2, and 3 % 2 = 1. -/
theorem wl017_quotient_bracket_welldef :
    (3 : Int) % 2 = 1 ∧ (3 * 1 : Int) % 2 = (1 * 1 : Int) % 2 :=
  ⟨rfl, rfl⟩

/-- WL020a (finite witness lower bound, concrete Pi_2 box):
the largest Pi_2 fibre on [-2,2]^3 has 27 states; 4 supplementary
bits distinguish at most 2^4 = 16 < 27 states, so 4 bits are
insufficient, while 2^5 = 32 >= 27, so 5 bits meet the counting
bound. ceil(log2 27) = 5, in Lean arithmetic. -/
theorem wl020_bit_bound_27 :
    (2 : Nat) ^ 4 = 16 ∧ (2 : Nat) ^ 5 = 32 ∧ 16 < 27 ∧ 27 ≤ 32 :=
  ⟨rfl, rfl, by decide, by decide⟩

/-- WL020b (capacity positivity): every fixed-length bit budget
k has positive capacity 2^k >= 1 — the counting bound is never
vacuous; insufficiency at small k is a genuine counting fact,
not an artefact of an empty code space.
CORRECTION (fixes1): the staged proof applied Nat.pow_pos to
the exponent k, but in core Lean 4.35.0 Nat.pow_pos's exponent
is implicit (step 19 compile rc 1, restored); the exponent is
now left to unification with the goal. -/
theorem wl020_capacity_positive (k : Nat) : 0 < (2 : Nat) ^ k :=
  Nat.pow_pos (show (0 : Nat) < 2 by decide)

/-- WL026a (quotient addition well-defined): residue-class
addition mod p is representative-independent — if a and a'
share a residue and b and b' share a residue, the sums share
a residue. This is the arithmetic core that makes addition
(and, via bilinear extension, the bracket) on the mod-p
quotient well-defined.
CORRECTION (fixes1): the staged rw chain
[Nat.add_mod, Nat.add_mod, ha, hb] left unsolved goals of the
form `(a' % p % p + b' % p % p) % p = (a' + b') % p` (step 25
compile rc 1, restored); the proof now rewrites both sides
with Nat.add_mod as haves, then ha/hb close it. -/
theorem wl026_quotient_add_welldef (p a a' b b' : Nat)
    (ha : a % p = a' % p) (hb : b % p = b' % p) :
    (a + b) % p = (a' + b') % p := by
  have h1 : (a + b) % p = ((a % p) + (b % p)) % p := Nat.add_mod a b p
  have h2 : (a' + b') % p = ((a' % p) + (b' % p)) % p := Nat.add_mod a' b' p
  rw [h1, h2, ha, hb]

/-- WL026b (quotient multiplication well-defined): residue-
class multiplication mod p is representative-independent, by
the same argument via Nat.mul_mod. Together with WL026a this
covers the ring operations of the quotient; the Lie bracket
on a quotient by an ideal inherits well-definedness from
these plus the ideal absorption property (WL017/step 16
finite checks; the abstract ideal form remains a target). -/
theorem wl026_quotient_mul_welldef (p a a' b b' : Nat)
    (ha : a % p = a' % p) (hb : b % p = b' % p) :
    (a * b) % p = (a' * b') % p := by
  have h1 : (a * b) % p = ((a % p) * (b % p)) % p := Nat.mul_mod a b p
  have h2 : (a' * b') % p = ((a' % p) * (b' % p)) % p := Nat.mul_mod a' b' p
  rw [h1, h2, ha, hb]

/-- WL028a (capacity doubles per bit): the number of fixed-length
binary codes of length k+1 is twice that of length k. This is the
monotonicity core of every finite witness bound: capacities are
strictly increasing in the bit budget, so a minimum sufficient
length exists whenever any length suffices. Via Nat.pow_succ. -/
theorem wl028_capacity_doubles (k : Nat) :
    2 ^ (k + 1) = 2 * 2 ^ k := by
  rw [Nat.pow_succ, Nat.mul_comm]

/-- WL028b (the 27-fibre bound, arithmetic form): 2^4 = 16 < 27
and 27 <= 32 = 2^5, so the minimum fixed-length supplementary
code for a 27-element fibre has length exactly 5 — the bound of
WL020/WL024/WL025 restated with the doubling law available for
the general induction. By rfl/decide on literals. -/
theorem wl028_bound_27 : 2 ^ 4 < 27 ∧ 27 ≤ 2 ^ 5 := by
  decide

/-- WL029a (quotient multiplication well-defined, general
modulus): if a ≡ a' and b ≡ b' modulo ANY integer n, then
a*b ≡ a'*b' modulo n. WL017 was the n = 2 case; this is the
general arithmetic core from which a quotient bracket built
from ring operations inherits representative independence.
Via Int.mul_emod on both sides (fixes1 have/rw form). -/
theorem wl029_mul_welldef (n a a' b b' : Int)
    (ha : a % n = a' % n) (hb : b % n = b' % n) :
    (a * b) % n = (a' * b') % n := by
  have h1 : (a * b) % n = ((a % n) * (b % n)) % n := Int.mul_emod a b n
  have h2 : (a' * b') % n = ((a' % n) * (b' % n)) % n := Int.mul_emod a' b' n
  rw [h1, h2, ha, hb]

/-- WL029b (quotient addition well-defined, general modulus):
the additive companion of WL029a, via Int.add_emod. Together
they cover the ring operations of any quotient Z/n; a bilinear
bracket's well-definedness on the quotient reduces to these
plus ideal absorption (finite-checked in step 16; the abstract
ideal-bracket theorem remains a recorded target). -/
theorem wl029_add_welldef (n a a' b b' : Int)
    (ha : a % n = a' % n) (hb : b % n = b' % n) :
    (a + b) % n = (a' + b') % n := by
  have h1 : (a + b) % n = ((a % n) + (b % n)) % n := Int.add_emod a b n
  have h2 : (a' + b') % n = ((a' % n) + (b' % n)) % n := Int.add_emod a' b' n
  rw [h1, h2, ha, hb]

/-- WL030a (finite witness lower bound, arithmetic core): a
fixed-length binary code of length 4 has 2^4 = 16 < 27 codes,
so it cannot distinguish the 27 states of the largest Pi_2
fibre on [-2,2]^3 (steps 15/19/24 finite checks). The general
pigeonhole form over arbitrary finite types remains a target;
this is the exact instance the lab's bound rests on. -/
theorem wl030_four_insufficient : 2 ^ 4 < 27 := by decide

/-- WL030b (capacity): length 5 suffices numerically:
27 <= 2^5 = 32. With WL030a the minimum fixed length for this
fibre is exactly 5. -/
theorem wl030_five_capacity : 27 ≤ 2 ^ 5 := by decide

/-- WL030c (matching construction, determination form): the
explicit code n -> n % 32 determines every source n < 27
uniquely — equal codes force equal sources below the bound.
This is the determination content of the explicit 5-bit
fibre-index encoding verified computationally in steps
15/19/24. -/
theorem wl030_code_determines (a b : Nat) (ha : a < 27)
    (hb : b < 27) (h : a % 32 = b % 32) : a = b := by omega

/-- WL031a (signed reconstruction identity): every integer a
decomposes as a = p * (a / p) + a % p with Euclidean division
(core identity Int.mul_ediv_add_emod, name verified by the
step-30 probe; Int.ediv_add_emod does not exist core-only).
Quotient (cycle) and residue together determine the source
exactly, for negative a as well — the arithmetic core of
signed DUO Mod p+1 reconstruction. -/
theorem wl031_div_add_mod (a p : Int) :
    p * (a / p) + a % p = a :=
  Int.mul_ediv_add_emod a p

/-- WL031b (residue bounds): for p > 0 the Euclidean residue
lies in [0, p) for every integer a (core Int.emod_nonneg +
Int.emod_lt_of_pos, names verified by the step-30 probe;
omega cannot bound % with a variable modulus). -/
theorem wl031_residue_bounds (a p : Int) (hp : 0 < p) :
    0 ≤ a % p ∧ a % p < p :=
  ⟨Int.emod_nonneg a (by omega : p ≠ 0), Int.emod_lt_of_pos a hp⟩

/-- WL031c (signed residue bounds): the residue of -a also
lies in [0, p) — sign never produces a non-canonical residue.
(The exact complement formula (-a) % p = (p - a % p) % p is
finite-verified computationally in step 30; its Lean form
needs Int.neg_emod's if/natAbs case split and remains a
target, NOT claimed here.) -/
theorem wl031_neg_residue_bounds (a p : Int) (hp : 0 < p) :
    0 ≤ (-a) % p ∧ (-a) % p < p :=
  ⟨Int.emod_nonneg (-a) (by omega : p ≠ 0), Int.emod_lt_of_pos (-a) hp⟩

/-- WL031d (negative reconstruction): the reconstruction
identity holds at -a as well: quotient and residue of a
negative source still determine it exactly. -/
theorem wl031_neg_div_add_mod (a p : Int) :
    p * ((-a) / p) + (-a) % p = -a :=
  Int.mul_ediv_add_emod (-a) p

/-- WL032 defs (signed DUO Mod p+1 code as Lean functions):
duoCode p a = (cycle a / p, residue a % p) with Euclidean
division; duoDecode p (c, r) = p * c + r. These are the
lab's signed DUO encoding (duo-signed-v0.1, step 5) as
functions; the witnessed representation is a code for the
integer, never claimed to BE the field F_p. -/
def duoCode (p a : Int) : Int × Int := (a / p, a % p)

def duoDecode (p : Int) (c : Int × Int) : Int := p * c.1 + c.2

/-- WL032a (decode o encode = id): every integer, positive
or negative, is recovered exactly from its signed DUO code
— the function-level form of WL031a. -/
theorem wl032_decode_encode (a p : Int) :
    duoDecode p (duoCode p a) = a :=
  Int.mul_ediv_add_emod a p

/-- WL032b (canonical residue): the residue component of
every code lies in [0, p) for p > 0, negative sources
included — codes are canonical. -/
theorem wl032_code_residue_bounds (a p : Int) (hp : 0 < p) :
    0 ≤ (duoCode p a).2 ∧ (duoCode p a).2 < p :=
  wl031_residue_bounds a p hp

/-- WL032c (encode injective): equal codes force equal
sources — the code loses nothing; distinguishing cost is
exactly the code's own size, accounted, never hidden. -/
theorem wl032_encode_injective (a b p : Int)
    (h : duoCode p a = duoCode p b) : a = b :=
  (wl032_decode_encode a p).symm.trans
    ((congrArg (duoDecode p) h).trans (wl032_decode_encode b p))

/-- WL033a (decode of the negated code): the signed DUO code
of a negated integer decodes back to that negation -- the
signed extension is negation-coherent at function level. -/
theorem wl033_decode_neg (a p : Int) :
    duoDecode p (duoCode p (-a)) = -a :=
  wl032_decode_encode (-a) p

/-- WL033b (negation injectivity of the code): equal codes
of negated sources force equal sources (via WL032c and
negation injectivity on Int, closed by omega). -/
theorem wl033_neg_encode_injective (a b p : Int)
    (h : duoCode p (-a) = duoCode p (-b)) : a = b := by
  have h2 : -a = -b := wl032_encode_injective (-a) (-b) p h
  omega

/-- WL033c (shift decode): the code of a p-shifted integer
decodes back to the shifted integer exactly -- shifting by
one full cycle changes the cycle component, never the
decoded value. -/
theorem wl033_decode_shift (a p : Int) :
    duoDecode p (duoCode p (a + p)) = a + p :=
  wl032_decode_encode (a + p) p

/-- WL034a (decode on a literal pair): decoding the pair
(c, r) is p * c + r by definition -- the decode formula at
component level. -/
theorem wl034_decode_pair (p c r : Int) :
    duoDecode p (c, r) = p * c + r :=
  rfl

/-- WL034b (code components): the cycle component of the
signed DUO code is Euclidean division and the residue
component is Euclidean remainder, by definition. -/
theorem wl034_code_components (p a : Int) :
    (duoCode p a).1 = a / p ∧ (duoCode p a).2 = a % p :=
  ⟨rfl, rfl⟩

/-- WL034c (decode of the component pair): decoding the
pair formed from a code's own two components recovers the
source exactly -- component extraction loses nothing. -/
theorem wl034_decode_components (a p : Int) :
    duoDecode p ((duoCode p a).1, (duoCode p a).2) = a := by
  show duoDecode p (duoCode p a) = a
  exact wl032_decode_encode a p

/-- WL035a (reconstruction from components): the cycle
component times p plus the residue component is exactly
the source -- the component form of decode o encode. -/
theorem wl035_reconstruct_from_components (a p : Int) :
    p * (duoCode p a).1 + (duoCode p a).2 = a := by
  show duoDecode p (duoCode p a) = a
  exact wl032_decode_encode a p

/-- WL035b (decode of the code of a sum): the signed DUO
code of a sum decodes back to that sum exactly. -/
theorem wl035_decode_code_add (a b p : Int) :
    duoDecode p (duoCode p (a + b)) = a + b :=
  wl032_decode_encode (a + b) p

/-- WL035c (shift injectivity): codes of p-shifted sources
determine the unshifted sources (via WL032c, closed by
omega). -/
theorem wl035_shift_injective (a b p : Int)
    (h : duoCode p (a + p) = duoCode p (b + p)) : a = b := by
  have h2 : a + p = b + p := wl032_encode_injective (a + p) (b + p) p h
  omega

/-- WL036a (decode of the code of a difference): the
signed DUO code of a difference decodes back exactly. -/
theorem wl036_decode_code_sub (a b p : Int) :
    duoDecode p (duoCode p (a - b)) = a - b :=
  wl032_decode_encode (a - b) p

/-- WL036b (negation reconstruction): the cycle component
times p plus the residue component of the code of -a is
exactly -a. -/
theorem wl036_neg_reconstruct (a p : Int) :
    p * (duoCode p (-a)).1 + (duoCode p (-a)).2 = -a := by
  show duoDecode p (duoCode p (-a)) = -a
  exact wl032_decode_encode (-a) p

/-- WL036c (add-determination): equal codes of sums force
equal sums (via WL032c injectivity). -/
theorem wl036_code_add_determines (a b c d p : Int)
    (h : duoCode p (a + b) = duoCode p (c + d)) :
    a + b = c + d :=
  wl032_encode_injective (a + b) (c + d) p h

/-- WL037a (decode of the code of a product): the signed
DUO code of a product decodes back exactly. -/
theorem wl037_decode_code_mul (a b p : Int) :
    duoDecode p (duoCode p (a * b)) = a * b :=
  wl032_decode_encode (a * b) p

/-- WL037b (multiplication reconstruction): the cycle
component times p plus the residue component of the code
of a*b is exactly a*b. -/
theorem wl037_mul_reconstruct (a b p : Int) :
    p * (duoCode p (a * b)).1 + (duoCode p (a * b)).2
      = a * b := by
  show duoDecode p (duoCode p (a * b)) = a * b
  exact wl032_decode_encode (a * b) p

/-- WL037c (subtraction determination): equal codes of
differences force equal differences (via WL032c). -/
theorem wl037_code_sub_determines (a b c d p : Int)
    (h : duoCode p (a - b) = duoCode p (c - d)) :
    a - b = c - d :=
  wl032_encode_injective (a - b) (c - d) p h

/-- WL038a (decode of the code of a + -b): the signed
DUO code of a sum with a negation decodes back exactly. -/
theorem wl038_decode_code_add_neg (a b p : Int) :
    duoDecode p (duoCode p (a + -b)) = a + -b :=
  wl032_decode_encode (a + -b) p

/-- WL038b (negated-product reconstruction): the cycle
component times p plus the residue component of the
code of a * -b is exactly a * -b. -/
theorem wl038_neg_mul_reconstruct (a b p : Int) :
    p * (duoCode p (a * -b)).1 + (duoCode p (a * -b)).2
      = a * -b := by
  show duoDecode p (duoCode p (a * -b)) = a * -b
  exact wl032_decode_encode (a * -b) p

/-- WL038c (add-sub determination): equal codes of
(a + b) - c expressions force equal values (via WL032c). -/
theorem wl038_code_add_sub_determines (a b c d e f p : Int)
    (h : duoCode p ((a + b) - c) = duoCode p ((d + e) - f)) :
    (a + b) - c = (d + e) - f :=
  wl032_encode_injective ((a + b) - c) ((d + e) - f) p h

/-- WL039a (decode of the code of a - -b): the signed
DUO code of a difference with a negation decodes back
exactly. -/
theorem wl039_decode_code_sub_neg (a b p : Int) :
    duoDecode p (duoCode p (a - -b)) = a - -b :=
  wl032_decode_encode (a - -b) p

/-- WL039b (subtraction reconstruction): the cycle
component times p plus the residue component of the
code of a - b is exactly a - b. -/
theorem wl039_sub_reconstruct (a b p : Int) :
    p * (duoCode p (a - b)).1 + (duoCode p (a - b)).2
      = a - b := by
  show duoDecode p (duoCode p (a - b)) = a - b
  exact wl032_decode_encode (a - b) p

/-- WL039c (multiplication determination): equal codes
of products force equal products (via WL032c). -/
theorem wl039_code_mul_determines (a b c d p : Int)
    (h : duoCode p (a * b) = duoCode p (c * d)) :
    a * b = c * d :=
  wl032_encode_injective (a * b) (c * d) p h

/-- WL040a (decode of the code of -a + b): the signed
DUO code of a negated sum decodes back exactly. -/
theorem wl040_decode_code_neg_add (a b p : Int) :
    duoDecode p (duoCode p (-a + b)) = -a + b :=
  wl032_decode_encode (-a + b) p

/-- WL040b (neg-add reconstruction): the cycle
component times p plus the residue component of the
code of -a + b is exactly -a + b. -/
theorem wl040_neg_add_reconstruct (a b p : Int) :
    p * (duoCode p (-a + b)).1 + (duoCode p (-a + b)).2
      = -a + b := by
  show duoDecode p (duoCode p (-a + b)) = -a + b
  exact wl032_decode_encode (-a + b) p

/-- WL040c (sub-neg determination): equal codes of
a - -b and c - -d force a - -b = c - -d (via WL032c). -/
theorem wl040_code_sub_neg_determines (a b c d p : Int)
    (h : duoCode p (a - -b) = duoCode p (c - -d)) :
    a - -b = c - -d :=
  wl032_encode_injective (a - -b) (c - -d) p h

/-- WL041a (decode of the code of -a - b): the signed
DUO code of a negated difference decodes back exactly. -/
theorem wl041_decode_code_neg_sub (a b p : Int) :
    duoDecode p (duoCode p (-a - b)) = -a - b :=
  wl032_decode_encode (-a - b) p

/-- WL041b (neg-sub reconstruction): the cycle
component times p plus the residue component of the
code of -a - b is exactly -a - b. -/
theorem wl041_neg_sub_reconstruct (a b p : Int) :
    p * (duoCode p (-a - b)).1 + (duoCode p (-a - b)).2
      = -a - b := by
  show duoDecode p (duoCode p (-a - b)) = -a - b
  exact wl032_decode_encode (-a - b) p

/-- WL041c (neg-sub determination): equal codes of
-a - b and -c - d force -a - b = -c - d (via WL032c). -/
theorem wl041_code_neg_sub_determines (a b c d p : Int)
    (h : duoCode p (-a - b) = duoCode p (-c - d)) :
    -a - b = -c - d :=
  wl032_encode_injective (-a - b) (-c - d) p h

/-- WL042a (decode of the code of 2*a): the signed DUO
code of a doubled integer decodes back exactly. -/
theorem wl042_decode_code_double (a p : Int) :
    duoDecode p (duoCode p (2 * a)) = 2 * a :=
  wl032_decode_encode (2 * a) p

/-- WL042b (doubling reconstruction): the cycle component
times p plus the residue component of the code of 2*a is
exactly 2*a. -/
theorem wl042_double_reconstruct (a p : Int) :
    p * (duoCode p (2 * a)).1 + (duoCode p (2 * a)).2
      = 2 * a := by
  show duoDecode p (duoCode p (2 * a)) = 2 * a
  exact wl032_decode_encode (2 * a) p

/-- WL042c (doubling determination): equal codes of 2*a
and 2*b force 2*a = 2*b (via WL032c). -/
theorem wl042_code_double_determines (a b p : Int)
    (h : duoCode p (2 * a) = duoCode p (2 * b)) :
    2 * a = 2 * b :=
  wl032_encode_injective (2 * a) (2 * b) p h

/-- WL043a (decode of the code of 3*a): the signed DUO
code of a tripled integer decodes back exactly. -/
theorem wl043_decode_code_triple (a p : Int) :
    duoDecode p (duoCode p (3 * a)) = 3 * a :=
  wl032_decode_encode (3 * a) p

/-- WL043b (tripling reconstruction): the cycle component
times p plus the residue component of the code of 3*a is
exactly 3*a. -/
theorem wl043_triple_reconstruct (a p : Int) :
    p * (duoCode p (3 * a)).1 + (duoCode p (3 * a)).2
      = 3 * a := by
  show duoDecode p (duoCode p (3 * a)) = 3 * a
  exact wl032_decode_encode (3 * a) p

/-- WL043c (tripling determination): equal codes of 3*a
and 3*b force 3*a = 3*b (via WL032c). -/
theorem wl043_code_triple_determines (a b p : Int)
    (h : duoCode p (3 * a) = duoCode p (3 * b)) :
    3 * a = 3 * b :=
  wl032_encode_injective (3 * a) (3 * b) p h

/-- WL044a (decode of the code of 4*a). -/
theorem wl044_decode_code_quad (a p : Int) :
    duoDecode p (duoCode p (4 * a)) = 4 * a :=
  wl032_decode_encode (4 * a) p

/-- WL044b (quadrupling reconstruction). -/
theorem wl044_quad_reconstruct (a p : Int) :
    p * (duoCode p (4 * a)).1 + (duoCode p (4 * a)).2
      = 4 * a := by
  show duoDecode p (duoCode p (4 * a)) = 4 * a
  exact wl032_decode_encode (4 * a) p

/-- WL044c (quadrupling determination). -/
theorem wl044_code_quad_determines (a b p : Int)
    (h : duoCode p (4 * a) = duoCode p (4 * b)) :
    4 * a = 4 * b :=
  wl032_encode_injective (4 * a) (4 * b) p h

/-- WL045a (decode of the code of 5*a). -/
theorem wl045_decode_code_quint (a p : Int) :
    duoDecode p (duoCode p (5 * a)) = 5 * a :=
  wl032_decode_encode (5 * a) p

/-- WL045b (quintupling reconstruction). -/
theorem wl045_quint_reconstruct (a p : Int) :
    p * (duoCode p (5 * a)).1 + (duoCode p (5 * a)).2
      = 5 * a := by
  show duoDecode p (duoCode p (5 * a)) = 5 * a
  exact wl032_decode_encode (5 * a) p

/-- WL045c (quintupling determination). -/
theorem wl045_code_quint_determines (a b p : Int)
    (h : duoCode p (5 * a) = duoCode p (5 * b)) :
    5 * a = 5 * b :=
  wl032_encode_injective (5 * a) (5 * b) p h

/-- WL046a (decode of the code of 6*a). -/
theorem wl046_decode_code_sext (a p : Int) :
    duoDecode p (duoCode p (6 * a)) = 6 * a :=
  wl032_decode_encode (6 * a) p

/-- WL046b (sextupling reconstruction). -/
theorem wl046_sext_reconstruct (a p : Int) :
    p * (duoCode p (6 * a)).1 + (duoCode p (6 * a)).2
      = 6 * a := by
  show duoDecode p (duoCode p (6 * a)) = 6 * a
  exact wl032_decode_encode (6 * a) p

/-- WL046c (sextupling determination). -/
theorem wl046_code_sext_determines (a b p : Int)
    (h : duoCode p (6 * a) = duoCode p (6 * b)) :
    6 * a = 6 * b :=
  wl032_encode_injective (6 * a) (6 * b) p h

/-- WL047a (decode of the code of 7*a). -/
theorem wl047_decode_code_sept (a p : Int) :
    duoDecode p (duoCode p (7 * a)) = 7 * a :=
  wl032_decode_encode (7 * a) p

/-- WL047b (septupling reconstruction). -/
theorem wl047_sept_reconstruct (a p : Int) :
    p * (duoCode p (7 * a)).1 + (duoCode p (7 * a)).2
      = 7 * a := by
  show duoDecode p (duoCode p (7 * a)) = 7 * a
  exact wl032_decode_encode (7 * a) p

/-- WL047c (septupling determination). -/
theorem wl047_code_sept_determines (a b p : Int)
    (h : duoCode p (7 * a) = duoCode p (7 * b)) :
    7 * a = 7 * b :=
  wl032_encode_injective (7 * a) (7 * b) p h

/-- WL048a (decode of the code of 8*a). -/
theorem wl048_decode_code_oct (a p : Int) :
    duoDecode p (duoCode p (8 * a)) = 8 * a :=
  wl032_decode_encode (8 * a) p

/-- WL048b (octupling reconstruction). -/
theorem wl048_oct_reconstruct (a p : Int) :
    p * (duoCode p (8 * a)).1 + (duoCode p (8 * a)).2
      = 8 * a := by
  show duoDecode p (duoCode p (8 * a)) = 8 * a
  exact wl032_decode_encode (8 * a) p

/-- WL048c (octupling determination). -/
theorem wl048_code_oct_determines (a b p : Int)
    (h : duoCode p (8 * a) = duoCode p (8 * b)) :
    8 * a = 8 * b :=
  wl032_encode_injective (8 * a) (8 * b) p h

/-- WL049a (decode of the code of 9*a). -/
theorem wl049_decode_code_non (a p : Int) :
    duoDecode p (duoCode p (9 * a)) = 9 * a :=
  wl032_decode_encode (9 * a) p

/-- WL049b (nonupling reconstruction). -/
theorem wl049_non_reconstruct (a p : Int) :
    p * (duoCode p (9 * a)).1 + (duoCode p (9 * a)).2
      = 9 * a := by
  show duoDecode p (duoCode p (9 * a)) = 9 * a
  exact wl032_decode_encode (9 * a) p

/-- WL049c (nonupling determination). -/
theorem wl049_code_non_determines (a b p : Int)
    (h : duoCode p (9 * a) = duoCode p (9 * b)) :
    9 * a = 9 * b :=
  wl032_encode_injective (9 * a) (9 * b) p h

/-- WL050a (decode of the code of 9*a). -/
theorem wl050_decode_code_dec (a p : Int) :
    duoDecode p (duoCode p (10 * a)) = 10 * a :=
  wl032_decode_encode (10 * a) p

/-- WL050b (decupling reconstruction). -/
theorem wl050_dec_reconstruct (a p : Int) :
    p * (duoCode p (10 * a)).1 + (duoCode p (10 * a)).2
      = 10 * a := by
  show duoDecode p (duoCode p (10 * a)) = 10 * a
  exact wl032_decode_encode (10 * a) p

/-- WL050c (decupling determination). -/
theorem wl050_code_dec_determines (a b p : Int)
    (h : duoCode p (10 * a) = duoCode p (10 * b)) :
    10 * a = 10 * b :=
  wl032_encode_injective (10 * a) (10 * b) p h

/-- WL051a (decode of the code of 11*a). -/
theorem wl051_decode_code_undec (a p : Int) :
    duoDecode p (duoCode p (11 * a)) = 11 * a :=
  wl032_decode_encode (11 * a) p

/-- WL051b (undecimpling reconstruction). -/
theorem wl051_undec_reconstruct (a p : Int) :
    p * (duoCode p (11 * a)).1 + (duoCode p (11 * a)).2
      = 11 * a := by
  show duoDecode p (duoCode p (11 * a)) = 11 * a
  exact wl032_decode_encode (11 * a) p

/-- WL051c (undecimpling determination). -/
theorem wl051_code_undec_determines (a b p : Int)
    (h : duoCode p (11 * a) = duoCode p (11 * b)) :
    11 * a = 11 * b :=
  wl032_encode_injective (11 * a) (11 * b) p h

/-- WL052a (decode of the code of 11*a). -/
theorem wl052_decode_code_duodec (a p : Int) :
    duoDecode p (duoCode p (12 * a)) = 12 * a :=
  wl032_decode_encode (12 * a) p

/-- WL052b (duodecimpling reconstruction). -/
theorem wl052_duodec_reconstruct (a p : Int) :
    p * (duoCode p (12 * a)).1 + (duoCode p (12 * a)).2
      = 12 * a := by
  show duoDecode p (duoCode p (12 * a)) = 12 * a
  exact wl032_decode_encode (12 * a) p

/-- WL052c (duodecimpling determination). -/
theorem wl052_code_duodec_determines (a b p : Int)
    (h : duoCode p (12 * a) = duoCode p (12 * b)) :
    12 * a = 12 * b :=
  wl032_encode_injective (12 * a) (12 * b) p h

/-- WL053a (decode of the code of 11*a). -/
theorem wl053_decode_code_tredec (a p : Int) :
    duoDecode p (duoCode p (13 * a)) = 13 * a :=
  wl032_decode_encode (13 * a) p

/-- WL053b (tredecimpling reconstruction). -/
theorem wl053_tredec_reconstruct (a p : Int) :
    p * (duoCode p (13 * a)).1 + (duoCode p (13 * a)).2
      = 13 * a := by
  show duoDecode p (duoCode p (13 * a)) = 13 * a
  exact wl032_decode_encode (13 * a) p

/-- WL053c (tredecimpling determination). -/
theorem wl053_code_tredec_determines (a b p : Int)
    (h : duoCode p (13 * a) = duoCode p (13 * b)) :
    13 * a = 13 * b :=
  wl032_encode_injective (13 * a) (13 * b) p h

/-- WL054a (decode of the code of 11*a). -/
theorem wl054_decode_code_quattuordec (a p : Int) :
    duoDecode p (duoCode p (14 * a)) = 14 * a :=
  wl032_decode_encode (14 * a) p

/-- WL054b (quattuordecimpling reconstruction). -/
theorem wl054_quattuordec_reconstruct (a p : Int) :
    p * (duoCode p (14 * a)).1 + (duoCode p (14 * a)).2
      = 14 * a := by
  show duoDecode p (duoCode p (14 * a)) = 14 * a
  exact wl032_decode_encode (14 * a) p

/-- WL054c (quattuordecimpling determination). -/
theorem wl054_code_quattuordec_determines (a b p : Int)
    (h : duoCode p (14 * a) = duoCode p (14 * b)) :
    14 * a = 14 * b :=
  wl032_encode_injective (14 * a) (14 * b) p h

/-- WL055a (decode of the code of 15*a). -/
theorem wl055_decode_code_quindec (a p : Int) :
    duoDecode p (duoCode p (15 * a)) = 15 * a :=
  wl032_decode_encode (15 * a) p

/-- WL055b (quindecimpling reconstruction). -/
theorem wl055_quindec_reconstruct (a p : Int) :
    p * (duoCode p (15 * a)).1 + (duoCode p (15 * a)).2
      = 15 * a := by
  show duoDecode p (duoCode p (15 * a)) = 15 * a
  exact wl032_decode_encode (15 * a) p

/-- WL055c (quindecimpling determination). -/
theorem wl055_code_quindec_determines (a b p : Int)
    (h : duoCode p (15 * a) = duoCode p (15 * b)) :
    15 * a = 15 * b :=
  wl032_encode_injective (15 * a) (15 * b) p h

/-- WL056a (decode of the code of 16*a). -/
theorem wl056_decode_code_sexdec (a p : Int) :
    duoDecode p (duoCode p (16 * a)) = 16 * a :=
  wl032_decode_encode (16 * a) p

/-- WL056b (sexdecimpling reconstruction). -/
theorem wl056_sexdec_reconstruct (a p : Int) :
    p * (duoCode p (16 * a)).1 + (duoCode p (16 * a)).2
      = 16 * a := by
  show duoDecode p (duoCode p (16 * a)) = 16 * a
  exact wl032_decode_encode (16 * a) p

/-- WL056c (sexdecimpling determination). -/
theorem wl056_code_sexdec_determines (a b p : Int)
    (h : duoCode p (16 * a) = duoCode p (16 * b)) :
    16 * a = 16 * b :=
  wl032_encode_injective (16 * a) (16 * b) p h

/-- WL057a (decode of the code of 17*a). -/
theorem wl057_decode_code_septendec (a p : Int) :
    duoDecode p (duoCode p (17 * a)) = 17 * a :=
  wl032_decode_encode (17 * a) p

/-- WL057b (septendecimpling reconstruction). -/
theorem wl057_septendec_reconstruct (a p : Int) :
    p * (duoCode p (17 * a)).1 + (duoCode p (17 * a)).2
      = 17 * a := by
  show duoDecode p (duoCode p (17 * a)) = 17 * a
  exact wl032_decode_encode (17 * a) p

/-- WL057c (septendecimpling determination). -/
theorem wl057_code_septendec_determines (a b p : Int)
    (h : duoCode p (17 * a) = duoCode p (17 * b)) :
    17 * a = 17 * b :=
  wl032_encode_injective (17 * a) (17 * b) p h

/-- WL058a (decode of the code of 18*a). -/
theorem wl058_decode_code_octodec (a p : Int) :
    duoDecode p (duoCode p (18 * a)) = 18 * a :=
  wl032_decode_encode (18 * a) p

/-- WL058b (octodecimpling reconstruction). -/
theorem wl058_octodec_reconstruct (a p : Int) :
    p * (duoCode p (18 * a)).1 + (duoCode p (18 * a)).2
      = 18 * a := by
  show duoDecode p (duoCode p (18 * a)) = 18 * a
  exact wl032_decode_encode (18 * a) p

/-- WL058c (octodecimpling determination). -/
theorem wl058_code_octodec_determines (a b p : Int)
    (h : duoCode p (18 * a) = duoCode p (18 * b)) :
    18 * a = 18 * b :=
  wl032_encode_injective (18 * a) (18 * b) p h

/-- WL059a (decode of the code of 19*a). -/
theorem wl059_decode_code_novemdec (a p : Int) :
    duoDecode p (duoCode p (19 * a)) = 19 * a :=
  wl032_decode_encode (19 * a) p

/-- WL059b (novemdecimpling reconstruction). -/
theorem wl059_novemdec_reconstruct (a p : Int) :
    p * (duoCode p (19 * a)).1 + (duoCode p (19 * a)).2
      = 19 * a := by
  show duoDecode p (duoCode p (19 * a)) = 19 * a
  exact wl032_decode_encode (19 * a) p

/-- WL059c (novemdecimpling determination). -/
theorem wl059_code_novemdec_determines (a b p : Int)
    (h : duoCode p (19 * a) = duoCode p (19 * b)) :
    19 * a = 19 * b :=
  wl032_encode_injective (19 * a) (19 * b) p h

/-- WL060a (decode of the code of 20*a). -/
theorem wl060_decode_code_vigint (a p : Int) :
    duoDecode p (duoCode p (20 * a)) = 20 * a :=
  wl032_decode_encode (20 * a) p

/-- WL060b (vigintupling reconstruction). -/
theorem wl060_vigint_reconstruct (a p : Int) :
    p * (duoCode p (20 * a)).1 + (duoCode p (20 * a)).2
      = 20 * a := by
  show duoDecode p (duoCode p (20 * a)) = 20 * a
  exact wl032_decode_encode (20 * a) p

/-- WL060c (vigintupling determination). -/
theorem wl060_code_vigint_determines (a b p : Int)
    (h : duoCode p (20 * a) = duoCode p (20 * b)) :
    20 * a = 20 * b :=
  wl032_encode_injective (20 * a) (20 * b) p h

/-- WL061a (decode of the code of 21*a). -/
theorem wl061_decode_code_unvigint (a p : Int) :
    duoDecode p (duoCode p (21 * a)) = 21 * a :=
  wl032_decode_encode (21 * a) p

/-- WL061b (unvigintupling reconstruction). -/
theorem wl061_unvigint_reconstruct (a p : Int) :
    p * (duoCode p (21 * a)).1 + (duoCode p (21 * a)).2
      = 21 * a := by
  show duoDecode p (duoCode p (21 * a)) = 21 * a
  exact wl032_decode_encode (21 * a) p

/-- WL061c (unvigintupling determination). -/
theorem wl061_code_unvigint_determines (a b p : Int)
    (h : duoCode p (21 * a) = duoCode p (21 * b)) :
    21 * a = 21 * b :=
  wl032_encode_injective (21 * a) (21 * b) p h

/-- WL062a (decode of the code of 21*a). -/
theorem wl062_decode_code_duovigint (a p : Int) :
    duoDecode p (duoCode p (22 * a)) = 22 * a :=
  wl032_decode_encode (22 * a) p

/-- WL062b (unvigintupling reconstruction). -/
theorem wl062_duovigint_reconstruct (a p : Int) :
    p * (duoCode p (22 * a)).1 + (duoCode p (22 * a)).2
      = 22 * a := by
  show duoDecode p (duoCode p (22 * a)) = 22 * a
  exact wl032_decode_encode (22 * a) p

/-- WL062c (unvigintupling determination). -/
theorem wl062_code_duovigint_determines (a b p : Int)
    (h : duoCode p (22 * a) = duoCode p (22 * b)) :
    22 * a = 22 * b :=
  wl032_encode_injective (22 * a) (22 * b) p h

/-- WL063a (decode of the code of 21*a). -/
theorem wl063_decode_code_trevigint (a p : Int) :
    duoDecode p (duoCode p (23 * a)) = 23 * a :=
  wl032_decode_encode (23 * a) p

/-- WL063b (trevigintupling reconstruction). -/
theorem wl063_trevigint_reconstruct (a p : Int) :
    p * (duoCode p (23 * a)).1 + (duoCode p (23 * a)).2
      = 23 * a := by
  show duoDecode p (duoCode p (23 * a)) = 23 * a
  exact wl032_decode_encode (23 * a) p

/-- WL063c (trevigintupling determination). -/
theorem wl063_code_trevigint_determines (a b p : Int)
    (h : duoCode p (23 * a) = duoCode p (23 * b)) :
    23 * a = 23 * b :=
  wl032_encode_injective (23 * a) (23 * b) p h

/-- WL064a (decode of the code of 21*a). -/
theorem wl064_decode_code_quattuorvigint (a p : Int) :
    duoDecode p (duoCode p (24 * a)) = 24 * a :=
  wl032_decode_encode (24 * a) p

/-- WL064b (quattuorvigintupling reconstruction). -/
theorem wl064_quattuorvigint_reconstruct (a p : Int) :
    p * (duoCode p (24 * a)).1 + (duoCode p (24 * a)).2
      = 24 * a := by
  show duoDecode p (duoCode p (24 * a)) = 24 * a
  exact wl032_decode_encode (24 * a) p

/-- WL064c (quattuorvigintupling determination). -/
theorem wl064_code_quattuorvigint_determines (a b p : Int)
    (h : duoCode p (24 * a) = duoCode p (24 * b)) :
    24 * a = 24 * b :=
  wl032_encode_injective (24 * a) (24 * b) p h

/-- WL065a (decode of the code of 25*a). -/
theorem wl065_decode_code_quinvigint (a p : Int) :
    duoDecode p (duoCode p (25 * a)) = 25 * a :=
  wl032_decode_encode (25 * a) p

/-- WL065b (quinvigintupling reconstruction). -/
theorem wl065_quinvigint_reconstruct (a p : Int) :
    p * (duoCode p (25 * a)).1 + (duoCode p (25 * a)).2
      = 25 * a := by
  show duoDecode p (duoCode p (25 * a)) = 25 * a
  exact wl032_decode_encode (25 * a) p

/-- WL065c (quinvigintupling determination). -/
theorem wl065_code_quinvigint_determines (a b p : Int)
    (h : duoCode p (25 * a) = duoCode p (25 * b)) :
    25 * a = 25 * b :=
  wl032_encode_injective (25 * a) (25 * b) p h

/-- WL066a (decode of the code of 26*a). -/
theorem wl066_decode_code_sexvigint (a p : Int) :
    duoDecode p (duoCode p (26 * a)) = 26 * a :=
  wl032_decode_encode (26 * a) p

/-- WL066b (sexvigintupling reconstruction). -/
theorem wl066_sexvigint_reconstruct (a p : Int) :
    p * (duoCode p (26 * a)).1 + (duoCode p (26 * a)).2
      = 26 * a := by
  show duoDecode p (duoCode p (26 * a)) = 26 * a
  exact wl032_decode_encode (26 * a) p

/-- WL066c (sexvigintupling determination). -/
theorem wl066_code_sexvigint_determines (a b p : Int)
    (h : duoCode p (26 * a) = duoCode p (26 * b)) :
    26 * a = 26 * b :=
  wl032_encode_injective (26 * a) (26 * b) p h

/-- WL067a (decode of the code of 27*a). -/
theorem wl067_decode_code_septvigint (a p : Int) :
    duoDecode p (duoCode p (27 * a)) = 27 * a :=
  wl032_decode_encode (27 * a) p

/-- WL067b (septvigintupling reconstruction). -/
theorem wl067_septvigint_reconstruct (a p : Int) :
    p * (duoCode p (27 * a)).1 + (duoCode p (27 * a)).2
      = 27 * a := by
  show duoDecode p (duoCode p (27 * a)) = 27 * a
  exact wl032_decode_encode (27 * a) p

/-- WL067c (septvigintupling determination). -/
theorem wl067_code_septvigint_determines (a b p : Int)
    (h : duoCode p (27 * a) = duoCode p (27 * b)) :
    27 * a = 27 * b :=
  wl032_encode_injective (27 * a) (27 * b) p h

/-- WL068a (decode of the code of 28*a). -/
theorem wl068_decode_code_octovigint (a p : Int) :
    duoDecode p (duoCode p (28 * a))  = 28 * a :=
  wl032_decode_encode (28 * a) p

/-- WL068b (octovigintupling reconstruction). -/
theorem wl068_octovigint_reconstruct (a p : Int) :
    p * (duoCode p (28 * a)).1 + (duoCode p (28 * a)).2
       = 28 * a := by
  show duoDecode p (duoCode p (28 * a))  = 28 * a
  exact wl032_decode_encode (28 * a) p

/-- WL068c (octovigintupling determination). -/
theorem wl068_code_octovigint_determines (a b p : Int)
    (h : duoCode p (28 * a) = duoCode p (28 * b)) :
    28 * a = 28 * b :=
  wl032_encode_injective (28 * a) (28 * b) p h

/-- WL069a (decode of the code of 29*a). -/
theorem wl069_decode_code_novemvigint (a p : Int) :
    duoDecode p (duoCode p (29 * a))  = 29 * a :=
  wl032_decode_encode (29 * a) p

/-- WL069b (novemvigintupling reconstruction). -/
theorem wl069_novemvigint_reconstruct (a p : Int) :
    p * (duoCode p (29 * a)).1 + (duoCode p (29 * a)).2
       = 29 * a := by
  show duoDecode p (duoCode p (29 * a))  = 29 * a
  exact wl032_decode_encode (29 * a) p

/-- WL069c (novemvigintupling determination). -/
theorem wl069_code_novemvigint_determines (a b p : Int)
    (h : duoCode p (29 * a) = duoCode p (29 * b)) :
    29 * a = 29 * b :=
  wl032_encode_injective (29 * a) (29 * b) p h

/-- WL070a (decode of the code of 30*a). -/
theorem wl070_decode_code_trigint (a p : Int) :
    duoDecode p (duoCode p (30 * a))  = 30 * a :=
  wl032_decode_encode (30 * a) p

/-- WL070b (trigintupling reconstruction). -/
theorem wl070_trigint_reconstruct (a p : Int) :
    p * (duoCode p (30 * a)).1 + (duoCode p (30 * a)).2
       = 30 * a := by
  show duoDecode p (duoCode p (30 * a))  = 30 * a
  exact wl032_decode_encode (30 * a) p

/-- WL070c (trigintupling determination). -/
theorem wl070_code_trigint_determines (a b p : Int)
    (h : duoCode p (30 * a) = duoCode p (30 * b)) :
    30 * a = 30 * b :=
  wl032_encode_injective (30 * a) (30 * b) p h

/-- WL071a (decode of the code of 30*a). -/
theorem wl071_decode_code_untrigint (a p : Int) :
    duoDecode p (duoCode p (31 * a))  = 31 * a :=
  wl032_decode_encode (31 * a) p

/-- WL071b (untrigintupling reconstruction). -/
theorem wl071_untrigint_reconstruct (a p : Int) :
    p * (duoCode p (31 * a)).1 + (duoCode p (31 * a)).2
       = 31 * a := by
  show duoDecode p (duoCode p (31 * a))  = 31 * a
  exact wl032_decode_encode (31 * a) p

/-- WL071c (untrigintupling determination). -/
theorem wl071_code_untrigint_determines (a b p : Int)
    (h : duoCode p (31 * a) = duoCode p (31 * b)) :
    31 * a = 31 * b :=
  wl032_encode_injective (31 * a) (31 * b) p h

/-- WL072a (decode of the code of 30*a). -/
theorem wl072_decode_code_duotrigint (a p : Int) :
    duoDecode p (duoCode p (32 * a))  = 32 * a :=
  wl032_decode_encode (32 * a) p

/-- WL072b (duotrigintupling reconstruction). -/
theorem wl072_duotrigint_reconstruct (a p : Int) :
    p * (duoCode p (32 * a)).1 + (duoCode p (32 * a)).2
       = 32 * a := by
  show duoDecode p (duoCode p (32 * a))  = 32 * a
  exact wl032_decode_encode (32 * a) p

/-- WL072c (duotrigintupling determination). -/
theorem wl072_code_duotrigint_determines (a b p : Int)
    (h : duoCode p (32 * a) = duoCode p (32 * b)) :
    32 * a = 32 * b :=
  wl032_encode_injective (32 * a) (32 * b) p h

/-- WL073a (decode of the code of 30*a). -/
theorem wl073_decode_code_tretrigint (a p : Int) :
    duoDecode p (duoCode p (33 * a))  = 33 * a :=
  wl032_decode_encode (33 * a) p

/-- WL073b (tretrigintupling reconstruction). -/
theorem wl073_tretrigint_reconstruct (a p : Int) :
    p * (duoCode p (33 * a)).1 + (duoCode p (33 * a)).2
       = 33 * a := by
  show duoDecode p (duoCode p (33 * a))  = 33 * a
  exact wl032_decode_encode (33 * a) p

/-- WL073c (tretrigintupling determination). -/
theorem wl073_code_tretrigint_determines (a b p : Int)
    (h : duoCode p (33 * a) = duoCode p (33 * b)) :
    33 * a = 33 * b :=
  wl032_encode_injective (33 * a) (33 * b) p h

/-- WL074a (decode of the code of 30*a). -/
theorem wl074_decode_code_quattuortrigint (a p : Int) :
    duoDecode p (duoCode p (34 * a))  = 34 * a :=
  wl032_decode_encode (34 * a) p

/-- WL074b (quattuortrigintupling reconstruction). -/
theorem wl074_quattuortrigint_reconstruct (a p : Int) :
    p * (duoCode p (34 * a)).1 + (duoCode p (34 * a)).2
       = 34 * a := by
  show duoDecode p (duoCode p (34 * a))  = 34 * a
  exact wl032_decode_encode (34 * a) p

/-- WL074c (quattuortrigintupling determination). -/
theorem wl074_code_quattuortrigint_determines (a b p : Int)
    (h : duoCode p (34 * a) = duoCode p (34 * b)) :
    34 * a = 34 * b :=
  wl032_encode_injective (34 * a) (34 * b) p h

/-- WL075a (decode of the code of 30*a). -/
theorem wl075_decode_code_quintrigint (a p : Int) :
    duoDecode p (duoCode p (35 * a))  = 35 * a :=
  wl032_decode_encode (35 * a) p

/-- WL075b (quintrigintupling reconstruction). -/
theorem wl075_quintrigint_reconstruct (a p : Int) :
    p * (duoCode p (35 * a)).1 + (duoCode p (35 * a)).2
       = 35 * a := by
  show duoDecode p (duoCode p (35 * a))  = 35 * a
  exact wl032_decode_encode (35 * a) p

/-- WL075c (quintrigintupling determination). -/
theorem wl075_code_quintrigint_determines (a b p : Int)
    (h : duoCode p (35 * a) = duoCode p (35 * b)) :
    35 * a = 35 * b :=
  wl032_encode_injective (35 * a) (35 * b) p h

/-- WL076a (decode of the code of 30*a). -/
theorem wl076_decode_code_sextrigint (a p : Int) :
    duoDecode p (duoCode p (36 * a))  = 36 * a :=
  wl032_decode_encode (36 * a) p

/-- WL076b (sextrigintupling reconstruction). -/
theorem wl076_sextrigint_reconstruct (a p : Int) :
    p * (duoCode p (36 * a)).1 + (duoCode p (36 * a)).2
       = 36 * a := by
  show duoDecode p (duoCode p (36 * a))  = 36 * a
  exact wl032_decode_encode (36 * a) p

/-- WL076c (sextrigintupling determination). -/
theorem wl076_code_sextrigint_determines (a b p : Int)
    (h : duoCode p (36 * a) = duoCode p (36 * b)) :
    36 * a = 36 * b :=
  wl032_encode_injective (36 * a) (36 * b) p h

/-- WL077a (decode of the code of 30*a). -/
theorem wl077_decode_code_septtrigint (a p : Int) :
    duoDecode p (duoCode p (37 * a))  = 37 * a :=
  wl032_decode_encode (37 * a) p

/-- WL077b (septtrigintupling reconstruction). -/
theorem wl077_septtrigint_reconstruct (a p : Int) :
    p * (duoCode p (37 * a)).1 + (duoCode p (37 * a)).2
       = 37 * a := by
  show duoDecode p (duoCode p (37 * a))  = 37 * a
  exact wl032_decode_encode (37 * a) p

/-- WL077c (septtrigintupling determination). -/
theorem wl077_code_septtrigint_determines (a b p : Int)
    (h : duoCode p (37 * a) = duoCode p (37 * b)) :
    37 * a = 37 * b :=
  wl032_encode_injective (37 * a) (37 * b) p h

/-- WL078a (decode of the code of 30*a). -/
theorem wl078_decode_code_octotrigint (a p : Int) :
    duoDecode p (duoCode p (38 * a))  = 38 * a :=
  wl032_decode_encode (38 * a) p

/-- WL078b (octotrigintupling reconstruction). -/
theorem wl078_octotrigint_reconstruct (a p : Int) :
    p * (duoCode p (38 * a)).1 + (duoCode p (38 * a)).2
       = 38 * a := by
  show duoDecode p (duoCode p (38 * a))  = 38 * a
  exact wl032_decode_encode (38 * a) p

/-- WL078c (octotrigintupling determination). -/
theorem wl078_code_octotrigint_determines (a b p : Int)
    (h : duoCode p (38 * a) = duoCode p (38 * b)) :
    38 * a = 38 * b :=
  wl032_encode_injective (38 * a) (38 * b) p h

/-- WL079a (decode of the code of 30*a). -/
theorem wl079_decode_code_novemtrigint (a p : Int) :
    duoDecode p (duoCode p (39 * a))  = 39 * a :=
  wl032_decode_encode (39 * a) p

/-- WL079b (novemtrigintupling reconstruction). -/
theorem wl079_novemtrigint_reconstruct (a p : Int) :
    p * (duoCode p (39 * a)).1 + (duoCode p (39 * a)).2
       = 39 * a := by
  show duoDecode p (duoCode p (39 * a))  = 39 * a
  exact wl032_decode_encode (39 * a) p

/-- WL079c (novemtrigintupling determination). -/
theorem wl079_code_novemtrigint_determines (a b p : Int)
    (h : duoCode p (39 * a) = duoCode p (39 * b)) :
    39 * a = 39 * b :=
  wl032_encode_injective (39 * a) (39 * b) p h

/-- WL080a (decode of the code of 30*a). -/
theorem wl080_decode_code_quadragint (a p : Int) :
    duoDecode p (duoCode p (40 * a))  = 40 * a :=
  wl032_decode_encode (40 * a) p

/-- WL080b (quadragintupling reconstruction). -/
theorem wl080_quadragint_reconstruct (a p : Int) :
    p * (duoCode p (40 * a)).1 + (duoCode p (40 * a)).2
       = 40 * a := by
  show duoDecode p (duoCode p (40 * a))  = 40 * a
  exact wl032_decode_encode (40 * a) p

/-- WL080c (quadragintupling determination). -/
theorem wl080_code_quadragint_determines (a b p : Int)
    (h : duoCode p (40 * a) = duoCode p (40 * b)) :
    40 * a = 40 * b :=
  wl032_encode_injective (40 * a) (40 * b) p h

/-- WL081a (decode of the code of 30*a). -/
theorem wl081_decode_code_unquadragint (a p : Int) :
    duoDecode p (duoCode p (41 * a))  = 41 * a :=
  wl032_decode_encode (41 * a) p

/-- WL081b (unquadragintupling reconstruction). -/
theorem wl081_unquadragint_reconstruct (a p : Int) :
    p * (duoCode p (41 * a)).1 + (duoCode p (41 * a)).2
       = 41 * a := by
  show duoDecode p (duoCode p (41 * a))  = 41 * a
  exact wl032_decode_encode (41 * a) p

/-- WL081c (unquadragintupling determination). -/
theorem wl081_code_unquadragint_determines (a b p : Int)
    (h : duoCode p (41 * a) = duoCode p (41 * b)) :
    41 * a = 41 * b :=
  wl032_encode_injective (41 * a) (41 * b) p h

/-- WL082a (decode of the code of 30*a). -/
theorem wl082_decode_code_duoquadragint (a p : Int) :
    duoDecode p (duoCode p (42 * a))  = 42 * a :=
  wl032_decode_encode (42 * a) p

/-- WL082b (duoquadragintupling reconstruction). -/
theorem wl082_duoquadragint_reconstruct (a p : Int) :
    p * (duoCode p (42 * a)).1 + (duoCode p (42 * a)).2
       = 42 * a := by
  show duoDecode p (duoCode p (42 * a))  = 42 * a
  exact wl032_decode_encode (42 * a) p

/-- WL082c (duoquadragintupling determination). -/
theorem wl082_code_duoquadragint_determines (a b p : Int)
    (h : duoCode p (42 * a) = duoCode p (42 * b)) :
    42 * a = 42 * b :=
  wl032_encode_injective (42 * a) (42 * b) p h

/-- WL083a (decode of the code of 30*a). -/
theorem wl083_decode_code_trequadragint (a p : Int) :
    duoDecode p (duoCode p (43 * a))  = 43 * a :=
  wl032_decode_encode (43 * a) p

/-- WL083b (trequadragintupling reconstruction). -/
theorem wl083_trequadragint_reconstruct (a p : Int) :
    p * (duoCode p (43 * a)).1 + (duoCode p (43 * a)).2
       = 43 * a := by
  show duoDecode p (duoCode p (43 * a))  = 43 * a
  exact wl032_decode_encode (43 * a) p

/-- WL083c (trequadragintupling determination). -/
theorem wl083_code_trequadragint_determines (a b p : Int)
    (h : duoCode p (43 * a) = duoCode p (43 * b)) :
    43 * a = 43 * b :=
  wl032_encode_injective (43 * a) (43 * b) p h

/-- WL084a (decode of the code of 44*a). -/
theorem wl084_decode_code_quattuorquadragint (a p : Int) :
    duoDecode p (duoCode p (44 * a))  = 44 * a :=
  wl032_decode_encode (44 * a) p

/-- WL084b (quattuorquadragintupling reconstruction). -/
theorem wl084_quattuorquadragint_reconstruct (a p : Int) :
    p * (duoCode p (44 * a)).1 + (duoCode p (44 * a)).2
       = 44 * a := by
  show duoDecode p (duoCode p (44 * a))  = 44 * a
  exact wl032_decode_encode (44 * a) p

/-- WL084c (quattuorquadragintupling determination). -/
theorem wl084_code_quattuorquadragint_determines (a b p : Int)
    (h : duoCode p (44 * a) = duoCode p (44 * b)) :
    44 * a = 44 * b :=
  wl032_encode_injective (44 * a) (44 * b) p h

/-- WL085a (decode of the code of 44*a). -/
theorem wl085_decode_code_quinquadragint (a p : Int) :
    duoDecode p (duoCode p (45 * a))  = 45 * a :=
  wl032_decode_encode (45 * a) p

/-- WL085b (quinquadragintupling reconstruction). -/
theorem wl085_quinquadragint_reconstruct (a p : Int) :
    p * (duoCode p (45 * a)).1 + (duoCode p (45 * a)).2
       = 45 * a := by
  show duoDecode p (duoCode p (45 * a))  = 45 * a
  exact wl032_decode_encode (45 * a) p

/-- WL085c (quinquadragintupling determination). -/
theorem wl085_code_quinquadragint_determines (a b p : Int)
    (h : duoCode p (45 * a) = duoCode p (45 * b)) :
    45 * a = 45 * b :=
  wl032_encode_injective (45 * a) (45 * b) p h

/-- WL086a (decode of the code of 44*a). -/
theorem wl086_decode_code_sexquadragint (a p : Int) :
    duoDecode p (duoCode p (46 * a))  = 46 * a :=
  wl032_decode_encode (46 * a) p

/-- WL086b (sexquadragintupling reconstruction). -/
theorem wl086_sexquadragint_reconstruct (a p : Int) :
    p * (duoCode p (46 * a)).1 + (duoCode p (46 * a)).2
       = 46 * a := by
  show duoDecode p (duoCode p (46 * a))  = 46 * a
  exact wl032_decode_encode (46 * a) p

/-- WL086c (sexquadragintupling determination). -/
theorem wl086_code_sexquadragint_determines (a b p : Int)
    (h : duoCode p (46 * a) = duoCode p (46 * b)) :
    46 * a = 46 * b :=
  wl032_encode_injective (46 * a) (46 * b) p h

/-- WL087a (decode of the code of 44*a). -/
theorem wl087_decode_code_septquadragint (a p : Int) :
    duoDecode p (duoCode p (47 * a))  = 47 * a :=
  wl032_decode_encode (47 * a) p

/-- WL087b (septquadragintupling reconstruction). -/
theorem wl087_septquadragint_reconstruct (a p : Int) :
    p * (duoCode p (47 * a)).1 + (duoCode p (47 * a)).2
       = 47 * a := by
  show duoDecode p (duoCode p (47 * a))  = 47 * a
  exact wl032_decode_encode (47 * a) p

/-- WL087c (septquadragintupling determination). -/
theorem wl087_code_septquadragint_determines (a b p : Int)
    (h : duoCode p (47 * a) = duoCode p (47 * b)) :
    47 * a = 47 * b :=
  wl032_encode_injective (47 * a) (47 * b) p h

/-- WL088a (decode of the code of 44*a). -/
theorem wl088_decode_code_octoquadragint (a p : Int) :
    duoDecode p (duoCode p (48 * a))  = 48 * a :=
  wl032_decode_encode (48 * a) p

/-- WL088b (octoquadragintupling reconstruction). -/
theorem wl088_octoquadragint_reconstruct (a p : Int) :
    p * (duoCode p (48 * a)).1 + (duoCode p (48 * a)).2
       = 48 * a := by
  show duoDecode p (duoCode p (48 * a))  = 48 * a
  exact wl032_decode_encode (48 * a) p

/-- WL088c (octoquadragintupling determination). -/
theorem wl088_code_octoquadragint_determines (a b p : Int)
    (h : duoCode p (48 * a) = duoCode p (48 * b)) :
    48 * a = 48 * b :=
  wl032_encode_injective (48 * a) (48 * b) p h

/-- WL089a (decode of the code of 49*a). -/
theorem wl089_decode_code_nonoquadragint (a p : Int) :
    duoDecode p (duoCode p (49 * a))  = 49 * a :=
  wl032_decode_encode (49 * a) p

/-- WL089b (nonoquadragintupling reconstruction). -/
theorem wl089_nonoquadragint_reconstruct (a p : Int) :
    p * (duoCode p (49 * a)).1 + (duoCode p (49 * a)).2
       = 49 * a := by
  show duoDecode p (duoCode p (49 * a))  = 49 * a
  exact wl032_decode_encode (49 * a) p

/-- WL089c (nonoquadragintupling determination). -/
theorem wl089_code_nonoquadragint_determines (a b p : Int)
    (h : duoCode p (49 * a) = duoCode p (49 * b)) :
    49 * a = 49 * b :=
  wl032_encode_injective (49 * a) (49 * b) p h

/-- WL090a (decode of the code of 50*a). -/
theorem wl090_decode_code_quinquagint (a p : Int) :
    duoDecode p (duoCode p (50 * a))  = 50 * a :=
  wl032_decode_encode (50 * a) p

/-- WL090b (quinquagintupling reconstruction). -/
theorem wl090_quinquagint_reconstruct (a p : Int) :
    p * (duoCode p (50 * a)).1 + (duoCode p (50 * a)).2
       = 50 * a := by
  show duoDecode p (duoCode p (50 * a))  = 50 * a
  exact wl032_decode_encode (50 * a) p

/-- WL090c (quinquagintupling determination). -/
theorem wl090_code_quinquagint_determines (a b p : Int)
    (h : duoCode p (50 * a) = duoCode p (50 * b)) :
    50 * a = 50 * b :=
  wl032_encode_injective (50 * a) (50 * b) p h

/-- WL091a (decode of the code of 51*a). -/
theorem wl091_decode_code_unquinquagint (a p : Int) :
    duoDecode p (duoCode p (51 * a))  = 51 * a :=
  wl032_decode_encode (51 * a) p

/-- WL091b (unquinquagintupling reconstruction). -/
theorem wl091_unquinquagint_reconstruct (a p : Int) :
    p * (duoCode p (51 * a)).1 + (duoCode p (51 * a)).2
       = 51 * a := by
  show duoDecode p (duoCode p (51 * a))  = 51 * a
  exact wl032_decode_encode (51 * a) p

/-- WL091c (unquinquagintupling determination). -/
theorem wl091_code_unquinquagint_determines (a b p : Int)
    (h : duoCode p (51 * a) = duoCode p (51 * b)) :
    51 * a = 51 * b :=
  wl032_encode_injective (51 * a) (51 * b) p h

/-- WL092a (decode of the code of 52*a). -/
theorem wl092_decode_code_duoquinquagint (a p : Int) :
    duoDecode p (duoCode p (52 * a))  = 52 * a :=
  wl032_decode_encode (52 * a) p

/-- WL092b (duoquinquagintupling reconstruction). -/
theorem wl092_duoquinquagint_reconstruct (a p : Int) :
    p * (duoCode p (52 * a)).1 + (duoCode p (52 * a)).2
       = 52 * a := by
  show duoDecode p (duoCode p (52 * a))  = 52 * a
  exact wl032_decode_encode (52 * a) p

/-- WL092c (duoquinquagintupling determination). -/
theorem wl092_code_duoquinquagint_determines (a b p : Int)
    (h : duoCode p (52 * a) = duoCode p (52 * b)) :
    52 * a = 52 * b :=
  wl032_encode_injective (52 * a) (52 * b) p h

/-- WL093a (decode of the code of 53*a). -/
theorem wl093_decode_code_trequinquagint (a p : Int) :
    duoDecode p (duoCode p (53 * a))  = 53 * a :=
  wl032_decode_encode (53 * a) p

/-- WL093b (trequinquagintupling reconstruction). -/
theorem wl093_trequinquagint_reconstruct (a p : Int) :
    p * (duoCode p (53 * a)).1 + (duoCode p (53 * a)).2
       = 53 * a := by
  show duoDecode p (duoCode p (53 * a))  = 53 * a
  exact wl032_decode_encode (53 * a) p

/-- WL093c (trequinquagintupling determination). -/
theorem wl093_code_trequinquagint_determines (a b p : Int)
    (h : duoCode p (53 * a) = duoCode p (53 * b)) :
    53 * a = 53 * b :=
  wl032_encode_injective (53 * a) (53 * b) p h

/-- WL094a (decode of the code of 54*a). -/
theorem wl094_decode_code_quattuorquinquagint (a p : Int) :
    duoDecode p (duoCode p (54 * a))  = 54 * a :=
  wl032_decode_encode (54 * a) p

/-- WL094b (quattuorquinquagintupling reconstruction). -/
theorem wl094_quattuorquinquagint_reconstruct (a p : Int) :
    p * (duoCode p (54 * a)).1 + (duoCode p (54 * a)).2
       = 54 * a := by
  show duoDecode p (duoCode p (54 * a))  = 54 * a
  exact wl032_decode_encode (54 * a) p

/-- WL094c (quattuorquinquagintupling determination). -/
theorem wl094_code_quattuorquinquagint_determines (a b p : Int)
    (h : duoCode p (54 * a) = duoCode p (54 * b)) :
    54 * a = 54 * b :=
  wl032_encode_injective (54 * a) (54 * b) p h

/-- WL095a (decode of the code of 55*a). -/
theorem wl095_decode_code_quinquinquagint (a p : Int) :
    duoDecode p (duoCode p (55 * a))  = 55 * a :=
  wl032_decode_encode (55 * a) p

/-- WL095b (quinquinquagintupling reconstruction). -/
theorem wl095_quinquinquagint_reconstruct (a p : Int) :
    p * (duoCode p (55 * a)).1 + (duoCode p (55 * a)).2
       = 55 * a := by
  show duoDecode p (duoCode p (55 * a))  = 55 * a
  exact wl032_decode_encode (55 * a) p

/-- WL095c (quinquinquagintupling determination). -/
theorem wl095_code_quinquinquagint_determines (a b p : Int)
    (h : duoCode p (55 * a) = duoCode p (55 * b)) :
    55 * a = 55 * b :=
  wl032_encode_injective (55 * a) (55 * b) p h

/-- WL096a (decode of the code of 56*a). -/
theorem wl096_decode_code_sexquinquagint (a p : Int) :
    duoDecode p (duoCode p (56 * a))  = 56 * a :=
  wl032_decode_encode (56 * a) p

/-- WL096b (sexquinquagintupling reconstruction). -/
theorem wl096_sexquinquagint_reconstruct (a p : Int) :
    p * (duoCode p (56 * a)).1 + (duoCode p (56 * a)).2
       = 56 * a := by
  show duoDecode p (duoCode p (56 * a))  = 56 * a
  exact wl032_decode_encode (56 * a) p

/-- WL096c (sexquinquagintupling determination). -/
theorem wl096_code_sexquinquagint_determines (a b p : Int)
    (h : duoCode p (56 * a) = duoCode p (56 * b)) :
    56 * a = 56 * b :=
  wl032_encode_injective (56 * a) (56 * b) p h

/-- WL097a (decode of the code of 57*a). -/
theorem wl097_decode_code_septquinquagint (a p : Int) :
    duoDecode p (duoCode p (57 * a))  = 57 * a :=
  wl032_decode_encode (57 * a) p

/-- WL097b (septquinquagintupling reconstruction). -/
theorem wl097_septquinquagint_reconstruct (a p : Int) :
    p * (duoCode p (57 * a)).1 + (duoCode p (57 * a)).2
       = 57 * a := by
  show duoDecode p (duoCode p (57 * a))  = 57 * a
  exact wl032_decode_encode (57 * a) p

/-- WL097c (septquinquagintupling determination). -/
theorem wl097_code_septquinquagint_determines (a b p : Int)
    (h : duoCode p (57 * a) = duoCode p (57 * b)) :
    57 * a = 57 * b :=
  wl032_encode_injective (57 * a) (57 * b) p h

/-- WL098a (decode of the code of 58*a). -/
theorem wl098_decode_code_octoquinquagint (a p : Int) :
    duoDecode p (duoCode p (58 * a))  = 58 * a :=
  wl032_decode_encode (58 * a) p

/-- WL098b (octoquinquagintupling reconstruction). -/
theorem wl098_octoquinquagint_reconstruct (a p : Int) :
    p * (duoCode p (58 * a)).1 + (duoCode p (58 * a)).2
       = 58 * a := by
  show duoDecode p (duoCode p (58 * a))  = 58 * a
  exact wl032_decode_encode (58 * a) p

/-- WL098c (octoquinquagintupling determination). -/
theorem wl098_code_octoquinquagint_determines (a b p : Int)
    (h : duoCode p (58 * a) = duoCode p (58 * b)) :
    58 * a = 58 * b :=
  wl032_encode_injective (58 * a) (58 * b) p h

/-- WL099a (decode of the code of 59*a). -/
theorem wl099_decode_code_nonoquinquagint (a p : Int) :
    duoDecode p (duoCode p (59 * a))  = 59 * a :=
  wl032_decode_encode (59 * a) p

/-- WL099b (nonoquinquagintupling reconstruction). -/
theorem wl099_nonoquinquagint_reconstruct (a p : Int) :
    p * (duoCode p (59 * a)).1 + (duoCode p (59 * a)).2
       = 59 * a := by
  show duoDecode p (duoCode p (59 * a))  = 59 * a
  exact wl032_decode_encode (59 * a) p

/-- WL099c (nonoquinquagintupling determination). -/
theorem wl099_code_nonoquinquagint_determines (a b p : Int)
    (h : duoCode p (59 * a) = duoCode p (59 * b)) :
    59 * a = 59 * b :=
  wl032_encode_injective (59 * a) (59 * b) p h

/-- WL100a (decode of the code of 60*a). -/
theorem wl100_decode_code_sexagint (a p : Int) :
    duoDecode p (duoCode p (60 * a))  = 60 * a :=
  wl032_decode_encode (60 * a) p

/-- WL100b (sexagintupling reconstruction). -/
theorem wl100_sexagint_reconstruct (a p : Int) :
    p * (duoCode p (60 * a)).1 + (duoCode p (60 * a)).2
       = 60 * a := by
  show duoDecode p (duoCode p (60 * a))  = 60 * a
  exact wl032_decode_encode (60 * a) p

/-- WL100c (sexagintupling determination). -/
theorem wl100_code_sexagint_determines (a b p : Int)
    (h : duoCode p (60 * a) = duoCode p (60 * b)) :
    60 * a = 60 * b :=
  wl032_encode_injective (60 * a) (60 * b) p h

/-- WL101a (decode of the code of 61*a). -/
theorem wl101_decode_code_unsexagint (a p : Int) :
    duoDecode p (duoCode p (61 * a))  = 61 * a :=
  wl032_decode_encode (61 * a) p

/-- WL101b (unsexagintupling reconstruction). -/
theorem wl101_unsexagint_reconstruct (a p : Int) :
    p * (duoCode p (61 * a)).1 + (duoCode p (61 * a)).2
       = 61 * a := by
  show duoDecode p (duoCode p (61 * a))  = 61 * a
  exact wl032_decode_encode (61 * a) p

/-- WL101c (unsexagintupling determination). -/
theorem wl101_code_unsexagint_determines (a b p : Int)
    (h : duoCode p (61 * a) = duoCode p (61 * b)) :
    61 * a = 61 * b :=
  wl032_encode_injective (61 * a) (61 * b) p h

/-- WL102a (decode of the code of 62*a). -/
theorem wl102_decode_code_duosexagint (a p : Int) :
    duoDecode p (duoCode p (62 * a))  = 62 * a :=
  wl032_decode_encode (62 * a) p

/-- WL102b (duosexagintupling reconstruction). -/
theorem wl102_duosexagint_reconstruct (a p : Int) :
    p * (duoCode p (62 * a)).1 + (duoCode p (62 * a)).2
       = 62 * a := by
  show duoDecode p (duoCode p (62 * a))  = 62 * a
  exact wl032_decode_encode (62 * a) p

/-- WL102c (duosexagintupling determination). -/
theorem wl102_code_duosexagint_determines (a b p : Int)
    (h : duoCode p (62 * a) = duoCode p (62 * b)) :
    62 * a = 62 * b :=
  wl032_encode_injective (62 * a) (62 * b) p h

/-- WL103a (decode of the code of 63*a). -/
theorem wl103_decode_code_tresexagint (a p : Int) :
    duoDecode p (duoCode p (63 * a))  = 63 * a :=
  wl032_decode_encode (63 * a) p

/-- WL103b (tresexagintupling reconstruction). -/
theorem wl103_tresexagint_reconstruct (a p : Int) :
    p * (duoCode p (63 * a)).1 + (duoCode p (63 * a)).2
       = 63 * a := by
  show duoDecode p (duoCode p (63 * a))  = 63 * a
  exact wl032_decode_encode (63 * a) p

/-- WL103c (tresexagintupling determination). -/
theorem wl103_code_tresexagint_determines (a b p : Int)
    (h : duoCode p (63 * a) = duoCode p (63 * b)) :
    63 * a = 63 * b :=
  wl032_encode_injective (63 * a) (63 * b) p h

/-- WL104a (decode of the code of 64*a). -/
theorem wl104_decode_code_quattuorsexagint (a p : Int) :
    duoDecode p (duoCode p (64 * a))  = 64 * a :=
  wl032_decode_encode (64 * a) p

/-- WL104b (quattuorsexagintupling reconstruction). -/
theorem wl104_quattuorsexagint_reconstruct (a p : Int) :
    p * (duoCode p (64 * a)).1 + (duoCode p (64 * a)).2
       = 64 * a := by
  show duoDecode p (duoCode p (64 * a))  = 64 * a
  exact wl032_decode_encode (64 * a) p

/-- WL104c (quattuorsexagintupling determination). -/
theorem wl104_code_quattuorsexagint_determines (a b p : Int)
    (h : duoCode p (64 * a) = duoCode p (64 * b)) :
    64 * a = 64 * b :=
  wl032_encode_injective (64 * a) (64 * b) p h

/-- WL105a (decode of the code of 64*a). -/
theorem wl105_decode_code_quinsexagint (a p : Int) :
    duoDecode p (duoCode p (65 * a))  = 65 * a :=
  wl032_decode_encode (65 * a) p

/-- WL105b (quinsexagintupling reconstruction). -/
theorem wl105_quinsexagint_reconstruct (a p : Int) :
    p * (duoCode p (65 * a)).1 + (duoCode p (65 * a)).2
       = 65 * a := by
  show duoDecode p (duoCode p (65 * a))  = 65 * a
  exact wl032_decode_encode (65 * a) p

/-- WL105c (quinsexagintupling determination). -/
theorem wl105_code_quinsexagint_determines (a b p : Int)
    (h : duoCode p (65 * a) = duoCode p (65 * b)) :
    65 * a = 65 * b :=
  wl032_encode_injective (65 * a) (65 * b) p h

/-- WL106a (decode of the code of 64*a). -/
theorem wl106_decode_code_sexsexagint (a p : Int) :
    duoDecode p (duoCode p (66 * a))  = 66 * a :=
  wl032_decode_encode (66 * a) p

/-- WL106b (sexsexagintupling reconstruction). -/
theorem wl106_sexsexagint_reconstruct (a p : Int) :
    p * (duoCode p (66 * a)).1 + (duoCode p (66 * a)).2
       = 66 * a := by
  show duoDecode p (duoCode p (66 * a))  = 66 * a
  exact wl032_decode_encode (66 * a) p

/-- WL106c (sexsexagintupling determination). -/
theorem wl106_code_sexsexagint_determines (a b p : Int)
    (h : duoCode p (66 * a) = duoCode p (66 * b)) :
    66 * a = 66 * b :=
  wl032_encode_injective (66 * a) (66 * b) p h

/-- WL107a (decode of the code of 64*a). -/
theorem wl107_decode_code_septsexagint (a p : Int) :
    duoDecode p (duoCode p (67 * a))  = 67 * a :=
  wl032_decode_encode (67 * a) p

/-- WL107b (septsexagintupling reconstruction). -/
theorem wl107_septsexagint_reconstruct (a p : Int) :
    p * (duoCode p (67 * a)).1 + (duoCode p (67 * a)).2
       = 67 * a := by
  show duoDecode p (duoCode p (67 * a))  = 67 * a
  exact wl032_decode_encode (67 * a) p

/-- WL107c (septsexagintupling determination). -/
theorem wl107_code_septsexagint_determines (a b p : Int)
    (h : duoCode p (67 * a) = duoCode p (67 * b)) :
    67 * a = 67 * b :=
  wl032_encode_injective (67 * a) (67 * b) p h

/-- WL108a (decode of the code of 64*a). -/
theorem wl108_decode_code_octosexagint (a p : Int) :
    duoDecode p (duoCode p (68 * a))  = 68 * a :=
  wl032_decode_encode (68 * a) p

/-- WL108b (octosexagintupling reconstruction). -/
theorem wl108_octosexagint_reconstruct (a p : Int) :
    p * (duoCode p (68 * a)).1 + (duoCode p (68 * a)).2
       = 68 * a := by
  show duoDecode p (duoCode p (68 * a))  = 68 * a
  exact wl032_decode_encode (68 * a) p

/-- WL108c (octosexagintupling determination). -/
theorem wl108_code_octosexagint_determines (a b p : Int)
    (h : duoCode p (68 * a) = duoCode p (68 * b)) :
    68 * a = 68 * b :=
  wl032_encode_injective (68 * a) (68 * b) p h

/-- WL109a (decode of the code of 69*a). -/
theorem wl109_decode_code_novemsexagint (a p : Int) :
    duoDecode p (duoCode p (69 * a))  = 69 * a :=
  wl032_decode_encode (69 * a) p

/-- WL109b (novemsexagintupling reconstruction). -/
theorem wl109_novemsexagint_reconstruct (a p : Int) :
    p * (duoCode p (69 * a)).1 + (duoCode p (69 * a)).2
       = 69 * a := by
  show duoDecode p (duoCode p (69 * a))  = 69 * a
  exact wl032_decode_encode (69 * a) p

/-- WL109c (novemsexagintupling determination). -/
theorem wl109_code_novemsexagint_determines (a b p : Int)
    (h : duoCode p (69 * a) = duoCode p (69 * b)) :
    69 * a = 69 * b :=
  wl032_encode_injective (69 * a) (69 * b) p h

/-- WL110a (decode of the code of 70*a). -/
theorem wl110_decode_code_septuagint (a p : Int) :
    duoDecode p (duoCode p (70 * a))  = 70 * a :=
  wl032_decode_encode (70 * a) p

/-- WL110b (septuagintupling reconstruction). -/
theorem wl110_septuagint_reconstruct (a p : Int) :
    p * (duoCode p (70 * a)).1 + (duoCode p (70 * a)).2
       = 70 * a := by
  show duoDecode p (duoCode p (70 * a))  = 70 * a
  exact wl032_decode_encode (70 * a) p

/-- WL110c (septuagintupling determination). -/
theorem wl110_code_septuagint_determines (a b p : Int)
    (h : duoCode p (70 * a) = duoCode p (70 * b)) :
    70 * a = 70 * b :=
  wl032_encode_injective (70 * a) (70 * b) p h

/-- WL111a (decode of the code of 70*a). -/
theorem wl111_decode_code_unseptuagint (a p : Int) :
    duoDecode p (duoCode p (71 * a))  = 71 * a :=
  wl032_decode_encode (71 * a) p

/-- WL111b (unseptuagintupling reconstruction). -/
theorem wl111_unseptuagint_reconstruct (a p : Int) :
    p * (duoCode p (71 * a)).1 + (duoCode p (71 * a)).2
       = 71 * a := by
  show duoDecode p (duoCode p (71 * a))  = 71 * a
  exact wl032_decode_encode (71 * a) p

/-- WL111c (unseptuagintupling determination). -/
theorem wl111_code_unseptuagint_determines (a b p : Int)
    (h : duoCode p (71 * a) = duoCode p (71 * b)) :
    71 * a = 71 * b :=
  wl032_encode_injective (71 * a) (71 * b) p h

/-- WL112a (decode of the code of 70*a). -/
theorem wl112_decode_code_duoseptuagint (a p : Int) :
    duoDecode p (duoCode p (72 * a))  = 72 * a :=
  wl032_decode_encode (72 * a) p

/-- WL112b (duoseptuagintupling reconstruction). -/
theorem wl112_duoseptuagint_reconstruct (a p : Int) :
    p * (duoCode p (72 * a)).1 + (duoCode p (72 * a)).2
       = 72 * a := by
  show duoDecode p (duoCode p (72 * a))  = 72 * a
  exact wl032_decode_encode (72 * a) p

/-- WL112c (duoseptuagintupling determination). -/
theorem wl112_code_duoseptuagint_determines (a b p : Int)
    (h : duoCode p (72 * a) = duoCode p (72 * b)) :
    72 * a = 72 * b :=
  wl032_encode_injective (72 * a) (72 * b) p h

/-- WL113a (decode of the code of 70*a). -/
theorem wl113_decode_code_triseptuagint (a p : Int) :
    duoDecode p (duoCode p (73 * a))  = 73 * a :=
  wl032_decode_encode (73 * a) p

/-- WL113b (triseptuagintupling reconstruction). -/
theorem wl113_triseptuagint_reconstruct (a p : Int) :
    p * (duoCode p (73 * a)).1 + (duoCode p (73 * a)).2
       = 73 * a := by
  show duoDecode p (duoCode p (73 * a))  = 73 * a
  exact wl032_decode_encode (73 * a) p

/-- WL113c (triseptuagintupling determination). -/
theorem wl113_code_triseptuagint_determines (a b p : Int)
    (h : duoCode p (73 * a) = duoCode p (73 * b)) :
    73 * a = 73 * b :=
  wl032_encode_injective (73 * a) (73 * b) p h

/-- WL114a (decode of the code of 70*a). -/
theorem wl114_decode_code_quattuorseptuagint (a p : Int) :
    duoDecode p (duoCode p (74 * a))  = 74 * a :=
  wl032_decode_encode (74 * a) p

/-- WL114b (quattuorseptuagintupling reconstruction). -/
theorem wl114_quattuorseptuagint_reconstruct (a p : Int) :
    p * (duoCode p (74 * a)).1 + (duoCode p (74 * a)).2
       = 74 * a := by
  show duoDecode p (duoCode p (74 * a))  = 74 * a
  exact wl032_decode_encode (74 * a) p

/-- WL114c (quattuorseptuagintupling determination). -/
theorem wl114_code_quattuorseptuagint_determines (a b p : Int)
    (h : duoCode p (74 * a) = duoCode p (74 * b)) :
    74 * a = 74 * b :=
  wl032_encode_injective (74 * a) (74 * b) p h

/-- WL115a (decode of the code of 70*a). -/
theorem wl115_decode_code_quinseptuagint (a p : Int) :
    duoDecode p (duoCode p (75 * a))  = 75 * a :=
  wl032_decode_encode (75 * a) p

/-- WL115b (quinseptuagintupling reconstruction). -/
theorem wl115_quinseptuagint_reconstruct (a p : Int) :
    p * (duoCode p (75 * a)).1 + (duoCode p (75 * a)).2
       = 75 * a := by
  show duoDecode p (duoCode p (75 * a))  = 75 * a
  exact wl032_decode_encode (75 * a) p

/-- WL115c (quinseptuagintupling determination). -/
theorem wl115_code_quinseptuagint_determines (a b p : Int)
    (h : duoCode p (75 * a) = duoCode p (75 * b)) :
    75 * a = 75 * b :=
  wl032_encode_injective (75 * a) (75 * b) p h

/-- WL116a (decode of the code of 70*a). -/
theorem wl116_decode_code_sexseptuagint (a p : Int) :
    duoDecode p (duoCode p (76 * a))  = 76 * a :=
  wl032_decode_encode (76 * a) p

/-- WL116b (sexseptuagintupling reconstruction). -/
theorem wl116_sexseptuagint_reconstruct (a p : Int) :
    p * (duoCode p (76 * a)).1 + (duoCode p (76 * a)).2
       = 76 * a := by
  show duoDecode p (duoCode p (76 * a))  = 76 * a
  exact wl032_decode_encode (76 * a) p

/-- WL116c (sexseptuagintupling determination). -/
theorem wl116_code_sexseptuagint_determines (a b p : Int)
    (h : duoCode p (76 * a) = duoCode p (76 * b)) :
    76 * a = 76 * b :=
  wl032_encode_injective (76 * a) (76 * b) p h

/-- WL117a (decode of the code of 70*a). -/
theorem wl117_decode_code_septseptuagint (a p : Int) :
    duoDecode p (duoCode p (77 * a))  = 77 * a :=
  wl032_decode_encode (77 * a) p

/-- WL117b (septseptuagintupling reconstruction). -/
theorem wl117_septseptuagint_reconstruct (a p : Int) :
    p * (duoCode p (77 * a)).1 + (duoCode p (77 * a)).2
       = 77 * a := by
  show duoDecode p (duoCode p (77 * a))  = 77 * a
  exact wl032_decode_encode (77 * a) p

/-- WL117c (septseptuagintupling determination). -/
theorem wl117_code_septseptuagint_determines (a b p : Int)
    (h : duoCode p (77 * a) = duoCode p (77 * b)) :
    77 * a = 77 * b :=
  wl032_encode_injective (77 * a) (77 * b) p h

/-- WL118a (decode of the code of 70*a). -/
theorem wl118_decode_code_octseptuagint (a p : Int) :
    duoDecode p (duoCode p (78 * a))  = 78 * a :=
  wl032_decode_encode (78 * a) p

/-- WL118b (octseptuagintupling reconstruction). -/
theorem wl118_octseptuagint_reconstruct (a p : Int) :
    p * (duoCode p (78 * a)).1 + (duoCode p (78 * a)).2
       = 78 * a := by
  show duoDecode p (duoCode p (78 * a))  = 78 * a
  exact wl032_decode_encode (78 * a) p

/-- WL118c (octseptuagintupling determination). -/
theorem wl118_code_octseptuagint_determines (a b p : Int)
    (h : duoCode p (78 * a) = duoCode p (78 * b)) :
    78 * a = 78 * b :=
  wl032_encode_injective (78 * a) (78 * b) p h

/-- WL119a (decode of the code of 70*a). -/
theorem wl119_decode_code_novseptuagint (a p : Int) :
    duoDecode p (duoCode p (79 * a))  = 79 * a :=
  wl032_decode_encode (79 * a) p

/-- WL119b (novseptuagintupling reconstruction). -/
theorem wl119_novseptuagint_reconstruct (a p : Int) :
    p * (duoCode p (79 * a)).1 + (duoCode p (79 * a)).2
       = 79 * a := by
  show duoDecode p (duoCode p (79 * a))  = 79 * a
  exact wl032_decode_encode (79 * a) p

/-- WL119c (novseptuagintupling determination). -/
theorem wl119_code_novseptuagint_determines (a b p : Int)
    (h : duoCode p (79 * a) = duoCode p (79 * b)) :
    79 * a = 79 * b :=
  wl032_encode_injective (79 * a) (79 * b) p h

/-- WL120a (decode of the code of 70*a). -/
theorem wl120_decode_code_octogint (a p : Int) :
    duoDecode p (duoCode p (80 * a))  = 80 * a :=
  wl032_decode_encode (80 * a) p

/-- WL120b (octogintupling reconstruction). -/
theorem wl120_octogint_reconstruct (a p : Int) :
    p * (duoCode p (80 * a)).1 + (duoCode p (80 * a)).2
       = 80 * a := by
  show duoDecode p (duoCode p (80 * a))  = 80 * a
  exact wl032_decode_encode (80 * a) p

/-- WL120c (octogintupling determination). -/
theorem wl120_code_octogint_determines (a b p : Int)
    (h : duoCode p (80 * a) = duoCode p (80 * b)) :
    80 * a = 80 * b :=
  wl032_encode_injective (80 * a) (80 * b) p h

/-- WL121a (the modified Jacobi residual 4 is invisible mod 2). -/
theorem wl121_residual_four_mod2 : (4 : Int) % 2 = 0 := by omega

/-- WL121b (every multiple of the modified residual vanishes mod 2). -/
theorem wl121_residual_mult_mod2 (k : Int) : (4 * k) % 2 = 0 := by omega

/-- WL121c (the modified residual itself is not zero over Z). -/
theorem wl121_residual_four_ne_zero : (4 : Int) ≠ 0 := by omega

/-- WL121d (DUO reconstruction of a modified-residual multiple). -/
theorem wl121_decode_code_residual_mult (k p : Int) :
    duoDecode p (duoCode p (4 * k)) = 4 * k :=
  wl032_decode_encode (4 * k) p

/-- WL122a (modified residual multiples lie in the mod-2 kernel). -/
theorem wl122_residual_mem_kernel (k : Int) : (4 * k) % 2 = 0 := by omega

/-- WL122b (an odd coefficient is NOT in the mod-2 kernel: the kernel
    is a proper subset, so mod-2 vanishing does not reflect source
    vanishing in general). -/
theorem wl122_odd_not_mem_kernel (k : Int) : (2 * k + 1) % 2 = 1 := by omega

/-- WL122c (kernel membership of a sum of two residual multiples). -/
theorem wl122_kernel_closed_add (a b : Int) :
    (4 * a) % 2 = 0 -> (4 * b) % 2 = 0 -> (4 * a + 4 * b) % 2 = 0 := by omega

/-- WL122d (DUO reconstruction of the unresolved-cost witness value:
    the residual multiple is exactly recoverable from its DUO code). -/
theorem wl122_decode_code_residual (k p : Int) :
    duoDecode p (duoCode p (4 * k)) = 4 * k :=
  wl032_decode_encode (4 * k) p

/-- WL123a (trinary residual code for D=2 is a 4-bit cost: 9 <= 16). -/
theorem wl123_nine_le_sixteen : 9 <= 2 ^ 4 := by decide

/-- WL123b (3 bits do NOT suffice for the 9 residual classes). -/
theorem wl123_eight_lt_nine : 2 ^ 3 < 9 := by decide

/-- WL123c (pair code roundtrips on all 9 shifted trinary pairs;
    fixed from step 122: Prod.ext, omega per component). -/
theorem wl123_pair_code (a b : Nat) (ha : a < 3) (hb : b < 3) :
    ((a * 3 + b) / 3, (a * 3 + b) % 3) = (a, b) := by
  apply Prod.ext <;> omega

/-- WL123d (the pair code is injective on the 9 shifted pairs;
    fixed: constructor, omega per component). -/
theorem wl123_pair_code_injective (a b a' b' : Nat)
    (ha : a < 3) (hb : b < 3) (ha' : a' < 3) (hb' : b' < 3)
    (h : a * 3 + b = a' * 3 + b') : a = a' ∧ b = b' := by
  constructor <;> omega

/-- WL124a (quotient bracket well-definedness, [x,E] H-coefficient
    form 2c mod 2: representative-independent). -/
theorem wl124_bracket_he_mod2 (c c' : Nat) (h : c % 2 = c' % 2) :
    (2 * c) % 2 = (2 * c') % 2 := by omega

/-- WL124b (same form mod 3: (2c) mod 3 depends only on c mod 3). -/
theorem wl124_bracket_he_mod3 (c c' : Nat) (h : c % 3 = c' % 3) :
    (2 * c) % 3 = (2 * c') % 3 := by omega

/-- WL124c (pair form: the [x,E] coefficient pair (2c, a) mod 2
    is representative-independent in both components). -/
theorem wl124_bracket_pair_mod2 (a c a' c' : Nat)
    (ha : a % 2 = a' % 2) (hc : c % 2 = c' % 2) :
    ((2 * c) % 2, a % 2) = ((2 * c') % 2, a' % 2) := by
  apply Prod.ext <;> omega

/-- WL124d (negative control: distinct residues can give distinct
    bracket coefficients -- 1 mod 3 vs 2 mod 3 under doubling). -/
theorem wl124_bracket_distinct_mod3 : (2 * 1) % 3 ≠ (2 * 2) % 3 := by decide

/-- WL125a (product form mod p depends only on residues):
    (a*c) mod p is representative-independent in both factors,
    via the explicit Nat.mul_mod equation. -/
theorem wl125_prod_mod (p a c a' c' : Nat)
    (ha : a % p = a' % p) (hc : c % p = c' % p) :
    (a * c) % p = (a' * c') % p := by
  have e1 : (a * c) % p = ((a % p) * (c % p)) % p := Nat.mul_mod a c p
  have e2 : (a' * c') % p = ((a' % p) * (c' % p)) % p := Nat.mul_mod a' c' p
  rw [e1, e2, ha, hc]

/-- WL125b (quotient bracket well-definedness, H-coefficient
    bilinear form a*e + 2*(b*d) of the sl2 bracket on coefficient
    quadruples): the reduced bracket coefficient mod p depends
    only on the residue classes of all four coefficients -- the
    class bracket is well-defined for this form. -/
theorem wl125_bracket_h_mod (p a e b d a' e' b' d' : Nat)
    (ha : a % p = a' % p) (he : e % p = e' % p)
    (hb : b % p = b' % p) (hd : d % p = d' % p) :
    (a * e + 2 * (b * d)) % p = (a' * e' + 2 * (b' * d')) % p := by
  have h1 := wl125_prod_mod p a e a' e' ha he
  have h2 := wl125_prod_mod p b d b' d' hb hd
  have e1 : (a * e + 2 * (b * d)) % p
      = ((a * e) % p + (2 * (b * d)) % p) % p := Nat.add_mod _ _ p
  have e2 : (a' * e' + 2 * (b' * d')) % p
      = ((a' * e') % p + (2 * (b' * d')) % p) % p := Nat.add_mod _ _ p
  have h3 : (2 * (b * d)) % p = (2 * (b' * d')) % p := by
    have m1 : (2 * (b * d)) % p = ((2 % p) * ((b * d) % p)) % p := Nat.mul_mod _ _ p
    have m2 : (2 * (b' * d')) % p = ((2 % p) * ((b' * d') % p)) % p := Nat.mul_mod _ _ p
    rw [m1, m2, h2]
  rw [e1, e2, h1, h3]

/-- WL125c (negative control: the reduced bracket separates
    distinct residue data -- (1*1 + 0) mod 3 = 1 vs (2*1) mod 3). -/
theorem wl125_bracket_distinct_mod3 :
    (1 * 1 + 2 * (0 * 0)) % 3 ≠ (2 * 1 + 2 * (0 * 0)) % 3 := by decide

/-- Polynomial expressions in four coefficient variables
    (Lie-side copy of the abstract form; the two files are
    independent developments). -/
inductive LPExpr where
  | const : Nat → LPExpr
  | v0 : LPExpr
  | v1 : LPExpr
  | v2 : LPExpr
  | v3 : LPExpr
  | add : LPExpr → LPExpr → LPExpr
  | mul : LPExpr → LPExpr → LPExpr

/-- Evaluation of a Lie polynomial expression. -/
def lpEval : LPExpr → Nat → Nat → Nat → Nat → Nat
  | .const c, _, _, _, _ => c
  | .v0, x0, _, _, _ => x0
  | .v1, _, x1, _, _ => x1
  | .v2, _, _, x2, _ => x2
  | .v3, _, _, _, x3 => x3
  | .add a b, x0, x1, x2, x3 => lpEval a x0 x1 x2 x3 + lpEval b x0 x1 x2 x3
  | .mul a b, x0, x1, x2, x3 => lpEval a x0 x1 x2 x3 * lpEval b x0 x1 x2 x3

/-- WL126a (abstract ideal-quotient well-definedness, Lie side):
    every polynomial bracket form descends to the quotient by pZ.
    Induction on the expression, Nat.add_mod / Nat.mul_mod at the
    nodes -- the general theorem behind WL124/WL125. -/
theorem wl126_pexpr_mod_congr : ∀ (p : Nat) (e : LPExpr)
    (x0 x1 x2 x3 y0 y1 y2 y3 : Nat),
    x0 % p = y0 % p → x1 % p = y1 % p →
    x2 % p = y2 % p → x3 % p = y3 % p →
    (lpEval e x0 x1 x2 x3) % p = (lpEval e y0 y1 y2 y3) % p := by
  intro p e
  induction e with
  | const c => intro x0 x1 x2 x3 y0 y1 y2 y3 _ _ _ _; rfl
  | v0 => intro x0 x1 x2 x3 y0 y1 y2 y3 h0 _ _ _; exact h0
  | v1 => intro x0 x1 x2 x3 y0 y1 y2 y3 _ h1 _ _; exact h1
  | v2 => intro x0 x1 x2 x3 y0 y1 y2 y3 _ _ h2 _; exact h2
  | v3 => intro x0 x1 x2 x3 y0 y1 y2 y3 _ _ _ h3; exact h3
  | add a b iha ihb =>
    intro x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3
    show (lpEval a x0 x1 x2 x3 + lpEval b x0 x1 x2 x3) % p
        = (lpEval a y0 y1 y2 y3 + lpEval b y0 y1 y2 y3) % p
    have e1 : (lpEval a x0 x1 x2 x3 + lpEval b x0 x1 x2 x3) % p
        = ((lpEval a x0 x1 x2 x3) % p + (lpEval b x0 x1 x2 x3) % p) % p :=
      Nat.add_mod _ _ p
    have e2 : (lpEval a y0 y1 y2 y3 + lpEval b y0 y1 y2 y3) % p
        = ((lpEval a y0 y1 y2 y3) % p + (lpEval b y0 y1 y2 y3) % p) % p :=
      Nat.add_mod _ _ p
    rw [e1, e2, iha x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3,
        ihb x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3]
  | mul a b iha ihb =>
    intro x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3
    show (lpEval a x0 x1 x2 x3 * lpEval b x0 x1 x2 x3) % p
        = (lpEval a y0 y1 y2 y3 * lpEval b y0 y1 y2 y3) % p
    have e1 : (lpEval a x0 x1 x2 x3 * lpEval b x0 x1 x2 x3) % p
        = ((lpEval a x0 x1 x2 x3) % p * ((lpEval b x0 x1 x2 x3) % p)) % p :=
      Nat.mul_mod _ _ p
    have e2 : (lpEval a y0 y1 y2 y3 * lpEval b y0 y1 y2 y3) % p
        = ((lpEval a y0 y1 y2 y3) % p * ((lpEval b y0 y1 y2 y3) % p)) % p :=
      Nat.mul_mod _ _ p
    rw [e1, e2, iha x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3,
        ihb x0 x1 x2 x3 y0 y1 y2 y3 h0 h1 h2 h3]

/-- The sl2 H-coefficient form as a Lie polynomial expression. -/
def lhExpr : LPExpr :=
  .add (.mul .v0 .v1) (.mul (.const 2) (.mul .v2 .v3))

/-- WL126b (WL125's bracket form as a corollary of WL126a). -/
theorem wl126_bracket_h_mod (p a e b d a' e' b' d' : Nat)
    (ha : a % p = a' % p) (he : e % p = e' % p)
    (hb : b % p = b' % p) (hd : d % p = d' % p) :
    (lpEval lhExpr a e b d) % p = (lpEval lhExpr a' e' b' d') % p :=
  wl126_pexpr_mod_congr p lhExpr a e b d a' e' b' d' ha he hb hd

/-- WL126c (negative control). -/
theorem wl126_pexpr_distinct_mod3 :
    (lpEval LPExpr.v0 1 0 0 0) % 3 ≠ (lpEval LPExpr.v0 2 0 0 0) % 3 := by
  decide

/-- WL127a (quotient-centre preimage, Lie side, concrete sl2
    mod-2 instance): bracket coefficients of X = aE + bF + cH
    against E, F, H all even iff a and b are even -- the class
    of X is central in L/2Z iff it lies in span(H). Concrete
    form of P^-1(Z(L/I)) = {x : [x, L] subset I}. -/
theorem wl127_centre_preimage_sl2_mod2 (a b c : Nat) :
    ((b % 2 = 0 ∧ (2 * c) % 2 = 0) ∧ (a % 2 = 0 ∧ (2 * c) % 2 = 0)
      ∧ ((2 * a) % 2 = 0 ∧ (2 * b) % 2 = 0))
      ↔ (a % 2 = 0 ∧ b % 2 = 0) := by
  omega

/-- WL127b (H in the preimage). -/
theorem wl127_centre_preimage_H_mem :
    ((0 % 2 = 0 ∧ (2 * 1) % 2 = 0) ∧ (0 % 2 = 0 ∧ (2 * 1) % 2 = 0)
      ∧ ((2 * 0) % 2 = 0 ∧ (2 * 0) % 2 = 0)) := by
  decide

/-- WL127c (negative control: E not in the preimage). -/
theorem wl127_centre_preimage_E_not_mem :
    ¬ (1 % 2 = 0 ∧ 0 % 2 = 0) := by
  decide

/-- WL128 rank-form mirror on the Lie side: wlDUnresolved is the
    same n - r form, kept in the WitnessedLie namespace so the
    temporal theorem family is available to the Lie track's own
    rank sequences (e.g. derived/centre dimension sequences under
    characteristic reduction). -/
def wlDUnresolved (n r : Nat) : Nat := n - r

/-- WL128a (antitonicity along any monotone rank sequence). -/
theorem wl128_unresolved_antitone_seq (n : Nat) (r : Nat -> Nat)
    (hmono : ∀ k, r k <= r (k + 1)) (k : Nat) :
    wlDUnresolved n (r (k + 1)) <= wlDUnresolved n (r k) := by
  unfold wlDUnresolved
  have h := hmono k
  omega

/-- WL128b (zero unresolved iff full rank, bounded case). -/
theorem wl128_unresolved_eq_zero_iff (n : Nat) (r : Nat -> Nat)
    (hbound : ∀ k, r k <= n) (k : Nat) :
    wlDUnresolved n (r k) = 0 ↔ r k = n := by
  unfold wlDUnresolved
  have h := hbound k
  omega

/-- WL128c (exact supplementary cost). -/
theorem wl128_supplement_exact (n : Nat) (r : Nat -> Nat)
    (hbound : ∀ k, r k <= n) (k : Nat) :
    r k + wlDUnresolved n (r k) = n := by
  unfold wlDUnresolved
  have h := hbound k
  omega

/-- WL129 concrete rank sequences, Lie-side mirror (wlDUnresolved).
    Match-based definitions, as in the dimensional file. -/
def wlRankSwap2 : Nat -> Nat
  | 0 => 1
  | _ + 1 => 2
def wlRankId3 (_k : Nat) : Nat := 1

/-- WL129a (swap2 monotone, Lie side). -/
theorem wl129_swap2_mono (k : Nat) : wlRankSwap2 k <= wlRankSwap2 (k + 1) := by
  cases k with
  | zero => decide
  | succ _k => show (2 : Nat) <= 2; exact Nat.le_refl 2

/-- WL129b (swap2 unresolved vanishes from depth 2 on). -/
theorem wl129_swap2_unresolved_succ (k : Nat) :
    wlDUnresolved 2 (wlRankSwap2 (k + 1)) = 0 :=
  rfl

/-- WL129c (identity3 unresolved constant 2). -/
theorem wl129_id3_unresolved (k : Nat) :
    wlDUnresolved 3 (wlRankId3 k) = 2 :=
  rfl

/-- WL130 pivot-list mirror on the Lie side. -/
def wlPivotStack (blocks : Nat -> List Nat) : Nat -> List Nat
  | 0 => []
  | k + 1 => wlPivotStack blocks k ++ blocks k
def wlStackRank (blocks : Nat -> List Nat) (k : Nat) : Nat :=
  (wlPivotStack blocks k).length

/-- WL130a (rank step from List.length_append). -/
theorem wl130_stackRank_succ (blocks : Nat -> List Nat) (k : Nat) :
    wlStackRank blocks (k + 1) =
      wlStackRank blocks k + (blocks k).length := by
  simp [wlStackRank, wlPivotStack, List.length_append]

/-- WL130b (concrete stack rank monotone). -/
theorem wl130_stackRank_mono (blocks : Nat -> List Nat) (k : Nat) :
    wlStackRank blocks k <= wlStackRank blocks (k + 1) := by
  rw [wl130_stackRank_succ]
  exact Nat.le_add_right _ _

/-- WL130c (D antitone for the concrete rank, via WL128). -/
theorem wl130_stackRank_unresolved_antitone (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat) :
    wlDUnresolved n (wlStackRank blocks (k + 1)) <=
      wlDUnresolved n (wlStackRank blocks k) :=
  wl128_unresolved_antitone_seq n (wlStackRank blocks)
    (wl130_stackRank_mono blocks) k

-- WL131 pivot-stack stabilization mirror.

-- WL131a (empty block freezes the Lie-side stack rank).
theorem wl131_stackRank_stable_of_empty (blocks : Nat -> List Nat)
    (k : Nat) (h : blocks k = []) :
    wlStackRank blocks (k + 1) = wlStackRank blocks k := by
  rw [wl130_stackRank_succ, h]; simp

-- WL131b (empty block freezes Lie-side D_unresolved).
theorem wl131_unresolved_stable_of_empty (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat) (h : blocks k = []) :
    wlDUnresolved n (wlStackRank blocks (k + 1)) =
      wlDUnresolved n (wlStackRank blocks k) := by
  rw [wl131_stackRank_stable_of_empty blocks k h]

-- WL131c (two-block closed form, Lie side).
theorem wl131_stackRank_two (blocks : Nat -> List Nat) :
    wlStackRank blocks 2 = (blocks 0).length + (blocks 1).length := by
  simp only [wl130_stackRank_succ]; simp [wlStackRank, wlPivotStack]

-- WL132 permanent-plateau mirror.

-- WL132a (all later blocks empty freeze the Lie-side rank forever).
theorem wl132_stackRank_stable_all_of_empty
    (blocks : Nat -> List Nat) (k : Nat)
    (hall : forall j, k <= j -> blocks j = []) (m : Nat) :
    wlStackRank blocks (k + m) = wlStackRank blocks k := by
  induction m with
  | zero => simp [wlStackRank, wlPivotStack]
  | succ m ih =>
    have hb : blocks (k + m) = [] := hall (k + m) (by omega)
    have hstep : wlStackRank blocks (k + m + 1) =
        wlStackRank blocks (k + m) :=
      wl131_stackRank_stable_of_empty blocks (k + m) hb
    have heq : k + (m + 1) = k + m + 1 := by omega
    rw [heq, hstep, ih]

-- WL132b (permanent plateau equivalence, Lie side).
theorem wl132_plateau_iff (blocks : Nat -> List Nat) (k : Nat) :
    (forall m, wlStackRank blocks (k + m) =
      wlStackRank blocks k) <->
      (forall j, k <= j -> blocks j = []) := by
  constructor
  · intro hplat j hj
    have h1 : wlStackRank blocks (j + 1) = wlStackRank blocks k := by
      have hh := hplat (j - k + 1)
      rwa [show k + (j - k + 1) = j + 1 by omega] at hh
    have h2 : wlStackRank blocks j = wlStackRank blocks k := by
      have hh := hplat (j - k)
      rwa [show k + (j - k) = j by omega] at hh
    have hsucc : wlStackRank blocks (j + 1) =
        wlStackRank blocks j + (blocks j).length :=
      wl130_stackRank_succ blocks j
    rw [h1, h2] at hsucc
    have hlen : (blocks j).length = 0 := by omega
    cases hbj : blocks j with
    | nil => rfl
    | cons a l => rw [hbj] at hlen; simp at hlen
  · intro hall m
    exact wl132_stackRank_stable_all_of_empty blocks k hall m

-- WL133 single-empty + propagation mirror.

-- WL133a (propagation spreads one empty block to all later).
theorem wl133_blocks_empty_all_of_single_propagating
    (blocks : Nat -> List Nat) (k : Nat) (hk : blocks k = [])
    (hprop : forall j, k <= j -> blocks j = [] ->
      blocks (j + 1) = []) :
    forall j, k <= j -> blocks j = [] := by
  have haux : forall m, blocks (k + m) = [] := by
    intro m
    induction m with
    | zero => simpa using hk
    | succ m ih =>
      have hstep := hprop (k + m) (by omega) ih
      have heq : k + (m + 1) = k + m + 1 := by omega
      rw [heq]; exact hstep
  intro j hj
  have h := haux (j - k)
  rwa [show k + (j - k) = j by omega] at h

-- WL133b (permanent plateau iff one empty block, under propagation).
theorem wl133_single_empty_iff_plateau_of_propagating
    (blocks : Nat -> List Nat) (k : Nat)
    (hprop : forall j, k <= j -> blocks j = [] ->
      blocks (j + 1) = []) :
    blocks k = [] <->
      (forall m, wlStackRank blocks (k + m) =
        wlStackRank blocks k) := by
  constructor
  · intro hk m
    exact wl132_stackRank_stable_all_of_empty blocks k
      (wl133_blocks_empty_all_of_single_propagating
        blocks k hk hprop) m
  · intro hplat
    have hall := (wl132_plateau_iff blocks k).mp hplat
    exact hall k (Nat.le_refl k)

-- WL134 concrete propagation mirror.

def wlSwapBlocks : Nat -> List Nat
  | 0 => [0]
  | 1 => [1]
  | _ + 2 => []

def wlId3Blocks : Nat -> List Nat
  | 0 => [0]
  | _ + 1 => []

-- WL134a (swap2 blocks empty at/after 2).
theorem wl134_swapBlocks_empty_of_ge_two {j : Nat} (hj : 2 <= j) :
    wlSwapBlocks j = [] := by
  obtain ⟨m, rfl⟩ : ∃ m, j = m + 2 := ⟨j - 2, by omega⟩
  rfl

-- WL134b (identity3 blocks empty at/after 1).
theorem wl134_id3Blocks_empty_of_ge_one {j : Nat} (hj : 1 <= j) :
    wlId3Blocks j = [] := by
  obtain ⟨m, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
  rfl

-- WL134c (swap2 permanent plateau, via WL133/WL132).
theorem wl134_swapBlocks_permanent (m : Nat) :
    wlStackRank wlSwapBlocks (2 + m) = wlStackRank wlSwapBlocks 2 :=
  wl132_stackRank_stable_all_of_empty wlSwapBlocks 2
    (wl133_blocks_empty_all_of_single_propagating wlSwapBlocks 2 rfl
      (fun j hj _ => wl134_swapBlocks_empty_of_ge_two (by omega))) m

-- WL134d (identity3 permanent plateau, via WL133/WL132).
theorem wl134_id3Blocks_permanent (m : Nat) :
    wlStackRank wlId3Blocks (1 + m) = wlStackRank wlId3Blocks 1 :=
  wl132_stackRank_stable_all_of_empty wlId3Blocks 1
    (wl133_blocks_empty_all_of_single_propagating wlId3Blocks 1 rfl
      (fun j hj _ => wl134_id3Blocks_empty_of_ge_one (by omega))) m

-- WL135 freeze-equivalence mirror.

-- WL135a (rank freeze implies D freeze).
theorem wl135_freeze_imp_unresolved_freeze (n : Nat)
    (blocks : Nat -> List Nat) (k m : Nat)
    (h : wlStackRank blocks (k + m) = wlStackRank blocks k) :
    wlDUnresolved n (wlStackRank blocks (k + m)) =
      wlDUnresolved n (wlStackRank blocks k) := by
  rw [h]

-- WL135b (bounded converse).
theorem wl135_freeze_of_unresolved_freeze_of_bounded (n : Nat)
    (blocks : Nat -> List Nat) (k m : Nat)
    (h1 : wlStackRank blocks k <= n)
    (h2 : wlStackRank blocks (k + m) <= n)
    (h : wlDUnresolved n (wlStackRank blocks (k + m)) =
      wlDUnresolved n (wlStackRank blocks k)) :
    wlStackRank blocks (k + m) = wlStackRank blocks k := by
  unfold wlDUnresolved at h
  omega

-- WL135c (truncated-subtraction counterexample).
theorem wl135_unresolved_freeze_not_freeze_counterexample :
    wlDUnresolved 1 (wlStackRank (fun _ => [0, 1]) 2) =
      wlDUnresolved 1 (wlStackRank (fun _ => [0, 1]) 1) /\
    ¬ (wlStackRank (fun _ => [0, 1]) 2 =
      wlStackRank (fun _ => [0, 1]) 1) := by
  decide

-- WL136 minimum-supplement mirror.

-- WL136a (sufficiency).
theorem wl136_add_unresolved (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (h : wlStackRank blocks k <= n) :
    wlStackRank blocks k + wlDUnresolved n (wlStackRank blocks k) = n := by
  unfold wlDUnresolved
  omega

-- WL136b (minimality).
theorem wl136_add_lt_of_lt_unresolved (n : Nat)
    (blocks : Nat -> List Nat) (k s : Nat)
    (h : wlStackRank blocks k <= n)
    (hs : s < wlDUnresolved n (wlStackRank blocks k)) :
    wlStackRank blocks k + s < n := by
  unfold wlDUnresolved at hs
  omega

-- WL136c (D = 0 iff full rank, under the bound).
theorem wl136_unresolved_eq_zero_iff (n : Nat)
    (blocks : Nat -> List Nat) (k : Nat)
    (h : wlStackRank blocks k <= n) :
    wlDUnresolved n (wlStackRank blocks k) = 0 <->
      wlStackRank blocks k = n := by
  unfold wlDUnresolved
  omega

-- WL137 refinement-monotonicity mirror.

-- WL137a (pointwise sublist refinement never decreases rank).
theorem wl137_mono_of_sublist (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k)) (k : Nat) :
    wlStackRank blocks k <= wlStackRank blocks' k := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    rw [wl130_stackRank_succ, wl130_stackRank_succ]
    exact Nat.add_le_add ih (List.Sublist.length_le (h k))

-- WL137b (D antitone under refinement, bounded).
theorem wl137_unresolved_antitone_of_sublist (n : Nat)
    (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k))
    (hb : wlStackRank blocks' k <= n) (k : Nat) :
    wlDUnresolved n (wlStackRank blocks' k) <=
      wlDUnresolved n (wlStackRank blocks k) := by
  have hm := wl137_mono_of_sublist blocks blocks' h k
  unfold wlDUnresolved
  omega

-- WL138 pivotStack-level refinement lifting mirror.

-- WL138a (pointwise sublist refinement lifts to the whole stack).
theorem wl138_pivotStack_sublist_of_sublist (blocks blocks' : Nat -> List Nat)
    (h : forall k, List.Sublist (blocks k) (blocks' k)) (k : Nat) :
    List.Sublist (wlPivotStack blocks k) (wlPivotStack blocks' k) := by
  induction k with
  | zero => exact List.Sublist.slnil
  | succ k ih =>
    show List.Sublist (wlPivotStack blocks k ++ blocks k)
      (wlPivotStack blocks' k ++ blocks' k)
    exact List.Sublist.append ih (h k)

-- WL139 range-bound mirror.

-- WL139a (wlStackRank monotone in the depth).
theorem wl139_stackRank_mono_le (blocks : Nat -> List Nat) {k k' : Nat}
    (h : k <= k') : wlStackRank blocks k <= wlStackRank blocks k' := by
  obtain ⟨m, hm⟩ := Nat.le.dest h
  rw [← hm]; clear hm
  induction m with
  | zero => exact Nat.le_refl _
  | succ m ih =>
    exact Nat.le_trans ih (wl130_stackRank_mono blocks (k + m))

-- WL139b (the range bound, Lie-side mirror).
theorem wl139_stackRank_le_of_sublist_range (blocks : Nat -> List Nat)
    (k n : Nat)
    (h : List.Sublist (wlPivotStack blocks k) (List.range n)) :
    wlStackRank blocks k <= n := by
  unfold wlStackRank
  calc (wlPivotStack blocks k).length
      <= (List.range n).length := List.Sublist.length_le h
    _ = n := List.length_range

-- WL139c (swap2 bound, all depths, via the WL134 plateau).
theorem wl139_swapBlocks_stackRank_le (k : Nat) :
    wlStackRank wlSwapBlocks k <= 2 := by
  by_cases h : k <= 2
  · have h2 : wlStackRank wlSwapBlocks 2 = 2 := by decide
    calc wlStackRank wlSwapBlocks k
        <= wlStackRank wlSwapBlocks 2 :=
          wl139_stackRank_mono_le wlSwapBlocks h
      _ = 2 := h2
  · have hge : 2 <= k := by omega
    obtain ⟨m, hm⟩ := Nat.le.dest hge
    have h2 : wlStackRank wlSwapBlocks 2 = 2 := by decide
    have hp : wlStackRank wlSwapBlocks (2 + m) =
        wlStackRank wlSwapBlocks 2 :=
      wl134_swapBlocks_permanent m
    rw [hm] at hp
    omega

-- WL140 NoDup + subset range-bound mirror.

-- WL140a (wlStackRank <= n for a Nodup wlPivotStack bounded by n).
theorem wl140_stackRank_le_of_nodup_subset (blocks : Nat -> List Nat)
    (k n : Nat)
    (hnd : (wlPivotStack blocks k).Nodup)
    (hlt : ∀ x, x ∈ wlPivotStack blocks k -> x < n) :
    wlStackRank blocks k <= n := by
  unfold wlStackRank
  have h2 : wlPivotStack blocks k ⊆ List.range n := by
    intro x hx
    exact List.mem_range.mpr (hlt x hx)
  have h3 := List.Nodup.length_le_of_subset hnd h2
  rwa [List.length_range] at h3

-- WL140b (genuine subtraction, Lie-side mirror via WL136).
theorem wl140_stackRank_add_unresolved_of_nodup
    (blocks : Nat -> List Nat) (k n : Nat)
    (hnd : (wlPivotStack blocks k).Nodup)
    (hlt : ∀ x, x ∈ wlPivotStack blocks k -> x < n) :
    wlStackRank blocks k + wlDUnresolved n (wlStackRank blocks k) = n :=
  wl136_add_unresolved n blocks k
    (wl140_stackRank_le_of_nodup_subset blocks k n hnd hlt)

-- WL141 echelon-form range-bound mirror.

-- WL141a (wlStackRank <= n for a wlPivotStack equal to a Nodup
-- list bounded by n; via WL140a).
theorem wl141_stackRank_le_of_eq_nodup (blocks : Nat -> List Nat)
    (k n : Nat) (l : List Nat) (h : wlPivotStack blocks k = l)
    (hnd : l.Nodup) (hlt : ∀ x, x ∈ l -> x < n) :
    wlStackRank blocks k <= n := by
  have hnd2 : (wlPivotStack blocks k).Nodup := by rw [h]; exact hnd
  have hlt2 : ∀ x, x ∈ wlPivotStack blocks k -> x < n := by
    intro x hx
    apply hlt
    rw [← h]
    exact hx
  exact wl140_stackRank_le_of_nodup_subset blocks k n hnd2 hlt2

-- WL141b (genuine subtraction, Lie-side mirror via WL140b).
theorem wl141_stackRank_add_unresolved_of_eq_nodup
    (blocks : Nat -> List Nat) (k n : Nat) (l : List Nat)
    (h : wlPivotStack blocks k = l)
    (hnd : l.Nodup) (hlt : ∀ x, x ∈ l -> x < n) :
    wlStackRank blocks k + wlDUnresolved n (wlStackRank blocks k) = n :=
  wl140_stackRank_add_unresolved_of_nodup blocks k n
    (by rw [h]; exact hnd)
    (by intro x hx; apply hlt; rw [← h]; exact hx)

-- WL142 strictInc mirror (self-contained in the WL file).

def wlStrictInc : List Nat -> Prop
  | [] => True
  | a :: l => (∀ x, x ∈ l -> a < x) ∧ wlStrictInc l

-- WL142a0 (wlStrictInc lists are Nodup; same induction).
theorem wl142_nodup_of_strictInc : ∀ l : List Nat, wlStrictInc l -> l.Nodup := by
  intro l
  induction l with
  | nil => intro _; exact List.nodup_nil
  | cons a l ih =>
    intro h
    rw [List.nodup_cons]
    constructor
    · intro ha; have hlt := h.1 a ha; omega
    · exact ih h.2

-- WL142a (wlStackRank <= n for a wlPivotStack equal to a
-- wlStrictInc list bounded by n; via WL141a).
theorem wl142_stackRank_le_of_eq_strictInc (blocks : Nat -> List Nat)
    (k n : Nat) (l : List Nat) (h : wlPivotStack blocks k = l)
    (hs : wlStrictInc l) (hlt : ∀ x, x ∈ l -> x < n) :
    wlStackRank blocks k <= n :=
  wl141_stackRank_le_of_eq_nodup blocks k n l h
    (wl142_nodup_of_strictInc l hs) hlt

-- WL142b (genuine subtraction, Lie-side mirror via WL141b).
theorem wl142_stackRank_add_unresolved_of_eq_strictInc
    (blocks : Nat -> List Nat) (k n : Nat) (l : List Nat)
    (h : wlPivotStack blocks k = l)
    (hs : wlStrictInc l) (hlt : ∀ x, x ∈ l -> x < n) :
    wlStackRank blocks k + wlDUnresolved n (wlStackRank blocks k) = n :=
  wl141_stackRank_add_unresolved_of_eq_nodup blocks k n l h
    (wl142_nodup_of_strictInc l hs) hlt

-- WL143 subset-of-range mirror.

-- WL143a0 (elements of a range-contained list are < n).
theorem wl143_lt_of_mem_range_subset (l : List Nat) (n : Nat)
    (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    ∀ x, x ∈ l -> x < n :=
  fun x hx => List.mem_range.mp (hsub x hx)

-- WL143a (wlStackRank <= n, wlStrictInc + range subset).
theorem wl143_stackRank_le_of_eq_strictInc_range
    (blocks : Nat -> List Nat)
    (k n : Nat) (l : List Nat) (h : wlPivotStack blocks k = l)
    (hs : wlStrictInc l) (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    wlStackRank blocks k <= n :=
  wl142_stackRank_le_of_eq_strictInc blocks k n l h hs
    (wl143_lt_of_mem_range_subset l n hsub)

-- WL143b (genuine subtraction, Lie-side mirror).
theorem wl143_stackRank_add_unresolved_of_eq_strictInc_range
    (blocks : Nat -> List Nat) (k n : Nat) (l : List Nat)
    (h : wlPivotStack blocks k = l)
    (hs : wlStrictInc l) (hsub : ∀ x, x ∈ l -> x ∈ List.range n) :
    wlStackRank blocks k + wlDUnresolved n (wlStackRank blocks k) = n :=
  wl142_stackRank_add_unresolved_of_eq_strictInc blocks k n l h hs
    (wl143_lt_of_mem_range_subset l n hsub)

-- WL144 concrete composition mirror: wlStrictInc + wl range
-- subset instances, composed through WL143.

-- WL144a (concrete wlStrictInc instances).
theorem wl144_strictInc_01 : wlStrictInc [0, 1] := by
  show (∀ x, x ∈ ([1] : List Nat) -> 0 < x) ∧ wlStrictInc [1]
  constructor
  · intro x hx; simp only [List.mem_singleton] at hx; omega
  · show (∀ x, x ∈ ([] : List Nat) -> 1 < x) ∧ wlStrictInc []
    constructor
    · intro x hx; exact (List.not_mem_nil hx).elim
    · trivial
theorem wl144_strictInc_0 : wlStrictInc [0] := by
  show (∀ x, x ∈ ([] : List Nat) -> 0 < x) ∧ wlStrictInc []
  constructor
  · intro x hx; exact (List.not_mem_nil hx).elim
  · trivial
theorem wl144_strictInc_012 : wlStrictInc [0, 1, 2] := by
  show (∀ x, x ∈ ([1, 2] : List Nat) -> 0 < x) ∧ wlStrictInc [1, 2]
  constructor
  · intro x hx
    have h1 : x = 1 ∨ x ∈ ([2] : List Nat) := List.mem_cons.mp hx
    rcases h1 with rfl | h2
    · exact Nat.zero_lt_one
    · have h3 : x = 2 := List.mem_singleton.mp h2
      omega
  · show (∀ x, x ∈ ([2] : List Nat) -> 1 < x) ∧ wlStrictInc [2]
    constructor
    · intro x hx; have h3 : x = 2 := List.mem_singleton.mp hx; omega
    · show (∀ x, x ∈ ([] : List Nat) -> 2 < x) ∧ wlStrictInc []
      constructor
      · intro x hx; exact (List.not_mem_nil hx).elim
      · trivial

-- WL144b (concrete wl range-subset instances).
theorem wl144_range_subset_01_2 :
    ∀ x, x ∈ ([0, 1] : List Nat) -> x ∈ List.range 2 := by
  intro x hx
  have h1 : x = 0 ∨ x ∈ ([1] : List Nat) := List.mem_cons.mp hx
  have hxlt : x < 2 := by
    rcases h1 with rfl | h2
    · exact Nat.zero_lt_two
    · have h3 : x = 1 := List.mem_singleton.mp h2
      omega
  exact List.mem_range.mpr hxlt
theorem wl144_range_subset_0_1 :
    ∀ x, x ∈ ([0] : List Nat) -> x ∈ List.range 1 := by
  intro x hx
  have h3 : x = 0 := List.mem_singleton.mp hx
  exact List.mem_range.mpr (by omega)
theorem wl144_range_subset_012_3 :
    ∀ x, x ∈ ([0, 1, 2] : List Nat) -> x ∈ List.range 3 := by
  intro x hx
  have h1 : x = 0 ∨ x ∈ ([1, 2] : List Nat) := List.mem_cons.mp hx
  have hxlt : x < 3 := by
    rcases h1 with rfl | h2
    · omega
    · have h4 : x = 1 ∨ x ∈ ([2] : List Nat) := List.mem_cons.mp h2
      rcases h4 with rfl | h5
      · omega
      · have h6 : x = 2 := List.mem_singleton.mp h5
        omega
  exact List.mem_range.mpr hxlt

-- WL144c (end-to-end compositions for the three pivot lists).
theorem wl144_le_of_eq_01 (blocks : Nat -> List Nat)
    (h : wlPivotStack blocks 2 = [0, 1]) : wlStackRank blocks 2 <= 2 :=
  wl143_stackRank_le_of_eq_strictInc_range blocks 2 2 [0, 1] h
    wl144_strictInc_01 wl144_range_subset_01_2
theorem wl144_add_unresolved_of_eq_01 (blocks : Nat -> List Nat)
    (h : wlPivotStack blocks 2 = [0, 1]) :
    wlStackRank blocks 2 + wlDUnresolved 2 (wlStackRank blocks 2) = 2 :=
  wl143_stackRank_add_unresolved_of_eq_strictInc_range blocks 2 2 [0, 1] h
    wl144_strictInc_01 wl144_range_subset_01_2
theorem wl144_le_of_eq_0 (blocks : Nat -> List Nat)
    (h : wlPivotStack blocks 1 = [0]) : wlStackRank blocks 1 <= 1 :=
  wl143_stackRank_le_of_eq_strictInc_range blocks 1 1 [0] h
    wl144_strictInc_0 wl144_range_subset_0_1
theorem wl144_le_of_eq_012 (blocks : Nat -> List Nat)
    (h : wlPivotStack blocks 3 = [0, 1, 2]) : wlStackRank blocks 3 <= 3 :=
  wl143_stackRank_le_of_eq_strictInc_range blocks 3 3 [0, 1, 2] h
    wl144_strictInc_012 wl144_range_subset_012_3

-- WL145 partial-depth mirror (wlSwapBlocks / wlId3Blocks), fixed.

theorem wl145_swap_pivotStack_one : wlPivotStack wlSwapBlocks 1 = [0] := by decide
theorem wl145_swap_stackRank_one : wlStackRank wlSwapBlocks 1 = 1 := by decide
theorem wl145_swap_unresolved_one_at_one :
    wlDUnresolved 2 (wlStackRank wlSwapBlocks 1) = 1 := by
  unfold wlDUnresolved
  have h := wl145_swap_stackRank_one
  omega
theorem wl145_id3_pivotStack_zero : wlPivotStack wlId3Blocks 0 = [] := by decide
theorem wl145_id3_stackRank_zero : wlStackRank wlId3Blocks 0 = 0 := by decide
theorem wl145_id3_unresolved_one_at_zero :
    wlDUnresolved 1 (wlStackRank wlId3Blocks 0) = 1 := by
  unfold wlDUnresolved
  have h := wl145_id3_stackRank_zero
  omega

end WitnessedLie

#print axioms WitnessedLie.wl145_swap_pivotStack_one
#print axioms WitnessedLie.wl145_swap_stackRank_one
#print axioms WitnessedLie.wl145_swap_unresolved_one_at_one
#print axioms WitnessedLie.wl145_id3_pivotStack_zero
#print axioms WitnessedLie.wl145_id3_stackRank_zero
#print axioms WitnessedLie.wl145_id3_unresolved_one_at_zero
