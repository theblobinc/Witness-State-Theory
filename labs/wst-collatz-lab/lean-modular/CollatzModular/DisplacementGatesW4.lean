/-
  WST Collatz lab — W4 displacement gates, formalized (2026-12-31).
  MIT, (c) Us / TBI.

  Work identity: `collatz-w4-form-gate-20261231`. This module closes
  the formalization gap named W4-FORM-GATE in
  docs/LTS-W4-CANDIDATE-BOUND-ATTACK-20261231.md: Lemma 5 of that
  document (the displacement gates) is proved here in Lean, in the
  lab's `cumAOf`/`SsumOf` prefix vocabulary.

  Lemma 5, restated from the document. For a realizer n of a
  first-crossing word w of length k, with endpoint m, write
  t = (m - n)/2 (the displacement). The closed form rearranges to
  S = E*n + 2*D*t, where D = 2^(A_k), P = 3^k, E = D - P, S = S_k.
  Let t0 in [0, E) be the least residue of S*(2D)^{-1} mod E
  (t0 = 0 if E = 1) and h = gcd(S, E). Then:
    (i)   every realizer's displacement satisfies t = t0 (mod E)
          and h | t;
    (ii)  any positive displacement obeys t <= H := (k-1)/6
          (floor), using the prefix bound S <= k * 3^(k-1);
    (iii) t0-gate: if t0 > H then the realizer descends (m < n);
    (iv)  h-gate: if H < h < E then the realizer descends.
  Corollary (the core class): a non-descending realizer at which
  neither gate fires, with H < E, satisfies t = t0 exactly, i.e.
  E*n = S - 2*D*t0, so n = n(t0) = (S - 2*D*t0)/E — the document's
  residual class, here proved for an arbitrary realizer (the
  document states it for the least realizer Rg; the equation pins
  the realizer uniquely, which is the deciding content).

  The candidate bound itself (S + E <= n * E in subtraction-free
  form) follows from descent at the realizer by the factorization
  of CandidateBoundW4; `w4g_bound_of_descent` records that final
  step at the abstract level.

  Imports are narrow: the lab's CoreArith and CandidateBoundW4,
  plus Mathlib.Data.Int.GCD (Bezout's identity
  Nat.gcd_eq_gcd_ab) and Mathlib.Data.Int.ModEq (the [ZMOD]
  congruence API), neither of which the core prelude provides
  (probed on the pinned toolchain, Dec 31, 2026). No blanket
  Mathlib import.

  Completion note (recovery lane, work identity
  collatz-w4-form-gate-20261231): the draft as staged did not
  compile -- the `ring` and `push_cast` tactics are not provided
  by the imports above, and Mathlib.Tactic.PushCast has no olean
  in the pinned image build (probed Dec 31, 2026). The completion
  adds the single narrow import Mathlib.Tactic.Ring for `ring`,
  replaces every `push_cast` use with explicit Nat.cast rewrites
  (probe-verified), fixes the direction of Int.natAbs_dvd_natAbs
  and of the Nat.mul_sub rewrite (both probe-verified), and
  changes no statement.
-/
import CollatzModular.CoreArith
import CollatzModular.CandidateBoundW4
import Mathlib.Data.Int.GCD
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring

namespace CollatzLab

/-- H(k) = floor((k-1)/6): Lemma 5's displacement bound. -/
def dispBound (k : Nat) : Nat := (k - 1) / 6

/-- `IsDispResidue D S E t0`: t0 is the displacement residue of
    Lemma 5 — the least residue of S*(2D)^{-1} modulo E, i.e. the
    unique element of [0, E) with 2*D*t0 = S (mod E). For E = 1 the
    bound t0 < 1 forces t0 = 0, as the document stipulates. -/
def IsDispResidue (D S E t0 : Nat) : Prop :=
  t0 < E ∧ (2 * D * t0) % E = S % E

/-- Helper: congruence of residues gives divisibility of the
    difference (subtraction form). -/
theorem w4g_dvd_sub_of_modEq {E x y : Nat} (h : x % E = y % E)
    (hyx : y ≤ x) : E ∣ x - y := by
  have h1 := Nat.div_add_mod x E
  have h2 := Nat.div_add_mod y E
  have hle : y / E ≤ x / E := Nat.div_le_div_right hyx
  have hle2 : E * (y / E) ≤ E * (x / E) := Nat.mul_le_mul_left E hle
  refine ⟨x / E - y / E, ?_⟩
  rw [Nat.mul_sub]
  omega

/-- Helper: an integer divisibility through a coprime factor.
    If gcd(E, D) = 1 and E | D * x over Int, then E | x. -/
theorem w4g_int_dvd_of_coprime_mul {E D : Nat} (hcop : Nat.Coprime E D)
    {x : Int} (h : (E : Int) ∣ ((D : Nat) : Int) * x) : (E : Int) ∣ x := by
  have hN : E ∣ D * x.natAbs := by
    have h2 := (Int.natAbs_dvd_natAbs).mpr h
    rwa [Int.natAbs_natCast, Int.natAbs_mul, Int.natAbs_natCast] at h2
  have h3 : E ∣ x.natAbs := hcop.dvd_of_dvd_mul_left hN
  have h4 : (E : Int) ∣ (x.natAbs : Int) := Int.ofNat_dvd.mpr h3
  exact (Int.dvd_natAbs).mp h4

