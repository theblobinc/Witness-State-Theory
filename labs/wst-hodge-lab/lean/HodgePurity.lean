import Mathlib.Tactic.NormNum
namespace WST.Hodge
-- Finite arithmetic and named hypotheses only, not formal scheme
-- geometry.
-- Seed-cycle purity, finite layer for the Fermat sextic seed
-- families.
--
-- Source: lab tree docs/CYCLE_PURITY.md (classical argument, verified
-- at the text level; exact polynomial checks in src/cycle_purity.py).
-- For the three seed families the defining equations can be ordered
-- so that each is monic in its own new variable (triangular monic
-- form), over a characteristic-zero field containing m, r, i with
-- m^6 = -1, r^3 = 2, i^2 = -1:
--   linear plane:  a = m*b;  c = m*d;  e = m*f     (free b, d, f)
--   Aoki--Shioda:  a^2 = r*b*c;  d^3 = i*(b^3 + c^3);  e = m*f
--                                                  (free b, c, f)
--   type 3:        e^3 = i*(b^3 + c^3) - f^3;  a^2 = r*b*c;
--                  d^2 = r*e*f                     (free b, c, f)
-- A monic polynomial is a nonzerodivisor over ANY commutative base
-- ring (compare top coefficients in a product), so the successive
-- equations form a regular sequence and the graded quotient is
-- finite free over the three free variables, of rank equal to the
-- product of the successive degrees. This module proves the finite
-- facts that argument and the section-2 intersection check rest on:
--   * the remainder-monomial count is the product of the degrees,
--     hence the ranks 1, 6, 12;
--   * the Hilbert numerators, and their values at t = 1 (the
--     degrees 1, 6, 12, multiplicities included);
--   * the Chern-coefficient / self-intersection / primitive-square
--     arithmetic of section 2: coefficients 21, 11, 10;
--     self-intersections 21, 66, 120; primitive squares
--     125/6, 60, 96.
-- The purity conclusions themselves -- every component of
-- codimension two in X, Cohen--Macaulay quotient, no embedded
-- components -- are the classical consequences of the regular
-- sequence (CYCLE_PURITY.md section 1, citing Stacks Project 00N7
-- and 00HS: a regular sequence quotient of a Cohen--Macaulay ring
-- is Cohen--Macaulay, and flat going-down contracts every minimal
-- prime to zero in the free-variable base). They are recorded in
-- the seedPurity_* statements below as the named hypothesis they
-- depend on plus the finite dimension/rank data the classical
-- argument consumes; the passage itself is NOT formalized here,
-- and reducedness is NOT among the conclusions (the source does
-- not assert it). The section-2 regular-immersion and
-- normal-bundle arguments (Stacks Project 0AZL, 0FEZ) are likewise
-- cited, not proved; only their arithmetic output is checked.

/-- Successive degrees of the triangular monic equations, in the
    order the variables are eliminated (the row order of the source
    table). Linear plane: degrees of a = m*b, c = m*d, e = m*f. -/
def linearDegrees : List Nat := [1, 1, 1]

/-- Aoki--Shioda: degrees of a^2 = r*b*c, d^3 = i*(b^3 + c^3),
    e = m*f. -/
def aokiShiodaDegrees : List Nat := [2, 3, 1]

/-- Type 3: degrees of e^3 = i*(b^3 + c^3) - f^3, a^2 = r*b*c,
    d^2 = r*e*f. -/
def type3Degrees : List Nat := [3, 2, 2]

/-- Triangular monic form, finite content: every successive equation
    has degree >= 1 in its own new variable. This predicate names
    the hypothesis the purity argument consumes; its ring content --
    a monic polynomial of degree >= 1 is a nonzerodivisor over any
    commutative base, which is what makes the successive equations a
    regular sequence -- is the source's lemma, not formalized here. -/
abbrev TriangularMonic (ds : List Nat) : Prop := ∀ d ∈ ds, 1 ≤ d

/-- The linear plane presentation is triangular monic. -/
theorem linearDegrees_triangularMonic :
    TriangularMonic linearDegrees := by decide

/-- The Aoki--Shioda presentation is triangular monic. -/
theorem aokiShiodaDegrees_triangularMonic :
    TriangularMonic aokiShiodaDegrees := by decide

/-- The type-3 presentation is triangular monic. -/
theorem type3Degrees_triangularMonic :
    TriangularMonic type3Degrees := by decide

/-- Number of remainder monomials in the eliminated variables:
    exponents strictly below the successive degrees. By iterated
    monic division (existence and uniqueness of remainders) this is
    the rank of the graded quotient as a free module over the free
    variables. -/
