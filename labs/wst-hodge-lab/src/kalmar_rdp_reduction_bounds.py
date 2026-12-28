"""Exact small-prime branch RDP checks and Picard upper bounds.
Known singular points are verified exhaustively in all four affine charts;
only ordinary double and triple branch points are admitted.
The paper-level RDP-resolution and specialization argument is external.
"""
import argparse,json,hashlib
from pathlib import Path
import sympy as s
from kalmar_conductor_surface_family import table
from kalmar_frobenius_count import one
import kalmar_picard_trace_bound as bounds
x,y,z=s.symbols('x y z')
# P,Q, reduction prime, max extension, global branch singular points (None=infinity)
SPECS=[
 (2,3,5,7,[(0,None)]),
 (2,5,3,7,[(None,0),(0,None)]),
 (2,11,3,7,[(None,0),(0,None)]),
 (5,11,3,7,[(None,0),(0,None)]),
 (3,7,5,6,[(None,0)]),
 (3,19,5,7,[(None,0)]),
 (2,19,5,6,[(None,None)]),
 (5,11,7,5,[(0,None)]),
 (2,11,7,5,[(0,None),(2,-1)]),
]

def coord(v,reverse,p):
    if not reverse:return v if v is None else v%p
    if v is None:return 0
    v%=p
    return pow(v,-1,p) if v else None

def verify(T,p,pts):
    checks=[];geometry=[]
    for rx,ry in ((0,0),(1,0),(0,1),(1,1)):
        F=sum((T[i][j]%p)*x**(4-i if rx else i)*y**(4-j if ry else j) for i in range(5) for j in range(5))
        G=s.groebner([F,s.diff(F,x),s.diff(F,y)],x,y,modulus=p)
        chart=[(coord(u,rx,p),coord(v,ry,p)) for u,v in pts]
        chart=[(u,v) for u,v in chart if u is not None and v is not None]
        if not chart:assert list(G)==[1];powers=[]
        else:
            powers=[];cs=[sorted(set(v[i] for v in chart)) for i in (0,1)]
            for X,C in zip((x,y),cs):
                poly=s.prod(X-u for u in C)
                power=next((n for n in range(1,10) if G.reduce(s.expand(poly**n))[1]==0),None)
                assert power is not None
                powers.append(power)
            found={(u,v) for u in cs[0] for v in cs[1] if all(int(g.subs({x:u,y:v}))%p==0 for g in G)}
            assert found==set(chart)
        checks.append({'chart':[rx,ry],'groebner_basis':list(map(str,G)),'known_points':chart,'radical_membership_exponents':powers})
    for u,v in pts:
        rx,ry=int(u is None),int(v is None)
        i0,j0=coord(u,rx,p),coord(v,ry,p)
        F=s.Poly(sum((T[i][j]%p)*(x+i0)**(4-i if rx else i)*(y+j0)**(4-j if ry else j) for i in range(5) for j in range(5)),x,y,modulus=p)
        m=min(sum(k) for k,c in F.terms());assert m in (2,3)
        cone=sum(c*x**i*y**j for (i,j),c in F.terms() if i+j==m)
        h=s.Poly(cone.subs(y,1),x,modulus=p);assert h.degree()==m and s.gcd(h,h.diff()).degree()==0
        _,fac=h.factor_list();assert all(e==1 for f,e in fac)
        degrees=sorted(f.degree() for f,e in fac)
        orbits=[1] if m==2 else [1]+degrees
        geometry.append({'point':[u,v],'multiplicity':m,'tangent_cone':str(cone),'tangent_factor_degrees':degrees,'type':'A1' if m==2 else 'D4','exceptional_frobenius_orbit_sizes':orbits})
    return checks,geometry

