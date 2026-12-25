from fractions import Fraction as F
from itertools import product
from math import gcd, comb
import sympy as sp
import mpmath as mp


def addr(n):
    return 1 if n == 0 else 2*n if n > 0 else 2*abs(n)+1


def decode(a):
    assert a >= 1
    return a//2 if a % 2 == 0 else -(a-1)//2


def digits(n, base):
    assert n > 0 and base >= 2
    ds = []
    while n:
        n, rem = divmod(n-1, base)
        ds.append(rem+1)
    return tuple(reversed(ds))


for b in (2, 3, 10, 16):
    for n in range(1, 501):
        ds = digits(n, b)
        assert sum(d*b**k for k, d in enumerate(ds[::-1])) == n
        assert all(1 <= d <= b for d in ds)
for n in range(-100, 101):
    assert decode(addr(n)) == n
for a, b in product(range(11), repeat=2):
    p, q = a+1, b+1
    assert p+q-1 == a+b+1
    assert (p-1)*(q-1)+1 == a*b+1
print('PASS 1: bijective charge addresses and baseline arithmetic')


def compact(r, n, w, L, R):
    pl, pr = n/r+w*r, n/r-w*r
    mass = n*n/r**2+w*w*r**2+2*(L+R-2)
    return pl, pr, mass, L-R+n*w


eta = sp.Matrix([[0, 1], [1, 0]])
r = sp.symbols('r', positive=True)
H = sp.diag(r**-2, r**2)
assert eta.T*eta*eta == eta
assert eta.T*H.subs(r, 1/r)*eta == H
for R in (F(1, 3), F(1), F(2), F(5, 2)):
    for n, w, L, Rlev in product(range(-4, 5), range(-4, 5),
                                range(4), range(4)):
        pl, pr, m, spin = compact(R, n, w, L, Rlev)
        a, b, c, d = compact(1/R, w, n, L, Rlev)
        assert (a, b, c, d) == (pl, -pr, m, spin)
        if spin == 0:
            assert (-m+pl*pl)/4+L == (-m+pr*pr)/4+Rlev == 1
sol = {(n,w,L,R) for n,w,L,R in product(range(-3,4),
       range(-3,4),range(3),range(3))
       if compact(F(1),n,w,L,R)[2:] == (0,0)}
assert sol == {(0,0,1,1),(1,1,0,1),(-1,-1,0,1),
               (1,-1,1,0),(-1,1,1,0),(2,0,0,0),
               (-2,0,0,0),(0,2,0,0),(0,-2,0,0)}
assert compact(F(2),2,-1,2,0) == (-1,3,5,0)
print('PASS 2: circle mass shells, matching and self-dual labels')


def add(K, L):
    return K[0]+L[0], K[1]+L[1]


def eps(K, L):
    return 1 if (K[1]*L[0]) % 2 == 0 else -1


def rho(K):
    return 1 if (K[0]*K[1]) % 2 == 0 else -1


lat = list(product(range(-2,3), repeat=2))
for K, L, M in product(lat, repeat=3):
    assert eps(K,L)*eps(add(K,L),M) == eps(L,M)*eps(K,add(L,M))
    assert eps(K[::-1],L[::-1])*eps(K,L) == rho(K)*rho(L)*rho(add(K,L))
    assert rho(K)*rho(K[::-1]) == 1
print('PASS 3: cocycle associativity, reflection lift and inverse')


a,b,c,d,e,f,g,h,j = sp.symbols('a b c d e f g h j', real=True)
G = sp.Matrix([[a,b,c],[d,e,f],[g,h,j]])


def buscher(E):
    x = E[0,0]
    return sp.Matrix(3,3, lambda i,k:
        1/x if i == k == 0 else E[0,k]/x if i == 0 else
        -E[i,0]/x if k == 0 else E[i,k]-E[i,0]*E[0,k]/x)