def remainderCount : List Nat → Nat
  | [] => 1
  | d :: ds => d * remainderCount ds

/-- The remainder count is the product of the successive degrees. -/
theorem remainderCount_eq_prod (ds : List Nat) :
    remainderCount ds = ds.prod := by
  induction ds with
  | nil => decide
  | cons d ds ih => simp only [remainderCount, List.prod_cons, ih]

/-- Under triangular monic form the remainder count is positive:
    the finite shadow of the regular sequence being proper (the
    quotient is not the zero ring). This is the one place the
    hypothesis is consumed at the finite level. -/
theorem remainderCount_pos : ∀ (ds : List Nat),
    TriangularMonic ds → 1 ≤ remainderCount ds
  | [], _ => by decide
  | d :: ds, h => by
      have hd : 1 ≤ d := h d List.mem_cons_self
      have ih : 1 ≤ remainderCount ds :=
        remainderCount_pos ds (fun e he => h e (List.mem_cons_of_mem d he))
      simp only [remainderCount]
      exact Nat.mul_pos hd ih

/-- Linear plane: free rank 1 over the free variables. -/
theorem rank_linear : remainderCount linearDegrees = 1 := by decide

/-- Aoki--Shioda: free rank 6. -/
theorem rank_aokiShioda : remainderCount aokiShiodaDegrees = 6 := by
  decide

/-- Type 3: free rank 12. -/
theorem rank_type3 : remainderCount type3Degrees = 12 := by decide

/-- Addition of coefficient lists (polynomials over Nat). -/
def polyAdd : List Nat → List Nat → List Nat
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: polyAdd p q

/-- Multiplication of coefficient lists (convolution). -/
def polyMul : List Nat → List Nat → List Nat
  | [], _ => []
  | a :: p, q => polyAdd (q.map (fun b => a * b)) (0 :: polyMul p q)

/-- The Hilbert factor 1 + t + ... + t^(d-1), as a coefficient
    list. -/
def geomFactor (d : Nat) : List Nat := List.replicate d 1

/-- Hilbert numerator for successive degrees ds: the product of the
    factors (1 + ... + t^(d-1)). The Hilbert series of the graded
    quotient is this numerator divided by (1 - t)^3, the denominator
    exponent being the number of free variables. -/
def hilbertNumerator (ds : List Nat) : List Nat :=
  ds.foldl (fun acc d => polyMul acc (geomFactor d)) [1]

/-- Linear plane numerator: 1. -/
theorem hilbertNumerator_linear :
    hilbertNumerator linearDegrees = [1] := by decide

/-- Aoki--Shioda numerator: (1 + t)(1 + t + t^2)
    = 1 + 2t + 2t^2 + t^3. -/
theorem hilbertNumerator_aokiShioda :
    hilbertNumerator aokiShiodaDegrees = [1, 2, 2, 1] := by decide

/-- Type-3 numerator: (1 + t + t^2)(1 + t)(1 + t)
    = 1 + 3t + 4t^2 + 3t^3 + t^4. -/
theorem hilbertNumerator_type3 :
    hilbertNumerator type3Degrees = [1, 3, 4, 3, 1] := by decide

/-- Degree of the linear plane seed: numerator at t = 1, i.e. the
    sum of its coefficients. -/
theorem degree_linear : (hilbertNumerator linearDegrees).sum = 1 := by
  decide

/-- Degree of the Aoki--Shioda seed: 6. -/
theorem degree_aokiShioda :
    (hilbertNumerator aokiShiodaDegrees).sum = 6 := by decide

/-- Degree of the type-3 seed: 12. -/
theorem degree_type3 : (hilbertNumerator type3Degrees).sum = 12 := by
  decide

/-- The c2 coefficient of the normal bundle N_(Z/X), from the
    Chern identity of section 2:
    c2 = (sum_{j<k} d_j d_k - 6 * sum_j d_j + 36) * H^2,
    where 6 is the degree of X and 36 = 6^2. -/
def c2Coeff (d1 d2 d3 : Int) : Int :=
  (d1 * d2 + d1 * d3 + d2 * d3) - 6 * (d1 + d2 + d3) + 36

/-- Linear plane: c2 coefficient 21. -/
theorem c2Coeff_linear : c2Coeff 1 1 1 = 21 := by norm_num [c2Coeff]

/-- Aoki--Shioda: c2 coefficient 11. -/
theorem c2Coeff_aokiShioda : c2Coeff 2 3 1 = 11 := by
  norm_num [c2Coeff]

/-- Type 3: c2 coefficient 10. -/
theorem c2Coeff_type3 : c2Coeff 3 2 2 = 10 := by norm_num [c2Coeff]