/-- Existence of the displacement residue, from Bezout's identity:
    gcd(2D, E) = 1 gives integers a, b with (2D)*a + E*b = 1, and
    t0 := (S*a mod E) satisfies 2*D*t0 = S (mod E). -/
theorem dispResidue_exists {D S E : Nat} (hE : 0 < E)
    (hcop : Nat.Coprime (2 * D) E) : ∃ t0, IsDispResidue D S E t0 := by
  have hgcd : Nat.gcd (2 * D) E = 1 := hcop
  have hb := Nat.gcd_eq_gcd_ab (2 * D) E
  rw [hgcd, Nat.cast_one] at hb
  have e3 : ((2 * D : Nat) : Int) = 2 * (D : Int) := by
      rw [Nat.cast_mul, Nat.cast_ofNat]
  rw [e3] at hb
  -- hb : 1 = (2*D) * gcdA (2*D) E + E * gcdB (2*D) E  (over Int)
  have hne : (E : Int) ≠ 0 := by exact_mod_cast (show E ≠ 0 by omega)
  have h1 : 0 ≤ (S : Int) * Nat.gcdA (2 * D) E % (E : Int) :=
    Int.emod_nonneg _ hne
  have h3 : (((S : Int) * Nat.gcdA (2 * D) E % (E : Int)).toNat : Int)
      = (S : Int) * Nat.gcdA (2 * D) E % (E : Int) := Int.toNat_of_nonneg h1
  refine ⟨((S : Int) * Nat.gcdA (2 * D) E % (E : Int)).toNat, ?_, ?_⟩
  · -- the residue lies in [0, E)
    have h2 : (S : Int) * Nat.gcdA (2 * D) E % (E : Int) < (E : Int) := by
      have hlt := Int.emod_lt ((S : Int) * Nat.gcdA (2 * D) E) hne
      rwa [Int.natAbs_natCast] at hlt
    rw [← h3] at h2
    exact_mod_cast h2
  · -- the congruence, proved over Int via ModEq
    have hba : (2 * (D : Int)) * Nat.gcdA (2 * D) E
        = 1 - (E : Int) * Nat.gcdB (2 * D) E := by omega
    have hstep2 : (2 * (D : Int)) * ((S : Int) * Nat.gcdA (2 * D) E)
        = (S : Int) + (E : Int) * (-((S : Int) * Nat.gcdB (2 * D) E)) := by
      calc (2 * (D : Int)) * ((S : Int) * Nat.gcdA (2 * D) E)
          = (S : Int) * ((2 * (D : Int)) * Nat.gcdA (2 * D) E) := by ring
        _ = (S : Int) * (1 - (E : Int) * Nat.gcdB (2 * D) E) := by rw [hba]
        _ = (S : Int) + (E : Int) * (-((S : Int) * Nat.gcdB (2 * D) E)) := by
            ring
    have hmod1 : (2 * (D : Int))
        * ((S : Int) * Nat.gcdA (2 * D) E % (E : Int))
        ≡ (2 * (D : Int)) * ((S : Int) * Nat.gcdA (2 * D) E)
          [ZMOD (E : Int)] :=
      Int.ModEq.mul_left _ (Int.emod_emod _ _)
    have hmod2 : (2 * (D : Int)) * ((S : Int) * Nat.gcdA (2 * D) E)
        ≡ (S : Int) [ZMOD (E : Int)] :=
      Int.modEq_iff_dvd.mpr ⟨(S : Int) * Nat.gcdB (2 * D) E, by
        rw [hstep2]; ring⟩
    have key : (2 * (D : Int))
        * ((S : Int) * Nat.gcdA (2 * D) E % (E : Int)) % (E : Int)
        = (S : Int) % (E : Int) := hmod1.trans hmod2
    rw [← h3] at key
    exact_mod_cast key

/-- Uniqueness of the displacement residue: two elements of
    [0, E) with 2*D*t = S (mod E) are equal, since gcd(E, 2D) = 1. -/
theorem dispResidue_unique {D S E : Nat} (hcop : Nat.Coprime E (2 * D))
    {t0 t1 : Nat} (h0 : IsDispResidue D S E t0)
    (h1 : IsDispResidue D S E t1) : t0 = t1 := by
  have hmod : (2 * D * t0) % E = (2 * D * t1) % E := h0.2.trans h1.2.symm
  rcases le_total t0 t1 with hle | hle
  · have hdvd : E ∣ (2 * D) * (t1 - t0) := by
      have h := w4g_dvd_sub_of_modEq hmod.symm
        (Nat.mul_le_mul_left (2 * D) hle)
      rwa [← Nat.mul_sub] at h
    have h2 : E ∣ t1 - t0 := hcop.dvd_of_dvd_mul_left hdvd
    have h3 : t1 - t0 = 0 :=
      Nat.eq_zero_of_dvd_of_lt h2 (by have h1lt := h1.1; omega)
    omega
  · have hdvd : E ∣ (2 * D) * (t0 - t1) := by
      have h := w4g_dvd_sub_of_modEq hmod
        (Nat.mul_le_mul_left (2 * D) hle)
      rwa [← Nat.mul_sub] at h
    have h2 : E ∣ t0 - t1 := hcop.dvd_of_dvd_mul_left hdvd
    have h3 : t0 - t1 = 0 :=
      Nat.eq_zero_of_dvd_of_lt h2 (by have h0lt := h0.1; omega)
    omega

