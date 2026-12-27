"""Explicit scalar bindings for newly refined mesh ports.

Midpoint interpolation is a declared construction, not an observed value,
a new density coordinate, or a physical law. Unselected ports remain Absent.
"""
import json,hashlib
import sympy as s
from .adaptive_mesh import verify as verify_refinement,refine,unpos,pos,unedge,edge,double,midpoint
from .edge_witness import _raw,_mesh,_uz,_parse,_function_wire
from .edge_transport import _locate
from .wst_scalar import word,unword,pack_status,pack
PROFILE="WSQIT-refinement-derived-bindings-v1"
LIMIT=32_000_000
MAX_PROPOSALS=4096
def digest(o):return hashlib.sha256(_raw(o)).hexdigest()
def _proposal(r,i,p):
    return {"round":word(r),"face":word(i),"position":pos(p),"rule":"declared-midpoint-affine"}
def derive(refinement,proposals):
    verify_refinement(refinement);o=json.loads(refinement);base=o["base"];m=base["mesh"]
    mesh=_mesh(m["mode"],tuple(_uz(d) for d in m["shape"]))
    proposals=tuple(proposals)
    if len(proposals)>MAX_PROPOSALS:raise ValueError("proposal limit")
    requested=set()
    for r,i,p in proposals:
        if type(r) is not int or not 1<=r<=len(o["rounds"]) or type(i) is not int or not 1<=i<=len(mesh.faces) or type(p) is not tuple or len(p)!=mesh.dimension or any(type(x) is not int for x in p):raise ValueError("proposal address")
        if (r,i,p) in requested:raise ValueError("duplicate proposal")
        requested.add((r,i,p))
    parsed=_parse({x["digest"]:_raw(x["witness"]) for x in base["records"]})
    values={}
    for i,f in enumerate(mesh.faces,1):
        for p in f.vertices:
            term,w=_locate(base,i,p,parsed)
            source=base["faces"][i-1]
            values[i,p]=(w,{"kind":"original-witness-port","face":word(i),"position":pos(p),
                "record_digest":source["digest"],"witness_port":source["ports"][source["vertices"].index(pos(p))]})
    history=[];used=set()
    for r,step in enumerate(o["rounds"],1):
        chosen={unedge(e) for e in step["selected_edges"]}
        new=refine(mesh,tuple(sorted(chosen)))
        previous=values;values={(i,double(p)):v for (i,p),v in previous.items()}
        for i,f in enumerate(mesh.faces,1):
            for k,a in enumerate(f.vertices):
                b=f.vertices[(k+1)%len(f.vertices)]
                if edge(a,b) not in chosen:continue
                p=midpoint(a,b);key=(r,i,p)
                if key not in requested:continue
                used.add(key)
                aa,bb=sorted((a,b))
                if (i,aa) not in previous or (i,bb) not in previous:raise ValueError("unbound parent port")
                wa,ba=previous[i,aa];wb,bbind=previous[i,bb]
                if type(wa)!=type(wb) or wa.point!=wb.point:raise ValueError("incompatible parent domains")
                w=type(wa)((wa.expr+wb.expr)/2,wa.point)
                ev={"proposal":_proposal(r,i,p),"parents":[{"position":pos(q),"binding_digest":digest(bd),"function":_function_wire(v)} for q,v,bd in ((aa,wa,ba),(bb,wb,bbind))],
                    "function":_function_wire(w),"scope":"derived-scalar-interface-not-density-coordinate"}
                h=digest(ev);history.append(dict(ev,digest=h))
                values[i,p]=(w,{"kind":"derived-refinement-port","derivation_digest":h})
        mesh=new
    if used!=requested:raise ValueError("proposal is not a newly introduced port")
    faces=[]
    for i,f in enumerate(mesh.faces,1):
        rows=[]
        for p in f.vertices:
            if (i,p) in values:
                w,b=values[i,p];rows.append({"position":pos(p),"binding":b,"function":_function_wire(w)})
            else:rows.append({"position":pos(p),"binding":{"kind":"unbound-refinement-port","status":pack_status("Absent")}})
        faces.append({"face":word(i),"ports":rows})
    return _raw({"profile":PROFILE,"refinement_digest":hashlib.sha256(refinement).hexdigest(),"refinement":o,
        "proposals":[_proposal(*p) for p in sorted(requested)],"derivations":history,"faces":faces,
        "semantics":"declared-affine-scalar-derivation-no-physical-inference"})
from .verification_cache import verified_bytes

@verified_bytes
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE:raise ValueError("profile")
        proposals=[(unword(p["round"]),unword(p["face"]),unpos(p["position"])) for p in o["proposals"]]
        if derive(_raw(o["refinement"]),proposals)!=raw:raise ValueError("noncanonical derived bindings")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid binding evidence") from e
