"""Independent weighted-Kalmár K3 smoothness replay and toric period jet.

The normalized deformation branch is x^2 y^2 - t F(x,y)/M on its
affine chart, where M=F(1,1). The torus cycle at t=0 yields the
normalized holomorphic period CT[(1-t P/M)^(-1/2)], P=F/(x²y²).
No correspondence to a Fermat class is asserted.
"""
from functools import lru_cache
from math import gcd,isqrt,comb
from fractions import Fraction as F
from collections import Counter
from pathlib import Path
import argparse,hashlib,json
import sympy as sp

@lru_cache(None)
def phi(n):
    return sum(gcd(a,n)==1 for a in range(1,n+1))

@lru_cache(None)
def K(n):
    if n==1:return 1
    ds={d for d in range(1,isqrt(n)+1) if n%d==0}
    ds|={n//d for d in ds}
    return sum(phi(d)*K(n//d) for d in ds if d>1)

def table():
    return [[K(2**i*3**j) for j in range(5)] for i in range(5)]

def replay(report, tab):
    s,t=sp.symbols('s t')
    actual=report['coefficient_table_rows_i_columns_j']
    assert actual==tab
    count=0
    for r,(ix,iy) in zip(report['smoothness_certificate']['charts'],[(0,0),(1,0),(0,1),(1,1)],strict=True):
        G=sum(tab[i][j]*s**(4-i if ix else i)*t**(4-j if iy else j) for i in range(5) for j in range(5))
        def pol(key):
            return sp.Poly(sum(sp.Rational(c)*s**i for i,c in enumerate(r[key])),s,domain=sp.QQ)
        Rt=pol('resultant_G_Gt_coefficients_low_to_high')
        Rs=pol('resultant_G_Gs_coefficients_low_to_high')
        assert Rt==sp.Poly(sp.resultant(G,sp.diff(G,t),t),s,domain=sp.QQ)
        assert Rs==sp.Poly(sp.resultant(G,sp.diff(G,s),t),s,domain=sp.QQ)
        def bez(k):
            return sp.Poly(sum(sp.Rational(n,d)*s**int(i) for i,n,d in r[k]),s,domain=sp.QQ)
        assert bez('bezout_A_low_to_high')*Rt+bez('bezout_B_low_to_high')*Rs==sp.Poly(1,s,domain=sp.QQ)
        count+=1
    assert count==4
    return count

def direct_smoothness(tab):
    s,t=sp.symbols('s t')
    for ix,iy in [(0,0),(1,0),(0,1),(1,1)]:
        G=sum(tab[i][j]*s**(4-i if ix else i)*t**(4-j if iy else j) for i in range(5) for j in range(5))
        Rt=sp.Poly(sp.resultant(G,sp.diff(G,t),t),s,domain=sp.QQ)
        Rs=sp.Poly(sp.resultant(G,sp.diff(G,s),t),s,domain=sp.QQ)
        A,B,H=sp.gcdex(Rt,Rs)
        assert H==sp.Poly(1,s,domain=sp.QQ) and A*Rt+B*Rs==H
    return 4

def gkz_system():
    # Q=Σ z_ab x^a y^b. The exponent columns are (1,a,b).
    # All box identities below hold on Q^-1/2 before taking CT.
    from itertools import combinations_with_replacement
    exponents=[(a,b) for a in range(-2,3) for b in range(-2,3)]
    groups={}
    boxes=[]
    for i,j in combinations_with_replacement(range(len(exponents)),2):
        w=tuple(x+y for x,y in zip(exponents[i],exponents[j]))
        if w in groups:boxes.append([list(groups[w]),[i,j]])
        else:groups[w]=(i,j)
    assert all(tuple(sum(exponents[i][k] for i in ls) for k in range(2))==
               tuple(sum(exponents[i][k] for i in rs) for k in range(2)) for ls,rs in boxes)
    return {'exponent_columns':[[1,*v] for v in exponents],
            'quadratic_box_equations':boxes,
            'box_meaning':'d_zi d_zj I = d_zk d_zl I; exact before taking constant term',
            'euler_rhs':['-1/2','0','0'],
            'euler_meaning':'sum z_i d_zi I = -I/2; sum a_i z_i d_zi I = sum b_i z_i d_zi I = 0',
            'pencil_restriction':'z_ab(t)=delta_(a,b),(0,0)-t*c_(a+2,b+2)/M',
            'scope':'exact multivariate differential equations; scalar Picard-Fuchs elimination pending'}

def period_jet(tab,nmax):
    P={(i-2,j-2):tab[i][j] for i in range(5) for j in range(5)}
    M=sum(P.values());v={(0,0):1};out=[]
    for n in range(nmax+1):
        ct=v.get((0,0),0)
        # Exact nonnegative CT and rigorous uniform tail bound.
        a=F(comb(2*n,n)*ct,4**n*M**n)
        assert 0<=a<=1
        assert sum(v.values())==M**n
        out.append({'n':n,'constant_term':str(ct),'normalized_period_coefficient':str(a)})
        if n==nmax:break
        w=Counter()
        for (i,j),c in v.items():
            for (x,y),d in P.items():w[i+x,j+y]+=c*d
        v=w
    assert out[0]['normalized_period_coefficient']=='1'
    assert int(out[1]['constant_term'])==tab[2][2]
    assert int(out[2]['constant_term'])==sum(P[k]*P[-k[0],-k[1]] for k in P)
    return M,out

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--bundle-report',type=Path)
    p.add_argument('--terms',type=int,default=24)
    p.add_argument('--json-out',type=Path,required=True)
    a=p.parse_args();raw=a.bundle_report.read_bytes() if a.bundle_report else None
    T=table();checks=replay(json.loads(raw),T) if raw else direct_smoothness(T);M,jet=period_jet(T,a.terms)
    receipt={'schema':'wst-hodge-kalmar-k3-toric-period/v1','source_report_sha256':hashlib.sha256(raw).hexdigest() if raw else None,
             'coefficient_table':T,'exact_resultant_bezout_replay_charts':checks,
             'surface':'smooth double cover of P1 x P1 branched in (4,4), hence K3 by double cover formula',
             'normalized_family':'w²=x²y²-t F(x,y)/M, M=F(1,1)',
             'M':M,'jet':jet,'differential_system':gkz_system(),'convergence':'for |t|<1 uniform torus convergence; tail <= |t|^(N+1)/(1-|t|)',
             'scope':'exact K3 and local toric period; no Fermat correspondence, no Picard-Fuchs match, no algebraicity of period values'}
    a.json_out.write_text(json.dumps(receipt,sort_keys=True,separators=(',',':'))+'\n')
    print('exact Bezout charts:',checks,'M:',M,'Taylor coefficients:',len(jet))
if __name__=='__main__':main()