/-- The rearranged closed form: from D * m = P * n + S over Nat,
    E + P = D, and the displacement form m = n + 2 * t over Int,
    one gets S = E * n + 2 * D * t over Int. -/
theorem disp_seq {D P E S n m : Nat} {t : Int}
    (hEP : E + P = D) (hcf : D * m = P * n + S)
    (hm : (m : Int) = (n : Int) + 2 * t) :
    (S : Int) = (E : Int) * (n : Int) + 2 * (D : Int) * t := by
  have hcfI : (D : Int) * (m : Int) = (P : Int) * (n : Int) + (S : Int) := by
    exact_mod_cast hcf
  have hEI : (E : Int) = (D : Int) - (P : Int) := by
    have h1 : (E : Int) + (P : Int) = (D : Int) := by exact_mod_cast hEP
    omega
  have hDm : (D : Int) * (m : Int)
      = (D : Int) * (n : Int) + 2 * (D : Int) * t := by
    rw [hm]; ring
  rw [hEI]
  have hdist : ((D : Int) - (P : Int)) * (n : Int)
      = (D : Int) * (n : Int) - (P : Int) * (n : Int) := by ring
  rw [hdist]
  omega

/-- Lemma 5(i): the displacement of any realizer is congruent to
    t0 modulo E, and is divisible by h = gcd(S, E). The realizer's
    closed form enters through the rearranged equation
    S = E*n + 2*D*t. -/
theorem disp_properties {D E S n : Nat} {t : Int}
    (hSeq : (S : Int) = (E : Int) * (n : Int) + 2 * (D : Int) * t)
    (hcop : Nat.Coprime (2 * D) E)
    {t0 : Nat} (ht0 : IsDispResidue D S E t0) :
    (E : Int) ∣ t - (t0 : Int) ∧ ((Nat.gcd S E : Int)) ∣ t := by
  have hcopE : Nat.Coprime E (2 * D) := Nat.coprime_comm.mp hcop
  have e3 : ((2 * D : Nat) : Int) = 2 * (D : Int) := by
      rw [Nat.cast_mul, Nat.cast_ofNat]
  -- (2D)*t = S (mod E)
  have hmod_t : (2 * (D : Int)) * t ≡ (S : Int) [ZMOD (E : Int)] :=
    Int.modEq_iff_dvd.mpr ⟨(n : Int), by omega⟩
  -- (2D)*t0 = S (mod E)
  have hmod_t0 : (2 * (D : Int)) * (t0 : Int) ≡ (S : Int) [ZMOD (E : Int)] := by
    have hcast : ((2 * D * t0) % E : Int) = ((S % E : Nat) : Int) :=
      congrArg (fun z : Nat => (z : Int)) ht0.2
    exact hcast
  constructor
  · -- E | t - t0, through the coprime factor 2D
    have hmul : (E : Int) ∣ (2 * (D : Int)) * (t - (t0 : Int)) := by
      have h2 := Int.ModEq.dvd (hmod_t.trans hmod_t0.symm)
      have e : (2 * (D : Int)) * (t - (t0 : Int))
          = -((2 * (D : Int)) * (t0 : Int) - (2 * (D : Int)) * t) := by ring
      rw [e]
      obtain ⟨c, hc⟩ := h2
      exact ⟨-c, by rw [hc]; ring⟩
    have hmul' : (E : Int) ∣ ((2 * D : Nat) : Int) * (t - (t0 : Int)) := by
      rw [e3]; exact hmul
    exact w4g_int_dvd_of_coprime_mul hcopE hmul'
  · -- gcd(S, E) | t, through the same coprime factor
    have hSeq2 : (2 * (D : Int)) * t = (S : Int) - (E : Int) * (n : Int) := by
      omega
    have hdvdS : ((Nat.gcd S E : Nat) : Int) ∣ (S : Int) :=
      Int.ofNat_dvd.mpr (Nat.gcd_dvd_left S E)
    have hdvdE : ((Nat.gcd S E : Nat) : Int) ∣ (E : Int) * (n : Int) :=
      dvd_mul_of_dvd_left (Int.ofNat_dvd.mpr (Nat.gcd_dvd_right S E)) _
    have hmul : ((Nat.gcd S E : Nat) : Int) ∣ (2 * (D : Int)) * t := by
      rw [hSeq2]
      obtain ⟨c1, hc1⟩ := hdvdS
      obtain ⟨c2, hc2⟩ := hdvdE
      exact ⟨c1 - c2, by rw [hc1, hc2]; ring⟩
    have hmul' : ((Nat.gcd S E : Nat) : Int)
        ∣ ((2 * D : Nat) : Int) * t := by
      rw [e3]; exact hmul
    have hcop_h : Nat.Coprime (Nat.gcd S E) (2 * D) :=
      Nat.coprime_comm.mp
        (hcop.coprime_dvd_right (Nat.gcd_dvd_right S E))
    exact w4g_int_dvd_of_coprime_mul hcop_h hmul'

