"""Conforming local boundary refinement with immutable witness ancestry."""
import json,hashlib
from .edge_mesh import EdgeMesh,Face
from .edge_witness import verify as verify_base,_mesh,_raw,_uz
from .wst_scalar import pack,word,pack_status
PROFILE="WSQIT-adaptive-boundary-refinement-v1"
LIMIT=32_000_000
def z(n):return pack("Z",n)
def pos(p):return [z(x) for x in p]
def unpos(p):return tuple(_uz(x) for x in p)
def edge(a,b):return tuple(sorted((a,b)))
def double(p):return tuple(2*x for x in p)
def midpoint(a,b):return tuple(x+y for x,y in zip(a,b))
def edgeobj(e):return [pos(p) for p in e]
def unedge(e):return tuple(unpos(p) for p in e)
def refine(mesh,edges):
    chosen=set()
    for e in edges:
        if len(e)!=2 or any(type(p) is not tuple or len(p)!=mesh.dimension or any(type(x) is not int for x in p) for p in e):raise ValueError("edge coordinates")
        k=edge(*e)
        if k in chosen:raise ValueError("duplicate edge")
        chosen.add(k)
    inc=mesh.incidence()
    if not chosen or not chosen<=set(inc):raise ValueError("unknown or empty selection")
    if sum(len(f.vertices) for f in mesh.faces)+sum(len(inc[e]) for e in chosen)>262144:raise ValueError("port limit")
    faces=[]
    for f in mesh.faces:
        vs=[]
        for i,a in enumerate(f.vertices):
            b=f.vertices[(i+1)%len(f.vertices)]
            vs.append(double(a))
            if edge(a,b) in chosen:vs.append(midpoint(a,b))
        faces.append(Face(tuple(vs),f.label))
    result=EdgeMesh(mesh.dimension,tuple(faces),mesh.basis)
    expected={}
    for e,refs in inc.items():
        a,b=e;ids=tuple(sorted(i for i,j in refs))
        children=(edge(double(a),midpoint(a,b)),edge(midpoint(a,b),double(b))) if e in chosen else (edge(double(a),double(b)),)
        for c in children:
            if c in expected:raise ValueError("ambiguous geometric segment")
            expected[c]=ids
    actual={e:tuple(sorted(i for i,j in rs)) for e,rs in result.incidence().items()}
    if expected!=actual:raise ArithmeticError("nonconforming refinement")
    return result
def candidates(bundle):
    verify_base(bundle);o=json.loads(bundle)
    return tuple(unedge(seam["edge"]) for seam in o["seams"] if any(ep["relation"]["kind"]=="distinct-function" for c in seam["comparisons"] for ep in c["endpoints"]))
def record(bundle,rounds):
    verify_base(bundle);o=json.loads(bundle);m=o["mesh"]
    mesh=_mesh(m["mode"],tuple(_uz(d) for d in m["shape"]))
    rounds=tuple(rounds)
    if not 1<=len(rounds)<=8:raise ValueError("refinement rounds")
    bindings=[]
    for i,f in enumerate(o["faces"],1):
        bindings.append({unpos(p):{"kind":"original-witness-port","face":word(i),"original_position":p,"witness_port":port,"record_digest":f["digest"],"support":f["support"]} for p,port in zip(f["vertices"],f["ports"])})
    trace=[]
    for requested in rounds:
        chosen=tuple(sorted(edge(*e) for e in requested))
        mesh=refine(mesh,chosen)
        for i,f in enumerate(mesh.faces):
            previous={double(p):b for p,b in bindings[i].items()}
            bindings[i]={p:previous.get(p,{"kind":"unbound-refinement-port","status":pack_status("Absent")}) for p in f.vertices}
        trace.append({"selected_edges":[edgeobj(e) for e in chosen],"coordinate_scale":z(2**(len(trace)+1)),"port_count":z(sum(len(f.vertices) for f in mesh.faces))})
    return _raw({"profile":PROFILE,"base_digest":hashlib.sha256(bundle).hexdigest(),"base":o,
      "coordinate_scale":z(2**len(rounds)),"rounds":trace,
      "faces":[{"face":word(i+1),"ports":[{"position":pos(p),"binding":bindings[i][p]} for p in f.vertices]} for i,f in enumerate(mesh.faces)],
      "shared_edges":[{"edge":edgeobj(e),"incidence":[[word(i),word(j)] for i,j in refs]} for e,refs in sorted(mesh.shared_edges().items())],
      "semantics":"refined-geometry-only-original-functional-bindings-preserved"})
from .verification_cache import verified_bytes

@verified_bytes
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE:raise ValueError("profile")
        rounds=tuple(tuple(unedge(e) for e in r["selected_edges"]) for r in o["rounds"])
        if record(_raw(o["base"]),rounds)!=raw:raise ValueError("noncanonical refinement")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid refinement") from e
