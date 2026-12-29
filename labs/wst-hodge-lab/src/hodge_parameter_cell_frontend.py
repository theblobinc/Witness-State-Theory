"""Certified-template parameter cells and simplicial inclusions for one moving Segre support family.

No general CAD, triangulation oracle, or Hodge-type inference: the geometry is
proved for this specific family using standard radial sphere and staircase
product homeomorphisms, with exact finite certificates for their combinatorics.
"""
from __future__ import annotations

import argparse
import itertools
import json
from collections import Counter
from fractions import Fraction
from functools import lru_cache

from sympy import Matrix, expand, symbols
from hodge_supported_homology_gate import audit

# On each sphere use w=(X+iY)/(1+Z) after radial normalization.
# Thus first sphere labels represent p=0,infinity,1,-1,i,-i.
V = [(0,0,1),(0,0,-1),(1,0,0),(-1,0,0),(0,1,0),(0,-1,0)]
# A smaller rational tetrahedral sphere for the second factor, point q=0 vertex 0.
W = [(0,0,2),(1,0,-1),(-1,1,-1),(-1,-1,-1)]

# The ordered tests partition the finite affine t-plane into disjoint convex
# polynomial sign cells; infinity is a separate projective-chart point.
CELLS = [
    {"name":"zero","predicate":"v=0,u=0","sample":[0,0],"vertex":0,"dimension":0},
    {"name":"infinity","predicate":"s=0","sample":None,"vertex":1,"dimension":0},
    {"name":"positive_real","predicate":"v=0,u>0","sample":[1,0],"vertex":2,"dimension":1},
    {"name":"negative_real","predicate":"v=0,u<0","sample":[-1,0],"vertex":3,"dimension":1},
    {"name":"upper_half_plane","predicate":"v>0","sample":[0,1],"vertex":4,"dimension":2},
    {"name":"lower_half_plane","predicate":"v<0","sample":[0,-1],"vertex":5,"dimension":2},
]


def classify(u=None,v=None):
    if u is None and v is None: return "infinity"
    if u is None or v is None: raise ValueError("incomplete affine parameter")
    if v > 0: return "upper_half_plane"
    if v < 0: return "lower_half_plane"
    if u > 0: return "positive_real"
    if u < 0: return "negative_real"
    return "zero"


def orient(vs, f):
    return int(Matrix([vs[i] for i in f]).det())


def facets(vs):
    """Discover all triangular facets via exact supporting-plane determinant."""
    out=[]
    for f in itertools.combinations(range(len(vs)),3):
        M=Matrix([vs[i] for i in f]); det=M.det()
        if not det: continue
        # M*n=1 determines normalized support plane n dot x = 1.
        n=M.inv()*Matrix([1,1,1])
        values=[(Matrix([v])*n)[0] for v in vs]
        if all(values[i] == 1 if i in f else values[i] < 1 for i in range(len(vs))):
            out.append(f)
    return out


def sphere(vs):
    fs=facets(vs)
    # All possible facets found by triple enumeration; also reject any
    # supporting plane containing >3 vertices, not allowed by this template.
    for f in itertools.combinations(range(len(vs)),3):
        M=Matrix([vs[i] for i in f])
        if M.det()==0: continue
        n=M.inv()*Matrix([1,1,1]); vals=[(Matrix([v])*n)[0] for v in vs]
        if all(x<=1 for x in vals) and sum(x==1 for x in vals)!=3:
            raise ValueError("non-triangular facet")
    if set(itertools.chain.from_iterable(fs))!=set(range(len(vs))):
        raise ValueError("not all vertices extreme")
    edges=Counter(e for f in fs for e in itertools.combinations(f,2))
    if not all(n==2 for n in edges.values()): raise ValueError("not a closed triangular surface")
    # A strictly positive barycentric expression for origin certifies interior
    # provided the vertices span affine R^3. These fixed templates use weights.
    weights=[1]*len(vs) if vs==V else [2,2,1,1]
    if any(w<=0 for w in weights) or any(sum(w*x[d] for w,x in zip(weights,vs)) for d in range(3)):
        raise ValueError("origin interior weight certificate failed")
    if Matrix([[*v,1] for v in vs]).rank()!=4: raise ValueError("not full dimensional")
    signs={f:1 if orient(vs,f)>0 else -1 for f in fs}
    b=Counter()
    for f,s in signs.items():
        for i in range(3): b[f[:i]+f[i+1:]]+=s*(-1)**i
    if any(b.values()): raise ValueError("orientation is not a cycle")
    return fs,signs