/-- Lemma 5(ii): a positive displacement is at most H = (k-1)/6.
    Uses the crossing 3^k < D and the prefix bound S <= k*3^(k-1):
    2*D*t < S and 2*D > 6*3^(k-1) force 6*t < k. Stated with the
    displacement as a natural number tn (the case t >= 0). -/
theorem disp_le_bound {D E S k n tn : Nat} (hk : 1 ≤ k)
    (hcross : 3 ^ k < D) (hSeq : S = E * n + 2 * D * tn)
    (hn : 0 < n) (hE : 0 < E) (hS : S ≤ k * 3 ^ (k - 1)) :
    tn ≤ dispBound k := by
  have hlt : 2 * D * tn < S := by
    rw [hSeq]
    have hpos : 0 < E * n := Nat.mul_pos hE hn
    omega
  rcases Nat.eq_zero_or_pos tn with h0 | hpos
  · rw [h0]; exact Nat.zero_le _
  · have h3 : 3 ^ (k - 1) * 3 = 3 ^ k := by
      have e : k - 1 + 1 = k := Nat.sub_add_cancel hk
      conv_rhs => rw [← e]
      rw [pow_succ]
    have hd : ∃ d, 2 * D = 6 * 3 ^ (k - 1) + d ∧ 0 < d := by
      refine ⟨2 * D - 6 * 3 ^ (k - 1), ?_, ?_⟩
      · have h2 : 2 * 3 ^ k = 6 * 3 ^ (k - 1) := by rw [← h3]; ring
        omega
      · have h2 : 2 * 3 ^ k = 6 * 3 ^ (k - 1) := by rw [← h3]; ring
        omega
    obtain ⟨d, hd_eq, hd_pos⟩ := hd
    have hlt2 : 6 * 3 ^ (k - 1) * tn < S := by
      have e : 2 * D * tn = 6 * 3 ^ (k - 1) * tn + d * tn := by
        rw [hd_eq]; ring
      have hpos2 : 0 < d * tn := Nat.mul_pos hd_pos hpos
      omega
    have h6 : 6 * tn < k := by
      have e : 6 * 3 ^ (k - 1) * tn = (6 * tn) * 3 ^ (k - 1) := by ring
      rw [e] at hlt2
      exact lt_of_mul_lt_mul_right (lt_of_lt_of_le hlt2 hS) (Nat.zero_le _)
    unfold dispBound
    omega

/-- Lemma 5(iii), the t0-gate: if t0 > H then the realizer
    descends. -/
theorem disp_t0_gate {D P E S k n m : Nat} {t : Int}
    (hEP : E + P = D) (hcf : D * m = P * n + S)
    (hm : (m : Int) = (n : Int) + 2 * t)
    (hk : 1 ≤ k) (hP : P = 3 ^ k) (hcross : P < D)
    (hn : 0 < n) (hpre : S ≤ k * 3 ^ (k - 1))
    (hcop : Nat.Coprime (2 * D) E)
    {t0 : Nat} (ht0 : IsDispResidue D S E t0)
    (hgate : dispBound k < t0) : m < n := by
  have hE : 0 < E := by omega
  have hSeq := disp_seq hEP hcf hm
  obtain ⟨hcong, _⟩ := disp_properties hSeq hcop ht0
  by_contra hcon
  push_neg at hcon
  have htge : 0 ≤ t := by
    have hmn : (n : Int) ≤ (m : Int) := by exact_mod_cast hcon
    omega
  obtain ⟨tn, htn⟩ : ∃ tn : Nat, t = (tn : Int) :=
    ⟨t.toNat, (Int.toNat_of_nonneg htge).symm⟩
  have hSeqN : S = E * n + 2 * D * tn := by
    rw [htn] at hSeq
    exact_mod_cast hSeq
  have hle : tn ≤ dispBound k := by
    apply disp_le_bound hk _ hSeqN hn hE hpre
    omega
  obtain ⟨q, hq⟩ := hcong
  rw [htn] at hq
  -- hq : (tn : Int) - (t0 : Int) = (E : Int) * q
  by_cases hq0 : (0 : Int) ≤ q
  · have hEq : (0 : Int) ≤ (E : Int) * q :=
      Int.mul_nonneg (by exact_mod_cast hE.le) hq0
    have hge : t0 ≤ tn := by
      have h1 : (t0 : Int) ≤ (tn : Int) := by omega
      exact_mod_cast h1
    omega
  · have hEq : (E : Int) * q ≤ -(E : Int) := by
      have h1 := Int.mul_le_mul_of_nonneg_left (show q ≤ (-1 : Int) by omega)
        (show (0 : Int) ≤ (E : Int) by exact_mod_cast hE.le)
      have h2 : (E : Int) * (-1 : Int) = -(E : Int) := by ring
      omega
    have h1 : (t : Int) < 0 := by
      have h2 : (t0 : Int) < (E : Int) := by exact_mod_cast ht0.1
      omega
    omega

/-- Lemma 5(iv), the h-gate: if H < gcd(S, E) < E then the
    realizer descends. -/
