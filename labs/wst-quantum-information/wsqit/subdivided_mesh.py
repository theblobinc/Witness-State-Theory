"""Exact macroface boundary subdivision with shared lattice coordinates.
Subdivision introduces distinct collinear boundary ports, not new interior
faces or regular polygon angles. All neighboring macrofaces use the same
segment count, ensuring identical segment endpoints across common edges.
"""
from .edge_mesh import EdgeMesh,Face,planar,cubical_faces,MAX_FACES
MAX_SEGMENTS=128

def subdivide(mesh,segments):
    if type(segments) is not int or not 1<=segments<=MAX_SEGMENTS:raise ValueError("segment resource limit")
    if sum(len(f.vertices)*segments for f in mesh.faces)>262144:raise ValueError("port resource limit")
    fs=[]
    for f in mesh.faces:
        vs=[]
        for i,a in enumerate(f.vertices):
            b=f.vertices[(i+1)%len(f.vertices)]
            vs.extend(tuple((segments-k)*x+k*y for x,y in zip(a,b)) for k in range(segments))
        fs.append(Face(tuple(vs),f.label))
    return EdgeMesh(mesh.dimension,tuple(fs),mesh.basis)

def triangulate_cubical(shape):
    g=cubical_faces(shape)
    if len(g.faces)*2>MAX_FACES:raise ValueError("face limit")
    fs=[]
    for f in g.faces:
        a,b,c,d=f.vertices
        fs.extend((Face((a,b,c),f.label+(1,)),Face((a,c,d),f.label+(2,))))
    return EdgeMesh(g.dimension,tuple(fs),g.basis)

def triangle_mesh(shape):
    if len(shape)!=3:raise ValueError("rows, columns, segments required")
    return subdivide(planar(shape[0],shape[1],"triangle"),shape[2])

def cubical_triangle_mesh(shape):
    if len(shape)<3:raise ValueError("cubical shape and segments required")
    return subdivide(triangulate_cubical(shape[:-1]),shape[-1])
