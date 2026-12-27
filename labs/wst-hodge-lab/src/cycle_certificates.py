"""Exact complete-intersection/residue certificates. Geometric comparison uses cited theorems."""
from itertools import permutations, product
from functools import lru_cache
from fractions import Fraction
from collections import Counter
from math import prod

# K=Q(mu,c), mu^4-mu^2+1=0, c^3=2. Integer coefficients, fixed 12-element basis.
Z=(0,)*12; ONE=(1,)+(0,)*11
def integer(n): return (n,)+(0,)*11
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def scale(a,n): return tuple(n*x for x in a)
@lru_cache(maxsize=4096)
def fm(a,b):
    out=[[0]*7 for _ in range(5)]
    for j,x in enumerate(a):
        if not x: continue
        for k,y in enumerate(b):
            if y: out[j//4+k//4][j%4+k%4]+=x*y
    for j in (4,3):
        for k in range(7): out[j-3][k]+=2*out[j][k]
    for j in range(3):
        for k in (6,5,4):
            out[j][k-2]+=out[j][k];out[j][k-4]-=out[j][k]
    return tuple(out[j][k] for j in range(3) for k in range(4))
def fp(a,n):
    v=ONE
    for _ in range(n): v=fm(v,a)
    return v
MU=(0,1)+(0,)*10; C=(0,)*4+(1,)+(0,)*7; I=fp(MU,3)
ZERO_EXP=(0,)*6
def const(a): return {ZERO_EXP:a} if a!=Z else {}
def x(i):
    e=list(ZERO_EXP);e[i]=1;return {tuple(e):ONE}
def pa(a,b):
    out=a.copy()
    for e,v in b.items():
        out[e]=add(out.get(e,Z),v)
        if out[e]==Z: del out[e]
    return out
def ps(a,v): return {e:w for e,c in a.items() if (w:=fm(c,v))!=Z}
def pm(a,b,cap=None):
    out={}
    for e,v in a.items():
        for f,w in b.items():
            g=tuple(i+j for i,j in zip(e,f))
            if cap is not None and max(g)>cap: continue
            out[g]=add(out.get(g,Z),fm(v,w))
            if out[g]==Z: del out[g]
    return out
def pp(a,n):
    out=const(ONE)
    for _ in range(n):out=pm(out,a)
    return out
def plus(*a):
    out={}
    for p in a:out=pa(out,p)
    return out
def neg(a):return ps(a,integer(-1))
def derivative(a,i):
    return {tuple(v-(j==i) for j,v in enumerate(e)):scale(c,e[i]) for e,c in a.items() if e[i]}
def quadratic(u,v,w):
    a=pp(u,2);b=ps(pm(v,w),C)
    return pa(a,neg(b)),plus(pp(a,2),pm(a,b),pp(b,2))
def linear(u,v):
    b=ps(v,MU)
    return pa(u,neg(b)),plus(*(pm(pp(u,5-j),pp(b,j)) for j in range(6)))
def factors(kind):
    a,b,c,d,e,f=map(x,range(6))
    if kind=="linear":return [linear(a,b),linear(c,d),linear(e,f)]
    q=quadratic(a,b,c); s=pa(pp(b,3),pp(c,3))
    if kind=="aoki-shioda":t=ps(pp(d,3),I); return [q,(pa(s,t),pa(s,neg(t))),linear(e,f)]
    if kind=="type3":
        t=ps(pa(pp(e,3),pp(f,3)),I);return [q,quadratic(d,e,f),(pa(s,t),pa(s,neg(t)))]
    raise ValueError(kind)
def determinant(polys):
    mat=[[derivative(p,i) for i in range(6)] for p in polys]
    @lru_cache(None)
    def rec(row,cols):
        if not cols:return const(ONE)
        out={}
        for j,col in enumerate(cols):
            if mat[row][col]:
                term=pm(mat[row][col],rec(row+1,cols[:j]+cols[j+1:]),4)
                out=pa(out,neg(term) if j%2 else term)
        return out
    return rec(0,tuple(range(6)))
def residue(kind):
    pairs=factors(kind)
    assert plus(*(pm(f,g) for f,g in pairs))==plus(*(pp(x(i),6) for i in range(6)))
    det=determinant([p for pair in pairs for p in pair])
    assert det and all(sum(e)==12 and max(e)<=4 for e in det)
    return det
def pair(a,b):
    # Primitive cycle pairing under the complete-intersection residue comparison formula.
    out=Z
    for e,v in a.items():out=add(out,fm(v,b.get(tuple(4-x for x in e),Z)))
    return tuple(Fraction(-x,6**7) for x in out)
def project_support():
    from characters import hodge,full_pair,pair as has_pair,orbit
    kinds=("linear","aoki-shioda","type3")
    polys={k:residue(k) for k in kinds}
    selfpair={k:pair(p,p) for k,p in polys.items()}
    assert selfpair["linear"]==(Fraction(125,6),)+(Fraction(0),)*11
    assert selfpair["aoki-shioda"]==(Fraction(60),)+(Fraction(0),)*11
    assert selfpair["type3"]==(Fraction(96),)+(Fraction(0),)*11
    supports={}
    for k,p in polys.items():
        d={}
        for perm in permutations(range(6)):
            for e,v in p.items():
                a=tuple(e[i]+1 for i in perm)
                if a not in d:d[a]=(perm,e,scale(v,(-1)**sum(perm[i]>perm[j] for i in range(6) for j in range(i+1,6))))
        supports[k]=d
    allh={a for a in product(range(1,6),repeat=6) if hodge(a,6)}
    assert set().union(*(set(d) for d in supports.values()))==allh
    bykind={}; selected={}
    for a in sorted(allh):
        k="linear" if full_pair(a,6) else "aoki-shioda" if has_pair(a,6) else "type3"
        perm,e,v=supports[k][a]
        selected[a]=(k,perm,e,v)
        bykind[k]=bykind.get(k,0)+1
    assert bykind=={"linear":1001,"aoki-shioda":720,"type3":30}
    # Fourier spectral projectors pick one eigencoordinate. Pairing is sparse anti-permutation.
    keys=sorted(selected); idx={a:i for i,a in enumerate(keys)}
    entries=[]; cert=[]; orbit_counts=Counter()
    for a in keys:
        k,p,e,v=selected[a]; b=tuple(6-x for x in a); w=selected[b][3]
        val=fm(v,w);assert val!=Z
        entries.append([idx[a],idx[b],list(scale(val,-1))])
        cert.append({"character":a,"family":k,"permutation":p,"seed_exponents":e,"coefficient":v})
        if k!="linear":orbit_counts[(orbit(a,6),k)]+=1
    assert len({e[1] for e in entries})==len(keys)
    # Verify the symmetric sparse matrix and give a rank proof by a row/column permutation.
    assert all(entries[j][1]==i and entries[j][2]==v for i,j,v in entries)
    # Rational Galois orbit projectors have rational group algebra coefficients. The use of
    # complex eigenvectors is a scalar-extension rank argument, not a rational integral basis.
    # Build actual rational block Gram certificates using one rational orbit projector
    # applied to a seed cycle, and a diagonal translate when the orbit has size two.
    blocks=[]; seen=set()
    for a in keys:
        if a in seen: continue
        b=tuple(6-x for x in a);seen.update((a,b))
        k,perm,e,v=selected[a]
        ebar=tuple(4-x for x in e)
        sign=(-1)**sum(perm[i]>perm[j] for i in range(6) for j in range(i+1,6))
        w=scale(polys[k][ebar],sign)
        q=scale(fm(v,w),-1)
        assert q!=Z and not any(q[1:])
        q=Fraction(q[0],6**7)
        if a==b:
            gram=[[q]]; det=q; g=None
        else:
            g=next(i for i,x in enumerate(a) if x!=3)
            trace=2 if a[g]==0 else 1 if a[g] in (1,5) else -1
            gram=[[2*q,trace*q],[trace*q,2*q]]
            det=q*q*(4-trace*trace)
        assert det
        blocks.append({"orbit":[a] if a==b else [a,b],"family":k,"permutation":perm,"coordinate_translate":g,
                       "projector":"Galois orbit trace idempotent in Q[G]","gram":[[str(x) for x in row] for row in gram],"determinant":str(det)})
    assert sum(len(b["orbit"]) for b in blocks)==1751
    return {"rational_blocks":{"count":len(blocks),"rank":sum(len(b["orbit"]) for b in blocks),"blocks":blocks,
                               "scope":"rational projected cycle basis, conditional on cited cycle-class comparison; not integral"},
        "field":{"basis":"c^j mu^i, j=0..2,i=0..3","relations":["mu^4=mu^2-1","c^3=2"]},
        "family_counts":bykind,"seed_support_sizes":{k:len(p) for k,p in polys.items()},
        "seed_self_intersections":{k:[str(v) for v in a] for k,a in selfpair.items()},
        "seed_F_factorizations_verified":True,"orbit_coverage":[{"orbit":list(a),"family":k,"count":n} for (a,k),n in sorted(orbit_counts.items())],
        "matrix":{"size":len(keys),"denominator":6**7,"entries":[*entries],"encoding":"row,column,12 integer coefficients; all unlisted entries zero"},
        "rank_certificate":{"rank":len(keys),"method":"complement permutation, nonzero entries in coefficient field","column_permutation":[v[1] for v in entries]},
        "projected_cycle_descriptors":cert,"geometric_dependency":"JHEP 06 (2024) 046 eqs 2.7, 2.14–2.19, 3.1–3.3; complete-intersection residue theorem; Shioda 1979 character decomposition",
        "scope":"exact scalar-extension intersection/rank replay of published sextic case; no integral basis or general Hodge proof"}