theorem disp_h_gate {D P E S k n m : Nat} {t : Int}
    (hEP : E + P = D) (hcf : D * m = P * n + S)
    (hm : (m : Int) = (n : Int) + 2 * t)
    (hk : 1 ≤ k) (hP : P = 3 ^ k) (hcross : P < D)
    (hn : 0 < n) (hpre : S ≤ k * 3 ^ (k - 1))
    (hcop : Nat.Coprime (2 * D) E)
    {t0 : Nat} (ht0 : IsDispResidue D S E t0)
    (hgate : dispBound k < Nat.gcd S E ∧ Nat.gcd S E < E) : m < n := by
  have hE : 0 < E := by omega
  have hSeq := disp_seq hEP hcf hm
  obtain ⟨_, hdvd⟩ := disp_properties hSeq hcop ht0
  by_contra hcon
  push_neg at hcon
  have htge : 0 ≤ t := by
    have hmn : (n : Int) ≤ (m : Int) := by exact_mod_cast hcon
    omega
  obtain ⟨tn, htn⟩ : ∃ tn : Nat, t = (tn : Int) :=
    ⟨t.toNat, (Int.toNat_of_nonneg htge).symm⟩
  have hSeqN : S = E * n + 2 * D * tn := by
    rw [htn] at hSeq
    exact_mod_cast hSeq
  have hdvdN : Nat.gcd S E ∣ tn := by
    rw [htn] at hdvd
    exact Int.ofNat_dvd.mp hdvd
  rcases Nat.eq_zero_or_pos tn with h0 | hpos
  · -- tn = 0 forces S = E * n, hence gcd(S, E) = E
    rw [h0] at hSeqN
    have hES : E ∣ S := ⟨n, by omega⟩
    have hgcd : Nat.gcd S E = E := Nat.gcd_eq_right_iff_dvd.mpr hES
    omega
  · have hle : tn ≤ dispBound k := by
      apply disp_le_bound hk _ hSeqN hn hE hpre
      omega
    have h4 : tn = 0 := Nat.eq_zero_of_dvd_of_lt hdvdN (by omega)
    omega

/-- The core-class corollary of Lemma 5: a non-descending
    realizer at which neither gate fires, with H < E, has
    displacement exactly t0, i.e. E * n = S - 2 * D * t0 over Int
    (so n = n(t0) = (S - 2*D*t0)/E). -/
theorem disp_core {D P E S k n m : Nat} {t : Int}
    (hEP : E + P = D) (hcf : D * m = P * n + S)
    (hm : (m : Int) = (n : Int) + 2 * t)
    (hk : 1 ≤ k) (hP : P = 3 ^ k) (hcross : P < D)
    (hn : 0 < n) (hpre : S ≤ k * 3 ^ (k - 1))
    (hcop : Nat.Coprime (2 * D) E)
    {t0 : Nat} (ht0 : IsDispResidue D S E t0)
    (hH : dispBound k < E) (ht0le : t0 ≤ dispBound k)
    (hh : Nat.gcd S E ≤ dispBound k ∨ Nat.gcd S E = E)
    (hnodesc : n ≤ m) :
    (m : Int) = (n : Int) + 2 * (t0 : Int)
      ∧ (E : Int) * (n : Int) = (S : Int) - 2 * (D : Int) * (t0 : Int) := by
  have hE : 0 < E := by omega
  have hSeq := disp_seq hEP hcf hm
  obtain ⟨hcong, _⟩ := disp_properties hSeq hcop ht0
  have htge : 0 ≤ t := by
    have hmn : (n : Int) ≤ (m : Int) := by exact_mod_cast hnodesc
    omega
  obtain ⟨tn, htn⟩ : ∃ tn : Nat, t = (tn : Int) :=
    ⟨t.toNat, (Int.toNat_of_nonneg htge).symm⟩
  have hSeqN : S = E * n + 2 * D * tn := by
    rw [htn] at hSeq
    exact_mod_cast hSeq
  have htn_eq : tn = t0 := by
    rcases Nat.eq_zero_or_pos tn with h0 | hpos
    · -- tn = 0: the congruence gives E | 2 * D * t0, hence t0 = 0
      rw [h0] at hSeqN
      have hS0 : S = E * n := by omega
      have hmod0 : (2 * D * t0) % E = 0 := by
        have h1 : S % E = 0 := by
          rw [hS0]
          exact Nat.mul_mod_right E n
        rw [← h1]
        exact ht0.2
      have hdvd : E ∣ 2 * D * t0 := Nat.dvd_of_mod_eq_zero hmod0
      have hcopE : Nat.Coprime E (2 * D) := Nat.coprime_comm.mp hcop
      have h2 : E ∣ t0 := by
        have h3 : E ∣ (2 * D) * t0 := hdvd
        exact hcopE.dvd_of_dvd_mul_left h3
      have h4 : t0 = 0 := Nat.eq_zero_of_dvd_of_lt h2 ht0.1
      omega
    · have hle : tn ≤ dispBound k := by
        apply disp_le_bound hk _ hSeqN hn hE hpre
        omega
      obtain ⟨q, hq⟩ := hcong
      rw [htn] at hq
      -- hq : (tn : Int) - (t0 : Int) = (E : Int) * q, with both
      -- tn, t0 <= H < E, so q = 0
      have hq0 : q = 0 := by
        by_contra hqne
        have h1 : (E : Int) ≤ |(E : Int) * q| := by
          rw [Int.abs_eq_natAbs, Int.natAbs_mul, Int.natAbs_natCast,
            Nat.cast_mul]
          have hq1 : 1 ≤ q.natAbs := Int.natAbs_pos.mpr hqne
          calc (E : Int) = (E : Int) * 1 := by ring
            _ ≤ (E : Int) * (q.natAbs : Int) :=
              Int.mul_le_mul_of_nonneg_left (by exact_mod_cast hq1)
                (by exact_mod_cast hE.le)
        have hleI : (tn : Int) ≤ (dispBound k : Int) := by exact_mod_cast hle
        have ht0I : (t0 : Int) ≤ (dispBound k : Int) := by exact_mod_cast ht0le
        have hHI : (dispBound k : Int) < (E : Int) := by exact_mod_cast hH
        have h3 : |(tn : Int) - (t0 : Int)| < (E : Int) :=
          abs_lt.mpr ⟨by omega, by omega⟩
        rw [hq] at h3
        exact (lt_irrefl _) (lt_of_lt_of_le h3 h1)
      have h1 : (tn : Int) - (t0 : Int) = 0 := by rw [hq, hq0]; ring
      have h2 : (tn : Int) = (t0 : Int) := by omega
      exact_mod_cast h2
  constructor
  · rw [hm, htn, htn_eq]
  · rw [htn, htn_eq] at hSeq
    omega

