"""Replayable scalar transport through original and derived refinement ports.

Only bound ports and declared hops are admitted. A derived scalar interface
is not relabeled as an independent quantum observable.
"""
import json,hashlib
import sympy as s
from .refinement_binding import verify as verify_binding
from .adaptive_mesh import unpos
from .edge_witness import _raw,_parse,_function_wire
from .edge_transport import _domain,_rat,pullback
from .network_transport import Port,Step,_port,_uport,_step_obj,_ustep,_matrix,_relation,MAX_STEPS
from .functional_polygon_wire import _q,_uw as uni_read
from .multivariate_wire import _uw as multi_read
from .wst_scalar import unword
PROFILE="WSQIT-refined-functional-path-v1"
COMPARE="WSQIT-refined-functional-comparison-v1"
LIMIT=32_000_000

class RefinedNetwork:
    def __init__(self,binding):
        verify_binding(binding);self.raw=binding;self.obj=json.loads(binding)
        ref=self.obj["refinement"];base=ref["base"]
        parsed=_parse({r["digest"]:_raw(r["witness"]) for r in base["records"]})
        self.ports={};self.seams={}
        for f in self.obj["faces"]:
            i=unword(f["face"]);state=parsed[base["faces"][i-1]["digest"]][1]
            p=state.point
            for row in f["ports"]:
                address=Port(i,unpos(row["position"]))
                b=row["binding"]
                w=None
                if b["kind"]!="unbound-refinement-port":
                    w=(multi_read if isinstance(p,tuple) else uni_read)(row["function"],p)
                self.ports[address]=(b,w)
        for seam in ref["shared_edges"]:
            e=tuple(unpos(x) for x in seam["edge"]);fs=tuple(unword(i) for i,j in seam["incidence"])
            for i in fs:
                for j in fs:
                    if i!=j:
                        for p in e:self.seams.setdefault((i,j,p),[]).append(e)
    def locate(self,p):
        if not isinstance(p,Port) or type(p.face) is not int or type(p.position) is not tuple or any(type(x) is not int for x in p.position) or p not in self.ports:
            raise ValueError("unknown refined port")
        b,w=self.ports[p]
        if w is None:raise ValueError("Absent port is not a function")
        return b,w
    def path(self,steps):
        steps=tuple(steps)
        if not 1<=len(steps)<=MAX_STEPS or any(not isinstance(st,Step) for st in steps):raise ValueError("path length or step")
        origin=steps[0].source;_,initial=self.locate(origin)
        at=origin;current=initial;C=s.eye(len(_domain(initial)[0]));alpha=s.S.One;beta=s.S.Zero
        trace=[]
        for st in steps:
            if st.source!=at:raise ValueError("discontinuous path")
            source_binding,source=self.locate(st.source)
            target_binding,target=self.locate(st.target)
            if st.kind=="seam":
                if st.source.position!=st.target.position or (st.source.face,st.target.face,st.source.position) not in self.seams:raise ValueError("not a refined seam")
            elif st.kind=="intra-face":
                if st.source.face!=st.target.face or st.source.position==st.target.position:raise ValueError("invalid intra-face step")
            else:raise ValueError("hop kind")
            A=s.Matrix(st.matrix).applyfunc(_rat);a=_rat(st.scale);b=_rat(st.offset)
            out,res=pullback(current,target,A,a,b);_,local=pullback(source,target,A,a,b)
            C=C*A;alpha=a*alpha;beta=a*beta+b
            trace.append({"step":_step_obj(st,A,a,b),"source_binding":source_binding,"target_binding":target_binding,
                "transported":_function_wire(out),"cumulative_comparison":_relation(res),"declared_local_comparison":_relation(local)})
            current=out;at=st.target
        _,target=self.locate(at);direct,res=pullback(initial,target,C,alpha,beta)
        if direct.expr!=current.expr:raise ArithmeticError("composite mismatch")
        closed=at==origin;identity=closed and C==s.eye(C.rows) and alpha==1 and beta==0
        return {"start":_port(origin),"end":_port(at),"trace":trace,
            "composite":{"matrix":_matrix(C),"scale":_q(alpha),"offset":_q(beta)},
            "final":_function_wire(current),"endpoint_comparison":_relation(res),
            "loop":"identity-map" if identity else ("witness-invariant-nonidentity-map" if res.expr==0 else "nontrivial-witness-residual") if closed else "open-path",
            "map_invertibility":"invertible-affine" if C.rows==C.cols and C.det()!=0 and alpha!=0 else "not-invertible-affine"},current
    def record(self,steps):
        p,_=self.path(steps)
        return _raw({"profile":PROFILE,"binding_digest":hashlib.sha256(self.raw).hexdigest(),"binding":self.obj,"path":p})
    def compare(self,left,right):
        a,f=self.path(left);b,g=self.path(right)
        if a["start"]!=b["start"] or a["end"]!=b["end"]:raise ValueError("different endpoints")
        r=type(f)(f.expr-g.expr,f.point)
        return _raw({"profile":COMPARE,"binding_digest":hashlib.sha256(self.raw).hexdigest(),"binding":self.obj,
            "left":a,"right":b,"comparison":_relation(r),"same_composite_map":"yes" if a["composite"]==b["composite"] else "no"})
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw);n=RefinedNetwork(_raw(o["binding"]))
        def steps(p):return tuple(_ustep(t["step"]) for t in p["trace"])
        if o["profile"]==PROFILE:expected=n.record(steps(o["path"]))
        elif o["profile"]==COMPARE:expected=n.compare(steps(o["left"]),steps(o["right"]))
        else:raise ValueError("profile")
        if expected!=raw:raise ValueError("noncanonical refined path")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid refined path") from e