def staircase(f,g):
    # Words with two moves of each kind triangulate triangle x triangle.
    for horizontal in itertools.combinations(range(4),2):
        i=j=0; path=[(f[0],g[0])]
        for k in range(4):
            if k in horizontal:i+=1
            else:j+=1
            path.append((f[i],g[j]))
        yield tuple(path)


def closure(maximal):
    out={q:set() for q in range(5)}
    for s in maximal:
        for q in range(len(s)):
            out[q].update(itertools.combinations(s,q+1))
    return {q:sorted(ss) for q,ss in out.items()}


@lru_cache(maxsize=1)
def ambient():
    fs,os=sphere(V)
    gs,ot=sphere(W)
    maximal=[s for f in fs for g in gs for s in staircase(f,g)]
    assert len(maximal)==len(set(maximal))
    X=closure(maximal)
    assert len(X[0])-len(X[1])+len(X[2])-len(X[3])+len(X[4])==4
    return X,os,ot


def support(X,p,kind="union"):
    ps={0,p}
    def selected(s):
        vertical=any(all(i==z for i,j in s) for z in ps)
        horizontal=all(j==0 for i,j in s)
        return (vertical or horizontal) if kind=="union" else vertical
    return {q:[s for s in ss if selected(s)] for q,ss in X.items()}


def boundary(K,q):
    src=K[q]; dst=K[q-1]; ix={s:i for i,s in enumerate(dst)}
    M=[[0]*len(src) for _ in dst]
    for j,s in enumerate(src):
        for k in range(q+1):
            M[ix[s[:k]+s[k+1:]]][j]=(-1)**k
    return M


def inclusion(X,Y,q):
    ix={s:j for j,s in enumerate(Y[q])}
    M=[[0]*len(Y[q]) for _ in X[q]]
    for i,s in enumerate(X[q]):
        if s in ix:M[i][ix[s]]=1
    return M


def cocycles(X,os,ot):
    f=min(os); g=min(ot)
    # Choose a dual 2-cochain on one triangle in each sphere. Its
    # integral over the outward oriented sphere is one.
    a=[os[f] if tuple(i for i,j in s)==f else 0 for s in X[2]]
    b=[ot[g] if tuple(j for i,j in s)==g else 0 for s in X[2]]
    return a,b


def fundamental(K,which,vertex,os,ot):
    if which=="horizontal":
        return [os.get(tuple(i for i,j in s),0) if all(j==vertex for i,j in s) else 0 for s in K[2]]
    return [ot.get(tuple(j for i,j in s),0) if all(i==vertex for i,j in s) else 0 for s in K[2]]


def dot(a,b):return sum(x*y for x,y in zip(a,b))


def certificate_input(p,kind="union"):
    X,os,ot=ambient(); Y=support(X,p,kind)
    a,b=cocycles(X,os,ot); l=[x-y for x,y in zip(a,b)]
    hor=fundamental(X,"horizontal",0,os,ot)
    ver=fundamental(X,"vertical",0,os,ot)
    # c=PD(a-b)=[vertical]-[horizontal], since a^2=b^2=0.
    c=[y-x for x,y in zip(hor,ver)]
    def complex_data(K):
        return {"dims":[len(K[q]) for q in (1,2,3)],"down":boundary(K,2),"up":boundary(K,3)}
    return {"X":complex_data(X),"Y":complex_data(Y),
            "map":{"lower":inclusion(X,Y,1),"middle":inclusion(X,Y,2),"upper":inclusion(X,Y,3)},
            "functional":l,"target":c},Y,os,ot


def sparse_mv(M,x):
    return [dot(row,x) for row in M]


def rational_rank(M):
    """Exact sparse column elimination; no numerical rank or prime-field heuristic."""
    if not M:return 0
    pivots={}
    for col in zip(*M):
        v={i:Fraction(x) for i,x in enumerate(col) if x}
        while v:
            i=min(v); d=v[i]
            if i not in pivots:
                pivots[i]={j:x/d for j,x in v.items()}
                break
            for j,x in pivots[i].items():
                z=v.get(j,Fraction(0))-d*x
                if z:v[j]=z
                else:v.pop(j,None)
    return len(pivots)


