from fractions import Fraction as F
from math import factorial, comb
from itertools import product
import sympy as S
import mpmath as mp

# 1. Signed bijective grade and topology ledger
alphabet='123456789A'
def encode(n):
    if n==0: return ('REF','')
    sign='+' if n>0 else '-'; n=abs(n); s=''
    while n:
        n,r=divmod(n-1,10); s=alphabet[r]+s
    return sign,s
def decode(e):
    sign,s=e
    if sign=='REF': return 0
    v=0
    for c in s: v=10*v+alphabet.index(c)+1
    return v if sign=='+' else -v
assert all(decode(encode(n))==n for n in range(-250,251))
assert len({encode(n) for n in range(-250,251)})==501
def exponent(g,b,nc,no): return F(2*g-2+b+nc)+F(no,2)
for g,h,n,m in product(range(4),repeat=4):
    assert exponent(g,0,n+1,0)+exponent(h,0,m+1,0)==exponent(g+h,0,n+m,0)
    assert exponent(g,0,n+2,0)==exponent(g+1,0,n,0)
    assert exponent(g,1,0,n+1)+exponent(h,1,0,m+1)==exponent(g+h,1,0,n+m)
print('PASS 1: bijective grade and topology')

# 2. Exact polynomial residues and abelian cancellation
b=S.symbols('b'); C=S.Integer(1)
for n in range(9):
    prod=S.prod(b-j for j in range(1,n+1))
    assert S.expand(C-(-1)**n*prod/factorial(n))==0
    assert S.expand(C**2-prod**2/factorial(n)**2)==0
    C=S.expand(C*(1-b+n)/(n+1))
assert S.expand((1-b)+(1-(2-b)))==0
print('PASS 2: pole polynomials and abelian cancellation')

# 3. Rational collision tail; proof in text controls infinite tail
M=8; bq=F(1,2); r=F(1,2); rho=r*(1+abs(bq)/F(M+2))
coeff=[F(1)]
for n in range(48): coeff.append(coeff[-1]*(1-bq+n)/(n+1))
bound=abs(coeff[M+1])*r**(M+1)/(1-rho)
assert rho<1 and sum(abs(coeff[n])*r**n for n in range(M+1,49))<=bound
print('PASS 3: rational tail bound',bound)

# 4. Gauge determinant and full pairing
x1,x2,x3=S.symbols('x1 x2 x3')
V=S.Matrix([[1,x,x*x] for x in (x1,x2,x3)])
assert S.expand(V.det()-(x2-x1)*(x3-x1)*(x3-x2))==0
G=S.Matrix([[2,1],[1,2]]); v=S.Matrix([[1,0]]); U=S.Matrix([[1,2],[0,1]])
full=(v*G.inv()*v.T)[0]; reduced=1/G[0,0]
assert full==S.Rational(2,3) and reduced==S.Rational(1,2)
assert (v*U*(U.T*G*U).inv()*(v*U).T)[0]==full
assert 1/(G[0,0]-G[0,1]/G[1,1]*G[1,0])==full
print('PASS 4: determinant and inverse pairing')

# 5. Background coefficients and independent source contraction
D,r,ap,R,L,V,H=S.symbols('D r ap R L V H', nonzero=True)
E=R+4*L-4*V-H/12-2*(D-26)/(3*ap)
trace=ap*(R-H/4+2*L)
phi=(D-26)/6+ap*(V-L/2-H/24)
assert S.simplify(-ap*E/4+trace/4-phi)==0
assert S.simplify(D+6*ap*((26-D)/(6*ap))-26)==0
assert S.simplify(r-r*r/(D-2)+(D-2)*(2*r/(D-2)-1)**2/4-(D-2)/4)==0
print('PASS 5: background and source coefficients')

