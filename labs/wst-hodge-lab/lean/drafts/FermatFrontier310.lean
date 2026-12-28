import Mathlib

/-! Literal arithmetic certificates; geometric rules and anchors are hypotheses. -/
namespace WST.FermatFrontier310
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def hodgeCheck (m : Nat) (a : List Nat) : Bool :=
  decide (a.length % 2 = 0) && a.all (fun x => decide (0 < x ∧ x < m)) &&
  (List.range m).all (fun t => if Nat.gcd t m = 1 then
    decide ((a.map (fun x => (t*x)%m)).sum = (a.length/2)*m) else true)

theorem rescue_210_0
    (R : List Nat → Prop)
    (surface : ∀ a, a.length = 4 → hodgeCheck 210 a = true → R a)
    (perm : ∀ {a b}, a.Perm b → R b → R a)
    (join : ∀ {a b}, R a → R b → R (a ++ b))
    (cancel : ∀ {a x}, 0 < x → x < 210 → R (a ++ [x,210-x]) → R a)
    (anchor4 : R [204, 174, 144, 114, 84, 54, 24, 42])
    (anchor10 : R [1, 31, 61, 91, 121, 151, 181, 203])
    : R [1, 79, 109, 121, 151, 169] := by
  have f0 : R [4, 109, 202, 105] := surface [4, 109, 202, 105] (by decide) (by decide)
  have f1 : R [8, 78, 148, 186] := surface [8, 78, 148, 186] (by decide) (by decide)
  have f2 : R [6, 76, 146, 192] := surface [6, 76, 146, 192] (by decide) (by decide)
  have f3 : R [201, 96, 18, 105] := surface [201, 96, 18, 105] (by decide) (by decide)
  have f4 : R [204, 174, 144, 114, 84, 54, 24, 42] := anchor4
  have f5 : R [196, 126, 56, 42] := surface [196, 126, 56, 42] (by decide) (by decide)
  have f6 : R [14, 119, 182, 105] := surface [14, 119, 182, 105] (by decide) (by decide)
  have f7 : R [28, 133, 154, 105] := surface [28, 133, 154, 105] (by decide) (by decide)
  have f8 : R [9, 79, 149, 183] := surface [9, 79, 149, 183] (by decide) (by decide)
  have f9 : R [27, 132, 156, 105] := surface [27, 132, 156, 105] (by decide) (by decide)
  have f10 : R [1, 31, 61, 91, 121, 151, 181, 203] := anchor10
  have f11 : R [29, 134, 152, 105] := surface [29, 134, 152, 105] (by decide) (by decide)
  have f12 : R [179, 74, 62, 105] := surface [179, 74, 62, 105] (by decide) (by decide)
  have f13 : R [7, 77, 147, 189] := surface [7, 77, 147, 189] (by decide) (by decide)
  have f14 : R [21, 126, 168, 105] := surface [21, 126, 168, 105] (by decide) (by decide)
  have f15 : R [168, 63, 84, 105] := surface [168, 63, 84, 105] (by decide) (by decide)
  have f16 : R [198, 128, 58, 36] := surface [198, 128, 58, 36] (by decide) (by decide)
  have f17 : R [169, 64, 82, 105] := surface [169, 64, 82, 105] (by decide) (by decide)
  have f18 : R [206, 136, 66, 12] := surface [206, 136, 66, 12] (by decide) (by decide)
  have h0 : R [4, 105, 109, 202] := perm (by decide) f0
  have h1 : R [4, 105, 109, 202, 8, 78, 148, 186] := join h0 f1
  have h2 : R [4, 78, 105, 109, 148, 186, 8, 202] := perm (by decide) h1
  have h3 : R [4, 78, 105, 109, 148, 186] := cancel (x := 8) (by decide) (by decide) h2
  have h4 : R [4, 78, 105, 109, 148, 186, 27, 132, 156, 105] := join h3 f9
  have h5 : R [4, 27, 109, 148, 156, 186, 105, 105, 78, 132] := perm (by decide) h4
  have h6 : R [4, 27, 109, 148, 156, 186, 105, 105] := cancel (x := 78) (by decide) (by decide) h5
  have h7 : R [4, 27, 109, 148, 156, 186] := cancel (x := 105) (by decide) (by decide) h6
  have h8 : R [4, 27, 109, 148, 156, 186, 9, 79, 149, 183] := join h7 f8
  have h9 : R [4, 9, 79, 109, 148, 149, 156, 186, 27, 183] := perm (by decide) h8
  have h10 : R [4, 9, 79, 109, 148, 149, 156, 186] := cancel (x := 27) (by decide) (by decide) h9
  have h11 : R [4, 9, 79, 109, 148, 149, 156, 186, 201, 96, 18, 105] := join h10 f3
  have h12 : R [4, 18, 79, 96, 105, 109, 148, 149, 156, 186, 9, 201] := perm (by decide) h11
  have h13 : R [4, 18, 79, 96, 105, 109, 148, 149, 156, 186] := cancel (x := 9) (by decide) (by decide) h12
  have h14 : R [4, 18, 79, 96, 105, 109, 148, 149, 156, 186, 179, 74, 62, 105] := join h13 f12
  have h15 : R [4, 18, 74, 79, 96, 109, 149, 156, 179, 186, 105, 105, 62, 148] := perm (by decide) h14
  have h16 : R [4, 18, 74, 79, 96, 109, 149, 156, 179, 186, 105, 105] := cancel (x := 62) (by decide) (by decide) h15
  have h17 : R [4, 18, 74, 79, 96, 109, 149, 156, 179, 186] := cancel (x := 105) (by decide) (by decide) h16
  have h18 : R [4, 18, 74, 79, 96, 109, 149, 156, 179, 186, 206, 136, 66, 12] := join h17 f18
  have h19 : R [12, 18, 66, 79, 96, 109, 149, 156, 179, 186, 74, 136, 4, 206] := perm (by decide) h18
  have h20 : R [12, 18, 66, 79, 96, 109, 149, 156, 179, 186, 74, 136] := cancel (x := 4) (by decide) (by decide) h19
  have h21 : R [12, 18, 66, 79, 96, 109, 149, 156, 179, 186] := cancel (x := 74) (by decide) (by decide) h20
  have h22 : R [12, 18, 66, 79, 96, 109, 149, 156, 179, 186, 204, 174, 144, 114, 84, 54, 24, 42] := join h21 f4
  have h23 : R [12, 18, 42, 79, 84, 109, 149, 174, 179, 204, 96, 114, 66, 144, 54, 156, 24, 186] := perm (by decide) h22
  have h24 : R [12, 18, 42, 79, 84, 109, 149, 174, 179, 204, 96, 114, 66, 144, 54, 156] := cancel (x := 24) (by decide) (by decide) h23
  have h25 : R [12, 18, 42, 79, 84, 109, 149, 174, 179, 204, 96, 114, 66, 144] := cancel (x := 54) (by decide) (by decide) h24
  have h26 : R [12, 18, 42, 79, 84, 109, 149, 174, 179, 204, 96, 114] := cancel (x := 66) (by decide) (by decide) h25
  have h27 : R [12, 18, 42, 79, 84, 109, 149, 174, 179, 204] := cancel (x := 96) (by decide) (by decide) h26
  have h28 : R [12, 18, 42, 79, 84, 109, 149, 174, 179, 204, 6, 76, 146, 192] := join h27 f2
  have h29 : R [12, 42, 76, 79, 84, 109, 146, 149, 174, 179, 18, 192, 6, 204] := perm (by decide) h28
  have h30 : R [12, 42, 76, 79, 84, 109, 146, 149, 174, 179, 18, 192] := cancel (x := 6) (by decide) (by decide) h29
  have h31 : R [12, 42, 76, 79, 84, 109, 146, 149, 174, 179] := cancel (x := 18) (by decide) (by decide) h30
  have h32 : R [12, 42, 76, 79, 84, 109, 146, 149, 174, 179, 21, 126, 168, 105] := join h31 f14
  have h33 : R [12, 21, 76, 79, 105, 109, 146, 149, 174, 179, 84, 126, 42, 168] := perm (by decide) h32
  have h34 : R [12, 21, 76, 79, 105, 109, 146, 149, 174, 179, 84, 126] := cancel (x := 42) (by decide) (by decide) h33
  have h35 : R [12, 21, 76, 79, 105, 109, 146, 149, 174, 179] := cancel (x := 84) (by decide) (by decide) h34
  have h36 : R [12, 21, 76, 79, 105, 109, 146, 149, 174, 179, 29, 134, 152, 105] := join h35 f11
  have h37 : R [12, 21, 29, 79, 109, 146, 149, 152, 174, 179, 105, 105, 76, 134] := perm (by decide) h36
  have h38 : R [12, 21, 29, 79, 109, 146, 149, 152, 174, 179, 105, 105] := cancel (x := 76) (by decide) (by decide) h37
  have h39 : R [12, 21, 29, 79, 109, 146, 149, 152, 174, 179] := cancel (x := 105) (by decide) (by decide) h38
  have h40 : R [12, 21, 29, 79, 109, 146, 149, 152, 174, 179, 198, 128, 58, 36] := join h39 f16
  have h41 : R [21, 29, 79, 109, 128, 146, 149, 179, 58, 152, 36, 174, 12, 198] := perm (by decide) h40
  have h42 : R [21, 29, 79, 109, 128, 146, 149, 179, 58, 152, 36, 174] := cancel (x := 12) (by decide) (by decide) h41
  have h43 : R [21, 29, 79, 109, 128, 146, 149, 179, 58, 152] := cancel (x := 36) (by decide) (by decide) h42
  have h44 : R [21, 29, 79, 109, 128, 146, 149, 179] := cancel (x := 58) (by decide) (by decide) h43
  have h45 : R [21, 29, 79, 109, 128, 146, 149, 179, 169, 64, 82, 105] := join h44 f17
  have h46 : R [21, 29, 79, 105, 109, 149, 169, 179, 82, 128, 64, 146] := perm (by decide) h45
  have h47 : R [21, 29, 79, 105, 109, 149, 169, 179, 82, 128] := cancel (x := 64) (by decide) (by decide) h46
  have h48 : R [21, 29, 79, 105, 109, 149, 169, 179] := cancel (x := 82) (by decide) (by decide) h47
  have h49 : R [21, 29, 79, 105, 109, 149, 169, 179, 14, 119, 182, 105] := join h48 f6
  have h50 : R [14, 21, 29, 79, 109, 119, 149, 169, 179, 182, 105, 105] := perm (by decide) h49
  have h51 : R [14, 21, 29, 79, 109, 119, 149, 169, 179, 182] := cancel (x := 105) (by decide) (by decide) h50
  have h52 : R [14, 21, 29, 79, 109, 119, 149, 169, 179, 182, 1, 31, 61, 91, 121, 151, 181, 203] := join h51 f10
  have h53 : R [1, 14, 21, 79, 109, 121, 151, 169, 182, 203, 91, 119, 61, 149, 31, 179, 29, 181] := perm (by decide) h52
  have h54 : R [1, 14, 21, 79, 109, 121, 151, 169, 182, 203, 91, 119, 61, 149, 31, 179] := cancel (x := 29) (by decide) (by decide) h53
  have h55 : R [1, 14, 21, 79, 109, 121, 151, 169, 182, 203, 91, 119, 61, 149] := cancel (x := 31) (by decide) (by decide) h54
  have h56 : R [1, 14, 21, 79, 109, 121, 151, 169, 182, 203, 91, 119] := cancel (x := 61) (by decide) (by decide) h55
  have h57 : R [1, 14, 21, 79, 109, 121, 151, 169, 182, 203] := cancel (x := 91) (by decide) (by decide) h56
  have h58 : R [1, 14, 21, 79, 109, 121, 151, 169, 182, 203, 7, 77, 147, 189] := join h57 f13
  have h59 : R [1, 14, 77, 79, 109, 121, 147, 151, 169, 182, 21, 189, 7, 203] := perm (by decide) h58
  have h60 : R [1, 14, 77, 79, 109, 121, 147, 151, 169, 182, 21, 189] := cancel (x := 7) (by decide) (by decide) h59
  have h61 : R [1, 14, 77, 79, 109, 121, 147, 151, 169, 182] := cancel (x := 21) (by decide) (by decide) h60
  have h62 : R [1, 14, 77, 79, 109, 121, 147, 151, 169, 182, 28, 133, 154, 105] := join h61 f7
  have h63 : R [1, 14, 79, 105, 109, 121, 147, 151, 154, 169, 77, 133, 28, 182] := perm (by decide) h62
  have h64 : R [1, 14, 79, 105, 109, 121, 147, 151, 154, 169, 77, 133] := cancel (x := 28) (by decide) (by decide) h63
  have h65 : R [1, 14, 79, 105, 109, 121, 147, 151, 154, 169] := cancel (x := 77) (by decide) (by decide) h64
  have h66 : R [1, 14, 79, 105, 109, 121, 147, 151, 154, 169, 196, 126, 56, 42] := join h65 f5
  have h67 : R [1, 42, 79, 105, 109, 121, 126, 147, 151, 169, 56, 154, 14, 196] := perm (by decide) h66
  have h68 : R [1, 42, 79, 105, 109, 121, 126, 147, 151, 169, 56, 154] := cancel (x := 14) (by decide) (by decide) h67
  have h69 : R [1, 42, 79, 105, 109, 121, 126, 147, 151, 169] := cancel (x := 56) (by decide) (by decide) h68
  have h70 : R [1, 42, 79, 105, 109, 121, 126, 147, 151, 169, 168, 63, 84, 105] := join h69 f15
  have h71 : R [1, 79, 109, 121, 151, 169, 105, 105, 84, 126, 63, 147, 42, 168] := perm (by decide) h70
  have h72 : R [1, 79, 109, 121, 151, 169, 105, 105, 84, 126, 63, 147] := cancel (x := 42) (by decide) (by decide) h71
  have h73 : R [1, 79, 109, 121, 151, 169, 105, 105, 84, 126] := cancel (x := 63) (by decide) (by decide) h72
  have h74 : R [1, 79, 109, 121, 151, 169, 105, 105] := cancel (x := 84) (by decide) (by decide) h73
  have h75 : R [1, 79, 109, 121, 151, 169] := cancel (x := 105) (by decide) (by decide) h74
  exact h75
