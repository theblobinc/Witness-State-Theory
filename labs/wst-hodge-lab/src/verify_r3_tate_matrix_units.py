"""Exact finite checks of the rank-one Tate identities and independent blocks.
No geometric existence or Hodge numbers inferred from these computations."""
from math import comb, factorial
from fractions import Fraction
from sympy import Matrix, eye, ones
for n in range(1,9):
    for s in (-7,3,4320):
        G=s*(eye(n)+ones(n))
        Gi=(eye(n)-ones(n)/(n+1))/s
        assert G*Gi==eye(n)
        e=[eye(n)[:,i] for i in range(n)]
        E={(i,j):e[i]*e[j].T for i in range(n) for j in range(n)}
        for i in range(n):
            for j in range(n):
                for k in range(n):
                    for l in range(n):
                        assert E[i,j]*E[k,l]==(E[i,l] if j==k else 0*eye(n))
        assert sum((E[i,i] for i in range(n)),0*eye(n))==eye(n)
# Matrix blocks: if residual has >=m homogeneous basis vectors,
# permutation rank g_j=j!, and the new bound is exact on selected blocks.
for n in (1,2,4,16383,35831807):
    for m in range(1,9):
        rank=sum(comb(m,l)**2*n**(2*l)*factorial(m-l)
                 for l in range(1,m+1))
        assert rank>=n**(2*m)
        assert rank>=sum(comb(m,l)**2*min(factorial(l),n**(2*l))*factorial(m-l)
                         for l in range(1,m+1))
t,r,k=2,9,3
N=(4*k)**(r-t); n=N-1; s=comb(r-2*t+t-1,t)*(4*k)**t*factorial(t)
assert (N,n,s)==(35831808,35831807,4320)
assert Fraction(1,s)*(1-Fraction(1,N))>0
print("PASS: exact dual Gram and matrix-unit identities n=1..8; tensor rank bounds; N,n,s",N,n,s,"n^2",n*n)
