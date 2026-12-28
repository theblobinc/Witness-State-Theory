"""Exact good reduction and Frobenius trace counts for Kalmár surfaces."""
import argparse,json,subprocess,hashlib
from pathlib import Path
import sympy as s
from kalmar_conductor_surface_family import table
x,y=s.symbols('x y')
def smooth(T,p):
    charts=[]
    for a,b in [(0,0),(1,0),(0,1),(1,1)]:
        F=sum((T[i][j]%p)*x**(4-i if a else i)*y**(4-j if b else j) for i in range(5) for j in range(5))
        G=s.groebner([F,s.diff(F,x),s.diff(F,y)],x,y,modulus=p)
        assert list(G)==[1],(a,b,p)
        charts.append([a,b])
    return charts
def modulus(p,n):
    if n==1:return [0]
    import itertools
    for c in itertools.product(range(p),repeat=n):
        if c[0] and s.Poly(x**n+sum(v*x**i for i,v in enumerate(c)),x,modulus=p).is_irreducible:return list(c)
    raise RuntimeError('no irreducible modulus')
def one(exe,T,p,n):
    f=modulus(p,n);assert s.Poly(x**n+sum(v*x**i for i,v in enumerate(f)),x,modulus=p).is_irreducible
    text=f'{p} {n}\n'+' '.join(map(str,f))+'\n'+'\n'.join(' '.join(str(v%p) for v in r) for r in T)+'\n'
    q,g,z,pos,neg,t,count=map(int,subprocess.check_output([str(exe)],input=text,text=True).split())
    assert q==p**n and pos+neg+z==(q+1)**2 and t==pos-neg and count==(q+1)**2+t
    if n==1:
        squares={v*v%p for v in range(1,p)};check=0
        for a in range(p+1):
            for b in range(p+1):
                val=sum(T[i][j]*(int(i==4) if a==p else a**i)*(int(j==4) if b==p else b**j) for i in range(5) for j in range(5))%p
                check+=(0 if val==0 else 1 if val in squares else -1)
        assert check==t
    return {'extension_degree':n,'field_order':q,'irreducible_modulus_low_to_high':f+[1],'generator_encoding':g,'branch_zero_count':z,'square_count':pos,'nonsquare_count':neg,'anti_invariant_trace':t,'surface_point_count':count}
def main():
    a=argparse.ArgumentParser();a.add_argument('--exe',type=Path,required=True);a.add_argument('--pairs',required=True,help='p,q,prime,max_extension;...');a.add_argument('--json-out',type=Path,required=True);a=a.parse_args();rows=[]
    for spec in a.pairs.split(';'):
        P,Q,p,N=map(int,spec.split(','));T=table(P,Q);assert s.isprime(p)
        row={'primes':[P,Q],'good_reduction_prime':p,'smooth_charts':smooth(T,p),'counts':[]}
        for n in range(1,N+1):
            r=one(a.exe,T,p,n);row['counts'].append(r);print(P,Q,p,n,r['anti_invariant_trace'],flush=True)
        rows.append(row)
    a.json_out.write_text(json.dumps({'schema':'wst-kalmar-frobenius-traces/v1','rows':rows,'scope':'Exact point counts and smooth reduction checks, anti-invariant cohomology traces. Does not by itself establish Picard rank.'},sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':main()
