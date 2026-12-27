"""Lift an existing verified transport path into refined geometry.

The original computation is replayed against its original bundle; the
coordinate lift verifies surviving ports and seam incidence. No new edge
transport is invented and no original path is rewritten.
"""
import hashlib,json
from .adaptive_mesh import verify as verify_refinement,unpos,pos
from .network_transport import verify as verify_path,PROFILE as PATH,_uport
from .edge_witness import _raw
from .wst_scalar import word,unword,unpack
PROFILE="WSQIT-refinement-transport-lift-v1"
LIMIT=32_000_000
def lift(refinement,path):
    verify_refinement(refinement);verify_path(path)
    r=json.loads(refinement);p=json.loads(path)
    if p["profile"]!=PATH or p["bundle"]!=r["base"]:raise ValueError("original path bundle mismatch")
    scale=unpack(r["coordinate_scale"],"Z")
    faces={unword(f["face"]):{unpos(v["position"]):v["binding"] for v in f["ports"]} for f in r["faces"]}
    seams=[]
    for e in r["shared_edges"]:
        seams.append((tuple(unpos(v) for v in e["edge"]),{unword(i) for i,j in e["incidence"]}))
    def port(o):
        q=_uport(o);new=tuple(scale*x for x in q.position)
        b=faces[q.face].get(new)
        if not b or b["kind"]!="original-witness-port" or unpos(b["original_position"])!=q.position:
            raise ValueError("original port lost")
        return q,new,{"face":word(q.face),"position":pos(new),"original":o,"binding":b}
    steps=[]
    for t in p["path"]["trace"]:
        st=t["step"];a,x,source=port(st["source"]);b,y,target=port(st["target"])
        if st["kind"]=="seam":
            matches=[e for e,fs in seams if x in e and y==x and {a.face,b.face}<=fs]
            if not matches:raise ValueError("refined seam lost")
        else:matches=[]
        steps.append({"source":source,"target":target,"kind":st["kind"],
            "surviving_seams":[[pos(v) for v in e] for e in matches]})
    return _raw({"profile":PROFILE,"refinement_digest":hashlib.sha256(refinement).hexdigest(),
        "path_digest":hashlib.sha256(path).hexdigest(),"refinement":r,"original_path":p,
        "lifted_steps":steps,"semantics":"original-computation-preserved-geometric-lift-only"})
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE or lift(_raw(o["refinement"]),_raw(o["original_path"]))!=raw:raise ValueError("noncanonical lift")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid lift") from e
