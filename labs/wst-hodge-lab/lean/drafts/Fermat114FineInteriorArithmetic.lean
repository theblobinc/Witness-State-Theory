import Mathlib

/-! Finite Farkas witnesses and conditional carrier-to-seed proof.
No toric geometry or Hodge realization theorem is asserted here. -/
namespace WST.Fermat114FineInterior
set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem fineA (a b c d e : ℚ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (he : 0 ≤ e)
    (hs : a+b+c+d+e=1) (h1 : 1 ≤ 2*b)
    (h2 : 1 ≤ a+c+3*d) (h3 : 1 ≤ a+3*c) : False := by
  linarith

theorem fineB (a b c d e : ℚ)
    (hs : a+b+c+d+e=1)
    (h1 : 1 ≤ 19*e) (h2 : 1 ≤ 2*d) (h3 : 1 ≤ b+5*c+e)
    (h4 : 1 ≤ a+5*b+e) (h5 : 1 ≤ 3*a+b+2*c) : False := by
  linarith

def hodgeCheck (a : List Nat) : Bool :=
  decide (a.length % 2 = 0) &&
  a.all (fun x => decide (0 < x ∧ x < 114)) &&
  (List.range 114).all (fun t =>
    if Nat.gcd t 114 = 1 then
      decide ((a.map (fun x => (t*x)%114)).sum = (a.length/2)*114)
    else true)

theorem normal_0_0 : 114 % 114 = (0 : Nat) := by decide
theorem normal_0_1 : 342 % 114 = (0 : Nat) := by decide
theorem normal_0_2 : 228 % 114 = (0 : Nat) := by decide
theorem normal_1_0 : 1938 % 114 = (0 : Nat) := by decide
theorem normal_1_1 : 114 % 114 = (0 : Nat) := by decide
theorem normal_1_2 : 342 % 114 = (0 : Nat) := by decide
theorem normal_1_3 : 228 % 114 = (0 : Nat) := by decide
theorem normal_1_4 : 114 % 114 = (0 : Nat) := by decide

theorem carrierHodge : hodgeCheck [39, 57, 63, 80, 103, 1, 25, 43, 57, 102] = true := by decide

theorem rescue1
    (R : List Nat → Prop)
    (surface : ∀ a, a.length = 4 → hodgeCheck a = true → R a)
    (carrier : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102])
    (perm : ∀ {a b}, a.Perm b → R b → R a)
    (join : ∀ {a b}, R a → R b → R (a ++ b))
    (cancel : ∀ {a x}, 0 < x → x < 114 → R (a ++ [x,114-x]) → R a) :
    R [1, 7, 78, 79, 86, 91] := by
  have s0 : R [12, 50, 88, 78] := surface [12, 50, 88, 78] (by decide) (by decide)
  have j0 : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102, 12, 50, 88, 78] := join carrier s0
  have s1 : R [13, 51, 89, 75] := surface [13, 51, 89, 75] (by decide) (by decide)
  have j1 : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102, 12, 50, 88, 78, 13, 51, 89, 75] := join j0 s1
  have s2 : R [7, 64, 71, 86] := surface [7, 64, 71, 86] (by decide) (by decide)
  have j2 : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102, 12, 50, 88, 78, 13, 51, 89, 75, 7, 64, 71, 86] := join j1 s2
  have s3 : R [11, 34, 91, 92] := surface [11, 34, 91, 92] (by decide) (by decide)
  have j3 : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102, 12, 50, 88, 78, 13, 51, 89, 75, 7, 64, 71, 86, 11, 34, 91, 92] := join j2 s3
  have s4 : R [101, 79, 26, 22] := surface [101, 79, 26, 22] (by decide) (by decide)
  have j4 : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102, 12, 50, 88, 78, 13, 51, 89, 75, 7, 64, 71, 86, 11, 34, 91, 92, 101, 79, 26, 22] := join j3 s4
  have p0 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102, 13, 101, 22, 92, 25, 89, 26, 88, 34, 80, 39, 75, 43, 71, 50, 64, 51, 63, 57, 57] := perm (by decide) j4
  have p1 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102, 13, 101, 22, 92, 25, 89, 26, 88, 34, 80, 39, 75, 43, 71, 50, 64, 51, 63] := cancel (x := 57) (by decide) (by decide) p0
  have p2 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102, 13, 101, 22, 92, 25, 89, 26, 88, 34, 80, 39, 75, 43, 71, 50, 64] := cancel (x := 51) (by decide) (by decide) p1
  have p3 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102, 13, 101, 22, 92, 25, 89, 26, 88, 34, 80, 39, 75, 43, 71] := cancel (x := 50) (by decide) (by decide) p2
  have p4 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102, 13, 101, 22, 92, 25, 89, 26, 88, 34, 80, 39, 75] := cancel (x := 43) (by decide) (by decide) p3
  have p5 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102, 13, 101, 22, 92, 25, 89, 26, 88, 34, 80] := cancel (x := 39) (by decide) (by decide) p4
  have p6 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102, 13, 101, 22, 92, 25, 89, 26, 88] := cancel (x := 34) (by decide) (by decide) p5
  have p7 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102, 13, 101, 22, 92, 25, 89] := cancel (x := 26) (by decide) (by decide) p6
  have p8 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102, 13, 101, 22, 92] := cancel (x := 25) (by decide) (by decide) p7
  have p9 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102, 13, 101] := cancel (x := 22) (by decide) (by decide) p8
  have p10 : R [1, 7, 78, 79, 86, 91, 11, 103, 12, 102] := cancel (x := 13) (by decide) (by decide) p9
  have p11 : R [1, 7, 78, 79, 86, 91, 11, 103] := cancel (x := 12) (by decide) (by decide) p10
  have p12 : R [1, 7, 78, 79, 86, 91] := cancel (x := 11) (by decide) (by decide) p11
  exact p12

