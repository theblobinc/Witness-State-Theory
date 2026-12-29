import Mathlib

/-! Exact finite arithmetic certificate. The geometric predicate and its
closure rules are parameters, not geometric theorems proved by this file. -/
namespace WST.Fermat168Rescue
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def hodgeCheck (a : List Nat) : Bool :=
  decide (a.length % 2 = 0) &&
  a.all (fun x => decide (0 < x ∧ x < 168)) &&
  (List.range 168).all (fun t =>
    if Nat.gcd t 168 = 1 then
      decide ((a.map (fun x => (t*x)%168)).sum = (a.length/2)*168)
    else true)

theorem rescue
    (R : List Nat → Prop)
    (surface : ∀ a, a.length = 4 → hodgeCheck a = true → R a)
    (standard7 : R [7, 31, 55, 79, 103, 127, 151, 119])
    (perm : ∀ {a b}, a.Perm b → R b → R a)
    (join : ∀ {a b}, R a → R b → R (a ++ b))
    (cancel : ∀ {a x}, 0 < x → x < 168 → R (a ++ [x,168-x]) → R a) :
    R [1,25,79,121,127,151] := by
  have f0 : R [1, 85, 166, 84] := surface [1, 85, 166, 84] (by decide) (by decide)
  have f1 : R [159, 75, 18, 84] := surface [159, 75, 18, 84] (by decide) (by decide)
  have f2 : R [29, 113, 110, 84] := surface [29, 113, 110, 84] (by decide) (by decide)
  have f3 : R [9, 65, 121, 141] := surface [9, 65, 121, 141] (by decide) (by decide)
  have f4 : R [25, 81, 137, 93] := surface [25, 81, 137, 93] (by decide) (by decide)
  have f5 : R [27, 83, 139, 87] := surface [27, 83, 139, 87] (by decide) (by decide)
  have f6 : R [7, 31, 55, 79, 103, 127, 151, 119] := standard7
  have f7 : R [2, 58, 126, 150] := surface [2, 58, 126, 150] (by decide) (by decide)
  have f8 : R [161, 84, 49, 42] := surface [161, 84, 49, 42] (by decide) (by decide)
  have h0 : R [159, 75, 18, 84] := f1
  have h1 : R [18, 75, 84, 159] := perm (by decide) h0
  have h2 : R [18, 75, 84, 159, 2, 58, 126, 150] := join h1 f7
  have h3 : R [2, 58, 75, 84, 126, 159, 18, 150] := perm (by decide) h2
  have h4 : R [2, 58, 75, 84, 126, 159] := cancel (x := 18) (by decide) (by decide) h3
  have h5 : R [2, 58, 75, 84, 126, 159, 161, 84, 49, 42] := join h4 f8
  have h6 : R [2, 49, 58, 75, 159, 161, 42, 126, 84, 84] := perm (by decide) h5
  have h7 : R [2, 49, 58, 75, 159, 161, 42, 126] := cancel (x := 84) (by decide) (by decide) h6
  have h8 : R [2, 49, 58, 75, 159, 161] := cancel (x := 42) (by decide) (by decide) h7
  have h9 : R [2, 49, 58, 75, 159, 161, 7, 31, 55, 79, 103, 127, 151, 119] := join h8 f6
  have h10 : R [2, 31, 55, 58, 75, 79, 103, 127, 151, 159, 7, 161, 49, 119] := perm (by decide) h9
  have h11 : R [2, 31, 55, 58, 75, 79, 103, 127, 151, 159, 7, 161] := cancel (x := 49) (by decide) (by decide) h10
  have h12 : R [2, 31, 55, 58, 75, 79, 103, 127, 151, 159] := cancel (x := 7) (by decide) (by decide) h11
  have h13 : R [2, 31, 55, 58, 75, 79, 103, 127, 151, 159, 9, 65, 121, 141] := join h12 f3
  have h14 : R [2, 31, 55, 58, 75, 79, 121, 127, 141, 151, 9, 159, 65, 103] := perm (by decide) h13
  have h15 : R [2, 31, 55, 58, 75, 79, 121, 127, 141, 151, 9, 159] := cancel (x := 65) (by decide) (by decide) h14
  have h16 : R [2, 31, 55, 58, 75, 79, 121, 127, 141, 151] := cancel (x := 9) (by decide) (by decide) h15
  have h17 : R [2, 31, 55, 58, 75, 79, 121, 127, 141, 151, 29, 113, 110, 84] := join h16 f2
  have h18 : R [2, 29, 31, 75, 79, 84, 121, 127, 141, 151, 55, 113, 58, 110] := perm (by decide) h17
  have h19 : R [2, 29, 31, 75, 79, 84, 121, 127, 141, 151, 55, 113] := cancel (x := 58) (by decide) (by decide) h18
  have h20 : R [2, 29, 31, 75, 79, 84, 121, 127, 141, 151] := cancel (x := 55) (by decide) (by decide) h19
  have h21 : R [2, 29, 31, 75, 79, 84, 121, 127, 141, 151, 1, 85, 166, 84] := join h20 f0
  have h22 : R [1, 29, 31, 75, 79, 85, 121, 127, 141, 151, 2, 166, 84, 84] := perm (by decide) h21
  have h23 : R [1, 29, 31, 75, 79, 85, 121, 127, 141, 151, 2, 166] := cancel (x := 84) (by decide) (by decide) h22
  have h24 : R [1, 29, 31, 75, 79, 85, 121, 127, 141, 151] := cancel (x := 2) (by decide) (by decide) h23
  have h25 : R [1, 29, 31, 75, 79, 85, 121, 127, 141, 151, 25, 81, 137, 93] := join h24 f4
  have h26 : R [1, 25, 29, 79, 81, 85, 121, 127, 141, 151, 31, 137, 75, 93] := perm (by decide) h25
  have h27 : R [1, 25, 29, 79, 81, 85, 121, 127, 141, 151, 31, 137] := cancel (x := 75) (by decide) (by decide) h26
  have h28 : R [1, 25, 29, 79, 81, 85, 121, 127, 141, 151] := cancel (x := 31) (by decide) (by decide) h27
  have h29 : R [1, 25, 29, 79, 81, 85, 121, 127, 141, 151, 27, 83, 139, 87] := join h28 f5
  have h30 : R [1, 25, 79, 121, 127, 151, 27, 141, 29, 139, 81, 87, 83, 85] := perm (by decide) h29
  have h31 : R [1, 25, 79, 121, 127, 151, 27, 141, 29, 139, 81, 87] := cancel (x := 83) (by decide) (by decide) h30
  have h32 : R [1, 25, 79, 121, 127, 151, 27, 141, 29, 139] := cancel (x := 81) (by decide) (by decide) h31
  have h33 : R [1, 25, 79, 121, 127, 151, 27, 141] := cancel (x := 29) (by decide) (by decide) h32
  have h34 : R [1, 25, 79, 121, 127, 151] := cancel (x := 27) (by decide) (by decide) h33
  exact h34

#print axioms rescue
end WST.Fermat168Rescue
