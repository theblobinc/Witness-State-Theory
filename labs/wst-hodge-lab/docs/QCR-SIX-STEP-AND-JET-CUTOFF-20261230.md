# QCR six-step tail certificate and exact differential jet cutoff

Independent work, Dec 30 2026. Source for existing QCR anchor cells and
reconstruction: theblobinc/Witness-State-Theory revision
2dc5f320bcffd2a01ee4f3afee16ec37a93f1353,
labs/wst-hodge-lab/src/qcr_certificate_verifier.py.
All numerical comparisons below are exact rationals. No geometric Hodge
obligation discharged; no Lean qualification claimed.

## Shorter QCR ladder

Use H2(a)=sum_{j>=0}(a+j)^(-2). With a=1/3 and x=a+K, put
T_m(x)=1/x+1/(2x^2)+sum_{j=1}^m B_(2j)/x^(2j+1).
The consecutive T_(m-1),T_m bracket H2(x) for x>0: the classical coth
partial fraction expansion gives
t/(1-exp(-t))=1+t/2+2 sum_{n>=1} z_n/(1+z_n),
z_n=(t/(2*pi*n))^2. Expand each z/(1+z) through degree m; the exact
remainder is (-1)^m z^(m+1)/(1+z), whose magnitude is at most z^(m+1).
The sum is absolutely convergent for each t>=0; the coefficients at
zero are B_(2j)/(2j)! by the analytic generating-series identity.
Laplace integration against exp(-xt) preserves consecutive inequalities
and multiplies t^k by k!/x^(k+1). This proves the all-order signed envelope.

The original six-Bernoulli-term enclosure gives all five prescribed
2^-44 cells with K=12 (not 16). Using the all-order envelope, K=6 and
T_10,T_11 suffice for all five. K=7,m=9 also works; K=8,m=8 works.
K=0..5 had no successful test through m=40 (not a universal lower bound).
Reconstruction uses exactly the verifier's independently enclosed pi^2.

Replay next to existing qcr_certificate_verifier.py:
```python
import math
from fractions import Fraction as F
import qcr_certificate_verifier as q
g=[F(1,math.factorial(n+1)) for n in range(23)]
b=[F(1)]
for n in range(1,23):
    b.append(-sum(g[j]*b[n-j] for j in range(1,n+1)))
B=[b[2*j]*math.factorial(2*j) for j in range(1,12)]
assert tuple(B[:6])==q.B
a=F(1,3); K=6; x=a+K
v=sum((1/(a+j)**2 for j in range(K)),F(0))+1/x+1/(2*x*x)
for j in range(1,11): v+=B[j-1]/x**(2*j+1)
w=v+B[10]/x**23
assert tuple(map(q.cell,q.reconstructed((min(v,w),max(v,w)),
                                       q.pi_squared())))==q.EXPECTED
assert tuple(map(q.cell,q.reconstructed(q.new(a,12),
                                       q.pi_squared())))==q.EXPECTED
```
Existing 16 shared direct summands reduced to 6, with more tail terms;
this is a summand-count improvement, not a measured runtime claim.

## Finite Taylor relation certificate for a common scalar ODE

Let L=sum a_j(t)D^j with polynomial coefficients over a characteristic-zero
field and L nonzero. Let s=min(ord_0(a_j)-j) over nonzero a_j. Define
I(T)=sum over tied j of lead_0(a_j)*(T)_j, falling factorial. I is nonzero
because the largest tied derivative index contributes a distinct highest
degree. For a nonzero formal solution f=c_n t^n+..., the coefficient of
t^(n+s) in Lf is c_n I(n), so I(n)=0. Consequently if J is the largest
nonnegative integer root, any solution with jets 0..J zero is identically
zero (if no such root, there are no nonzero formal power series solutions).
For any finite family known to solve the same L, the constant-field
relation kernel equals the kernel of their jet matrix 0..J, including
at singular expansion points for actual power series. At ordinary points
J=r-1, the familiar derivative-data cutoff. This is not a theorem about
unknown period germs merely fitted to finite data.

Common multiplication by a unit Bernoulli series is an invertible
triangular linear transform on jets and cannot change their kernel.
Individual reciprocal maps are nonlinear: pairwise first-difference
order is preserved, but rank generally is not.

For proper rational functions P/Q and R/S with denominator units at zero,
D=deg(Q)+deg(S), N=PS-RQ. If N is nonzero, its orders at zero and infinity
sum to ord_0(N)+D-deg(N)<=D. Thus matching local and infinity jets with
total vanishing order >D proves equality; reversal is exact.
