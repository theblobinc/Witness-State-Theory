import hashlib,json
from wsqit.edge_mesh import planar,cubical_faces
from wsqit.adaptive_mesh import refine,record,verify,candidates,edge,double,midpoint,unpos
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.wst_scalar import unpack,pack_status
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
# Exact refinement of 2D, 3D, 4D lattice faces, including edges with >2 incidences.
for m in (planar(2,2,"triangle"),planar(2,2,"hex"),cubical_faces((1,1,1)),cubical_faces((1,1,1,1))):
    e=next(iter(m.shared_edges()))
    old=m.incidence()[e]
    g=refine(m,(e,))
    assert len(g.faces)==len(m.faces)
    assert sum(len(f.vertices) for f in g.faces)==sum(len(f.vertices) for f in m.faces)+len(old)
    for x in e:
        assert len(g.incidence()[edge(double(x),midpoint(*e))])==len(old)
    assert all(double(p) in g.faces[i].vertices for i,f in enumerate(m.faces) for p in f.vertices)
    reject(lambda:refine(m,(e,e)))
a=(1-t*t)/(1+t*t);b=2*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,2,3)),2:(j,(0,),(1,2,3))})
e=next(iter(planar(1,1,"triangle").shared_edges()))
# Refine just one child in a subsequent round.
c=edge(double(e[0]),midpoint(*e))
raw=record(bundle,((e,),(c,)));o=json.loads(raw)
assert verify(raw)
assert unpack(o["coordinate_scale"],"Z")==4 and len(o["shared_edges"])==3
assert [len(f["ports"]) for f in o["faces"]]==[5,5]
base=json.loads(bundle)
for f,old in zip(o["faces"],base["faces"]):
    orig=[p for p in f["ports"] if p["binding"]["kind"]=="original-witness-port"]
    new=[p for p in f["ports"] if p["binding"]["kind"]=="unbound-refinement-port"]
    assert len(orig)==3 and len(new)==2
    for p in orig:
        b=p["binding"];assert b["record_digest"]==old["digest"]
        assert tuple(4*x for x in unpos(b["original_position"]))==unpos(p["position"])
        assert b["witness_port"]==old["ports"][old["vertices"].index(b["original_position"])]
    assert all(p["binding"]["status"]==pack_status("Absent") for p in new)
assert record(bundle,((e[::-1],),(c[::-1],)))==raw
assert set(candidates(bundle))<=set(planar(1,1,"triangle").shared_edges())
for mode in ("scale","binding","ancestry","edge"):
    v=json.loads(raw)
    if mode=="scale":v["coordinate_scale"]=v["rounds"][0]["coordinate_scale"]
    elif mode=="binding":v["faces"][0]["ports"][1]["binding"]={"kind":"forged"}
    elif mode=="ancestry":v["base_digest"]="forged"
    else:v["shared_edges"].pop()
    reject(lambda:verify(json.dumps(v,sort_keys=True,separators=(",",":")).encode()))
reject(lambda:record(bundle,((edge((99,99),(100,100)),),)))
print("conforming local refinement in 2D/3D/4D, repeated midpoint splits, immutable original bindings, explicit absent new ports and replay rejection")
