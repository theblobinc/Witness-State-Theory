from fractions import Fraction as F
from math import comb
import sympy as s

# Bijective magnitude, sign and reference mode.
def word(n, B=10):
    assert n > 0 and B == 10
    out = ''
    while n:
        n, r = divmod(n-1, B)
        out = '123456789A'[r] + out
    return out

def encode(n):
    return ('REF', '') if n == 0 else (
        '+' if n > 0 else '-', word(abs(n)))

def decode(t):
    sign, w = t
    if sign == 'REF':
        assert not w
        return 0
    v = 0
    for c in w:
        v = 10*v + '123456789A'.index(c)+1
    return v if sign == '+' else -v

for a in range(-256, 257):
    assert decode(encode(a)) == a
assert word(100) == '9A'
assert len({encode(a) for a in range(-256,257)}) == 513
for a in range(-20,21):
    for b in range(-20,21):
        assert decode(encode(decode(encode(a)) +
                             decode(encode(b)))) == a+b
# Baseline identities for nonnegative rational payloads.
def add(p, q): return p+q-1
def mul(p, q): return (p-1)*(q-1)+1
assert add(F(1), F(2)) == 2
assert mul(F(2), F(3)) == 3
print('PASS: bijective encoding and transported arithmetic')

# Matter and mixed central finite sums.
for m in range(1, 33):
    for d in (1, 25, 26, 27):
        assert F(d,2)*sum(r*(m-r) for r in range(1,m)) == \
            F(d,12)*(m**3-m)
    raw = F(1,2)*sum(F(2*j+1,2)*(m-F(2*j+1,2))
                       for j in range(m))
    assert raw-2*m*F(1,16) == F(m**3-m,12)
assert F(26,2)-5-8 == 0
assert F(25,2)-5-8 == -F(1,2)
print('PASS: matter/ghost coefficient and mixed vacuum shift')

# At d=26, level two: exact 377-dimensional covariant block.
d=26
eta=s.diag(-1,*([1]*(d-1)))
k=s.Matrix([s.Rational(3,2),s.Rational(1,2)]+[0]*(d-2))
kl=eta*k
assert (k.T*eta*k)[0] == -2
pairs=[(i,j) for i in range(d) for j in range(i,d)]
D=s.zeros(d+1,len(pairs)+d)
metric=[]
for col,(i,j) in enumerate(pairs):
    D[i,col] += k[j]
    if i != j: D[j,col] += k[i]
    else: D[d,col] = eta[i,i]
    metric.append(2*eta[i,i] if i==j else 4*eta[i,i]*eta[j,j])
for i in range(d):
    col=len(pairs)+i
    D[i,col]=1
    D[d,col]=2*k[i]
    metric.append(2*eta[i,i])
# Diagonal tensor entries have norm 2*(eta_ii)^2.
for col,(i,j) in enumerate(pairs):
    if i==j: metric[col]=2
G=s.diag(*metric)
Gi=s.diag(*[1/s.sympify(x) for x in metric])
rankD=D.rank()
# radical = image(G^-1 D^T) intersect ker(D).
rankC=(D*Gi*D.T).rank()
assert (D.cols,rankD,rankC)==(377,27,1)
rad=rankD-rankC
assert D.cols-rankD-rad==324
# 25 transverse null shifts and one scalar shift.
def flatten(E,v):
    return s.Matrix([E[i,j] for i,j in pairs]+list(v))
Ts=(k.T).nullspace()
R=s.Matrix.hstack(*[flatten((kl*t.T+t*kl.T)/2,t)
                    for t in Ts],flatten(eta+3*kl*kl.T,5*kl))
assert D*R==s.zeros(d+1,d)
assert R.rank()==d
assert R.T*G*R==s.zeros(d,d)
# Orthogonality to all physical states follows if G R is in im D^T.
assert s.Matrix.hstack(D.T,G*R).rank()==rankD
print('PASS: 377-dimensional level-two block; quotient rank 324')

# Scalar trial identity, with exact symbolic rational simplification.
x,d0=s.symbols('x d')
c2=(d0-1)/(1-2*x); c3=(2*x-d0)/(2*x*(1-2*x))
assert s.simplify(1+2*c3*x+c2)==0
assert s.simplify(d0+2*c3*x+2*c2*x)==0
norm=2*(d0+4*c3*x+4*c3**2*x**2+c2**2*x)
expect=2*(d0-1)*(d0*(x+1)+4*x*x-5*x)/(1-2*x)**2
assert s.simplify(norm-expect)==0
print('PASS: scalar trial and symbolic norm (algebra only; not physical validity)')

# Stationary ghost module and exceptional absolute cohomology.
b=s.Matrix([[0,1],[0,0]]); c=b.T
assert b*b==c*c==s.zeros(2)
assert b*c+c*b==s.eye(2)
d=26
q0=s.zeros(d+1,1); q1=s.zeros(d+1); q1[0,0]=-2
q2=s.zeros(1,d+1)
assert q1*q0==s.zeros(d+1,1)
assert q2*q1==s.zeros(1,d+1)
assert [1-q0.rank(),d+1-q0.rank()-q1.rank(),
        d+1-q1.rank()-q2.rank(),1-q2.rank()]==[1,d,d,1]
print('PASS: stationary ghost and exceptional cohomology')

# Off-shell vector/auxiliary chain in rational Minkowski fiber.
k=s.Matrix([3,1,2]); eta=s.diag(-1,1,1)
kl=eta*k; h=(k.T*kl)[0]/2
q0=kl.col_join(s.Matrix([h]))
q1=(h*s.eye(3)).row_join(-kl).col_join(
    k.T.row_join(s.Matrix([[-2]])))
assert q1*q0==s.zeros(4,1)
print('PASS: off-shell vector/auxiliary nilpotency')

# Exact cutoff defect and explicit contracting homotopy.
Q=s.Matrix([[0,0,0,0],[1,0,0,0],[1,0,0,0],[0,1,-1,0]])
P=s.diag(1,1,0,1); I=s.eye(4)
assert Q*Q==s.zeros(4)
assert (P*Q*P)**2==P*Q*Q*P-P*Q*(I-P)*Q*P
assert (P*Q*P)**2 != s.zeros(4)
H=s.Matrix([[0,1,0,0],[0,0,0,0],[0,0,0,-1],[0,0,0,0]])
assert Q*H+H*Q==I
assert H*H==s.zeros(4)
print('PASS: truncation anomaly and exact contraction')

# Exact oscillator counting, complete level coefficients.
r=24; cap=12
v=[1]+[0]*cap
for n in range(1,cap+1):
    v=[sum(comb(r+j-1,j)*v[k-n*j]
           for j in range(k//n+1)) for k in range(cap+1)]
assert v[:5]==[1,24,324,3200,25650]
assert v[2]**2==104976
print('PASS: exact partition recurrence through level 12')
print('ALL ASSERTIONS PASSED')
