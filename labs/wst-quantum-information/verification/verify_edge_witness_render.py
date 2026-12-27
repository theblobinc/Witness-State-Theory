import hashlib
import sympy as s
import xml.etree.ElementTree as E
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from geometry.render_edge_witness_svg import render
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0))
q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
raw=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))})
svg=render(raw);root=E.fromstring(svg)
ns={"s":"http://www.w3.org/2000/svg"}
assert len(root.findall("s:polygon",ns))==2
assert len(root.findall("s:line",ns))==1
assert root.find("s:line/s:title",ns).text=="Reference agreement; distinct functions"
assert "#b7791f" in svg
print("verified SVG: coincident polygon boundaries and noncollapse seam annotation")
