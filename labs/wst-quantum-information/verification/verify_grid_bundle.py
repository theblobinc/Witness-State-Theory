import json,hashlib
import xml.etree.ElementTree as ET
from wsqit.multivariate_polygon import MultivariatePolygon
from wsqit.multivariate_wire import encode
from wsqit.polygon_grid import PolygonGrid,Node
from wsqit.grid_witness import assemble,verify
from geometry.render_grid_svg import render
f=MultivariatePolygon.from_ket([1,0,0,0],(2,2),(0,0))
raw=encode(f); h=hashlib.sha256(raw).hexdigest()
grid=PolygonGrid(3,(Node((1,1,1),3,h),Node((2,1,1),9,h),Node((2,2,1),3,h))).connect_neighbors()
supports={(1,1,1):(0,),(2,1,1):(0,1),(2,2,1):(1,)}
b=assemble(grid,{h:raw},supports)
assert verify(b)==grid
try:assemble(grid,{h:raw},{**supports,(2,1,1):(1,)})
except ValueError:pass
else:raise AssertionError("arity forgery")
o=json.loads(b);o["bindings"][0]["support"]=["2","1"]
try:verify(json.dumps(o,sort_keys=True,separators=(",",":")).encode())
except ValueError:pass
else:raise AssertionError("forged support")
assert ET.fromstring(render(grid,(0,1,2))).tag.endswith("svg")
assert ET.fromstring(render(PolygonGrid.rectangular((2,2,2,2)),(0,1,2),{3:1})).tag.endswith("svg")
try:render(grid,(0,1))
except ValueError:pass
else:raise AssertionError("implicit slice")
print("verified functional polygon bindings, arity and tampering rejection, 3D and 4D sliced SVG views")