@lru_cache(maxsize=1)
def ambient_rank_control():
    X,os,ot=ambient(); Xd=boundary(X,2); Xu=boundary(X,3)
    a,b=cocycles(X,os,ot)
    # Independently verify d² and the cocycles on every 3-simplex.
    for j,col in enumerate(zip(*Xu)):
        nz=[(i,x) for i,x in enumerate(col) if x]
        assert not any(sum(row[i]*x for i,x in nz) for row in Xd)
        assert dot(a,col)==dot(b,col)==0
    ranks=(rational_rank(Xd),rational_rank(Xu))
    assert len(X[2])-sum(ranks)==2
    return ranks


def reduced_case(Y,p,os,ot):
    # Explicit projection/section: ambient cycle -> evaluations (a,b);
    # section sends (1,0) and (0,1) to coordinate sphere fundamental
    # cycles. Ranks prove this is an isomorphism on H2. Support H2 is
    # similarly identified with component fundamental cycles.
    k=1+len({0,p}); indices=[0]+[1]*(k-1)
    return {"X":{"dims":[0,2,0],"down":[],"up":[[],[]]},
            "Y":{"dims":[0,k,0],"down":[],"up":[[] for _ in range(k)]},
            "map":{"lower":[],"middle":[[int(i==v) for v in indices] for i in range(2)],"upper":[]},
            "functional":[1,-1],"target":[-1,1]}


def verify_case(cell,run_gate=False):
    p=cell["vertex"]
    case,Y,os,ot=certificate_input(p)
    X,_,_=ambient()
    Xd=case["X"]["down"]; Xu=case["X"]["up"]
    Yd=case["Y"]["down"]; YU=case["Y"]["up"]
    assert not any(YU) or not any(any(x for x in row) for row in YU)
    a,b=cocycles(X,os,ot); l=case["functional"]
    xranks=ambient_rank_control()
    yrank=rational_rank(Yd)
    assert not Y[3]
    # Inclusion chain-map check on every 2-simplex, not just chosen cycles.
    lower_index={s:i for i,s in enumerate(X[1])}
    middle_index={s:i for i,s in enumerate(X[2])}
    for j,s in enumerate(Y[2]):
        z=[0]*len(X[1])
        for i,e in enumerate(Y[1]):z[lower_index[e]]=Yd[i][j]
        assert z==[row[middle_index[s]] for row in Xd]
    ps=sorted({0,p})
    comps=[("horizontal",0)]+[("vertical",v) for v in ps]
    cycles=[]
    for k,v in comps:
        z=fundamental(Y,k,v,os,ot)
        assert not any(sparse_mv(Yd,z))
        image=sparse_mv(case["map"]["middle"],z)
        assert not any(sparse_mv(Xd,image))
        expected=(1,0) if k=="horizontal" else (0,1)
        pair=(dot(a,image),dot(b,image))
        assert pair==expected
        cycles.append({"kind":k,"vertex":v,"pairings":list(pair),
                       "functional":dot(l,image),
                       "cycle_sparse":[[i,x] for i,x in enumerate(z) if x]})
    # Independent exact rank + disjoint top triangle supports prove the
    # listed fundamental cycles form a basis of H2(Y). The exact pairings
    # prove the ambient cochains yield the two required dual coordinates.
    assert len(Y[2])-yrank==len(comps)
    assert all(c["cycle_sparse"] for c in cycles)
    assert len(set(i for c in cycles for i,x in c["cycle_sparse"]))==sum(len(c["cycle_sparse"]) for c in cycles)
    z=[y-x for x,y in zip(fundamental(Y,"horizontal",0,os,ot),fundamental(Y,"vertical",0,os,ot))]
    assert sparse_mv(case["map"]["middle"],z)==case["target"]
    assert dot(l,case["target"])==-2
    out={"cell":cell,"support_f_vector":[len(Y[q]) for q in range(5)],
         "components":cycles,"ambient_H2_rank":2,"support_H2_rank":len(comps),
         "image_rank":2,"rational_boundary_ranks":{"ambient_down":xranks[0],"ambient_up":xranks[1],"support_down":yrank},"reconstruction_sparse":[[i,x] for i,x in enumerate(z) if x],
         "target_pairing":-2}
    if run_gate:
        result=audit(reduced_case(Y,p,os,ot))
        assert result["target"]["status"]=="reconstructed_mod_boundary" and result["image_homology_rank"]==2
        assert result["Hq_X_dim"]==2 and result["Hq_Y_dim"]==len(comps)
        out["independent_gate"]={k:result[k] for k in ("Hq_X_dim","Hq_Y_dim","image_homology_rank","status","pairing")}
    return out