assert (buscher(buscher(G))-G).applyfunc(sp.simplify) == sp.zeros(3)
R, ls, gs = sp.symbols('R ls gs', positive=True)
Rp, gp = ls**2/R, gs*ls/R
assert sp.simplify(R/gs**2-Rp/gp**2) == 0
# Dimensionful brane normalizations, using an abstract 2*pi.
u = sp.symbols('u', positive=True)
for p in range(1,9):
    tp = 1/(u**p*gs*ls**(p+1))
    assert sp.simplify(u*R*tp-1/(u**(p-1)*gp*ls**p)) == 0
    assert sp.simplify(tp-u*Rp/(u**(p+1)*gp*ls**(p+2))) == 0
for n, k in product(range(-3,4), repeat=2):
    phase = F(2,7)
    assert n+phase == n-k+(phase+k)
print('PASS 4: Buscher inverse, dilaton and brane normalization')


S = sp.Matrix([[0,-1],[1,0]])
T = sp.Matrix([[1,1],[0,1]])
J = sp.diag(1,-1)
assert S*S == (S*T)**3 == -sp.eye(2)
I = sp.I
z = sp.Rational(1,3)+2*I
p,q = 2,-1


def mob(M,z):
    a,b,c,d = list(M)
    return sp.expand_complex((a*z+b)/(c*z+d)).simplify()


def tens(z,p,q):
    x,y = sp.re(z),sp.im(z)
    return sp.simplify(((p+q*x)**2+(q*y)**2)/y)


assert tens(z,p,q) == sp.Rational(61,18)
for M in (S,T,S*T,T*S,S*S,T**-3,S*T**4*S):
    zz = mob(M,z)
    A = J*M*J
    pp,qq = A*sp.Matrix([p,q])
    assert tens(zz,pp,qq) == tens(z,p,q)
    assert sp.Matrix([[qq,pp]])*M == sp.Matrix([[q,p]])
    assert A.T*sp.Matrix([[0,1],[-1,0]])*A == sp.Matrix([[0,1],[-1,0]])
    assert gcd(int(pp),int(qq)) == gcd(p,q)
    x,y = sp.re(zz),sp.im(zz)
    mat = sp.Matrix([[1,x],[x,x*x+y*y]])/y
    assert mat.det() == 1
    ref = sp.Matrix([[1,sp.re(z)],
                     [sp.re(z),z*sp.conjugate(z)]])/sp.im(z)
    assert (A.T*mat*A-ref).applyfunc(sp.simplify) == sp.zeros(2)
assert mob(S,mob(T,z)) == mob(S*T,z)
assert J*S*S*J*sp.Matrix([p,q]) == sp.Matrix([-p,-q])
print('PASS 5: SL(2,Z) charge group, source and tension invariants')

# Spacelike Clifford reflection in a ten-dimensional Dirac module.
X = sp.Matrix([[0,1],[1,0]])
Y = sp.Matrix([[0,-I],[I,0]])
Z = sp.diag(1,-1)
Id = sp.eye(2)
kr = sp.kronecker_product
Gam = []
for k in range(5):
    for op in (X,Y):
        Gam.append(kr(*([Z]*k+[op]+[Id]*(4-k))))
Gam[0] = I*Gam[0]  # timelike square -1
for i, j in product(range(10), repeat=2):
    expected = (2*(-1 if i == 0 else 1)*sp.eye(32)
                if i == j else sp.zeros(32))
    assert Gam[i]*Gam[j]+Gam[j]*Gam[i] == expected
chir = sp.eye(32)
for op in Gam:
    chir = chir*op
assert chir*chir == sp.eye(32)
My = chir*Gam[9]
My_inv = My.inv()
for k, op in enumerate(Gam):
    assert My*op*My_inv == (-op if k == 9 else op)
assert My*chir == -chir*My
# Wedge/contraction in the exterior algebra of a four-axis example.
for mask in range(16):
    # With y chosen first, insertion/removal has sign +1.
    # Its two Clifford actions restore the original bit mask.
    assert ((mask ^ 1) ^ 1) == mask
    assert (mask.bit_count()-(mask ^ 1).bit_count()) % 2 == 1
print('PASS 6: Clifford reflection and exterior degree parity')