#print axioms rescue_210_0

theorem rescue_210_1
    (R : List Nat → Prop)
    (surface : ∀ a, a.length = 4 → hodgeCheck 210 a = true → R a)
    (perm : ∀ {a b}, a.Perm b → R b → R a)
    (join : ∀ {a b}, R a → R b → R (a ++ b))
    (cancel : ∀ {a x}, 0 < x → x < 210 → R (a ++ [x,210-x]) → R a)
    (anchor5 : R [3, 45, 87, 129, 171, 195])
    (anchor6 : R [6, 36, 66, 96, 126, 156, 186, 168])
    (anchor9 : R [207, 150, 138, 84, 27, 24])
    : R [2, 9, 129, 142, 168, 180] := by
  have f0 : R [9, 114, 192, 105] := surface [9, 114, 192, 105] (by decide) (by decide)
  have f1 : R [18, 123, 174, 105] := surface [18, 123, 174, 105] (by decide) (by decide)
  have f2 : R [15, 120, 180, 105] := surface [15, 120, 180, 105] (by decide) (by decide)
  have f3 : R [39, 144, 132, 105] := surface [39, 144, 132, 105] (by decide) (by decide)
  have f4 : R [165, 60, 90, 105] := surface [165, 60, 90, 105] (by decide) (by decide)
  have f5 : R [3, 45, 87, 129, 171, 195] := anchor5
  have f6 : R [6, 36, 66, 96, 126, 156, 186, 168] := anchor6
  have f7 : R [2, 72, 142, 204] := surface [2, 72, 142, 204] (by decide) (by decide)
  have f8 : R [183, 78, 54, 105] := surface [183, 78, 54, 105] (by decide) (by decide)
  have f9 : R [207, 150, 138, 84, 27, 24] := anchor9
  have h0 : R [9, 105, 114, 192] := perm (by decide) f0
  have h1 : R [9, 105, 114, 192, 18, 123, 174, 105] := join h0 f1
  have h2 : R [9, 114, 123, 174, 105, 105, 18, 192] := perm (by decide) h1
  have h3 : R [9, 114, 123, 174, 105, 105] := cancel (x := 18) (by decide) (by decide) h2
  have h4 : R [9, 114, 123, 174] := cancel (x := 105) (by decide) (by decide) h3
  have h5 : R [9, 114, 123, 174, 15, 120, 180, 105] := join h4 f2
  have h6 : R [9, 15, 105, 114, 120, 123, 174, 180] := perm (by decide) h5
  have h7 : R [9, 15, 105, 114, 120, 123, 174, 180, 165, 60, 90, 105] := join h6 f4
  have h8 : R [9, 15, 60, 114, 123, 165, 174, 180, 105, 105, 90, 120] := perm (by decide) h7
  have h9 : R [9, 15, 60, 114, 123, 165, 174, 180, 105, 105] := cancel (x := 90) (by decide) (by decide) h8
  have h10 : R [9, 15, 60, 114, 123, 165, 174, 180] := cancel (x := 105) (by decide) (by decide) h9
  have h11 : R [9, 15, 60, 114, 123, 165, 174, 180, 3, 45, 87, 129, 171, 195] := join h10 f5
  have h12 : R [3, 9, 60, 114, 129, 171, 174, 180, 87, 123, 45, 165, 15, 195] := perm (by decide) h11
  have h13 : R [3, 9, 60, 114, 129, 171, 174, 180, 87, 123, 45, 165] := cancel (x := 15) (by decide) (by decide) h12
  have h14 : R [3, 9, 60, 114, 129, 171, 174, 180, 87, 123] := cancel (x := 45) (by decide) (by decide) h13
  have h15 : R [3, 9, 60, 114, 129, 171, 174, 180] := cancel (x := 87) (by decide) (by decide) h14
  have h16 : R [3, 9, 60, 114, 129, 171, 174, 180, 39, 144, 132, 105] := join h15 f3
  have h17 : R [3, 9, 60, 105, 114, 129, 132, 144, 174, 180, 39, 171] := perm (by decide) h16
  have h18 : R [3, 9, 60, 105, 114, 129, 132, 144, 174, 180] := cancel (x := 39) (by decide) (by decide) h17
  have h19 : R [3, 9, 60, 105, 114, 129, 132, 144, 174, 180, 183, 78, 54, 105] := join h18 f8
  have h20 : R [3, 9, 54, 60, 114, 129, 144, 174, 180, 183, 105, 105, 78, 132] := perm (by decide) h19
  have h21 : R [3, 9, 54, 60, 114, 129, 144, 174, 180, 183, 105, 105] := cancel (x := 78) (by decide) (by decide) h20
  have h22 : R [3, 9, 54, 60, 114, 129, 144, 174, 180, 183] := cancel (x := 105) (by decide) (by decide) h21
  have h23 : R [3, 9, 54, 60, 114, 129, 144, 174, 180, 183, 6, 36, 66, 96, 126, 156, 186, 168] := join h22 f6
  have h24 : R [3, 6, 9, 60, 126, 129, 168, 180, 183, 186, 96, 114, 66, 144, 54, 156, 36, 174] := perm (by decide) h23
  have h25 : R [3, 6, 9, 60, 126, 129, 168, 180, 183, 186, 96, 114, 66, 144, 54, 156] := cancel (x := 36) (by decide) (by decide) h24
  have h26 : R [3, 6, 9, 60, 126, 129, 168, 180, 183, 186, 96, 114, 66, 144] := cancel (x := 54) (by decide) (by decide) h25
  have h27 : R [3, 6, 9, 60, 126, 129, 168, 180, 183, 186, 96, 114] := cancel (x := 66) (by decide) (by decide) h26
  have h28 : R [3, 6, 9, 60, 126, 129, 168, 180, 183, 186] := cancel (x := 96) (by decide) (by decide) h27
  have h29 : R [3, 6, 9, 60, 126, 129, 168, 180, 183, 186, 207, 150, 138, 84, 27, 24] := join h28 f9
  have h30 : R [6, 9, 129, 138, 168, 180, 84, 126, 60, 150, 27, 183, 24, 186, 3, 207] := perm (by decide) h29
  have h31 : R [6, 9, 129, 138, 168, 180, 84, 126, 60, 150, 27, 183, 24, 186] := cancel (x := 3) (by decide) (by decide) h30
  have h32 : R [6, 9, 129, 138, 168, 180, 84, 126, 60, 150, 27, 183] := cancel (x := 24) (by decide) (by decide) h31
  have h33 : R [6, 9, 129, 138, 168, 180, 84, 126, 60, 150] := cancel (x := 27) (by decide) (by decide) h32
  have h34 : R [6, 9, 129, 138, 168, 180, 84, 126] := cancel (x := 60) (by decide) (by decide) h33
  have h35 : R [6, 9, 129, 138, 168, 180] := cancel (x := 84) (by decide) (by decide) h34
  have h36 : R [6, 9, 129, 138, 168, 180, 2, 72, 142, 204] := join h35 f7
  have h37 : R [2, 9, 129, 142, 168, 180, 72, 138, 6, 204] := perm (by decide) h36
  have h38 : R [2, 9, 129, 142, 168, 180, 72, 138] := cancel (x := 6) (by decide) (by decide) h37
  have h39 : R [2, 9, 129, 142, 168, 180] := cancel (x := 72) (by decide) (by decide) h38
  exact h39
