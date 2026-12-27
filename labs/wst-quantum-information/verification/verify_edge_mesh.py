import numpy as np
from wsqit.edge_mesh import *
for mode in ("square","triangle","mixed","hex"):
    g=planar(3,4,mode); assert g.shared_edges()
    assert all(len(v)<=2 for v in g.incidence().values())
    ps=[g.display_vertices(f) for f in g.faces]
    for i,p in enumerate(ps):
        for q in ps[:i]:assert not interiors_overlap(p,q)
    for edge,refs in g.shared_edges().items():
        for i,j in refs:
            vs=g.faces[i-1].vertices
            assert tuple(sorted((vs[j-1],vs[j%len(vs)])))==edge
assert len(planar(3,4,"square").shared_edges())==17
assert len(planar(3,4,"triangle").shared_edges())==29
for shape,expected in [((1,1,1),6),((2,1,1),11),((1,1,1,1),24)]:
    g=cubical_faces(shape); assert len(g.faces)==expected
    assert all(len(v)>=2 for v in g.incidence().values())
p=regular_polygon(6)
for n in (3,4,5,6,7,8,12):
    q=dock(p,2,n,2)
    assert np.array_equal(q[1],p[2]) and np.array_equal(q[2],p[1])
    assert not interiors_overlap(p,q)
    assert np.allclose(np.linalg.norm(np.roll(q,-1,axis=0)-q,axis=1),1)
q=attach_checked((p,),0,1,5)
try:attach_checked(q,0,1,5)
except ValueError:pass
else:raise AssertionError("overlap accepted")
print("exact shared boundary incidence, square/triangle/mixed/hex nonoverlap, 3D/4D cubical faces, 7 mixed regular edge docking cases and overlap rejection")