/-- Self-intersection [Z]^2 = c2 coefficient * deg Z, since
    integral_Z H^2 = deg Z. Linear plane: 21 * 1 = 21. -/
theorem selfIntersection_linear : c2Coeff 1 1 1 * 1 = 21 := by
  norm_num [c2Coeff]

/-- Aoki--Shioda: 11 * 6 = 66. -/
theorem selfIntersection_aokiShioda : c2Coeff 2 3 1 * 6 = 66 := by
  norm_num [c2Coeff]

/-- Type 3: 10 * 12 = 120. -/
theorem selfIntersection_type3 : c2Coeff 3 2 2 * 12 = 120 := by
  norm_num [c2Coeff]

/-- Primitive square [Z]_prim^2 = [Z]^2 - (deg Z)^2 / 6, since
    integral_X H^4 = 6. Linear plane: 21 - 1/6 = 125/6. This agrees
    with the residue-based seed self-pairing of the lab. -/
theorem primitiveSquare_linear :
    (21 : ℚ) - (1 : ℚ) ^ 2 / 6 = 125 / 6 := by norm_num

/-- Aoki--Shioda: 66 - 36/6 = 60. -/
theorem primitiveSquare_aokiShioda :
    (66 : ℚ) - (6 : ℚ) ^ 2 / 6 = 60 := by norm_num

/-- Type 3: 120 - 144/6 = 96. -/
theorem primitiveSquare_type3 :
    (120 : ℚ) - (12 : ℚ) ^ 2 / 6 = 96 := by norm_num

/-- Purity package, linear plane. The hypothesis h is the triangular
    monic form, i.e. the regular sequence. The conjuncts are the
    finite data the classical argument of CYCLE_PURITY.md section 1
    consumes and produces: three successive equations (with three
    free variables the homogeneous quotient has dimension three, so
    by flat going-down every projective component has dimension two,
    hence codimension two in the fourfold X); finite free rank 1
    over the free variables; degree 1; and properness of the
    sequence (rank >= 1, from h). The Cohen--Macaulay and
    no-embedded-components conclusions are the classical
    consequences of h itself (Stacks Project 00N7), recorded in the
    source and NOT formalized here; reducedness is not asserted. -/
theorem seedPurity_linear (h : TriangularMonic linearDegrees) :
    linearDegrees.length = 3 ∧ remainderCount linearDegrees = 1
      ∧ (hilbertNumerator linearDegrees).sum = 1
      ∧ 1 ≤ remainderCount linearDegrees :=
  ⟨by decide, by decide, by decide, remainderCount_pos _ h⟩

/-- Purity package, Aoki--Shioda: as seedPurity_linear, with rank 6
    and degree 6. -/
theorem seedPurity_aokiShioda
    (h : TriangularMonic aokiShiodaDegrees) :
    aokiShiodaDegrees.length = 3
      ∧ remainderCount aokiShiodaDegrees = 6
      ∧ (hilbertNumerator aokiShiodaDegrees).sum = 6
      ∧ 1 ≤ remainderCount aokiShiodaDegrees :=
  ⟨by decide, by decide, by decide, remainderCount_pos _ h⟩

/-- Purity package, type 3: as seedPurity_linear, with rank 12 and
    degree 12. -/
theorem seedPurity_type3 (h : TriangularMonic type3Degrees) :
    type3Degrees.length = 3 ∧ remainderCount type3Degrees = 12
      ∧ (hilbertNumerator type3Degrees).sum = 12
      ∧ 1 ≤ remainderCount type3Degrees :=
  ⟨by decide, by decide, by decide, remainderCount_pos _ h⟩

#print axioms linearDegrees_triangularMonic
#print axioms aokiShiodaDegrees_triangularMonic
#print axioms type3Degrees_triangularMonic
#print axioms remainderCount_eq_prod
#print axioms remainderCount_pos
#print axioms rank_linear
#print axioms rank_aokiShioda
#print axioms rank_type3
#print axioms hilbertNumerator_linear
#print axioms hilbertNumerator_aokiShioda
#print axioms hilbertNumerator_type3
#print axioms degree_linear
#print axioms degree_aokiShioda
#print axioms degree_type3
#print axioms c2Coeff_linear
#print axioms c2Coeff_aokiShioda
#print axioms c2Coeff_type3
#print axioms selfIntersection_linear
#print axioms selfIntersection_aokiShioda
#print axioms selfIntersection_type3
#print axioms primitiveSquare_linear
#print axioms primitiveSquare_aokiShioda
#print axioms primitiveSquare_type3
#print axioms seedPurity_linear
#print axioms seedPurity_aokiShioda
#print axioms seedPurity_type3
end WST.Hodge
