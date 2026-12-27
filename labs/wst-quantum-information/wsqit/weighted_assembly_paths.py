"""Explicit functional paths across named polyhedral assemblies.

Ports retain cell, face and corner identity. Internal transitions require
declaration even at an incidence-equivalent vertex. No implicit inverse.
"""
from dataclasses import dataclass
from fractions import Fraction
import sympy as s
from .weighted_assembly import Assembly
from .weighted_face_transport import weighted,relation
from .weighted_functional_identity import raw
from .multivariate_witness import MultivariateWitness
from .multivariate_wire import _q,_w
from .edge_transport import pullback

MAX_HOPS=32
MAX_INTERNAL=128

@dataclass(frozen=True,order=True)
class Port:
    cell:str
    face:str
    corner:str
    def __post_init__(self):
        if any(type(x) is not str or not x for x in (self.cell,self.face,self.corner)):
            raise ValueError("named port")
    def record(self):return [self.cell,self.face,self.corner]

@dataclass(frozen=True)
class Internal:
    id:str
    source:Port
    target:Port
    matrix:tuple
    scale:Fraction=Fraction(1)
    offset:Fraction=Fraction(0)

class AssemblyPaths:
    def __init__(self,assembly,internal=()):
        if type(assembly) is not Assembly or type(internal) is not tuple or len(internal)>MAX_INTERNAL:
            raise ValueError("assembly and bounded internal transitions")
        self.assembly=assembly
        assembly.incidence()
        self.cells={c.id:c for c in assembly.cells}
        self.hops={}
        for t in assembly.transports:
            g=t.glue
            for u,v in g.pairs:
                a=Port(g.source.id,g.source_face,u);b=Port(g.target.id,g.target_face,v)
                self.register(("glue",g.source.id,g.source_face,u),a,b,t.matrix,t.scale,t.offset)
        for t in internal:
            if type(t) is not Internal or type(t.id) is not str or not t.id:
                raise ValueError("named internal transition")
            a,b=t.source,t.target
            if type(a) is not Port or type(b) is not Port or a==b or a.cell!=b.cell or a.corner!=b.corner:
                raise ValueError("internal transition must join distinct face-local ports at same local vertex")
            self.register(("internal",t.id),a,b,t.matrix,t.scale,t.offset)

    def witness(self,p):
        if type(p) is not Port or p.cell not in self.cells:raise ValueError("unknown port")
        f=self.cells[p.cell].face(p.face)
        if p.corner not in f.boundary:raise ValueError("unknown corner")
        return weighted(f,p.corner)

    def register(self,key,a,b,M,scale,offset):
        x,y=self.witness(a),self.witness(b)
        if key in self.hops:raise ValueError("duplicate hop")
        if type(M) is not tuple or len(M)!=len(x.point) or any(type(r) is not tuple or len(r)!=len(y.point) or any(type(v) is not Fraction for v in r) for r in M):
            raise ValueError("exact rectangular matrix")
        if type(scale) is not Fraction or type(offset) is not Fraction:raise ValueError("exact affine value map")
        self.hops[key]=(a,b,M,scale,offset)

    def path(self,steps):
        if type(steps) is not tuple or not 1<=len(steps)<=MAX_HOPS:raise ValueError("path bound")
        start=end=None; rows=[]; carried=None; initial=None; M=None; a=b=None
        for key in steps:
            if type(key) is not tuple or key not in self.hops:raise ValueError("unknown declared hop")
            u,v,A,alpha,beta=self.hops[key]
            if start is None:
                start=u; initial=self.witness(u); carried=initial
                M=s.eye(len(initial.point));a=s.S.One;b=s.S.Zero
            elif u!=end:raise ValueError("face-local path discontinuity")
            target=self.witness(v)
            carried,res=pullback(carried,target,A,alpha,beta)
            M=M*s.Matrix(A);a=s.Rational(alpha)*a;b=s.Rational(alpha)*b+s.Rational(beta)
            rows.append({"hop":key,"source":u.record(),"target":v.record(),
                         "matrix":[[_q(s.Rational(x)) for x in row] for row in A],
                         "scale":_q(s.Rational(alpha)),"offset":_q(s.Rational(beta)),
                         "transported":_w(carried),**relation(res)})
            end=v
        closed=start==end
        loop=MultivariateWitness(carried.expr-initial.expr,initial.point) if closed else None
        # The assembly is a frozen value; reuse its expensive content record.
        if not hasattr(self,"_assembly_signature"):
            self._assembly_signature=self.assembly.signature()
        return {"profile":"wsqit-assembly-functional-path/v1","assembly_signature":self._assembly_signature,
                "source":start.record(),"target":end.record(),"hops":rows,
                "matrix":[[_q(x) for x in row] for row in M.tolist()],
                "scale":_q(a),"offset":_q(b),"transported":_w(carried),
                "closed":closed,"identity_map":bool(closed and M==s.eye(M.rows) and a==1 and b==0),
                "loop_relation":relation(loop) if closed else None}

    def compare(self,a,b):
        from .multivariate_wire import _uw
        x,y=self.path(a),self.path(b)
        if x["source"]!=y["source"] or x["target"]!=y["target"]:
            raise ValueError("same concrete endpoints required")
        p=self.witness(Port(*x["target"])).point
        u,v=_uw(x["transported"],p),_uw(y["transported"],p)
        r=MultivariateWitness(u.expr-v.expr,p)
        return {"first":x,"second":y,
                "same_affine_map":all(x[k]==y[k] for k in ("matrix","scale","offset")),
                "relation":relation(r)}