/-- The candidate bound from descent at a realizer, at the
    abstract level: if D * m = P * n + S with E + P = D, P < D,
    and m < n, then S + E <= n * E (the subtraction-free form of
    N = n * E - S >= E). The margin factors as D * (n - m). -/
theorem w4g_bound_of_descent {D P E S n m : Nat}
    (hEP : E + P = D) (hcf : D * m = P * n + S)
    (hdesc : m < n) (hcross : P < D) : S + E ≤ n * E := by
  have hcfI : (D : Int) * (m : Int) = (P : Int) * (n : Int) + (S : Int) := by
    exact_mod_cast hcf
  have hEI : (E : Int) = (D : Int) - (P : Int) := by
    have h1 : (E : Int) + (P : Int) = (D : Int) := by exact_mod_cast hEP
    omega
  have hfact : (n : Int) * (E : Int) - (S : Int)
      = (D : Int) * ((n : Int) - (m : Int)) := by
    rw [hEI, Int.mul_sub, Int.mul_sub,
      Int.mul_comm (n : Int) (D : Int), Int.mul_comm (n : Int) (P : Int)]
    omega
  have hge : (D : Int) ≤ (D : Int) * ((n : Int) - (m : Int)) := by
    have h1 : (1 : Int) ≤ (n : Int) - (m : Int) := by
      have h2 : (m : Int) < (n : Int) := by exact_mod_cast hdesc
      omega
    have hD : (0 : Int) ≤ (D : Int) := by exact_mod_cast Nat.zero_le D
    calc (D : Int) = (D : Int) * 1 := by ring
      _ ≤ (D : Int) * ((n : Int) - (m : Int)) :=
        Int.mul_le_mul_of_nonneg_left h1 hD
  have hED : (E : Int) ≤ (D : Int) := by omega
  have hfin : (S : Int) + (E : Int) ≤ (n : Int) * (E : Int) := by omega
  exact_mod_cast hfin

/-- 3^k is odd, in residue form. -/
theorem w4g_three_pow_mod_two : ∀ k : Nat, (3 ^ k) % 2 = 1 := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih => rw [pow_succ, Nat.mul_mod, ih]

/-- The prefix bound in the lab's vocabulary: for an abstract
    word a whose proper prefixes are all non-crossing
    (2^(A_j) <= 3^j for j < k), the closed-form sum satisfies
    SsumOf a k <= k * 3^(k-1) — the input Lemma 5(ii) consumes. -/
