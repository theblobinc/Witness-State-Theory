"""Rigorous upper bound for geometric Picard number from partial Frobenius traces.

No Tate conjecture required: divisor classes inject into H^2 and their
Frobenius eigenvalues are p times roots of unity. Enumerate every possible
cyclotomic part, and reject by exact necessary Weil/moment conditions.
"""
import argparse,json,hashlib,math
from pathlib import Path
from fractions import Fraction
from functools import lru_cache
import sympy as s
X=s.symbols('X')
DIM=20
def catalog(N):
    out=[]
    # phi(m)^2/m >= 1/2, from the prime power product, hence m<=800.
    for m in range(1,2*DIM*DIM+1):
        d=int(s.totient(m))
        if d>DIM:continue
        c=[sum(int(v*s.mobius(m//v)) for v in s.divisors(math.gcd(m,k))) for k in range(1,N+1)]
        out.append((m,d,c))
    return out

def candidates(C,k,N):
    # enumerate multiplicity vectors with exact total degree k
    def rec(i,left,ts,vals):
        if left==0:
            yield tuple(ts),tuple(vals);return
        if i==len(C):return
        for j in range(i,len(C)):
            m,d,c=C[j]
            if d<=left:
                yield from rec(j,left-d,[t+v for t,v in zip(ts,c)],vals+[m])
    return rec(0,k,[0]*N,[])

def moment_psd(t,p,m):
    N=len(t);mom=[m*p**N]+[a*p**(N-k) for k,a in enumerate(t,1)]
    A=[[mom[abs(i-j)] for j in range(N+1)] for i in range(N+1)]
    rank=0
    while A:
        d=A[0][0]
        if d<0:return False
        if not d:
            if any(A[0]):return False
            A=[v[1:] for v in A[1:]];continue
        rank+=1
        if rank>m:return False
        B=[[d*A[i][j]-A[i][0]*A[0][j] for j in range(1,len(A))] for i in range(1,len(A))]
        g=math.gcd(*(v for row in B for v in row)) if B else 1
        A=[[v//max(g,1) for v in row] for row in B]
    return True

def newton(t,m,p):
    N=len(t);c=[1]
    for j in range(1,min(m,N)+1):
        S=-sum(c[j-k]*t[k-1] for k in range(1,j+1))
        if S%j:return False,None
        c.append(S//j)
        if abs(c[-1])>math.comb(m,j)*p**j:return False,None
    if m==0:return (not any(t)),[1]
    # Non-cyclotomic remaining eigenvalues cannot be real: real Weil
    # eigenvalues +/-p would be included in the full cyclotomic part.
    # Conjugate pairs force determinant p^m and scaled reciprocity.
    for j in range(len(c)):
        if j<=m//2 and m-j<len(c) and c[m-j]!=p**(m-2*j)*c[j]:return False,None
    if m>2*N:return True,None
    coeff=[None]*(m+1)
    for j,v in enumerate(c):coeff[j]=v
    for j in range(m//2+1):
        assert coeff[j] is not None
        v=coeff[j]*p**(m-2*j)
        if coeff[m-j] is not None and coeff[m-j]!=v:return False,None
        coeff[m-j]=v
    for k in range(1,N+1):
        val=sum(coeff[j]*t[k-j-1] for j in range(1,min(k-1,m)+1))
        val+=k*coeff[k] if k<=m else 0
        if val+t[k-1]!=0:return False,None
    return True,coeff

def real_weil(coeff,p):
    h=(len(coeff)-1)//2
    # T^(-h)Q(T) = c_h + sum_{k=1}^h c_{h-k}(T^k+p^(2k)/T^k)
    C=[s.Integer(2),X]
    for k in range(2,h+1):C.append(s.expand(X*C[-1]-p*p*C[-2]))
    R=s.Poly(coeff[h]+sum(coeff[h-k]*C[k] for k in range(1,h+1)),X)
    assert R.degree()==h
    # Count multiplicities exactly by squarefree factors and Sturm counts.
    return all(f.count_roots(-2*p,2*p)==f.degree() for f,e in R.sqf_list()[1])

def run(row):
    p=row['good_reduction_prime'];T=[r['anti_invariant_trace'] for r in row['counts']];N=len(T);C=catalog(N)
    results=[]
    for k in range(DIM,-1,-2):
        m=DIM-k;seen=set();stats={'cyclotomic_degree':k,'candidate_products':0,'distinct_moment_vectors':0,'rejected_trace_bounds':0,'rejected_moment_psd':0,'rejected_newton':0,'rejected_real_weil':0,'not_excluded':0}
        survivor=None
        for c,ms in candidates(C,k,N):
            stats['candidate_products']+=1
            if c in seen:continue
            seen.add(c);stats['distinct_moment_vectors']+=1
            t=[a-p**i*b for i,(a,b) in enumerate(zip(T,c),1)]
            if any(abs(v)>m*p**i for i,v in enumerate(t,1)):stats['rejected_trace_bounds']+=1;continue
            if not moment_psd(t,p,m):stats['rejected_moment_psd']+=1;continue
            ok,coeff=newton(t,m,p)
            if not ok:stats['rejected_newton']+=1;continue
            if coeff is not None and not real_weil(coeff,p):stats['rejected_real_weil']+=1;continue
            stats['not_excluded']+=1
            if survivor is None:survivor={'cyclotomic_orders':ms,'remaining_traces':t,'remaining_polynomial_coefficients':coeff}
        results.append(stats);print(row['primes'],p,k,stats['candidate_products'],stats['not_excluded'],flush=True)
        if survivor is not None:
            return {'primes':row['primes'],'prime':p,'extension_count':N,'anti_invariant_traces':T,'cyclotomic_catalog_orders':[m for m,d,c in C],
                    'max_possible_anti_invariant_cyclotomic_degree':k,'geometric_picard_rank_upper_bound':k+2,
                    'checks':results,'example_moment_candidate_not_excluded':survivor,
                    'scope':'Upper bound from necessary trace conditions only, not a claim that a surviving Frobenius polynomial occurs or that every cyclotomic eigenvalue is algebraic.'}
    raise AssertionError('all candidates excluded; inconsistent counts or arithmetic')
def main():
    a=argparse.ArgumentParser();a.add_argument('--traces',type=Path,required=True);a.add_argument('--json-out',type=Path,required=True);a=a.parse_args()
    data=json.loads(a.traces.read_text());out={'schema':'wst-kalmar-picard-trace-bound/v1','input_sha256':hashlib.sha256(a.traces.read_bytes()).hexdigest(),'rows':[run(r) for r in data['rows']]}
    a.json_out.write_text(json.dumps(out,sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':main()
