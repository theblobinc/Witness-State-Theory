"""Oriented combinatorial polyhedral witnesses and explicit face gluing.

Closed oriented connected combinatorial sphere boundaries, not Euclidean
realizations. APM's face-index viewer is a reference, never a dependency.
"""
from dataclasses import dataclass
from collections import defaultdict
import hashlib,json
from .weighted_functional_identity import WeightedFunctionalPolygon,raw
from .wst_scalar import pack

MAX_FACES=64
MAX_VERTICES=128

def name(x):
    if type(x) is not str or not x or len(x)>128:raise ValueError("semantic name")
    return x

def rotations(a):
    return tuple(a[i:]+a[:i] for i in range(len(a)))

@dataclass(frozen=True)
class Face:
    id:str
    boundary:tuple
    polygon:WeightedFunctionalPolygon
    def __post_init__(self):
        name(self.id)
        if type(self.polygon) is not WeightedFunctionalPolygon or type(self.boundary) is not tuple:
            raise ValueError("face carrier")
        if len(self.boundary)!=len(self.polygon.vertices) or len(set(self.boundary))!=len(self.boundary):
            raise ValueError("simple boundary with one witness per corner")
        for v in self.boundary:name(v)
    def record(self):
        # Outward orientation is part of the cell structure, even if the
        # standalone polygon permits reflection. Only co-rotation here.
        a=tuple(raw({"corner":k,"witness":v.record()}) for k,v in zip(self.boundary,self.polygon.vertices))
        chosen=a if self.polygon.profile=="anchored" else min(rotations(a))
        return {"id":self.id,"polygon":json.loads(self.polygon.canonical_bytes()),
                "boundary":[json.loads(x) for x in chosen]}

def connected(nodes,adj):
    if not nodes:return False
    seen=set(); stack=[next(iter(nodes))]
    while stack:
        v=stack.pop()
        if v in seen:continue
        seen.add(v);stack.extend(adj[v]-seen)
    return seen==set(nodes)

@dataclass(frozen=True)
class Polyhedron:
    id:str
    faces:tuple
    def __post_init__(self):
        name(self.id)
        if type(self.faces) is not tuple or not 4<=len(self.faces)<=MAX_FACES or any(type(f) is not Face for f in self.faces):
            raise ValueError("bounded closed face collection")
        if len({f.id for f in self.faces})!=len(self.faces):raise ValueError("duplicate face")
        self.topology()
    def topology(self):
        edges=defaultdict(list); verts=set(); adjacent=defaultdict(set)
        links=defaultdict(lambda:defaultdict(set))
        link_edges=defaultdict(set)
        for f in self.faces:
            a=f.boundary
            verts.update(a)
            for i,v in enumerate(a):
                w=a[(i+1)%len(a)]; u=a[i-1]
                edges[tuple(sorted((v,w)))].append((f.id,v,w))
                # The vertex link must be a single simple cycle.
                key=tuple(sorted((u,w)))
                if key in link_edges[v]:raise ValueError("duplicate vertex-link edge")
                link_edges[v].add(key)
                links[v][u].add(w);links[v][w].add(u)
        if len(verts)>MAX_VERTICES:raise ValueError("vertex limit")
        for e,inc in edges.items():
            if len(inc)!=2 or inc[0][0]==inc[1][0] or inc[0][1:]!=inc[1][1:][::-1]:
                raise ValueError("each edge requires two opposite oriented face incidences")
            a,b=inc[0][0],inc[1][0];adjacent[a].add(b);adjacent[b].add(a)
        if not connected({f.id for f in self.faces},adjacent):raise ValueError("disconnected boundary")
        for v,g in links.items():
            if any(len(n)!=2 for n in g.values()) or not connected(set(g),g):
                raise ValueError("nonmanifold vertex link")
        chi=len(verts)-len(edges)+len(self.faces)
        if chi!=2:raise ValueError("sphere boundary profile requires Euler characteristic two")
        return {"vertices":pack("Z",len(verts)),"edges":pack("Z",len(edges)),
                "faces":pack("Z",len(self.faces)),"euler":pack("Z",chi)}
    def face(self,k):
        for f in self.faces:
            if f.id==k:return f
        raise ValueError("unknown face")
    def record(self):
        return {"profile":"wsqit-oriented-polyhedral-boundary/v1","id":self.id,
                "topology":self.topology(),"faces":[f.record() for f in sorted(self.faces,key=lambda f:f.id)]}
    def canonical_bytes(self):return raw(self.record())
    def signature(self):return hashlib.sha256(self.canonical_bytes()).hexdigest()

@dataclass(frozen=True)
class FaceGlue:
    source:Polyhedron
    target:Polyhedron
    source_face:str
    target_face:str
    pairs:tuple
    def __post_init__(self):
        if type(self.source) is not Polyhedron or type(self.target) is not Polyhedron or self.source.id==self.target.id:
            raise ValueError("distinct named cells")
        a=self.source.face(self.source_face).boundary
        b=self.target.face(self.target_face).boundary
        if type(self.pairs) is not tuple or len(a)!=len(b) or len(self.pairs)!=len(a):
            raise ValueError("matching face cardinality")
        if any(type(p) is not tuple or len(p)!=2 for p in self.pairs):raise ValueError("corner pairs")
        m=dict(self.pairs)
        if set(m)!=set(a) or set(m.values())!=set(b):raise ValueError("bijection required")
        if tuple(m[v] for v in a) not in rotations(b[::-1]):
            raise ValueError("opposite boundary orientation required")
    def record(self):
        return {"profile":"wsqit-oriented-face-glue/v1",
                "source":self.source.signature(),"target":self.target.signature(),
                "source_face":self.source_face,"target_face":self.target_face,
                "corner_pairs":sorted(self.pairs)}
    def canonical_bytes(self):return raw(self.record())
    def signature(self):return hashlib.sha256(self.canonical_bytes()).hexdigest()
