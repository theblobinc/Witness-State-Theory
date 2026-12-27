"""Flat rational local coefficient systems on modern witness 2-complexes.

Explicit quotient-edge maps; algebraic inverses do not create physical hops.
The coefficient fiber is linear (polynomial differences or homogeneous lifts).
"""
import sympy as s
from .weighted_homology_representatives import _source,_matrices,_degree
from .weighted_assembly import Assembly,edge
from .weighted_network import WeightedNetwork
from .weighted_assembly_invariants import analyze,rational
from .multivariate_wire import _q,_uq
from .wst_scalar import pack

MAX_DIM=96
MAX_FIBER=8

def polynomial_map(matrix,point,scale=1,offset=0,degree=1,*,augmented=False):
    """Centered polynomial difference map, or explicitly homogeneous affine lift."""
    if type(augmented) is not bool:raise ValueError("lift flag")
    r=analyze(matrix,point,scale,offset,degree)
    L=s.Matrix([[_uq(x) for x in row] for row in r["operator"]])
    if augmented:
        h=s.zeros(L.rows,1);h[0]=rational(offset)
        L=L.row_join(h).col_join(s.zeros(1,L.cols).row_join(s.ones(1,1)))
    elif rational(offset)!=0:raise ValueError("nonzero offset requires augmented lift")
    if L.rows>MAX_FIBER or L.det()==0:raise ValueError("invertible bounded fiber map required")
    return tuple(tuple(x for x in row) for row in L.tolist())

def twisted(obj,transports,rank=1):
    if type(rank) is not int or not 1<=rank<=MAX_FIBER:raise ValueError("fiber rank")
    r=_source(obj,False);sizes,D=_matrices(r)
    if max(sizes)*rank>MAX_DIM:raise ValueError("twisted chain dimension bound")
    vc,ec,fc=r["basis"]
    if type(transports) is not tuple or len(transports)!=len(ec):raise ValueError("explicit edge coverage")
    if any(type(v) is not tuple or len(v)!=2 or type(v[0]) is not tuple for v in transports):
        raise ValueError("edge and matrix pair")
    maps=dict(transports)
    if len(maps)!=len(ec) or set(maps)!={tuple(e[0]) for e in ec}:raise ValueError("edge coverage mismatch")
    def bounded(M):
        for v in M:rational(v)
        return M
    def wire(M):return [[_q(rational(v)) for v in row] for row in M.tolist()]
    I=s.eye(rank)
    T=[];R=[]
    for e in ec:
        m=maps[tuple(e[0])]
        if type(m) is not tuple or len(m)!=rank or any(type(row) is not tuple or len(row)!=rank for row in m):
            raise ValueError("square fiber map")
        A=s.Matrix([[rational(v) for v in row] for row in m])
        if A.det()==0:raise ValueError("singular edge transport")
        T.append(A);R.append(bounded(A.inv()))
    if type(obj) is Assembly:
        cycles={(c.id,f.id):f.boundary for c in obj.cells for f in c.faces}
    elif type(obj) is WeightedNetwork:
        cycles={(k,"face"):tuple(range(1,len(p.vertices)+1)) for k,p in obj.faces.items()}
    else:raise ValueError("complex")
    vi={tuple(v):i for i,c in enumerate(vc) for v in c}
    ei={tuple(e):i for i,c in enumerate(ec) for e in c}
    ends=[];B=s.zeros(sizes[0]*rank,sizes[1]*rank)
    for j,c in enumerate(ec):
        k,a,b=c[0];u,v=vi[k,a],vi[k,b];ends.append((u,v))
        B[u*rank:(u+1)*rank,j*rank:(j+1)*rank]=-I
        B[v*rank:(v+1)*rank,j*rank:(j+1)*rank]=T[j]
    C=s.zeros(sizes[1]*rank,sizes[2]*rank);faces=[]
    for j,c in enumerate(fc):
        k,f=c[0];cy=cycles[k,f];P=I
        for a,b in zip(cy,cy[1:]+cy[:1]):
            i=ei[edge(k,a,b)];uv=(vi[k,a],vi[k,b])
            if uv==ends[i]:
                C[i*rank:(i+1)*rank,j*rank:(j+1)*rank]+=P
                P=bounded(T[i]*P)
            elif uv==ends[i][::-1]:
                P=bounded(R[i]*P)
                C[i*rank:(i+1)*rank,j*rank:(j+1)*rank]-=P
            else:raise ArithmeticError("edge orientation")
        faces.append({"face":c[0],"base_vertex_class":pack("Z",vi[k,cy[0]]),
                      "holonomy":wire(P),"flat":P==I})
    record={"profile":"wsqit-flat-local-coefficient-homology/v1","ordinary_homology":r,
            "fiber_rank":pack("Z",rank),"edge_maps":[{"edge":e[0],"matrix":wire(A)} for e,A in zip(ec,T)],
            "face_holonomies":faces,"status":"nonflat","twisted":None}
    if not all(f["flat"] for f in faces):return record
    if B*C!=s.zeros(B.rows,C.cols):raise ArithmeticError("twisted chain condition")
    dims=[v*rank for v in sizes];ds=[s.zeros(0,dims[0]),B,C,s.zeros(dims[2],0)]
    groups=[]
    for k in range(3):
        G,U=_degree(ds[k],ds[k+1])
        groups.append({"degree":pack("Z",k),"betti":pack("Z",G.cols),
                       "cycles":[wire(G[:,i]) for i in range(G.cols)],
                       "dual_cocycles":[wire(U[i,:]) for i in range(U.rows)]})
    record["status"]="flat"
    record["twisted"]={"dimensions":[pack("Z",n) for n in dims],"boundaries":[wire(B),wire(C)],
                        "groups":groups,"chain_condition_verified":True}
    from .wst_scalar import unpack
    if sum((-1)**k*unpack(g["betti"],"Z") for k,g in enumerate(groups))!=sum((-1)**k*n for k,n in enumerate(dims)):
        raise ArithmeticError("twisted Euler residual")
    return record
