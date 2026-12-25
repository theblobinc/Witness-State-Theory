"""Selected exact finite checks for Witness State Theory, Chapter 6.
Python 3 and SymPy. No continuum or physical hypothesis is certified by this script.
"""
from fractions import Fraction as F
from math import comb
from itertools import product, combinations
import sympy as s


def bijective(n, b=10):
    assert n > 0
    digits = []
    while n:
        n, r = divmod(n-1, b)
        digits.append(r+1)
    return tuple(reversed(digits))


def decode(ds, b=10):
    n = 0
    for d in ds:
        assert 1 <= d <= b
        n = b*n+d
    return n


def address(k):
    return 1 if not k else 2*k if k > 0 else 2*abs(k)+1


def unaddress(a):
    return a//2 if a % 2 == 0 else -(a-1)//2


for n in range(1, 1001):
    assert decode(bijective(n)) == n
for k in range(-100, 101):
    assert unaddress(address(k)) == k
    assert F(unaddress(address(k)), 2) == F(k, 2)
for a,b in product(range(10), repeat=2):
    p,q = a+1,b+1
    assert p+q-1 == a+b+1
    assert (p-1)*(q-1)+1 == a*b+1
print('PASS: bijective digits, half-grade addresses and baseline operations')

# Exterior creation and contraction, with an exact complex Clifford representation.
def clifford(pairs):
    n = 2**pairs
    gs = []
    for j in range(pairs):
        cre = s.zeros(n)
        for x in range(n):
            if not x & (1 << j):
                parity = (x & ((1 << j)-1)).bit_count() % 2
                cre[x | (1 << j), x] = (-1)**parity
        ann = cre.T
        gs.extend([ann+cre, s.I*(ann-cre)])
    ch = s.diag(*[(-1)**x.bit_count() for x in range(n)])
    return gs, ch


g, ch = clifford(5)
I = s.eye(32)
for i in range(10):
    assert g[i]*ch+ch*g[i] == s.zeros(32)
    for j in range(10):
        assert g[i]*g[j]+g[j]*g[i] == (2*I if i==j else s.zeros(32))
assert ch.trace() == 0 and ch**2 == I
slash = s.I*g[0]+g[1]
assert slash**2 == s.zeros(32) and slash.rank() == 16
for sign in (1,-1):
    P = (I+sign*ch)/2
    assert P.rank() == 16 and (slash*P).rank() == 8
J = g[2]*g[3]*g[4]*g[5]
assert J**2 == I and J*ch == ch*J
for chir, sign in product((1,-1), repeat=2):
    assert ((I+chir*ch)*(I+sign*J)/4).rank() == 8
print('PASS: 32-dimensional Clifford algebra, null Dirac ranks and four-ND lifts')

# Wick central coefficients and reference shifts.
assert F(1,4)*(2-1) == F(1,4)
assert F(9,4)+F(3,2)*2+F(1,4) == F(11,2)
assert F(3,2)*10-26+11 == 0
assert F(2*15,3) == 10
assert F(-15,3)*(F(0)**2-F(1,4)) == F(5,4)
finite = lambda a: -F(1,2)*(a*a-a+F(1,6))
E_b, E_ns, E_r = finite(F(1))/2, -finite(F(1,2))/2, -finite(F(1))/2
assert (E_b,E_ns,E_r) == (F(-1,24),F(-1,48),F(1,24))
assert E_r-E_ns == F(1,16)
assert 8*(E_b+E_ns)==-F(1,2) and 8*(E_b+E_r)==0
for nu in range(9):
    assert -(8-nu)*(E_b+E_ns)-nu*(finite(F(1,2))/2+E_r) == F(1,2)-F(nu,8)
    assert (8-nu)*(E_b+E_r)+nu*(finite(F(1,2))/2+E_ns)==0
w,t = s.symbols('w t', positive=True)
f = (2*w+t)/(2*w*s.sqrt(1+t/w)*t)
assert s.expand(s.series(f,t,0,2).removeO()-1/t-t/(8*w**2)) == 0
print('PASS: central coefficients, Ramond shift, intercepts and ND energies')

# Superghost picture weights and exact locality for all ten-dimensional spin weights.
h = lambda p: -p*(p+2)/2
for k in range(-12,13):
    p=F(k,2)
    assert h(p)==h(-2-p)
assert h(F(-1))==F(1,2) and h(F(-1,2))==F(3,8)
assert h(F(-3,2))==F(3,8)
for p,b,c in [(F(-1),F(1,2),F(1,2)),(F(-1,2),0,1),(F(-3,2),1,0)]:
    assert (-p-F(1,2),p+F(3,2))==(b,c)
for signs in product((1,-1), repeat=5):
    d=signs.count(-1)
    power=sum(F(x,4) for x in signs)-F(1,4)
    assert (power.denominator==1)==(d%2==0)
assert h(F(-1,2))+F(5,8)==1
print('PASS: picture vacua, BPZ weights and spin-field locality')

