"""Exact signed-profile quotient and conductor audit (not a geometric proof).

The rows of A are centered Shioda equations on complementary residue pairs.
H=ker(A) over Q; S is the span of signed profiles of Hodge four-words.
Equal pair weight profiles give every Hodge four-word as a pair difference.
Grouping by the half-unit weights works because complementary weights sum to
2m for pairs; all nonzero residues are valid. Differences to one member per
group generate the full surface span. Integer membership is NOT inferred.

For f|m, averaging over units congruent to 1 modulo f induces the projector
onto the invariant subspace on H/S. Its rank is cumulative in the conductor
divisibility poset. Mobius inversion gives the exact conductor dimensions.
The seed images are Galois orbit spans, not actual geometric eigenspaces.

Run: python3 src/fermat_odd_profile_conductor_audit.py
Requires SymPy. All arithmetic is exact. Inputs from extended-chain-frontier.
"""
from math import gcd,lcm
from collections import defaultdict
from pathlib import Path
import json
from sympy import Matrix,divisors,mobius,ZZ
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.matrices import DomainMatrix

def rank(vs):
    return DomainMatrix.from_Matrix(Matrix(vs)).to_field().rank() if vs else 0

def signed(m,word):
    v=[0]*((m-1)//2)
    for a in word:
        assert 0<a<m
        if 2*a<m:v[a-1]+=1
        elif 2*a>m:v[m-a-1]-=1
    return tuple(v)

def act(m,u,v):
    z=[0]*len(v)
    for i,c in enumerate(v,1):
        a=u*i%m
        if 2*a<m:z[a-1]+=c
        elif 2*a>m:z[m-a-1]-=c
    return tuple(z)

def invariant(m,U,f,vs):
    G=[u for u in U if u%f==1%f]
    return [tuple(map(sum,zip(*(act(m,u,v) for u in G)))) for v in vs]

def conductor(m,U,S,vs):
    sr=rank(S);D=divisors(m)
    b={f:rank(S+invariant(m,U,f,vs))-sr for f in D}
    c={f:int(sum(mobius(f//e)*b[e] for e in divisors(f))) for f in D}
    assert sum(c.values())==b[m] and all(x>=0 for x in c.values())
    return {str(f):v for f,v in c.items() if v}

def audit(m,words):
    n=(m-1)//2;U=[u for u in range(1,m) if gcd(u,m)==1]
    half=[u for u in U if 2*u<m]
    A=Matrix([[2*(u*a%m)-m for a in range(1,n+1)] for u in half])
    K=[tuple(int(x*lcm(*(int(c.q) for c in v))) for x in v) for v in A.nullspace()]
    R={};S=set()
    for a in range(1,m):
        for b in range(a,m):
            key=tuple((u*a%m)+(u*b%m) for u in half)
            if key not in R:R[key]=(a,b)
            else:
                c,d=R[key];q=(a,b,m-c,m-d)
                assert all(sum(u*x%m for x in q)==2*m for u in U)
                v=signed(m,q)
                if any(v):S.add(v)
    S=sorted(S);sr=rank(S)
    assert all(A*Matrix(v)==Matrix.zeros(len(half),1) for v in S)
    all_orbits=set();out=[]
    for w in words:
        assert len(w)==6 and all(sum(u*x%m for x in w)==3*m for u in U)
        v=signed(m,w);O=sorted(set(act(m,u,v) for u in U));all_orbits.update(O)
        c=conductor(m,U,S,O)
        # Identify 1-dimensional quadratic components by literal quotient tests.
        signs={}
        for f,d in [(int(f),d) for f,d in c.items()]:
            if d!=1:continue
            # Isolate the primitive conductor block by Mobius-projector weights.
            p=[0]*n
            for e in divisors(f):
                G=[u for u in U if u%e==1%e]
                weight=int(mobius(f//e))*(len(U)//len(G))
                for u in G:
                    p=[x+weight*y for x,y in zip(p,act(m,u,v))]
            assert rank(S+[tuple(p)])==sr+1
            ss={}
            for u in U:
                z=act(m,u,p)
                if rank(S+[tuple(x-y for x,y in zip(z,p))])==sr:s=1
                elif rank(S+[tuple(x+y for x,y in zip(z,p))])==sr:s=-1
                else:raise AssertionError('non-quadratic one-dimensional rational action')
                assert ss.get(u%f,s)==s
                ss[u%f]=s
            signs[str(f)]=ss
        out.append(dict(word=w,orbit_rank=rank(S+O)-sr,conductors=c,quadratic_signs=signs))
    all_orbits=sorted(all_orbits)
    def smith(vs):
        d=smith_normal_form(Matrix(vs),domain=ZZ)
        return [abs(int(d[i,i])) for i in range(min(d.shape)) if d[i,i]]
    integral=dict(surface_smith=smith(S),seed_union_smith=smith(S+all_orbits))
    if m==114:
        def chi3(a): return 1 if a%3==1 else -1 if a%3==2 else 0
        F=[({57:1,114:2}.get(m//gcd(m,a),0))*chi3(a//gcd(m,a)) for a in range(1,n+1)]
        dot=lambda v:sum(x*y for x,y in zip(F,v))
        assert all(dot(v)==0 for v in S)
        vals=[dot(signed(m,w)) for w in words]
        assert all(v==9 for v in vals)
        assert all(smith(S+[signed(m,w)])==[1]*len(K) for w in words)
        integral.update(functional=F,seed_values=vals,primitive_quotient_denominator=9)
    return dict(integral=integral,degree=m,columns=n,hodge_rank=A.rank(),kernel_dim=len(K),
                surface_rank=sr,quotient_dim=len(K)-sr,quotient_conductors=conductor(m,U,S,K),
                seed_union_rank=rank(S+all_orbits)-sr,seed_union_conductors=conductor(m,U,S,all_orbits),seeds=out)

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--frontier',type=Path,default=Path('witnesses/extended-chain-frontier.json'))
    p.add_argument('--json-out',type=Path)
    a=p.parse_args();by=defaultdict(list)
    for r in json.loads(a.frontier.read_text()):by[r['degree']].append(tuple(r['representative']))
    out=[audit(m,ws) for m,ws in sorted(by.items())]
    data=json.dumps(out,indent=2,sort_keys=True)+'\n'
    if a.json_out:a.json_out.write_text(data)
    else:print(data,end='')