#print axioms rescue_210_1

theorem rescue_220_5
    (R : List Nat → Prop)
    (surface : ∀ a, a.length = 4 → hodgeCheck 220 a = true → R a)
    (perm : ∀ {a b}, a.Perm b → R b → R a)
    (join : ∀ {a b}, R a → R b → R (a ++ b))
    (cancel : ∀ {a x}, 0 < x → x < 220 → R (a ++ [x,220-x]) → R a)
    (anchor0 : R [2, 62, 110, 142, 162, 182])
    : R [1, 62, 111, 142, 162, 182] := by
  have f0 : R [2, 62, 110, 142, 162, 182] := anchor0
  have f1 : R [1, 111, 218, 110] := surface [1, 111, 218, 110] (by decide) (by decide)
  have h0 : R [1, 110, 111, 218] := perm (by decide) f1
  have h1 : R [1, 110, 111, 218, 2, 62, 110, 142, 162, 182] := join h0 f0
  have h2 : R [1, 62, 111, 142, 162, 182, 110, 110, 2, 218] := perm (by decide) h1
  have h3 : R [1, 62, 111, 142, 162, 182, 110, 110] := cancel (x := 2) (by decide) (by decide) h2
  have h4 : R [1, 62, 111, 142, 162, 182] := cancel (x := 110) (by decide) (by decide) h3
  exact h4
#print axioms rescue_220_5

end WST.FermatFrontier310