def run(exe,cache=None):
    rows=[];seen={}
    for P,Q,p,N,pts in SPECS:
        T=table(P,Q);checks,geo=verify(T,p,pts)
        key=(p,tuple(tuple(v%p for v in r) for r in T))
        if key in seen and len(seen[key])>=N:
            counts=seen[key][:N]
        elif cache:
            # Optional use of an earlier point-count run; the default reruns.
            path=cache/f'kalmar-rdp-{P}-{Q}-p{p}.json'
            counts=json.loads(path.read_text())
            assert len(counts)==N
        else:
            counts=[one(exe,T,p,n) for n in range(1,N+1)]
        for n,r in enumerate(counts,1):
            q=p**n
            assert r['extension_degree']==n and r['field_order']==q
            assert r['square_count']+r['nonsquare_count']+r['branch_zero_count']==(q+1)**2
            assert r['square_count']-r['nonsquare_count']==r['anti_invariant_trace']
            assert r['surface_point_count']==(q+1)**2+r['anti_invariant_trace']
        seen[key]=counts
        exc=sum(sum(r['exceptional_frobenius_orbit_sizes']) for r in geo)
        dim=20-exc;old=bounds.DIM;bounds.DIM=dim
        try:r=bounds.run({'primes':[P,Q],'good_reduction_prime':p,'counts':counts})
        finally:bounds.DIM=old
        k=r.pop('max_possible_anti_invariant_cyclotomic_degree')
        assert r.pop('geometric_picard_rank_upper_bound')==2+k
        r.pop('scope')
        row={'primes':[P,Q],'prime':p,'chart_checks':checks,'singularities':geo,'exceptional_rank':exc,
             'complement_dimension':dim,'counts':counts,'trace_sieve':r,'max_complement_cyclotomic_degree':k,
             'geometric_picard_rank_upper_bound':2+exc+k}
        # Reconstruct full reciprocal polynomial when enough moments available
        # and the sign is uniquely determined, independently of sieve.
        t=[c['anti_invariant_trace'] for c in counts];c=[1]
        for j in range(1,min(N,dim)+1):
            u=-sum(c[j-l]*t[l-1] for l in range(1,j+1));assert u%j==0;c.append(u//j)
        polynomials=[]
        if N>=dim//2:
            for sign in (-1,1):
                C=[None]*(dim+1)
                for i,v in enumerate(c):C[i]=v
                good=True
                for i in range(dim//2+1):
                    val=sign*c[i]*p**(dim-2*i)
                    if C[dim-i] is not None and C[dim-i]!=val:good=False;break
                    C[dim-i]=val
                if good and None not in C:polynomials.append((sign,C))
        if len(polynomials)==1:
            sign,C=polynomials[0];f=s.Poly.from_list(C,z)
            for n in range(1,N+1):
                assert t[n-1]+sum(C[j]*t[n-j-1] for j in range(1,n))+n*C[n]==0
            if sign==1 and dim%2==0:assert bounds.real_weil(C,p)
            factors=[]
            for m in range(1,2*dim*dim+1):
                d=int(s.totient(m))
                if d>dim:continue
                D=s.Poly(s.expand(p**d*s.cyclotomic_poly(m,z/p)),z)
                e=0
                while f.rem(D).is_zero:f=f.exquo(D);e+=1
                if e:factors.append({'order':m,'multiplicity':e,'degree':d*e})
            exact_k=sum(v['degree'] for v in factors)
            assert exact_k<=k
            row.update({'full_complement_polynomial':C,'reciprocity_sign':sign,'exact_cyclotomic_factors':factors,
                        'geometric_picard_rank_upper_bound':2+exc+exact_k})
        print('RDP',P,Q,p,exc,row['geometric_picard_rank_upper_bound'],flush=True);rows.append(row)
    return {'schema':'wst-kalmar-rdp-reduction-bounds/v1','rows':rows,
            'scope':'Exact branch checks and trace necessary-condition bounds, transported via Artin simultaneous resolution of RDP models. No Picard rank equality, Tate theorem, or formal kernel verification claimed.'}
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--exe',type=Path,required=True);a.add_argument('--cached-counts-dir',type=Path);a.add_argument('--json-out',type=Path,required=True);args=a.parse_args()
    args.json_out.write_text(json.dumps(run(args.exe,args.cached_counts_dir),sort_keys=True,separators=(',',':'))+'\n')