def verify_equations():
    u0,u1,v0,v1,s,t,a,z=symbols("u0 u1 v0 v1 s t a z")
    z00,z01,z10,z11=u0*v0,u0*v1,u1*v0,u1*v1
    f=u1*(s*u1-t*u0)
    assert expand(s*z11*z10-t*z11*z00-f*v1*v0)==0
    assert expand(s*z11**2-t*z11*z01-f*v1**2)==0
    assert expand(z00*z11-z01*z10)==0
    # Affine normalized parameter t, representative a != 0:
    # f_t((t/a)*z)=(t/a)^2*f_a(z).
    assert expand((t*z/a)*(t*z/a-t)-(t/a)**2*z*(z-a))==0
    # Check exact representatives and all four sign-combination boundaries.
    for c in CELLS:
        assert classify(*(c["sample"] or [None,None]))==c["name"]
        x,y,z=V[c["vertex"]]
        assert x*x+y*y+z*z==1
        projected=None if z==-1 else [Fraction(x,1+z),Fraction(y,1+z)]
        assert projected==c["sample"]
    assert W[0][0]==W[0][1]==0 and W[0][2]>0
    sign_table={classify(u,v) for u,v in itertools.product((-1,0,1),repeat=2)}
    assert sign_table=={c["name"] for c in CELLS if c["sample"] is not None}
    return {"segrefamily_equations":["z00*z11-z01*z10","s*z11*z10-t*z11*z00","s*z11^2-t*z11*z01"],
            "projective_parameter":"[s:t], affine t/s=u+iv",
            "support":"(u1=0 or s*u1-t*u0=0) or v1=0, reduced",
            "trivialization":"z -> (parameter/representative)*z on first CP1; identity on second CP1 and at singleton parameter cells",
            "trivialization_identity":"f_t((t/a)*z)=(t/a)^2*f_a(z)",
            "cell_partition_rule":"singleton infinity; sign(v) then sign(u) if v=0",
            "cell_convexity":"finite non-singleton cells are affine half planes or rays; straight-line path from representative stays in cell"}


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--json-out")
    p.add_argument("--gate",action="store_true",help="also run existing gate on certified H2-coordinate reduction")
    p.add_argument("--cell",choices=[c["name"] for c in CELLS],help="restrict replay to one cell")
    p.add_argument("--chain-out",help="emit exact simplicial chain input for selected cell")
    p.add_argument("--search-out",help="emit verified H2-coordinate reduction for recursive search")
    args=p.parse_args()
    if args.chain_out and not args.cell:p.error("--chain-out requires --cell")
    eq=verify_equations(); X,_,_=ambient()
    cells=[c for c in CELLS if args.cell is None or c["name"]==args.cell]
    results=[verify_case(c,args.gate) for c in cells]
    output={"schema":"wst-hodge-parameter-cell-frontend/v1",
            "scope":"Explicit CP1 x CP1 family; exact finite replay with classical radial sphere and staircase product geometry, not general CAD or Lean topological proof.",
            "geometry":eq,"triangulation":{"sphere_vertices":[V,W],
                "ambient_f_vector":[len(X[q]) for q in range(5)],
                "order":"lexicographic sorted vertex pairs and simplices",
                "construction":"oriented boundaries of convex octahedron and tetrahedron, radial homeomorphisms to S2 then ordered staircase product"},
            "cells":results}
    if args.chain_out:
        inp,*_=certificate_input(cells[0]["vertex"])
        with open(args.chain_out,"w") as f:json.dump(inp,f,separators=(",",":"))
    if args.search_out:
        leaves=[]
        for cell in cells:
            X,os,ot=ambient(); Y=support(X,cell["vertex"])
            c=reduced_case(Y,cell["vertex"],os,ot)
            leaves.append({"name":cell["name"],"Y":c["Y"],"map":c["map"],
                           "provenance_ref":"wst-hodge-parameter-cell-frontend/v1:"+cell["name"]})
        search={"schema":"wst-hodge-support-search/v1","ambient":c["X"],
                "functional":c["functional"],"target":c["target"],"leaves":leaves,
                "groups":[{"name":"parameter_family","children":[leaf["name"] for leaf in leaves]}]}
        with open(args.search_out,"w") as f:json.dump(search,f,indent=2,sort_keys=True);f.write("\n")
    out=json.dumps(output,indent=2,sort_keys=True)+"\n"
    if args.json_out:
        with open(args.json_out,"w") as f:f.write(out)
    else:print(out,end="")


if __name__=="__main__":main()
