/-
Step 455: Smith-certificate anchors (adopted directive B.8 successor).
Core Lean 4.35.0 only; no Mathlib, no custom axioms. Concrete integer
determinant / minor values for the sl2 structure maps, by rfl: the
bracket map has determinant -4 (so |det| = 4 = 1*2*2, the product of
its invariant factors); ad_E has d_1 = 1 but d_2 = 2, so s(ad_E) = (1,2) with exceptional prime 2;
the top-left 2x2 minor of ad_H is -4 and every entry of ad_H is even,
matching s(ad_H) = (2,2) with sole exceptional prime 2. The engine
(src/smith_certificates.py) proves the full certificates by exact
determinantal divisors, cross-checked against direct F_p ranks.
-/

namespace DuoProj455

def det3 (a b c d e f g h i : Int) : Int :=
  a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g)

def minor2 (a b c d : Int) : Int := a * d - b * c

/-- Bracket map (pairs E^F, E^H, F^H -> E,F,H): rows (0,-2,0),(0,0,2),(1,0,0). -/
theorem bracket_det : det3 0 (-2) 0 0 0 2 1 0 0 = -4 := rfl

/-- ad_E = [[0,0,-2],[0,0,0],[0,1,0]]: the 2x2 minor on rows (E,H),
    cols (F,H) is det [[0,-2],[1,0]] = 2; every other 2x2 minor is 0 or
    +-2, so d_2 = 2 while d_1 = 1 (entry (H,F) = 1): s(ad_E) = (1,2),
    exceptional prime 2, rank drops 2 -> 1 mod 2. -/
theorem adE_minor2 : minor2 0 (-2) 1 0 = 2 := rfl

/-- ad_H top-left 2x2 minor: det [[2,0],[0,-2]] = -4. -/
theorem adH_minor2 : minor2 2 0 0 (-2) = -4 := rfl

/-- Killing form determinant: det [[0,4,0],[4,0,0],[0,0,8]] = -128 = -(4*4*8). -/
theorem killing_det : det3 0 4 0 4 0 0 0 0 8 = -128 := rfl

/-- Heisenberg bracket map determinant is 0 (rank 1 < 3): rows (0,0,0),(0,0,0),(1,0,0). -/
theorem heis_det : det3 0 0 0 0 0 0 1 0 0 = 0 := rfl

end DuoProj455

#print axioms DuoProj455.bracket_det
#print axioms DuoProj455.adE_minor2
#print axioms DuoProj455.adH_minor2
#print axioms DuoProj455.killing_det
#print axioms DuoProj455.heis_det
