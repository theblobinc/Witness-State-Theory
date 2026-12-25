from fractions import Fraction as F
from itertools import combinations
from math import factorial
import sympy as S

# Decoded arithmetic adapter for the signed rational profile.
alphabet = '123456789A'
def word(n):
    assert n > 0
    out = ''
    while n:
        n, r = divmod(n - 1, 10)
        out = alphabet[r] + out
    return out

def unword(s):
    assert s and all(ch in alphabet for ch in s)
    n = 0
    for ch in s:
        n = n * 10 + alphabet.index(ch) + 1
    return n

def enc(v):
    v = F(v)
    if not v:
        return 'ADD_ID:Q'
    q = abs(v) + 1
    return ('POS:' if v > 0 else 'NEG:') + word(q.numerator) + '/' + word(q.denominator)

def dec(s):
    if s == 'ADD_ID:Q':
        return F(0)
    sign, q = s.split(':')
    a, b = map(unword, q.split('/'))
    v = F(a, b) - 1
    assert sign in ('POS', 'NEG') and v > 0 and enc(v if sign == 'POS' else -v) == s
    return v if sign == 'POS' else -v

def op(f, a, b):
    return enc(f(dec(a), dec(b)))

p = [F(5,4), F(3,4), F(0), F(0)]
assert -p[0]**2 + sum(x*x for x in p[1:]) == -1
assert [enc(x) for x in p] == ['POS:9/4','POS:7/4','ADD_ID:Q','ADD_ID:Q']
for n in range(-15, 16):
    for d in range(1, 9):
        q = F(n, d)
        assert dec(enc(q)) == q
        assert dec(op(lambda a,b:a*b,enc(q),enc(F(3,4)))) == q*F(3,4)
        assert dec(op(lambda a,b:a+b,enc(q),enc(-q))) == 0
l = S.symbols('l', real=True)
T = S.Rational(3,2)
f = (2*l+l*l)/3
assert S.expand(T*f-l-l*l/2) == 0
assert S.expand(T*S.diff(f,l)-1-l) == 0
assert (F(15,8)**2-F(9,8)**2) == F(9,4)
assert (F(5,4)*F(3,4)+1) == F(31,16)
assert S.Matrix([[2,1],[1,3]]).det() == 5
assert S.Matrix([[1,2],[2,4]])*S.Matrix([-2,1]) == S.zeros(2,1)

# One ghost pair and indefinite pairing.
c = S.Matrix([[0,0],[1,0]])
b = c.T
G = S.Matrix([[0,1],[1,0]])
assert c*c == b*b == S.zeros(2)
assert b*c+c*b == S.eye(2)
assert b.T*G == G*b and c.T*G == G*c
C = S.symbols('C', real=True)
Q = c*C
assert Q*Q == S.zeros(2) and Q*b+b*Q == C*S.eye(2)

# Three grades, exact homotopy and cutoff defect.
q0 = S.Matrix([[1,0],[1,0],[0,0]])
q1 = S.Matrix([[1,-1,0],[0,0,0]])
h1, h2 = q0.T/2, q1.T/2
P0, P1, P2 = S.diag(0,1), S.diag(0,0,1), S.diag(0,1)
assert q1*q0 == S.zeros(2)
assert h1*q0 == S.eye(2)-P0
assert q0*h1+h2*q1 == S.eye(3)-P1
assert q1*h2 == S.eye(2)-P2
assert q0*P0 == P1*q0 == S.zeros(3,2)
assert q1*P1 == P2*q1 == S.zeros(2,3)
v = S.Matrix([3,3,2])
assert P1*v+q0*h1*v == v
eta = S.Rational(1,10**6)
assert S.Matrix([[1,-1+eta,0],[0,0,0]])*q0 == S.diag(eta,0)
J = S.diag(1,0,1)
assert q1*J*q0 == S.diag(1,0)
assert q1*J*q0 == -q1*(S.eye(3)-J)*q0

# Finite nonabelian adjoint representation and three exterior generators.
labels = list(range(3))
basis = [t for k in range(4) for t in combinations(labels,k)]
idx = {v:i for i,v in enumerate(basis)}
cre = []
for a in labels:
    A = S.zeros(8)
    for j,t in enumerate(basis):
        if a not in t:
            new = tuple(sorted((*t,a)))
            A[idx[new],j] = (-1)**sum(i<a for i in t)
    cre.append(A)
ann = [A.T for A in cre]
for a in labels:
    for j in labels:
        assert ann[a]*cre[j]+cre[j]*ann[a] == int(a==j)*S.eye(8)
        assert cre[a]*cre[j]+cre[j]*cre[a] == S.zeros(8)
        assert ann[a]*ann[j]+ann[j]*ann[a] == S.zeros(8)
fabc = S.LeviCivita
Fs = [S.Matrix(3,3,lambda i,j:fabc(a,j,i)) for a in labels]
for a in labels:
    for j in labels:
        rhs = sum((fabc(a,j,k)*Fs[k] for k in labels), S.zeros(3))
        assert Fs[a]*Fs[j]-Fs[j]*Fs[a] == rhs
Q = S.zeros(24)
Fgh = [S.zeros(8) for _ in labels]
for a in labels:
    Q += S.kronecker_product(cre[a], Fs[a])
    for j in labels:
        for k in labels:
            Fgh[a] -= fabc(a,j,k)*cre[j]*ann[k]
            Q -= S.Rational(1,2)*fabc(a,j,k)*S.kronecker_product(cre[a]*cre[j]*ann[k],S.eye(3))
assert Q*Q == S.zeros(24)
for a in labels:
    Ba = S.kronecker_product(ann[a],S.eye(3))
    assert Q*Ba+Ba*Q == S.kronecker_product(S.eye(8),Fs[a])+S.kronecker_product(Fgh[a],S.eye(3))

# Rational bound using a finite positive Taylor sum for exp(4).
assert sum((F(4**j,factorial(j)) for j in range(7)),F(0)) == F(437,9)
print('PASS: orbit, arithmetic, ghost algebra, homotopy, cutoff, nonabelian Q, exponential bound')
