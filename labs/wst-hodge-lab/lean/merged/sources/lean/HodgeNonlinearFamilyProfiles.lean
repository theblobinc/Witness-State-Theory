import HodgeNonlinearIntegralBlockProfiles

/-! Upstream integer arithmetic for the nine nonlinear seed families.
Exact block choices and cyclic right-coordinate order follow the nine
cases in nonlinear_block_period_independent.mjs (Git blob
fc99045ce181a382742e130c469c680a06af5ed5). Each block has already
qualified pure 1296*i weights. Their product is a signed integer
profile with no division by a bad-prime denominator. This is the
finite arithmetic product model, not actual determinant/Pham/residue
geometry, field projections or projected rank. -/
namespace WST.Hodge.NonlinearFamilyProfiles
open WST.Hodge.NonlinearIntegralBlockProfiles
set_option maxRecDepth 15000
set_option maxHeartbeats 10000000

abbrev Label6 := Fin 6 → Fin 6

inductive Family where
  | aokiShioda | type3 | cubicTripleLinear | cubicTriplePair
  | aokiDiagonal | weightedLinear | aokiWeighted | diagonalWeighted | weightedWeighted
  deriving DecidableEq

def families : List Family :=
  [.aokiShioda,.type3,.cubicTripleLinear,.cubicTriplePair,.aokiDiagonal,
   .weightedLinear,.aokiWeighted,.diagonalWeighted,.weightedWeighted]

-- Last flag denotes the right block order (5,3,4), rather than (3,4,5).
def blocks : Family → Kind × Kind × Bool
  | .aokiShioda => (.a,.l,false)
  | .type3 => (.a,.a,false)
  | .cubicTripleLinear => (.d,.l,true)
  | .cubicTriplePair => (.d,.d,false)
  | .aokiDiagonal => (.a,.d,false)
  | .weightedLinear => (.w,.l,false)
  | .aokiWeighted => (.a,.w,false)
  | .diagonalWeighted => (.d,.w,false)
  | .weightedWeighted => (.w,.w,false)

theorem family_table_exact :
    families.map blocks =
    [(.a,.l,false),(.a,.a,false),(.d,.l,true),(.d,.d,false),(.a,.d,false),
     (.w,.l,false),(.a,.w,false),(.d,.w,false),(.w,.w,false)] := by decide

def indexOf (a b c : Fin 6) : Fin 216 :=
  ⟨(36*a.val+6*b.val+c.val)%216,Nat.mod_lt _ (by decide)⟩

theorem index_exact : ∀ a b c : Fin 6,
    (indexOf a b c).val = 36*a.val+6*b.val+c.val := by decide

def leftIndex (g : Label6) : Fin 216 := indexOf (g 0) (g 1) (g 2)
def rightIndex (f : Family) (g : Label6) : Fin 216 :=
  if (blocks f).2.2 then indexOf (g 5) (g 3) (g 4)
    else indexOf (g 3) (g 4) (g 5)

theorem cyclic_right_order (g : Label6) :
    rightIndex .cubicTripleLinear g = indexOf (g 5) (g 3) (g 4) := rfl

def integerAt (k : Kind) (i : Fin 216) : Int :=
  (integerProfile k)[i.val]?.getD 0

theorem integer_profile_length (k : Kind) : (integerProfile k).length = 216 := by
  cases k <;> decide

-- Pointwise specialization of the exact 216-entry integer sums.
theorem block_pointwise (k : Kind) (i : Fin 216) :
    profileSum k i.val = (0,1296*integerAt k i) := by
  cases k <;> revert i <;> decide

theorem block_sign_pointwise (k : Kind) (i : Fin 216) :
    integerAt k i = 0 ∨ integerAt k i = 1 ∨ integerAt k i = -1 := by
  cases k <;> revert i <;> decide

-- Product of odd coefficients (u*mu+v*mu^3) in the even basis
-- (1,mu^2), using mu^4=mu^2-1 and mu^6=-1.
def oddProduct (a b : Odd) : Odd :=
  (-(a.1*b.2+a.2*b.1+a.2*b.2),a.1*b.1+a.1*b.2+a.2*b.1)

theorem pure_i_product (a b : Int) :
    oddProduct (0,1296*a) (0,1296*b) = ((1296*1296)*(-(a*b)),0) := by
  have h : (1296*a)*(1296*b) = (1296*1296)*(a*b) := by
    simp only [Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
  simp [oddProduct,h,Int.mul_neg]

def blockDEN : Int := 9*24*6^5

theorem normalizer_exact : blockDEN = 1296*1296 := by decide

def weightedFamilyProduct (f : Family) (g : Label6) : Odd :=
  oddProduct
    (profileSum (blocks f).1 (leftIndex g).val)
    (profileSum (blocks f).2.1 (rightIndex f g).val)

def integralFamilyProfile (f : Family) (g : Label6) : Int :=
  -(integerAt (blocks f).1 (leftIndex g) *
    integerAt (blocks f).2.1 (rightIndex f g))

theorem weighted_family_normalization (f : Family) (g : Label6) :
    weightedFamilyProduct f g = (blockDEN*integralFamilyProfile f g,0) := by
  unfold weightedFamilyProduct integralFamilyProfile
  rw [block_pointwise,block_pointwise,pure_i_product,normalizer_exact]

theorem integer_family_sign (f : Family) (g : Label6) :
    integralFamilyProfile f g = 0 ∨ integralFamilyProfile f g = 1 ∨
      integralFamilyProfile f g = -1 := by
  unfold integralFamilyProfile
  rcases block_sign_pointwise (blocks f).1 (leftIndex g) with h|h|h <;>
    rcases block_sign_pointwise (blocks f).2.1 (rightIndex f g) with j|j|j <;>
    simp [h,j]

#print axioms family_table_exact
#print axioms index_exact
#print axioms cyclic_right_order
#print axioms integer_profile_length
#print axioms block_pointwise
#print axioms block_sign_pointwise
#print axioms pure_i_product
#print axioms normalizer_exact
#print axioms weighted_family_normalization
#print axioms integer_family_sign
end WST.Hodge.NonlinearFamilyProfiles
