"""Exclude degree-one splitting graphs over number fields of degree <= 2.

Projective reduction of coefficient pairs includes degenerate maps. If a
cleared binary octic is a square up to scalar over the algebraic closure
in characteristic zero, its reduction is zero or square up to scalar:
the projective square locus is closed (image of projective binary quartics)
and the pullback form coefficients are integral homogeneous polynomials.
A degree <=2 number field has residue degree <=2 at every prime above p.
No statement about all number fields or higher-degree maps is made.

Run from lab root with the existing source directory on the Python path.
"""
import argparse,json,subprocess
from pathlib import Path
import sympy as s
from kalmar_conductor_surface_family import table
from kalmar_graph_square_sieve import good_prime
from kalmar_frobenius_count import modulus,smooth

def run_one(exe,T,p,n):
    f=modulus(p,n)
    x=s.Symbol('x')
    assert s.Poly(x**n+sum(v*x**i for i,v in enumerate(f)),x,modulus=p).is_irreducible
    text=f'{p} {n}\n'+' '.join(map(str,f))+'\n'+'\n'.join(' '.join(str(v%p) for v in r) for r in T)+'\n'
    r=subprocess.run([str(exe)],input=text,text=True,capture_output=True,check=True)
    q,count,filtered,survivors,zero=map(int,r.stdout.split())
    assert q==p**n and count==q**3+q**2+q+1
    vectors=[list(map(int,x.split())) for x in r.stderr.splitlines()]
    assert len(vectors)==survivors and all(len(v)==4 and all(0<=a<q for a in v) and next(a for a in v if a)==1 for v in vectors)
    return dict(extension_degree=n,field_order=q,modulus_low_to_high=f+[1],projective_pairs=count,filter_survivors=filtered,square_or_zero_survivors=survivors,identically_zero=zero,vectors=vectors)

def main():
    a=argparse.ArgumentParser();a.add_argument('--exe',type=Path,required=True);a.add_argument('--prime-exe',type=Path,required=True);a.add_argument('--discriminants',type=Path,required=True);a.add_argument('--json-out',type=Path,required=True);a.add_argument('--pairs',default='2,3;2,5;2,7;2,11;2,19;3,7;3,19;5,7;5,11');a=a.parse_args()
    selected={tuple(map(int,p.split(','))) for p in a.pairs.split(';')};rows=[]
    # Positive control: a square branch form is a square on every coefficient pair.
    C=[[0]*5 for _ in range(5)]
    C[0][0]=1;C[2][2]=2;C[4][4]=1
    for n in [1,2]:
        c=run_one(a.exe,C,3,n)
        assert c['projective_pairs']==c['square_or_zero_survivors']
    for row in json.loads(a.discriminants.read_text())['rows']:
        P,Q=row['primes']
        if (P,Q) not in selected:continue
        T=table(P,Q);p=next(p for p in s.primerange(3,21) if good_prime(row,p));charts=smooth(T,p)
        checks=[run_one(a.exe,T,p,n) for n in (1,2)]
        from kalmar_graph_square_sieve import run_one as prime_run
        old=prime_run(a.prime_exe,T,p,1)
        assert old['projective_pairs']==checks[0]['projective_pairs'] and old['character_filter_survivors']==checks[0]['filter_survivors'] and old['exact_square_up_to_scalar_survivors']==checks[0]['square_or_zero_survivors']
        result=dict(primes=[P,Q],good_prime=p,smooth_charts=charts,checks=checks,excluded=all(not c['square_or_zero_survivors'] for c in checks))
        rows.append(result);print(P,Q,p,[(c['projective_pairs'],c['square_or_zero_survivors']) for c in checks],result['excluded'],flush=True)
    assert len(rows)==len(selected)
    a.json_out.write_text(json.dumps(dict(schema='wst-kalmar-quadratic-degree-one-graph-sieve/v1',rows=rows,scope=__doc__),indent=2,sort_keys=True)+'\n')
if __name__=='__main__':main()
