"""Exact finite lower-bound certificates for rank of the centred residue map.

Full row rank modulo a prime proves full row rank over Q; failure is
reported as inconclusive rather than a rational rank defect.
The all-m theorem using primitive odd Dirichlet characters is separate.
"""
from math import gcd
import json
import argparse

P=1000000007

def rank_mod(A,p=P):
    A=[[x%p for x in row] for row in A]
    r=0; pivots=[]
    for j in range(len(A[0])):
        k=next((k for k in range(r,len(A)) if A[k][j]),None)
        if k is None:continue
        A[r],A[k]=A[k],A[r]
        v=A[r][j];pivots.append(j)
        inv=pow(v,-1,p)
        A[r]=[x*inv%p for x in A[r]]
        for k in range(r+1,len(A)):
            v=A[k][j]
            if v:
                A[k][j:]=[(x-v*y)%p for x,y in zip(A[k][j:],A[r][j:])]
        r+=1
        if r==len(A):break
    return r,pivots

def check(m):
    U=[u for u in range(1,(m+1)//2) if gcd(u,m)==1]
    X=list(range(1,(m+1)//2))
    A=[[2*(u*x%m)-m for x in X] for u in U]
    r,pivots=rank_mod(A)
    return dict(degree=m,rows=len(U),columns=len(X),rank_mod_prime=r,
                exact_rational_rank=r if r==len(U) else None,
                exact_kernel_dimension=len(X)-r if r==len(U) else None,
                pivot_columns=[X[j] for j in pivots])

def run(degrees):
    rows=[check(m) for m in degrees]
    return dict(schema="wst-fermat-odd-centred-rank/v1",modulus=P,
                degrees=rows,full_row_rank=sum(d["exact_rational_rank"] is not None for d in rows),
                scope="Exact modular rank lower bounds, independent of Dirichlet nonvanishing.")

if __name__=="__main__":
    parser=argparse.ArgumentParser();parser.add_argument("--max-degree",type=int,default=310)
    a=parser.parse_args()
    print(json.dumps(run(range(3,a.max_degree+1)),sort_keys=True,separators=(",",":")))