# Formal modular representation, before unrefining any character.
S=s.Matrix([[1,1,1,1],[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1]])/2
T=s.diag(1,-1,-1,-1)  # common phase omitted in left-right pairings
O,V,A,C=[s.eye(4)[:,i] for i in range(4)]
u,v=V-A,V-C
M=s.Matrix([[1,0,0,0],[0,1,0,0],[0,0,0,1],[0,0,1,0]])
assert S*S==s.eye(4) and S.T==S
# T here omits exp(-i*pi/3), whose cube is -1.
assert (S*T)**3 == -s.eye(4) and S*T != S
assert S*u==u and S*v==v and T*u==-u and T*v==-v
assert S*(V+A)==O-C
for m in (s.eye(4),M,u*u.T,u*v.T):
    assert S*m*S.T==m and T*m*T.T==m
assert u*u.T!=u*v.T
for chir in (-1,1):
    weights=[x for x in product((1,-1),repeat=4) if (-1)**x.count(-1)==chir]
    assert len(weights)==8 and sum((-1)**x.count(-1) for x in weights)==8*chir
print('PASS: modular matrices, Type 0/II pairings and refined chirality')

# Exact polynomial products. Terms above the cutoff cannot affect lower degrees.
def mul(a,b,N):
    out=[0]*(N+1)
    for i,ai in enumerate(a):
        for j,bj in enumerate(b[:N+1-i]):
            out[i+j]+=ai*bj
    return out


def tower(N, step, start, fermion=False, sign=1):
    out=[1]+[0]*N
    for k in range(start,N+1,step):
        factor=[0]*(N+1)
        for j in range(min(8,N//k)+1 if fermion else N//k+1):
            factor[k*j]=(comb(8,j)*sign**j if fermion else comb(j+7,7))
        out=mul(out,factor,N)
    return out


N=17
B=tower(N,2,2)
p=mul(B,tower(N,2,1,True,1),N)
m=mul(B,tower(N,2,1,True,-1),N)
assert all((a-b)%2==0 for a,b in zip(p,m))
ns=[(p[k]-m[k])//2 for k in range(1,N+1,2)]
r=[8*x for x in mul(tower(8,1,1),tower(8,1,1,True),8)]
assert ns==r and ns[:2]==[8,128]
assert 4*ns[1]**2==65536
print('PASS: exact NS/R shifted coefficients through level 8:', ns)

# Exterior form signs, Hodge pairing and charge exponents.
forms=list(combinations(range(8),4)); pos={a:i for i,a in enumerate(forms)}
star=s.zeros(len(forms))
for a in forms:
    b=tuple(i for i in range(8) if i not in a)
    inv=sum(i>j for i in a for j in b)
    star[pos[b],pos[a]]=(-1)**inv
assert star**2==s.eye(70) and star.trace()==0
assert (s.eye(70)+star).rank()==35
assert comb(8,2)==28 and comb(8,3)==56
for p in range(-1,8):
    assert 7-p-(6-p)==1
    assert 4-F(p+1,2)-F(7-p,2)==0
    assert -F(p+1,2)+1==-F(p-1,2)
    assert -p+2==-(p-2)
a,g_s,pi=s.symbols('alpha_prime g_s pi',positive=True)
T3=(2*pi)**(-3)*a**(-2)/g_s
assert s.simplify(T3*(2*pi*a)**2/4-1/(8*pi*g_s))==0
# 3-forms H and dC2 anticommute; their two half terms add.
assert -F(1,2)*(-1)**(3*3)+F(1,2)==1
assert 1+(-1)**(3*3)==0  # odd form squares vanish
print('PASS: transverse Hodge split and charge normalization exponents')

# Projected BRST defect and the independent small-carrier obstruction.
Q=s.zeros(4); Q[1,0]=1;Q[2,0]=1;Q[3,1]=1;Q[3,2]=-1
P=s.diag(1,1,0,1); I4=s.eye(4)
assert Q**2==s.zeros(4)
assert (P*Q*P)**2==-P*Q*(I4-P)*Q*P
assert (P*Q*P)**2*s.eye(4)[:,0]==s.eye(4)[:,3]
eta=s.Matrix([[0,1],[0,0]]); xi=eta.T; Q=eta
assert eta*xi+xi*eta==s.eye(2) and Q*eta+eta*Q==s.zeros(2)
assert Q.rank()==1 and Q**2==s.zeros(2)
small=s.eye(2)[:,0]
assert eta*small==s.zeros(2,1) and Q*small==s.zeros(2,1)
assert Q*xi*small==small and eta*xi*small!=s.zeros(2,1)
for n in range(1,13):
    X=s.zeros(n); D=s.zeros(n)
    for k in range(n-1):
        X[k+1,k]=1;D[k,k+1]=-(k+1)
    top=s.zeros(n);top[-1,-1]=1
    assert X*D-D*X==s.eye(n)-n*top
print('PASS: BRST omitted path, restricted primitive and commuting zero-mode cutoff')

# Finite similarity deformation and second-order obstruction check.
Q=s.Matrix([[0,0],[1,0]]); K=s.diag(1,3)
Q1=K*Q-Q*K; Q2=(K*Q1-Q1*K)/2
assert Q*Q1+Q1*Q==s.zeros(2)
assert Q*Q2+Q2*Q+Q1**2==s.zeros(2)
assert F(3,2)*4+9-15==0 and F(3,2)*10+F(3,2)-15!=0
print('PASS: finite deformation compatibility and central-charge obstruction')
