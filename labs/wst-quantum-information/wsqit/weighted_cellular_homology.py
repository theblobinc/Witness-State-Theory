"""Exact integral cellular homology of declared witness incidence quotients.

Polygon faces and polyhedral volumes are treated as abstract filled cells.
No inference of embedding, knot type, or functional transport equivalence.
"""
import sympy as s
from sympy.matrices.normalforms import smith_normal_form
from .weighted_assembly import Assembly,Partition,edge
from .weighted_network import WeightedNetwork
from .wst_scalar import pack

MAX_CELLS_PER_DIM=192

def _homology(bases,boundaries):
    sizes=list(map(len,bases))
    if any(n>MAX_CELLS_PER_DIM for n in sizes):raise ValueError("chain dimension bound")
    D=[s.zeros(0,sizes[0])]+boundaries+[s.zeros(sizes[-1],0)]
    for k in range(1,len(D)):
        if D[k-1]*D[k]!=s.zeros(D[k-1].rows,D[k].cols):
            raise ArithmeticError("boundary of boundary is nonzero")
    # Torsion H_k equals torsion coker(d_{k+1}): its quotient by H_k
    # is im(d_k), a free abelian group. SNF of d_{k+1} suffices.
    diagonals=[]
    for B in D:
        S=smith_normal_form(B,domain=s.ZZ) if B.rows and B.cols else B
        diagonals.append([abs(int(S[i,i])) for i in range(min(S.shape)) if S[i,i]])
    ranks=list(map(len,diagonals))
    betti=[n-ranks[k]-ranks[k+1] for k,n in enumerate(sizes)]
    if any(v<0 for v in betti):raise ArithmeticError("negative Betti number")
    chi=sum((-1)**k*n for k,n in enumerate(sizes))
    if chi!=sum((-1)**k*b for k,b in enumerate(betti)):raise ArithmeticError("Euler residual")
    z=lambda v:pack("Z",v)
    return {"profile":"wsqit-integral-cellular-homology/v1","basis":bases,
            "dimensions":list(map(z,sizes)),
            "boundaries":[{"rows":z(B.rows),"columns":z(B.cols),
                          "entries":[[z(int(v)) for v in row] for row in B.tolist()]}
                          for B in boundaries],
            "boundary_ranks":[z(v) for v in ranks[1:-1]],
            "smith_diagonals":[list(map(z,d)) for d in diagonals[1:-1]],
            "betti":list(map(z,betti)),
            "torsion":[[z(v) for v in diagonals[k+1] if v>1] for k in range(len(sizes))],
            "euler":z(chi),"chain_condition_verified":True}

def _surface(vc,ec,fc,cycles):
    """Choose orientation via lexicographically first local representative."""
    if any(len(v)>MAX_CELLS_PER_DIM for v in (vc,ec,fc)):raise ValueError("chain dimension bound")
    vi={v:i for i,c in enumerate(vc) for v in c}
    ei={e:i for i,c in enumerate(ec) for e in c}
    fi={f:i for i,c in enumerate(fc) for f in c}
    ends=[]
    B1=s.zeros(len(vc),len(ec))
    for j,c in enumerate(ec):
        k,a,b=c[0];u,v=vi[(k,a)],vi[(k,b)]
        if u==v:raise ValueError("collapsed local edge")
        ends.append((u,v));B1[u,j]=-1;B1[v,j]=1
        for k,a,b in c:
            if set((vi[(k,a)],vi[(k,b)]))!=set((u,v)):
                raise ValueError("inconsistent edge endpoints")
    def column(f):
        k,_=f;cy=cycles[f];v=s.zeros(len(ec),1)
        for a,b in zip(cy,cy[1:]+cy[:1]):
            j=ei[edge(k,a,b)];e=(vi[(k,a)],vi[(k,b)])
            if e==ends[j]:v[j]+=1
            elif e==ends[j][::-1]:v[j]-=1
            else:raise ArithmeticError("edge orientation")
        return v
    B2=s.zeros(len(ec),len(fc));signs={}
    for j,c in enumerate(fc):
        v=column(c[0]);B2[:,j]=v
        for f in c:
            w=column(f)
            if w==v:signs[f]=1
            elif w==-v:signs[f]=-1
            else:raise ValueError("incompatible identified face boundary")
    return B1,B2,fi,signs

def polyhedral(assembly,*,filled=True):
    if type(assembly) is not Assembly or type(filled) is not bool:raise ValueError("assembly and fill flag")
    vc,ec,fc,_=assembly.incidence()
    cells=tuple(sorted(assembly.cells,key=lambda c:c.id))
    cycles={(c.id,f.id):f.boundary for c in cells for f in c.faces}
    B1,B2,fi,signs=_surface(vc,ec,fc,cycles)
    bases=[vc,ec,fc];D=[B1,B2]
    if filled:
        B3=s.zeros(len(fc),len(cells))
        for j,c in enumerate(cells):
            for f in c.faces:
                key=(c.id,f.id);B3[fi[key],j]+=signs[key]
        bases.append(tuple(c.id for c in cells));D.append(B3)
    return {**_homology(bases,D),"source_signature":assembly.signature(),
            "scope":"filled-polyhedral-quotient" if filled else "all-faces-two-skeleton"}

def polygonal(net):
    if type(net) is not WeightedNetwork:raise ValueError("weighted network required")
    cycles={(k,"face"):tuple(range(1,len(p.vertices)+1)) for k,p in sorted(net.faces.items())}
    V=Partition((k,i) for (k,_),cy in cycles.items() for i in cy)
    E=Partition(edge(k,a,b) for (k,_),cy in cycles.items() for a,b in zip(cy,cy[1:]+cy[:1]))
    for l in net.links.values():
        a,b=l.source,l.target;u,v=l.seam.source_edge;i,j=l.seam.target_edge
        V.join((a,u),(b,i));V.join((a,v),(b,j))
        E.join(edge(a,u,v),edge(b,i,j))
    vc,ec=V.classes(),E.classes()
    for c in vc+ec:
        if len({v[0] for v in c})!=len(c):raise ValueError("noninjective local incidence quotient")
    fc=tuple((f,) for f in sorted(cycles))
    B1,B2,_,_=_surface(vc,ec,fc,cycles)
    return {**_homology([vc,ec,fc],[B1,B2]),"source_signature":net.signature(),
            "scope":"filled-polygon-quotient"}
