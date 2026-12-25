from fractions import Fraction as F
import itertools as it
import math
import sympy as S

# Signed bijective numeral profile: no zero digit in a magnitude.
def enc(n, B=10):
    if n == 0:
        return ('REF', ())
    sign, n = (1 if n > 0 else -1), abs(n)
    w = []
    while n:
        n, r = divmod(n-1, B)
        w.append(r+1)
    return sign, tuple(reversed(w))

def dec(code, B=10):
    sign, w = code
    if sign == 'REF':
        return 0
    n = 0
    for d in w:
        assert 1 <= d <= B
        n = B*n+d
    return sign*n

for n in range(-500, 501):
    assert dec(enc(n)) == n
assert len({enc(n) for n in range(-500,501)}) == 1001
for a,b in it.product(range(-8,9), repeat=2):
    assert dec(enc(dec(enc(a))+dec(enc(b)))) == a+b
print('PASS signed arithmetic')

a,b,c,d = map(F, [2,-3,-4,5])
prod = (a*c-b*d,a*d+b*c)
assert tuple(dec(enc(int(x))) for x in prod) == (7,22)
assert (a*a+b*b) == 13
print('PASS complex product')

z,w,t = S.symbols('z w t', nonzero=True)
def sch(f,x):
    return S.diff(f,x,3)/S.diff(f,x)-S.Rational(3,2)*(S.diff(f,x,2)/S.diff(f,x))**2
f,g = z**2+z, w**2+w+1
assert S.simplify(sch(f.subs(z,g),w)-S.diff(g,w)**2*sch(f,z).subs(z,g)-sch(g,w)) == 0
assert S.simplify(sch(S.exp(w),w)) == -S.Rational(1,2)
assert S.simplify(sch((2*z+1)/(z+1),z)) == 0
print('PASS Schwarzian bridge')

h = S.symbols('h')
P = S.diag(1,0)
I = S.eye(2)
A = S.Matrix([[0,2*h],[0,0]])  # L1
B = S.Matrix([[0,0],[1,0]])    # L-1
assert P*(A*B-B*A)*P == 2*h*P
assert P*A*P*B*P-P*B*P*A*P == S.zeros(2)
assert P*A*(I-P)*B*P == 2*h*P
print('PASS projected Ward defect')

cc = S.symbols('c')
G = S.Matrix([[4*h+cc/2,6*h],[6*h,4*h*(2*h+1)]])
assert S.expand(G.det()-4*h*((4*h+cc/2)*(2*h+1)-9*h)) == 0
G0 = G.subs({h:S.Rational(1,2),cc:S.Rational(1,2)})
assert G0*S.Matrix([4,-3]) == S.zeros(2,1)
assert G0.rank() == 1
print('PASS singular Gram state')

# Ghost evaluation and the three vanishing asymptotic coefficients.
x = [-3,-1,2,5]
def ghost(xs):
    return S.Matrix([[v*v,v,1] for v in xs]).det()
assert ghost(x[:3]) == math.prod(x[i]-x[j] for i in range(3) for j in range(i+1,3))
for power in range(3):
    assert sum((-1)**i*x[i]**power*ghost(x[:i]+x[i+1:]) for i in range(4)) == 0
assert sum((-1)**i*x[i]**3*ghost(x[:i]+x[i+1:]) for i in range(4)) != 0
print('PASS ghost determinant/falloff')

# Local BRST OPE coefficients from Taylor expansions of the ghost pairs.
# Odd products c^(i)c^(j) are antisymmetric; repeated factors vanish.
def term(i,j,p,coef):
    if i == j:
        return {}
    if i>j:
        i,j,coef=j,i,-coef
    return {(i,j,p):F(coef)}
def add(*maps):
    out={}
    for m in maps:
        for k,v in m.items(): out[k]=out.get(k,F(0))+v
    return {k:v for k,v in out.items() if v}
def expand(i,j,p,coef):
    return add(*(term(i+n,j,p-n,F(coef,math.factorial(n))) for n in range(p)))
BB=add(expand(1,1,2,1),expand(0,1,3,1),expand(1,0,3,-1),expand(0,0,4,-1))
assert BB == {(0,1,3):F(3),(0,2,2):F(3,2),(0,3,1):F(2,3),(1,2,1):F(-3,2)}
BC=add(*(term(i,1+j,3-i-j,F(2,math.factorial(i)*math.factorial(j))) for i in range(3) for j in range(3-i)))
CB=term(0,1,3,2)
assert BC == {(0,1,3):F(2),(0,2,2):F(2),(0,3,1):F(1),(1,2,1):F(1)}
AA=expand(0,0,4,13)
crit=add(AA,BB,{k:v*F(3,2) for k,v in BC.items()},{k:v*F(3,2) for k,v in CB.items()})
assert crit == {(0,1,3):F(-4),(0,2,2):F(-2)}
print('PASS finite local BRST Taylor bookkeeping (given Wick inputs)')

pref=(2*w+t)/(2*S.sqrt(w*(w+t)))
# use analytic square-root branch around t=0; set w=1 for exact series.
assert S.series(pref.subs(w,1),t,0,3).removeO() == 1+t*t/8
bern=lambda a: a*a-a+F(1,6)
assert -(bern(F(1,2))-bern(F(1)))/4 == F(1,16)
print('PASS ND twist weight')

# Exact exponent bookkeeping in two positive spatial coordinates.
dot=lambda u,v:sum(x*y for x,y in zip(u,v))
R=lambda p:(p[0],-p[1])
p=(1,2); q=(-1,3); total=tuple(x+y for x,y in zip(p,q))
assert F(dot(p,R(p)),2)+F(dot(q,R(q)),2)+dot(p,R(q)) == F(dot(total,R(total)),2)
assert dot(p,q)+dot(p,R(q)) == -2*p[0]**2
assert F(dot(p,R(p)),2) == p[0]**2-F(dot(p,p),2)
for m,n in it.product(range(5),repeat=2):
    assert math.comb(2*m+n,2) == m+4*math.comb(m,2)+2*m*n+math.comb(n,2)
assert F(2)**(-2)==F(1,4)
print('PASS disk fusion and image exponents')

# At gamma=-1, u=1/3 the function is exactly 3/4.
gamma,u,N=F(-1),F(1,3),8
coeff=[F(1)]
for n in range(N+1):
    coeff.append(coeff[-1]*(gamma-n)/(n+1))
partial=sum(coeff[n]*u**n for n in range(N+1))
rho=abs(u)*(1+abs(gamma)/F(N+2))
bound=abs(coeff[N+1])*abs(u)**(N+1)/(1-rho)
assert rho<1 and abs(F(3,4)-partial)<=bound
print('PASS certified descendant tail',bound)
