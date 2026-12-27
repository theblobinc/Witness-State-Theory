"""Verified edge-aligned functional witness assemblies.
The ordered mesh faces are generated from a declared exact lattice profile.
Each face binds a full support polygon, with an explicit cyclic port map.
Shared geometry alone does not identify functions or induce quantum coupling.
"""
import json,hashlib
from .edge_mesh import planar,cubical_faces
from .functional_polygon_wire import decode as pure_decode,PROFILE as PURE,_w as uni_wire
from .functional_mixed_wire import decode as mixed_decode,PROFILE as MIXED
from .multivariate_wire import decode as multi_decode,PROFILE as MULTI,_w as multi_wire
from .multivariate_witness import MultivariateWitness
from .functional_witness import FunctionalWitness
from .wst_scalar import pack,unpack,word,unword

PROFILE="WSQIT-shared-edge-functional-mesh-v1"
LIMIT=32_000_000
def _raw(o):
    b=json.dumps(o,sort_keys=True,separators=(",",":"),ensure_ascii=True,allow_nan=False).encode("ascii")
    if len(b)>LIMIT:raise ValueError("wire limit")
    return b
def _z(x):return pack("Z",x)
def _uz(x):return unpack(x,"Z")
def _pos(v):return [_z(x) for x in v]
def _mesh(mode,shape):
    if mode=="cubical":return cubical_faces(shape)
    if mode in ("triangle-subdivided","cubical-triangle-subdivided"):
        from .subdivided_mesh import triangle_mesh,cubical_triangle_mesh
        return (triangle_mesh if mode=="triangle-subdivided" else cubical_triangle_mesh)(shape)
    if mode not in ("square","triangle","mixed","hex") or len(shape)!=2:raise ValueError("mesh profile")
    return planar(*shape,mode)
def _function_wire(w):return multi_wire(w) if isinstance(w,MultivariateWitness) else uni_wire(w)
def _compare(a,b):
    # Different parameter domains cannot be compared without an explicit pullback.
    if type(a)!=type(b) or a.point!=b.point:
        return {"kind":"incompatible-domain","reason":"explicit-pullback-required"}
    cls=type(a)
    r=cls(a.expr-b.expr,a.point)
    return {"kind":"identical-function" if r.expr==0 else "distinct-function",
            "reference_agreement":r.collapse()==0 and "agrees" or "differs",
            "residual":_function_wire(r)}
def _parse(records):
    out={}
    for h,raw in records.items():
        if type(raw) is not bytes or hashlib.sha256(raw).hexdigest()!=h:raise ValueError("digest mismatch")
        obj=json.loads(raw); decoder={PURE:pure_decode,MIXED:mixed_decode,MULTI:multi_decode}.get(obj.get("profile"))
        if decoder is None:raise ValueError("unsupported witness")
        state=decoder(raw)
        out[h]=(obj,state,{tuple(p["support"]):tuple(tuple(v["term"]) for v in p["vertices"]) for p in state.layout()[0]})
    return out
def assemble(mode,shape,records,bindings):
    """bindings: face ordinal -> (record digest, support tuple, cyclic vertex ordinals).
    A port map may rotate/reverse order but never drop or duplicate a vertex.
    """
    shape=tuple(shape); mesh=_mesh(mode,shape)
    if set(bindings)!=set(range(1,len(mesh.faces)+1)):raise ValueError("face binding coverage")
    if set(records)!={b[0] for b in bindings.values()}:raise ValueError("record coverage")
    parsed=_parse(records); bound={}; rows=[]
    for i,f in enumerate(mesh.faces,1):
        h,support,ports=bindings[i];support=tuple(support);ports=tuple(ports); m=len(f.vertices)
        if any(type(k) is not int or k<0 for k in support):raise ValueError("support")
        terms=parsed[h][2].get(support)
        if terms is None or len(terms)!=m or len(ports)!=m or any(type(k) is not int for k in ports) or set(ports)!=set(range(1,m+1)):raise ValueError("arity or port coverage")
        if any((ports[(j+1)%m]-ports[j])%m not in (1,m-1) for j in range(m)):raise ValueError("port map must preserve cyclic adjacency")
        state=parsed[h][1];bound[i]={p:(terms[k-1],state.coordinates[terms[k-1]]) for p,k in zip(f.vertices,ports)}
        rows.append({"face":word(i),"vertices":[_pos(p) for p in f.vertices],"digest":h,"support":[word(k+1) for k in support],"ports":[word(k) for k in ports]})
    seams=[]
    for edge,refs in sorted(mesh.shared_edges().items()):
        comparisons=[]
        # Pair all incidences in higher-dimensional complexes, not just two faces.
        for k,(i,_) in enumerate(refs):
            for j,_ in refs[k+1:]:
                endpoints=[]
                for p in edge:
                    ta,a=bound[i][p];tb,b=bound[j][p]
                    from .functional_polygon_wire import _term
                    endpoints.append({"position":_pos(p),"left_term":[_term(t) for t in ta],"right_term":[_term(t) for t in tb],"relation":_compare(a,b)})
                comparisons.append({"left":word(i),"right":word(j),"endpoints":endpoints})
        seams.append({"edge":[_pos(p) for p in edge],"incidence":[[word(i),word(j)] for i,j in refs],"comparisons":comparisons})
    return _raw({"profile":PROFILE,"mesh":{"mode":mode,"shape":[_z(d) for d in shape],"dimension":_z(mesh.dimension),"basis":mesh.basis},
                 "records":[{"digest":h,"witness":parsed[h][0]} for h in sorted(parsed)],"faces":rows,"seams":seams})
from .verification_cache import verified_bytes

@verified_bytes
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE:raise ValueError("profile")
        records={r["digest"]:_raw(r["witness"]) for r in o["records"]}
        bindings={unword(f["face"]):(f["digest"],tuple(unword(i)-1 for i in f["support"]),tuple(unword(i) for i in f["ports"])) for f in o["faces"]}
        m=o["mesh"]
        if assemble(m["mode"],tuple(_uz(d) for d in m["shape"]),records,bindings)!=raw:raise ValueError("noncanonical seam bundle")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid bundle") from e