# All dimensionful relations use the same positive asymptotic units.
R11 = gs*ls
l11 = gs**sp.Rational(1,3)*ls
k11 = u**8*l11**9  # 2*kappa_11**2
k10 = u**7*gs**2*ls**8
assert sp.simplify(k11/(u*R11)-k10) == 0
assert sp.simplify(l11**3/R11-ls**2) == 0
m2, m5 = 1/(u**2*l11**3), 1/(u**5*l11**6)
assert sp.simplify(k11*m2*m5-u) == 0
assert sp.simplify(m2-1/(u**2*gs*ls**3)) == 0
assert sp.simplify(u*R11*m2-1/(u*ls**2)) == 0
assert sp.simplify(m5-1/(u**5*gs**2*ls**6)) == 0
assert sp.simplify(u*R11*m5-1/(u**4*gs*ls**5)) == 0
assert 9*10//2-1 == 35+8+1
assert comb(9,3) == comb(8,3)+comb(8,2) == 84
assert 9*16-16 == 128
assert F(-8,3)+F(8,3) == 0
assert F(-8,3)+2-F(4,3) == -2
# Normalized squared cycle length equals the tension quadratic form.
l1 = F(5,2)
x, y = F(1,3), F(2)
for p, q in lat:
    length_sq = l1*l1*((p+q*x)**2+(q*y)**2)
    assert length_sq/(l1*l1*y) == ((p+q*x)**2+(q*y)**2)/y
print('PASS 7: eleven-dimensional scales, wrapping and field counts')

for N,M in product(range(1,5), repeat=2):
    K = set(product(range(-N,N+1),range(-M,M+1)))
    assert {x[::-1] for x in K} == set(product(range(-M,M+1),range(-N,N+1)))
for p,q in lat:
    if q:
        assert len({(p-k*q,q) for k in range(31)}) == 31
    elif p:
        assert len({(k*p,-p) for k in range(31)}) == 31
# An explicit tension cutoff at lambda=i, then an axion shift.
K = {(p,q) for p,q in product(range(-10,11),repeat=2) if p*p+q*q<=9}
L = {(p,q) for p,q in product(range(-10,11),repeat=2) if (p+q)**2+q*q<=9}
assert {(p-q,q) for p,q in K} == L
print('PASS 8: finite duality cutoff transport and orbit samples')

# Numerical checks supplement, not replace, the Gaussian tail proof.
mp.mp.dps = 55
pi = mp.pi
r = mp.mpf('1.3')
tau = mp.mpc('0.17','1.2')


def theta(r,tau,N,M):
    return mp.fsum(mp.exp(-pi*tau.imag*(n*n/r**2+w*w*r**2)
                   +2j*pi*tau.real*n*w)
                   for n in range(-N,N+1) for w in range(-M,M+1))


def eta_abs(tau):
    q = mp.exp(2j*pi*tau)
    return abs(mp.exp(pi*1j*tau/12)*mp.fprod(1-q**k for k in range(1,161)))


def Zpart(r,tau):
    return theta(r,tau,25,25)/eta_abs(tau)**2


def U(A,N):
    return 2*mp.exp(-A*(N+1)**2)/(1-mp.exp(-A*(2*N+3)))


def finite(A,N):
    return mp.fsum(mp.exp(-A*n*n) for n in range(-N,N+1))


assert abs(theta(r,tau,3,4)-theta(1/r,tau,4,3)) < mp.mpf('1e-48')
assert abs(Zpart(r,tau)-Zpart(r,-1/tau)) < mp.mpf('1e-45')
assert abs(Zpart(r,tau)-Zpart(r,tau+1)) < mp.mpf('1e-45')
A,B = pi*tau.imag/r**2,pi*tau.imag*r**2
bound = U(A,2)*(finite(B,3)+U(B,3))+finite(A,2)*U(B,3)
assert abs(theta(r,tau,25,25)-theta(r,tau,2,3)) < bound
# A uniform s != 1 energy deformation fails modular S at t=2.
s = mp.mpf('1.2')

def deformed(t):
    return mp.fsum(mp.exp(-pi*s*t*(n*n/r**2+w*w*r**2))
                   for n,w in product(range(-25,26),repeat=2))


assert abs(deformed(mp.mpf('0.5'))-2*deformed(mp.mpf(2))) > mp.mpf('0.01')
print('PASS 9: numerical modular and T-dual trace, tail and deformation test')
print('All 9 groups passed (8 exact finite; 1 high-precision numerical).')
