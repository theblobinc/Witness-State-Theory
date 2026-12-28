# Prime-degree Shioda certificates without dimension search

Research note, 2026-12-28. This is a constructive arithmetic reformulation of the already known prime-degree Fermat result (Ran/Shioda), not a proof of general Hodge. No Lean proof is claimed here.

Sources:
- https://github.com/patrickkelavag1994-spec/hodgeconjecture/blob/main/lean/HodgeConjecture/FiniteSearchReduction.lean
- https://github.com/patrickkelava1994-bot/rationalhodge/blob/main/FermatFourfoldHodge.lean (IsHodge, IsAlgCert.perm, isAlgCert_all_vp)
- https://doi.org/10.1017/exp.2021.14 (Theorem 2.6)
- https://www.impan.pl/shop/publication/transaction/download/product/82820 (standard odd primitive Bernoulli nonvanishing)

Let p be an odd prime, n=p-1=2h, and g a primitive root modulo p. Write r_j=g^j mod p in 1..p-1, c_j=2r_j-p, and x_j=N(r_j)-N(p-r_j) for 0<=j<h, where N counts residues in a valid even-length list. Extend c anti-periodically: c_(j+h)=-c_j. Shioda's centered Hodge equations are precisely sum_j x_j c_(k+j)=0 for 0<=k<h. Indeed each pair of opposite residues contributes its multiplicity difference times c_(k+j). Multiplying by 2 avoids fractions.

Set C(T)=sum c_j T^j, X(T)=sum x_j T^j. In R=Q[T]/(T^h+1), T is a unit and the coefficient of T^k in X(T^-1)C(T) is sum_j x_j c_(k+j), with signs from the wrap at h. Thus all equations are equivalent to X(T^-1)C(T)=0. If gcd(C,T^h+1)=1, Bezout makes C invertible in R, so X=0; the odd multiplicity profile vanishes. The converse is immediate. Extract complementary pairs directly and use isAlgCert_all_vp plus IsAlgCert.perm (nonempty lists). This works in every dimension without enumeration or a growing dimension bound.

Fermat-prime special case: if p-1 is a power of 2, T^h+1 is the cyclotomic polynomial Phi_(2h) and irreducible over Q (Eisenstein at 2 after T -> T+1). C is nonzero (constant 2-p) and has degree < h. Hence coprime. This proves the desired arithmetic result for 3,5,17,257,65537 and any future prime of this form, without analytic nonvanishing. It is conditional only on primality and the primitive-root standard theorem. For arbitrary odd primes, each root of T^h+1 corresponds to an odd Dirichlet character; C evaluated there is sum over all residues of r*chi(r), nonzero by the classical odd primitive generalized Bernoulli theorem (all nontrivial characters modulo p are primitive). Hence the same result for all primes. The analytic input is not needed in the power-of-two case.

Exact finite verification alternative: reduce C and the monic T^h+1 modulo a small auxiliary prime ell. A constant GCD in F_ell[T] implies gcd=1 in Q[T] by Gauss's lemma (a common monic integral factor would survive reduction). Only one witness (g,ell) per degree is required, and it applies to all lengths. The following table was independently computed by integer modular exponentiation and polynomial Euclidean division; verify g^((p-1)/q) != 1 mod p for all prime divisors q of p-1, then check gcd as above. No floating point.

|p|g|ell|
|--:|--:|--:|
|3|2|3|
|5|2|3|
|7|3|3|
|11|2|3|
|13|2|3|
|17|3|3|
|19|2|3|
|23|5|5|
|29|2|3|
|31|3|5|
|37|2|3|
|41|6|3|
|43|3|3|
|47|5|3|
|53|2|3|
|59|2|5|
|61|2|3|
|67|2|3|
|71|7|3|
|73|5|3|
|79|3|3|
|83|2|5|
|89|3|3|
|97|5|3|
|101|2|3|
|103|5|3|
|107|2|5|
|109|6|3|
|113|3|3|
|127|3|3|
|131|2|7|
|137|3|3|
|139|2|5|
|149|2|5|
|151|6|3|
|157|5|3|
|163|2|3|
|167|5|3|
|173|2|3|
|179|2|3|
|181|2|3|
|191|19|3|
|193|5|3|
|197|2|3|
|199|3|5|

All 45 odd primes <=199 have a certificate with ell in {3,5,7}. The reduction is of the multiplicity profile, not a claim that a smaller version of the old Shioda bound alone suffices. It proves pair decomposition directly. The empty list is excluded for geometric Fermat characters. Composite degrees cannot be closed by assuming this prime argument: nonunit residues split into gcd strata and imprimitive character Euler factors may vanish. Do not infer geometric correspondences for the four unresolved composite-degree seeds or the unrestricted OMA target. Next Lean obligations: formalize anti-periodic multiplication, prove the cyclotomic coprimality lemma, show count symmetry implies pair-list permutation, connect to existing certificate constructors, then audit the geometric interpretation.
