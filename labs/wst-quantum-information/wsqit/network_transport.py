"""Exact replayable transport paths in a verified shared-edge witness mesh.

A path carries its previous computed function, never substitutes the stored
intermediate witness. Seam hops share an endpoint; intra-face hops are
explicit declared scalar maps between two distinct ports. Neither implies
physical quantum transport. All pullbacks are affine and basepoint preserving.
"""
import json,hashlib
from dataclasses import dataclass
import sympy as s
from .edge_witness import verify as verify_mesh,_raw,_uz,_parse,_function_wire
from .edge_transport import _domain,_rat,_locate,pullback
from .functional_polygon_wire import _q,_uq,_term
from .wst_scalar import word,unword,pack
PROFILE="WSQIT-functional-network-path-v1"
COMPARE="WSQIT-functional-network-comparison-v1"
MAX_STEPS=64
LIMIT=32_000_000

@dataclass(frozen=True)
class Port:
    face:int
    position:tuple

@dataclass(frozen=True)
class Step:
    kind:str
    source:Port
    target:Port
    matrix:tuple
    scale:object=1
    offset:object=0

def _port(p):
    return {"face":word(p.face),"position":[pack("Z",x) for x in p.position]}
def _uport(o):
    return Port(unword(o["face"]),tuple(_uz(x) for x in o["position"]))
def _matrix(A):return [[_q(x) for x in row] for row in A.tolist()]
def _step_obj(step,A,a,b):
    return {"kind":step.kind,"source":_port(step.source),"target":_port(step.target),
            "matrix":_matrix(A),"scale":_q(a),"offset":_q(b)}
def _ustep(o):
    return Step(o["kind"],_uport(o["source"]),_uport(o["target"]),
                tuple(tuple(_uq(x) for x in r) for r in o["matrix"]),_uq(o["scale"]),_uq(o["offset"]))
def _relation(w):
    return {"kind":"identical-function" if w.expr==0 else "distinct-function",
            "reference_agreement":"agrees" if w.collapse()==0 else "differs",
            "residual":_function_wire(w)}
class Network:
    def __init__(self,bundle):
        verify_mesh(bundle);self.raw=bundle;self.obj=json.loads(bundle)
        self.parsed=_parse({r["digest"]:_raw(r["witness"]) for r in self.obj["records"]})
        self.seams={}
        for seam in self.obj["seams"]:
            edge=tuple(tuple(_uz(x) for x in p) for p in seam["edge"])
            incident=tuple(unword(pair[0]) for pair in seam["incidence"])
            for i in incident:
                for j in incident:
                    if i!=j:
                        for p in edge:self.seams.setdefault((i,j,p),[]).append(edge)
    def locate(self,p):
        if not isinstance(p,Port) or type(p.face) is not int or not 1<=p.face<=len(self.obj["faces"]) or type(p.position) is not tuple or any(type(x) is not int for x in p.position):
            raise ValueError("port")
        return _locate(self.obj,p.face,p.position,self.parsed)
    def path(self,steps):
        steps=tuple(steps)
        if not 1<=len(steps)<=MAX_STEPS or any(not isinstance(st,Step) for st in steps):raise ValueError("path length or step")
        origin=steps[0].source;term,initial=self.locate(origin)
        current=initial;at=origin; C=s.eye(len(_domain(initial)[0]));alpha=s.S.One;beta=s.S.Zero
        trace=[]
        for st in steps:
            if st.source!=at:raise ValueError("discontinuous path")
            target_term,target=self.locate(st.target)
            if st.kind=="seam":
                if st.source.position!=st.target.position or (st.source.face,st.target.face,st.source.position) not in self.seams:
                    raise ValueError("not a shared seam endpoint")
            elif st.kind=="intra-face":
                if st.source.face!=st.target.face or st.source.position==st.target.position:raise ValueError("invalid intra-face hop")
            else:raise ValueError("hop kind")
            A=s.Matrix(st.matrix).applyfunc(_rat);a=_rat(st.scale);b=_rat(st.offset)
            # Transform the carried witness, not the declared intermediate.
            out,res=pullback(current,target,A,a,b)
            _,local=pullback(self.locate(st.source)[1],target,A,a,b)
            C=C*A;alpha=a*alpha;beta=a*beta+b
            trace.append({"step":_step_obj(st,A,a,b),"source_term":[_term(x) for x in self.locate(st.source)[0]],
                "target_term":[_term(x) for x in target_term],"transported":_function_wire(out),
                "cumulative_comparison":_relation(res),"declared_local_comparison":_relation(local)})
            current=out;at=st.target
        target=self.locate(at)[1]
        direct,res=pullback(initial,target,C,alpha,beta)
        if direct.expr!=current.expr:raise ArithmeticError("composition mismatch")
        closed=at==origin
        identity=closed and C==s.eye(C.rows) and alpha==1 and beta==0
        return {"start":_port(origin),"end":_port(at),"trace":trace,
            "composite":{"matrix":_matrix(C),"scale":_q(alpha),"offset":_q(beta)},
            "final":_function_wire(current),"endpoint_comparison":_relation(res),
            "loop":"identity-map" if identity else ("witness-invariant-nonidentity-map" if res.expr==0 else "nontrivial-witness-residual") if closed else "open-path",
            "map_invertibility":"invertible-affine" if C.rows==C.cols and C.det()!=0 and alpha!=0 else "not-invertible-affine"},current
    def record(self,steps):
        p,_=self.path(steps)
        return _raw({"profile":PROFILE,"bundle_digest":hashlib.sha256(self.raw).hexdigest(),"bundle":self.obj,"path":p})
    def compare(self,left,right):
        a,f=self.path(left);b,g=self.path(right)
        if a["start"]!=b["start"] or a["end"]!=b["end"]:raise ValueError("paths must share endpoints")
        r=type(f)(f.expr-g.expr,f.point)
        return _raw({"profile":COMPARE,"bundle_digest":hashlib.sha256(self.raw).hexdigest(),"bundle":self.obj,
            "left":a,"right":b,"comparison":_relation(r),
            "same_composite_map":a["composite"]==b["composite"] and "yes" or "no"})
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw);n=Network(_raw(o["bundle"]))
        def steps(p):return tuple(_ustep(t["step"]) for t in p["trace"])
        if o["profile"]==PROFILE:expected=n.record(steps(o["path"]))
        elif o["profile"]==COMPARE:expected=n.compare(steps(o["left"]),steps(o["right"]))
        else:raise ValueError("profile")
        if expected!=raw:raise ValueError("noncanonical network evidence")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid path record") from e
