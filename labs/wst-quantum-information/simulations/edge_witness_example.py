"""Generate two actual functional qubit polygons with a shared boundary."""
from pathlib import Path
import hashlib
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from geometry.render_edge_witness_svg import render

def main():
    a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
    r=encode(FunctionalPolygon.from_ket([a,b],(2,),0))
    q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
    h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
    raw=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))})
    p=Path("geometry/examples");p.mkdir(exist_ok=True)
    (p/"shared-edge-functional.json").write_bytes(raw)
    (p/"shared-edge-functional.svg").write_text(render(raw))
    print("generated verified shared-edge functional mesh and SVG")
if __name__=="__main__":main()
