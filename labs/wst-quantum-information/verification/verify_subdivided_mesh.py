import hashlib,json
from wsqit.subdivided_mesh import *
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble,verify
from geometry.render_edge_witness_svg import render
import xml.etree.ElementTree as E
g=triangle_mesh((1,1,3))
assert len(g.faces)==2 and all(len(f.vertices)==9 for f in g.faces)
assert len(g.shared_edges())==3
for edge,refs in g.shared_edges().items():assert len(refs)==2
h=cubical_triangle_mesh((1,1,1,3))
assert len(h.faces)==12 and all(len(f.vertices)==9 for f in h.faces)
assert len(h.shared_edges())==54
k=cubical_triangle_mesh((1,1,1,1,2))
assert k.dimension==4 and len(k.faces)==48
r=encode(FunctionalPolygon.from_ket([1,0,0,0],(2,2),0)); d=hashlib.sha256(r).hexdigest()
b={i:(d,(0,1),tuple(range(1,10))) for i in (1,2)}
raw=assemble("triangle-subdivided",(1,1,3),{d:r},b)
assert verify(raw) and len(json.loads(raw)["seams"])==3
svg=render(raw);assert len(E.fromstring(svg).findall("{http://www.w3.org/2000/svg}polygon"))==2
print("nine-port shared triangular macrofaces, 3D and 4D subdivisions, verified higher-arity functional bindings and SVG")