theorem SsumOf_le_bound (a : Nat → Nat) :
    ∀ k, (∀ j, j < k → 2 ^ cumAOf a j ≤ 3 ^ j)
      → SsumOf a k ≤ k * 3 ^ (k - 1) := by
  intro k
  induction k with
  | zero => intro _; exact Nat.zero_le _
  | succ k ih =>
    intro hpre
    have ih' := ih (fun j hj => hpre j (Nat.lt_succ_of_lt hj))
    have hstep : 2 ^ cumAOf a k ≤ 3 ^ k := hpre k (Nat.lt_succ_self k)
    rw [Nat.add_sub_cancel]
    show 3 * SsumOf a k + 2 ^ cumAOf a k ≤ (k + 1) * 3 ^ k
    rcases Nat.eq_zero_or_pos k with hk0 | hkpos
    · subst hk0
      show 3 * SsumOf a 0 + 2 ^ cumAOf a 0 ≤ 1 * 3 ^ 0
      have h1 : SsumOf a 0 = 0 := rfl
      have h2 : cumAOf a 0 = 0 := rfl
      rw [h1, h2]
      decide
    · have h3 : 3 ^ (k - 1) * 3 = 3 ^ k := by
        have e : k - 1 + 1 = k := Nat.sub_add_cancel hkpos
        conv_rhs => rw [← e]
        rw [pow_succ]
      have e1 : 3 * (k * 3 ^ (k - 1)) = k * 3 ^ k := by rw [← h3]; ring
      have e2 : (k + 1) * 3 ^ k = k * 3 ^ k + 3 ^ k := by ring
      calc 3 * SsumOf a k + 2 ^ cumAOf a k
          ≤ 3 * (k * 3 ^ (k - 1)) + 3 ^ k :=
            Nat.add_le_add (Nat.mul_le_mul (Nat.le_refl 3) ih') hstep
        _ = (k + 1) * 3 ^ k := by rw [e1, e2]

/-- Coprimality for a crossing word: gcd(2 * 2^A, 2^A - 3^k) = 1
    whenever 3^k < 2^A and A, k >= 1. Proved elementarily: the gcd
    divides the odd number 2^A - 3^k, hence is odd; an odd divisor
    of 2 * 2^A divides 2^A; a common divisor of 2^A and 3^k
    divides gcd(2^A, 3^k) = 1. -/
theorem coprime_two_mul_pow_sub {A k : Nat} (hA : 1 ≤ A) (hk : 1 ≤ k)
    (hcross : 3 ^ k < 2 ^ A) : Nat.Coprime (2 * 2 ^ A) (2 ^ A - 3 ^ k) := by
  have hP2 : (3 ^ k) % 2 = 1 := w4g_three_pow_mod_two k
  have hD2 : (2 ^ A) % 2 = 0 := by
    have e : A - 1 + 1 = A := Nat.sub_add_cancel hA
    have h : (2 : Nat) ^ A = 2 * 2 ^ (A - 1) := by
      conv_lhs => rw [← e]
      rw [pow_succ]; ring
    rw [h]
    exact Nat.mul_mod_right 2 _
  have hEP : (2 ^ A - 3 ^ k) + 3 ^ k = 2 ^ A :=
    Nat.sub_add_cancel (Nat.le_of_lt hcross)
  have hE2 : (2 ^ A - 3 ^ k) % 2 = 1 := by
    have hmod := Nat.add_mod (3 ^ k) (2 ^ A - 3 ^ k) 2
    rw [Nat.add_comm (3 ^ k) _, hEP, hP2, hD2] at hmod
    have hlt : (2 ^ A - 3 ^ k) % 2 < 2 := Nat.mod_lt _ (by decide)
    omega
  show Nat.gcd (2 * 2 ^ A) (2 ^ A - 3 ^ k) = 1
  set d := Nat.gcd (2 * 2 ^ A) (2 ^ A - 3 ^ k) with hd
  have hdE : d ∣ (2 ^ A - 3 ^ k) := by
    rw [hd]; exact Nat.gcd_dvd_right _ _
  have hd2D : d ∣ 2 * 2 ^ A := by
    rw [hd]; exact Nat.gcd_dvd_left _ _
  have hdpos : 0 < d :=
    Nat.pos_of_dvd_of_pos hdE (by omega : 0 < 2 ^ A - 3 ^ k)
  have hdodd : d % 2 = 1 := by
    have hlt : d % 2 < 2 := Nat.mod_lt _ (by decide)
    rcases (by omega : d % 2 = 0 ∨ d % 2 = 1) with h0 | h1
    · exfalso
      obtain ⟨q, hq⟩ := hdE
      have hqmod : (2 ^ A - 3 ^ k) % 2 = ((d % 2) * (q % 2)) % 2 := by
        rw [hq, Nat.mul_mod]
      rw [h0, zero_mul] at hqmod
      omega
    · exact h1
  have hdD : d ∣ 2 ^ A := by
    obtain ⟨q, hq⟩ := hd2D
    have hq0 : q % 2 = 0 := by
      have hlt : q % 2 < 2 := Nat.mod_lt _ (by decide)
      rcases (by omega : q % 2 = 0 ∨ q % 2 = 1) with h0 | h1
      · exact h0
      · exfalso
        have hqmod : (2 * 2 ^ A) % 2 = ((d % 2) * (q % 2)) % 2 := by
          rw [hq, Nat.mul_mod]
        rw [hdodd, h1] at hqmod
        have h02 : (2 * 2 ^ A) % 2 = 0 := Nat.mul_mod_right 2 _
        omega
    have hqeq : q = 2 * (q / 2) := by
      have h := Nat.div_add_mod q 2
      omega
    refine ⟨q / 2, ?_⟩
    have h2 : 2 * (2 ^ A) = 2 * (d * (q / 2)) := by
      calc 2 * (2 ^ A) = d * q := hq
        _ = 2 * (d * (q / 2)) := by
          conv_lhs => rw [hqeq]
          ring
    exact Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) h2
  have hdP : d ∣ 3 ^ k := by
    obtain ⟨u, hu⟩ := hdD
    obtain ⟨v, hv⟩ := hdE
    refine ⟨u - v, ?_⟩
    rw [Nat.mul_sub, ← hu, ← hv]
    exact (Nat.sub_sub_self (Nat.le_of_lt hcross)).symm
  have hd1 : d ∣ 1 := by
    have hcop : Nat.Coprime (2 ^ A) (3 ^ k) :=
      Nat.Coprime.pow A k (by decide)
    have h := Nat.dvd_gcd hdD hdP
    rwa [hcop.gcd_eq_one] at h
  exact Nat.dvd_one.mp hd1