theorem rescue2
    (R : List Nat → Prop)
    (surface : ∀ a, a.length = 4 → hodgeCheck a = true → R a)
    (carrier : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102])
    (perm : ∀ {a b}, a.Perm b → R b → R a)
    (join : ∀ {a b}, R a → R b → R (a ++ b))
    (cancel : ∀ {a x}, 0 < x → x < 114 → R (a ++ [x,114-x]) → R a) :
    R [1, 13, 43, 72, 103, 110] := by
  have s0 : R [110, 72, 34, 12] := surface [110, 72, 34, 12] (by decide) (by decide)
  have j0 : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102, 110, 72, 34, 12] := join carrier s0
  have s1 : R [13, 51, 89, 75] := surface [13, 51, 89, 75] (by decide) (by decide)
  have j1 : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102, 110, 72, 34, 12, 13, 51, 89, 75] := join j0 s1
  have p0 : R [1, 13, 43, 72, 103, 110, 12, 102, 25, 89, 34, 80, 39, 75, 51, 63, 57, 57] := perm (by decide) j1
  have p1 : R [1, 13, 43, 72, 103, 110, 12, 102, 25, 89, 34, 80, 39, 75, 51, 63] := cancel (x := 57) (by decide) (by decide) p0
  have p2 : R [1, 13, 43, 72, 103, 110, 12, 102, 25, 89, 34, 80, 39, 75] := cancel (x := 51) (by decide) (by decide) p1
  have p3 : R [1, 13, 43, 72, 103, 110, 12, 102, 25, 89, 34, 80] := cancel (x := 39) (by decide) (by decide) p2
  have p4 : R [1, 13, 43, 72, 103, 110, 12, 102, 25, 89] := cancel (x := 34) (by decide) (by decide) p3
  have p5 : R [1, 13, 43, 72, 103, 110, 12, 102] := cancel (x := 25) (by decide) (by decide) p4
  have p6 : R [1, 13, 43, 72, 103, 110] := cancel (x := 12) (by decide) (by decide) p5
  exact p6

theorem rescue3
    (R : List Nat → Prop)
    (surface : ∀ a, a.length = 4 → hodgeCheck a = true → R a)
    (carrier : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102])
    (perm : ∀ {a b}, a.Perm b → R b → R a)
    (join : ∀ {a b}, R a → R b → R (a ++ b))
    (cancel : ∀ {a x}, 0 < x → x < 114 → R (a ++ [x,114-x]) → R a) :
    R [1, 13, 43, 80, 102, 103] := by
  have s0 : R [13, 51, 89, 75] := surface [13, 51, 89, 75] (by decide) (by decide)
  have j0 : R [39, 57, 63, 80, 103, 1, 25, 43, 57, 102, 13, 51, 89, 75] := join carrier s0
  have p0 : R [1, 13, 43, 80, 102, 103, 25, 89, 39, 75, 51, 63, 57, 57] := perm (by decide) j0
  have p1 : R [1, 13, 43, 80, 102, 103, 25, 89, 39, 75, 51, 63] := cancel (x := 57) (by decide) (by decide) p0
  have p2 : R [1, 13, 43, 80, 102, 103, 25, 89, 39, 75] := cancel (x := 51) (by decide) (by decide) p1
  have p3 : R [1, 13, 43, 80, 102, 103, 25, 89] := cancel (x := 39) (by decide) (by decide) p2
  have p4 : R [1, 13, 43, 80, 102, 103] := cancel (x := 25) (by decide) (by decide) p3
  exact p4

#print axioms fineA
#print axioms fineB
#print axioms rescue1
#print axioms rescue2
#print axioms rescue3
end WST.Fermat114FineInterior
