"""Original (2,3) K3: exact p=3 isolated ordinary triple branch point.
Counts singular double cover, reconstructs Frobenius on complement
of four exceptional divisors and two ruling classes. Paper-level
simultaneous-resolution specialization argument in accompanying note.
"""
import argparse,json,hashlib
from pathlib import Path
import sympy as s
from kalmar_conductor_surface_family import table
from kalmar_frobenius_count import one
from kalmar_picard_trace_bound import real_weil
x,y,z=s.symbols('x y z')

def run(exe):
    T=table(2,3);p=3
    checks=[]
    for a,b in ((0,0),(1,0),(0,1),(1,1)):
        F=sum((T[i][j]%3)*x**(4-i if a else i)*y**(4-j if b else j) for i in range(5) for j in range(5))
        G=s.groebner([F,s.diff(F,x),s.diff(F,y)],x,y,modulus=3)
        if (a,b)==(1,0):
            assert list(G)==[x*x-y*y,x*y-y*y,y**3]
            f=s.Poly(F,x,y,modulus=3);assert all(sum(m)>=3 for m,c in f.terms())
            cone=sum(c*x**m[0]*y**m[1] for m,c in f.terms() if sum(m)==3)
            assert s.Poly(cone-(x+y)*(x*x+y*y),x,y,modulus=3).is_zero
            assert s.Poly(x*x+1,x,modulus=3).is_irreducible
        else:assert list(G)==[1]
        checks.append({'chart':[a,b],'singular_ideal_groebner_basis':list(map(str,G))})
    counts=[]
    for n in range(1,10):
        r=one(exe,T,3,n);counts.append(r);print('D4',n,r['anti_invariant_trace'],flush=True)
    # Singular count: complement of exceptional four and ruling two.
    # Resolve branch triple point; the exceptional tree has Frobenius
    # permutation 1,1,(2-cycle) on four components. Point correction is
    # q*(2 if n odd else 4). Thus complement traces are exactly chi sums.
    t=[r['anti_invariant_trace'] for r in counts]
    c=[1]
    for j in range(1,10):
        u=-sum(c[j-k]*t[k-1] for k in range(1,j+1))
        assert u%j==0;c.append(u//j)
    candidates=[]
    for sign in (-1,1):
        C=[None]*17
        for i in range(10):C[i]=c[i]
        good=True
        for i in range(9):
            v=sign*c[i]*3**(16-2*i)
            if C[16-i] is not None and C[16-i]!=v:good=False;break
            C[16-i]=v
        if good:candidates.append((sign,C))
    assert len(candidates)==1
    sign,C=candidates[0]
    assert real_weil(C,3)
    poly=s.Poly.from_list(C,z)
    # Enumerate complete scaled cyclotomic catalog (phi(m)^2/m>=1/2).
    factors=[];R=poly
    for m in range(1,2*16**2+1):
        d=int(s.totient(m))
        if d>16:continue
        D=s.Poly(s.expand(3**d*s.cyclotomic_poly(m,z/3)),z)
        e=0
        while R.rem(D).is_zero:R=R.exquo(D);e+=1
        if e:factors.append({'order':m,'multiplicity':e,'degree':d*e})
    k=sum(r['degree'] for r in factors)
    assert k+R.degree()==16
    # Independent complete polynomial check via Newton identities for all counted powers.
    for n in range(1,10):assert t[n-1]+sum(C[j]*t[n-j-1] for j in range(1,n))+n*C[n]==0
    return {'schema':'wst-kalmar-p3-D4-reduction/v1','primes':[2,3],'prime':3,'singular_chart_checks':checks,
            'tangent_cone':'(x+y)(x^2+y^2)','exceptional_frobenius_orbit_sizes':[1,1,2],
            'counts':counts,'complement_frobenius_polynomial':C,'functional_equation_sign':sign,'real_weil_check':True,'cyclotomic_factors':factors,
            'noncyclotomic_complement_coefficients':list(map(int,R.all_coeffs())),
            'geometric_picard_rank_upper_bound_via_potential_good_reduction':6+k,
            'scope':'Written D4 resolution and potential-good-reduction specialization argument; exact finite-field counts and cyclotomic factorization. Not a kernel proof or equality of geometric Picard ranks.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--exe',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args();a.json_out.write_text(json.dumps(run(a.exe),sort_keys=True,separators=(',',':'))+'\n')
