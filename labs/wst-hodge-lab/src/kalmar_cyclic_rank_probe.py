"""Modular observability rank of the exact rational Gauss-Manin matrices.
Full rank of the first 32 rows certifies a nonzero rational Wronskian
minor, yielding an exact order-32 determinant-form scalar annihilator.
"""
import argparse,json
from pathlib import Path
import numpy as np
from math import factorial
from kalmar_exact_gauss_manin import grid,polys,table,divergence,multiply_Q,Rank,verify

def arrays(cols,rows,p):
    mats=[np.zeros((len(rows),len(cols)),dtype=np.int64) for _ in range(2)]
    index={a:i for i,a in enumerate(rows)}
    for j,col in enumerate(cols):
        for a,pair in col.items():
            for k in (0,1):mats[k][index[a],j]=pair[k]%p
    return mats
def inv(M,p):
    n=len(M);A=np.concatenate((M.copy()%p,np.eye(n,dtype=np.int64)),axis=1)
    for i in range(n):
        j=next(j for j in range(i,n) if A[j,i])
        A[[i,j]]=A[[j,i]]
        A[i]=(A[i]*pow(int(A[i,i]),-1,p))%p
        c=A[:,i].copy();c[i]=0
        A=(A-c[:,None]*A[i])%p
    assert np.array_equal(A[:,:n],np.eye(n,dtype=np.int64))
    return A[:,n:]
def convolution(v,w):
    out={}
    for a,c in v.items():
        for b,d in w.items():
            k=(a[0]+b[0],a[1]+b[1]);out[k]=out.get(k,0)+c*d
    return out
def run(c,nmax=32):
    verify(c)
    p,q=c['primes'];P=polys(table(p,q));r=c['pole_level'];z=c['specialization'];mod=c['modulus'];B=[tuple(a) for a in c['basis_monomials']];d=len(B)
    lo=[divergence(r,P,ax,tuple(a)) for ax,a in c['lower_divergences']]+[{a:[1,0]} for a in B]
    hi=[multiply_Q(P,a) for a in B]+[divergence(r+1,P,ax,tuple(a)) for ax,a in c['upper_divergences']]
    L0,L1=arrays(lo,grid(r),mod);H0,H1=arrays(hi,grid(r+1),mod)
    Li=inv((L0+z*L1)%mod,mod);Hi=inv((H0+z*H1)%mod,mod)
    # Lower coefficients of Q^2 in h=z-z0: Q0² - 2h Q0P + h²P².
    Q0={a:-z*v for a,v in P.items()};Q0[(0,0)]+=1
    polys0=[convolution(Q0,Q0),{a:-2*v for a,v in convolution(Q0,P).items()},convolution(P,P)]
    b=[];w=np.zeros(len(L0),dtype=np.int64)
    for k in range(nmax+1):
        rhs=np.array([polys0[k].get(a,0)%mod for a in grid(r)],dtype=np.int64) if k<3 else np.zeros(len(L0),dtype=np.int64)
        w=Li@((rhs-L1@w)%mod)%mod
        b.append(w[-d:].copy())
    # Derivative basis numerator (r+1/2) P*x^a. Columns index source basis.
    rhs=np.zeros((len(H0),d),dtype=np.int64);idx={a:i for i,a in enumerate(grid(r+1))}
    for j,a in enumerate(B):
        for v,coef in P.items():rhs[idx[(a[0]+v[0],a[1]+v[1])],j]=(2*r+1)*pow(2,-1,mod)*coef%mod
    C=[];w=Hi@rhs%mod
    for k in range(nmax):
        C.append(w[:d].T.copy());w=(-Hi@((H1@w)%mod))%mod
    F=[np.eye(d,dtype=np.int64)]
    for n in range(nmax):
        F.append(sum((C[k]@F[n-k])%mod for k in range(n+1))%mod*pow(n+1,-1,mod)%mod)
    rank=Rank(mod);increments=[];rows=[]
    for n in range(nmax+1):
        v=sum((b[k]@F[n-k])%mod for k in range(n+1))%mod
        rows.append([int(x) for x in v]);increments.append(rank.append([int(x) for x in v]))
    if nmax<d or not all(increments[:d]):
        raise ArithmeticError('first d rows not independent; operator formula not qualified')
    # Rows above represent normalized derivatives (Taylor coefficients).
    # Convert to ordinary derivatives before solving the scalar relation.
    W=np.array([[(x*factorial(n))%mod for x in rows[n]] for n in range(d)],dtype=np.int64)
    v=np.array([(x*factorial(d))%mod for x in rows[d]],dtype=np.int64)
    lam=v@inv(W,mod)%mod
    assert np.array_equal(lam@W%mod,v)
    return {'operator':'D^d - sum lambda_j D^j; lambda=ell_d W^-1 over Q(z)',
            'specialized_monic_coefficients_low_to_high':[int(-x%mod) for x in lam]+[1],
            'primes':[p,q],'rank':len(rank.basis),'rank_increments':increments,'modulus':mod,'specialization':z,'jet_rows':rows}
def main():
    p=argparse.ArgumentParser();p.add_argument('--certificates',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    out=[]
    for c in json.loads(a.certificates.read_text())['certificates']:
        r=run(c);out.append(r);print(r['primes'],r['rank'],[i for i,x in enumerate(r['rank_increments']) if x],flush=True)
    a.json_out.write_text(json.dumps({'schema':'wst-kalmar-cyclic-specialization/v1','rows':out,'scope':'Full rank certifies nonzero determinant of W over Q(z); exact rational matrix-inverse operator representation, not expanded or minimal. Specialized coefficients are controls only.'},sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':main()
