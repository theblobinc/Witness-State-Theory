from wsqit.polygon_grid import *
from wsqit.multivariate_witness import parameters
from wsqit.multivariate_polygon import MultivariatePolygon
from wsqit.multivariate_wire import encode as encode_witness,signature as witness_signature
from math import prod
import json
for shape in [(5,4),(3,3,3),(2,2,2,2),(2,1,2,1,2),(1,)*32]:
    g=PolygonGrid.rectangular(shape)
    assert len(g.nodes)==prod(shape)
    assert len(g.links)==sum((d-1)*prod(shape[:i]+shape[i+1:]) for i,d in enumerate(shape))
    assert len(g.connected_components())==1
    assert decode(encode(g))==g
    assert g.connect_neighbors()==g
    assert signature(PolygonGrid(g.axes,tuple(reversed(g.nodes)),tuple(Link(e.b,e.a,e.kind) for e in reversed(g.links))))==signature(g)
g=PolygonGrid(2,(Node((-1,0),3),Node((0,0),5),Node((3,2),8))).connect_neighbors()
assert len(g.links)==1 and len(g.connected_components())==2
h=PolygonGrid(2,g.nodes,g.links+(Link(Endpoint((0,0),3),Endpoint((3,2),7),"explicit"),))
assert len(h.connected_components())==1
assert len(h.embed(5).links)==len(h.links)
assert h.embed(5).project_positions((0,1))==tuple((n.position+(1,1,1),n.position) for n in h.nodes)
assert len(set(p for _,p in PolygonGrid.rectangular((2,2,2)).project_positions((0,1))))==4
for bad in [Link(Endpoint((-1,0),4),Endpoint((0,0),1)),Link(Endpoint((-1,0),1),Endpoint((3,2),1)),Link(Endpoint((-1,0),1),Endpoint((-1,0),2))]:
    try:PolygonGrid(2,g.nodes,(bad,))
    except ValueError:pass
    else:raise AssertionError("invalid link")
x,y=parameters(2); f=MultivariatePolygon.from_ket([1,0],(2,),(0,0))
digest=witness_signature(encode_witness(f))
bound=PolygonGrid(3,(Node((1,1,1),3,digest),Node((2,1,1),6,digest))).connect_neighbors()
assert decode(encode(bound)).nodes[0].witness==digest
o=json.loads(encode(bound)); o["links"][0]["a"]["vertex"]="A"
try:decode(json.dumps(o,sort_keys=True,separators=(",",":")).encode())
except ValueError:pass
else:raise AssertionError("forged endpoint")
print("2D/3D/4D/5D/32D lattice counts, mixed polygon sizes, sparse signed coordinates, explicit connections, embedding, projection collisions, witness binding and canonical validation")