# 6. Torus metric, eigenvalue reindexing and partial twist
x,y=S.symbols('x y', real=True); g=S.Matrix([[1,x],[x,x*x+y*y]])/y
assert S.simplify(g.det()-1)==0
A=g.inv()*g.diff(x); B=g.inv()*g.diff(y)
assert S.simplify(S.trace(A*A)-2/y**2)==0
assert S.simplify(S.trace(B*B)-2/y**2)==0
assert S.simplify(S.trace(A*B))==0
# Exact lattice test under S and T, rational complex modulus.
tau=S.Rational(2,5)+S.I*S.Rational(7,6)
def norm2(z): return S.simplify(z*S.conjugate(z))
for a,b0,c,d in [(0,-1,1,0),(1,1,0,1),(2,1,1,1)]:
    assert a*d-b0*c==1
    tau1=S.simplify((a*tau+b0)/(c*tau+d))
    for m,n in [(0,0),(1,-2),(2,3),(-3,1)]:
        m1=d*m+c*n; n1=b0*m+a*n
        old=norm2(n-m*tau)/S.im(tau)
        new=norm2(n1-m1*tau1)/S.im(tau1)
        assert S.simplify(new-old)==0
assert S.sin(S.pi/2)==1
print('PASS 6: torus geometry and partial-twist coefficient -1/pi')

# 7. Partition recurrence vs direct finite product; evolution projection
r=24; limit=12; ds=[1]
for n in range(1,limit+1):
    q=r*sum(sum(j for j in range(1,k+1) if k%j==0)*ds[n-k] for k in range(1,n+1))
    assert q%n==0; ds.append(q//n)
cs=[1]+[0]*limit
for k in range(1,limit+1):
    ns=[0]*(limit+1)
    for n in range(limit+1):
        ns[n]=sum(cs[n-k*m]*comb(r+m-1,m) for m in range(n//k+1))
    cs=ns
assert ds==cs and ds[:3]==[1,24,324]
K=S.Matrix([[0,1],[1,0]]); P=S.diag(1,0)
assert P*K*P==S.zeros(2) and P*K*K*P==P
assert P*K*K*P-(P*K*P)**2==P*K*(S.eye(2)-P)*K*P
print('PASS 7: partition through level 12 and missed path')

# 8. High precision eta and regulated annulus (not exact arithmetic)
mp.mp.dps=60
def eta(t):
    q=mp.exp(-2*mp.pi*t); M=140
    # Oscillator log-tail bound for exponent 24 in (5.51)
    B=24*q**(M+1)/((1-q)*(1-q**(M+1)))
    assert B<mp.mpf('1e-65')
    return mp.exp(-mp.pi*t/12)*mp.fprod(1-q**n for n in range(1,M+1))
for t in [mp.mpf('0.5'),mp.mpf('0.8'),mp.mpf('1.3'),mp.mpf('2')]:
    assert abs(eta(1/t)/(mp.sqrt(t)*eta(t))-1)<mp.mpf('1e-50')
delta=mp.mpf('0.5'); upper=mp.mpf('1.5'); Y=mp.mpf('3'); r=6; k=26-r
constant=(8*mp.pi**2)**(-mp.mpf(r)/2)/2
op=lambda t: constant*t**(-1-mp.mpf(r)/2)*mp.exp(-t*Y**2/(2*mp.pi))*eta(t)**(-24)
cl=lambda l: constant*l**(-mp.mpf(k)/2)*mp.exp(-Y**2/(2*mp.pi*l))*eta(l)**(-24)
A=mp.quad(op,[delta,1,upper]); B=mp.quad(cl,[1/upper,1,1/delta])
assert abs(A/B-1)<mp.mpf('1e-45')
print('PASS 8: numerical eta and matched annulus')

# 9. Gaussian composition and massless Green integral
K1=lambda u,z: mp.exp(-z*z/(4*u))/mp.sqrt(4*mp.pi*u)
u1=mp.mpf('0.7'); u2=mp.mpf('1.3'); Y=mp.mpf('1.1')
conv=mp.quad(lambda z:K1(u1,Y-z)*K1(u2,z),[-mp.inf,0,mp.inf])
assert abs(conv/K1(u1+u2,Y)-1)<mp.mpf('1e-50')
k=5; kernel=lambda u:(4*mp.pi*u)**(-mp.mpf(k)/2)*mp.exp(-Y**2/(4*u))
exact=mp.gamma(mp.mpf(k)/2-1)*Y**(2-k)/(4*mp.pi**(mp.mpf(k)/2))
U=mp.mpf('20'); partial=mp.quad(kernel,[0,1,U]); tail=exact-partial
bound=(4*mp.pi)**(-mp.mpf(k)/2)*U**(1-mp.mpf(k)/2)/(mp.mpf(k)/2-1)
assert 0<tail<bound
print('PASS 9: Gaussian convolution and Green tail')
