"""Edge-aligned polygon display complexes, separate from witness identity.
Exact lattice boundary coordinates; shared edges are explicit incidence.
Regular hexagons use a triangular lattice basis, not Cartesian coordinates.
Cubical complexes retain planar polygon faces in an arbitrary ambient dimension.
"""
from dataclasses import dataclass
from itertools import combinations,product
from math import prod,cos,sin,pi
import numpy as np
MAX_FACES=4096
@dataclass(frozen=True)
class Face:
    vertices:tuple
    label:tuple=()
@dataclass(frozen=True)
class EdgeMesh:
    dimension:int
    faces:tuple
    basis:str="cartesian"
    def __post_init__(self):
        if type(self.dimension) is not int or not 2<=self.dimension<=32 or self.basis not in ("cartesian","triangular-lattice") or (self.basis=="triangular-lattice" and self.dimension!=2):raise ValueError("domain")
        fs=tuple(self.faces)
        if not 1<=len(fs)<=MAX_FACES:raise ValueError("face count")
        keys=set()
        for f in fs:
            if not isinstance(f,Face) or len(f.vertices)<3 or len(set(f.vertices))!=len(f.vertices):raise ValueError("face")
            if any(type(v) is not tuple or len(v)!=self.dimension or any(type(x) is not int for x in v) for v in f.vertices):raise ValueError("vertex")
            key=frozenset(f.vertices)
            if key in keys:raise ValueError("duplicate face")
            keys.add(key)
        object.__setattr__(self,"faces",fs)
    def incidence(self):
        """Undirected boundary edge -> all incident face/edge ordinals."""
        out={}
        for i,f in enumerate(self.faces):
            for j,a in enumerate(f.vertices):
                b=f.vertices[(j+1)%len(f.vertices)]
                out.setdefault(tuple(sorted((a,b))),[]).append((i+1,j+1))
        return {e:tuple(v) for e,v in out.items()}
    def shared_edges(self):return {e:v for e,v in self.incidence().items() if len(v)>1}
    def display_vertices(self,f):
        if self.basis=="cartesian":return np.array(f.vertices,float)
        # x*e1+y*e2, e1=(1,0), e2=(1/2,sqrt(3)/2).
        return np.array([(x+y/2,y*3**.5/2) for x,y in f.vertices])
def planar(rows,cols,mode="square"):
    if any(type(x) is not int or x<1 for x in (rows,cols)) or rows*cols*(2 if mode in ("triangle","mixed") else 1)>MAX_FACES:raise ValueError("extent")
    fs=[]
    for i,j in product(range(cols),range(rows)):
        if mode=="hex":
            c=(i-j,i+2*j)
            vs=tuple((c[0]+x,c[1]+y) for x,y in ((1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)))
            fs.append(Face(vs,(i,j)))
        elif mode in ("square","triangle","mixed"):
            a,b,c,d=(i,j),(i+1,j),(i+1,j+1),(i,j+1)
            if mode=="triangle" or (mode=="mixed" and (i+j)%2):
                fs.extend((Face((a,b,c),(i,j,1)),Face((a,c,d),(i,j,2))))
            else:fs.append(Face((a,b,c,d),(i,j)))
        else:raise ValueError("mode")
    return EdgeMesh(2,tuple(fs),"triangular-lattice" if mode=="hex" else "cartesian")
def cubical_faces(shape):
    """All distinct unit square 2-faces of a d-dimensional cubical lattice.
    For d=3 this includes internal partitions, not only exterior surfaces.
    """
    shape=tuple(shape); d=len(shape)
    if not 2<=d<=32 or any(type(x) is not int or x<1 for x in shape):raise ValueError("shape")
    pairs=list(combinations(range(d),2))
    total=sum(prod(shape[k] if k in ij else shape[k]+1 for k in range(d)) for ij in pairs)
    if total>MAX_FACES:raise ValueError("face limit")
    fs=[]
    for i,j in pairs:
        for p in product(*(range(n if k in (i,j) else n+1) for k,n in enumerate(shape))):
            def shift(a,b):
                q=list(p);q[i]+=a;q[j]+=b;return tuple(q)
            fs.append(Face((shift(0,0),shift(1,0),shift(1,1),shift(0,1)),(i,j)+p))
    return EdgeMesh(d,tuple(fs))
def regular_polygon(sides,edge_length=1.):
    if type(sides) is not int or not 3<=sides<=128 or not np.isfinite(edge_length) or edge_length<=0:raise ValueError("polygon")
    r=edge_length/(2*sin(pi/sides))
    return np.array([(r*cos(2*pi*i/sides),r*sin(2*pi*i/sides)) for i in range(sides)])
def dock(parent,parent_edge,child_sides,child_edge=1):
    """Attach a regular CCW polygon to a CCW parent edge in reverse order.
    Equal edge lengths, opposite interiors, floating display geometry.
    """
    p=np.asarray(parent,float)
    if p.ndim!=2 or p.shape[1]!=2 or len(p)<3 or not np.isfinite(p).all():raise ValueError("parent")
    if any(type(i) is not int for i in (parent_edge,child_edge)) or not 1<=parent_edge<=len(p) or not 1<=child_edge<=child_sides:raise ValueError("edge")
    a,b=p[parent_edge-1],p[parent_edge%len(p)]
    length=np.linalg.norm(b-a)
    if length<=0:raise ValueError("degenerate edge")
    q=regular_polygon(child_sides,length); u,v=q[child_edge-1],q[child_edge%child_sides]
    z=(complex(*(a-b)))/(complex(*(v-u)))
    result=np.array([[((complex(*x)-complex(*u))*z+complex(*b)).real,((complex(*x)-complex(*u))*z+complex(*b)).imag] for x in q])
    result[child_edge-1]=b; result[child_edge%child_sides]=a
    return result
def interiors_overlap(a,b,tol=1e-9):
    """Separating axis test for convex planar polygons. Touching is allowed."""
    a,b=np.asarray(a,float),np.asarray(b,float)
    for p in (a,b):
        for e in np.roll(p,-1,axis=0)-p:
            n=np.array([-e[1],e[0]]); n=n/np.linalg.norm(n)
            x,y=a@n,b@n
            if x.max()<=y.min()+tol or y.max()<=x.min()+tol:return False
    return True
def attach_checked(polygons,parent_index,parent_edge,child_sides,child_edge=1):
    q=dock(polygons[parent_index],parent_edge,child_sides,child_edge)
    if any(interiors_overlap(p,q) for p in polygons):raise ValueError("overlap")
    return tuple(polygons)+(q,)