/-- Lemma 5 assembled for an abstract word in the lab's
    vocabulary: for a first-crossing word a of length k (proper
    prefixes non-crossing, 3^k < 2^(A_k)) and a realizer n with
    endpoint m (both odd), the displacement residue t0 exists, each
    gate forces descent at the realizer, descent gives the
    candidate bound, and a non-descending realizer at which
    neither gate fires is pinned to n = n(t0). -/
theorem disp_gates_word (a : Nat → Nat) (k n m : Nat)
    (hk : 1 ≤ k) (ha : ∀ i, 1 ≤ a i)
    (hpre : ∀ j, j < k → 2 ^ cumAOf a j ≤ 3 ^ j)
    (hcross : 3 ^ k < 2 ^ cumAOf a k)
    (hcf : 2 ^ cumAOf a k * m = 3 ^ k * n + SsumOf a k)
    (hn : 0 < n) (hnodd : n % 2 = 1) (hmodd : m % 2 = 1) :
    ∃ t0, IsDispResidue (2 ^ cumAOf a k) (SsumOf a k)
        (2 ^ cumAOf a k - 3 ^ k) t0
      ∧ (dispBound k < t0 → m < n)
      ∧ (dispBound k < Nat.gcd (SsumOf a k) (2 ^ cumAOf a k - 3 ^ k)
          ∧ Nat.gcd (SsumOf a k) (2 ^ cumAOf a k - 3 ^ k)
            < 2 ^ cumAOf a k - 3 ^ k → m < n)
      ∧ (m < n → SsumOf a k + (2 ^ cumAOf a k - 3 ^ k)
          ≤ n * (2 ^ cumAOf a k - 3 ^ k))
      ∧ (n ≤ m → t0 ≤ dispBound k
          → (Nat.gcd (SsumOf a k) (2 ^ cumAOf a k - 3 ^ k)
              ≤ dispBound k
            ∨ Nat.gcd (SsumOf a k) (2 ^ cumAOf a k - 3 ^ k)
              = 2 ^ cumAOf a k - 3 ^ k)
          → dispBound k < 2 ^ cumAOf a k - 3 ^ k
          → (m : Int) = (n : Int) + 2 * (t0 : Int)
            ∧ ((2 ^ cumAOf a k - 3 ^ k : Nat) : Int) * (n : Int)
              = (SsumOf a k : Int)
                - 2 * ((2 ^ cumAOf a k : Nat) : Int) * (t0 : Int)) := by
  have hA : 1 ≤ cumAOf a k := le_trans hk (cumAOf_ge ha k)
  have hcop : Nat.Coprime (2 * 2 ^ cumAOf a k)
      (2 ^ cumAOf a k - 3 ^ k) :=
    coprime_two_mul_pow_sub hA hk hcross
  have hE : 0 < 2 ^ cumAOf a k - 3 ^ k := by omega
  obtain ⟨t0, ht0⟩ := dispResidue_exists hE hcop
  have hEP : (2 ^ cumAOf a k - 3 ^ k) + 3 ^ k = 2 ^ cumAOf a k :=
    Nat.sub_add_cancel (Nat.le_of_lt hcross)
  have hpreS : SsumOf a k ≤ k * 3 ^ (k - 1) := SsumOf_le_bound a k hpre
  -- the displacement of the realizer, from parity
  obtain ⟨t, ht⟩ : ∃ t : Int, (m : Int) = (n : Int) + 2 * t := by
    rcases le_total n m with h | h
    · refine ⟨(((m - n) / 2 : Nat) : Int), ?_⟩
      have hpar : (m - n) % 2 = 0 := by omega
      have hdiv : m - n = 2 * ((m - n) / 2) := by omega
      have e1 : ((m - n : Nat) : Int) = (m : Int) - (n : Int) :=
        Int.natCast_sub h
      rw [hdiv] at e1
      rw [Nat.cast_mul, Nat.cast_ofNat] at e1
      omega
    · refine ⟨-(((n - m) / 2 : Nat) : Int), ?_⟩
      have hpar : (n - m) % 2 = 0 := by omega
      have hdiv : n - m = 2 * ((n - m) / 2) := by omega
      have e1 : ((n - m : Nat) : Int) = (n : Int) - (m : Int) :=
        Int.natCast_sub h
      rw [hdiv] at e1
      rw [Nat.cast_mul, Nat.cast_ofNat] at e1
      omega
  refine ⟨t0, ht0, ?_, ?_, ?_, ?_⟩
  · intro hgate
    exact disp_t0_gate hEP hcf ht hk rfl hcross hn hpreS hcop ht0 hgate
  · intro hgate
    exact disp_h_gate hEP hcf ht hk rfl hcross hn hpreS hcop ht0 hgate
  · intro hdesc
    exact w4g_bound_of_descent hEP hcf hdesc hcross
  · intro hnodesc ht0le hh hH
    exact disp_core hEP hcf ht hk rfl hcross hn hpreS hcop ht0 hH ht0le
      hh hnodesc

end CollatzLab
