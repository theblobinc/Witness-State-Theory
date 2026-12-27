"""Jointly marked weighted polygon networks and exact directed path transport.

Named faces and seams are fixed semantic identifiers; only local polygon
reindexing is quotiented. A path is explicit, not inferred from geometry.
"""
from dataclasses import dataclass
from fractions import Fraction
import hashlib,json
import sympy as s
from .weighted_functional_identity import WeightedFunctionalPolygon,raw
from .weighted_seam import WeightedSeam
from .multivariate_witness import MultivariateWitness
from .multivariate_wire import _w,_q

MAX_FACES=32
MAX_SEAMS=64
MAX_STEPS=32

def name(x):
    if type(x) is not str or not x or len(x)>128:
        raise ValueError("semantic identifier")
    return x

@dataclass(frozen=True)
class Link:
    id:str
    source:str
    target:str
    seam:WeightedSeam
    def __post_init__(self):
        for v in (self.id,self.source,self.target): name(v)
        if self.source==self.target or type(self.seam) is not WeightedSeam:
            raise ValueError("distinct faces and seam required")

def joint_face(p,marks):
    # A single group action carries ALL incident marks simultaneously.
    a=tuple(raw({"vertex":v.record(),"ports":sorted(marks.get(i,()))})
            for i,v in enumerate(p.vertices,1))
    choices=[a]
    if p.profile!="anchored":
        choices=[a[i:]+a[:i] for i in range(len(a))]
    if p.profile=="dihedral":
        b=a[::-1]; choices.extend(b[i:]+b[:i] for i in range(len(b)))
    return {"polygon":json.loads(p.canonical_bytes()),
            "marked":[json.loads(v) for v in min(choices)]}

def weighted(p,i):
    v=p.vertices[i-1]
    return MultivariateWitness(s.Rational(v.weight)*v.witness.expr,p.point)

def relation(a,b):
    if a.point!=b.point: raise ValueError("reference mismatch")
    r=MultivariateWitness(a.expr-b.expr,a.point)
    return {"functional_match":r.zero_type().kind=="identically-vanishing",
            "collapse_match":r.collapse()==0,"residual":_w(r)}

class WeightedNetwork:
    def __init__(self,faces,links):
        if type(faces) is not tuple or not 1<=len(faces)<=MAX_FACES or type(links) is not tuple or len(links)>MAX_SEAMS:
            raise ValueError("network bounds")
        self.faces={}
        self.links={}
        self.marks={}
        for k,p in faces:
            name(k)
            if k in self.faces or type(p) is not WeightedFunctionalPolygon:
                raise ValueError("face identity")
            self.faces[k]=p; self.marks[k]={}
        for l in links:
            if type(l) is not Link or l.id in self.links or l.source not in self.faces or l.target not in self.faces:
                raise ValueError("link identity")
            e=l.seam
            if e.source!=self.faces[l.source] or e.target!=self.faces[l.target]:
                raise ValueError("inconsistent face indexing")
            self.links[l.id]=l
            for role,k,edge in (("source",l.source,e.source_edge),("target",l.target,e.target_edge)):
                for port,i in zip(("A","B"),edge):
                    self.marks[k].setdefault(i,[]).append((l.id,role,port))

    def record(self):
        return {"profile":"wsqit-weighted-network/v1",
                "faces":[{"id":k,**joint_face(p,self.marks[k])} for k,p in sorted(self.faces.items())],
                "links":[{"id":k,"source":l.source,"target":l.target,"seam":l.seam.record()} for k,l in sorted(self.links.items())]}

    def canonical_bytes(self):
        return raw(self.record())

    def signature(self):
        return hashlib.sha256(self.canonical_bytes()).hexdigest()

    def path(self,steps):
        if type(steps) is not tuple or not 1<=len(steps)<=MAX_STEPS:
            raise ValueError("path length")
        start=end=None; a=b=None; M=None
        carried=None; initial=None
        for linkid,port in steps:
            if linkid not in self.links or port not in ("A","B"):
                raise ValueError("unknown directed hop")
            l=self.links[linkid]; e=l.seam; j=("A","B").index(port)
            u=(l.source,e.source_edge[j]); v=(l.target,e.target_edge[j])
            if start is None:
                start=u
                initial=weighted(e.source,u[1]); carried=initial
                M=s.eye(len(e.source.point)); a=s.S.One; b=s.S.Zero
            elif u!=end:
                raise ValueError("path endpoint discontinuity")
            A=s.Matrix(e.matrix)
            scale=s.Rational(e.scale); offset=s.Rational(e.offset)
            M=M*A; a=scale*a; b=scale*b+offset
            # Each hop acts on the previous computed function, not stored data.
            ys=e.target.vertices[v[1]-1].witness.variables
            xs=carried.variables
            mapped=[carried.point[i]+sum(A[i,j]*(ys[j]-e.target.point[j]) for j in range(len(ys))) for i in range(len(xs))]
            carried=MultivariateWitness(scale*carried.expr.subs(dict(zip(xs,mapped)),simultaneous=True)+offset,e.target.point)
            end=v
        expected=weighted(self.faces[end[0]],end[1])
        # Closure means same named face AND same concrete vertex.
        closed=start==end
        identity_map=bool(closed and M==s.eye(M.rows) and a==1 and b==0)
        return {"steps":[{"link":k,"port":p} for k,p in steps],"closed":closed,
                "matrix":[[_q(x) for x in row] for row in M.tolist()],
                "scale":_q(a),"offset":_q(b),"identity_map":identity_map,
                "transported":_w(carried),"target_relation":relation(carried,expected),
                "loop_relation":relation(carried,initial) if closed else None}
