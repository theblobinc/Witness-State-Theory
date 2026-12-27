import sympy as s
from wsqit.codec import encode,decode
from fractions import Fraction as F
I=s.eye(2); X=s.Matrix([[0,1],[1,0]]); Y=s.Matrix([[0,-s.I],[s.I,0]]); Z=s.diag(1,-1)
P=[s.kronecker_product(a,b) for a in [I,X,Y,Z] for b in [I,X,Y,Z]]
for sign in [1,-1]:
    v=s.Matrix([1,0,0,sign])/s.sqrt(2); r=v*v.H
    assert r*r==r and s.trace(r)==1
    assert s.trace(r*P[5])==sign
    assert sum((s.trace(r*p)*p for p in P),s.zeros(4))/4==r
    for keep in [0,1]:
        m=s.Matrix(2,2,lambda i,j:sum(r[2*i+k,2*j+k] if keep==0 else r[2*k+i,2*k+j] for k in range(2)))
        assert m==I/2
    q=tuple(tuple((F(s.re(z)),F(s.im(z))) for z in row) for row in r.tolist())
    assert decode(encode(q,(2,2)))==(q,(2,2))
print("exact symbolic Bell density, marginal, Pauli and codec identities")
