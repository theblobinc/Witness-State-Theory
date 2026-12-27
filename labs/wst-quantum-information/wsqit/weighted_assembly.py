"""Finite named polyhedral assembly with explicit incidence quotient.

No geometric embedding, manifold claim, or implicit gluing by equal values.
APM is a conceptual reference only.
"""
from collections import defaultdict
from dataclasses import dataclass
import hashlib
from .weighted_polyhedron import Polyhedron
from .weighted_face_transport import FaceTransport
from .weighted_functional_identity import raw
from .wst_scalar import pack

MAX_CELLS=16
MAX_GLUES=32

class Partition:
    def __init__(self,items):
        self.parent={x:x for x in items}
    def root(self,x):
        while x!=self.parent[x]:
            self.parent[x]=self.parent[self.parent[x]]
            x=self.parent[x]
        return x
    def join(self,a,b):
        a,b=self.root(a),self.root(b)
        if a!=b:self.parent[max(a,b)]=min(a,b)
    def classes(self):
        d=defaultdict(list)
        for x in sorted(self.parent):d[self.root(x)].append(x)
        return tuple(sorted(tuple(v) for v in d.values()))

def edge(cell,a,b):
    return (cell,*sorted((a,b)))

@dataclass(frozen=True)
class Assembly:
    cells:tuple
    transports:tuple

    def __post_init__(self):
        if type(self.cells) is not tuple or not 1<=len(self.cells)<=MAX_CELLS or any(type(c) is not Polyhedron for c in self.cells):
            raise ValueError("bounded cells")
        if len({c.id for c in self.cells})!=len(self.cells):raise ValueError("duplicate cell")
        if type(self.transports) is not tuple or len(self.transports)>MAX_GLUES or any(type(t) is not FaceTransport for t in self.transports):
            raise ValueError("bounded transports")
        self.incidence()

    def incidence(self):
        cells={c.id:c for c in self.cells}
        vertices=set(); edges=set(); faces=set()
        for c in self.cells:
            for f in c.faces:
                faces.add((c.id,f.id))
                vertices.update((c.id,v) for v in f.boundary)
                edges.update(edge(c.id,a,b) for a,b in zip(f.boundary,f.boundary[1:]+f.boundary[:1]))
        V,E,F=Partition(vertices),Partition(edges),Partition(faces)
        used=set()
        for t in self.transports:
            g=t.glue; a,b=g.source.id,g.target.id
            if a not in cells or b not in cells or cells[a].canonical_bytes()!=g.source.canonical_bytes() or cells[b].canonical_bytes()!=g.target.canonical_bytes():
                raise ValueError("glue cell identity mismatch")
            fa,fb=(a,g.source_face),(b,g.target_face)
            if fa in used or fb in used:raise ValueError("face already attached")
            used.update((fa,fb)); F.join(fa,fb)
            m=dict(g.pairs); cycle=g.source.face(g.source_face).boundary
            for u,v in g.pairs:V.join((a,u),(b,v))
            for u,v in zip(cycle,cycle[1:]+cycle[:1]):
                E.join(edge(a,u,v),edge(b,m[u],m[v]))
        vc,ec,fc=V.classes(),E.classes(),F.classes()
        # No chain of attachments may identify distinct local vertices/edges.
        for cls in vc+ec:
            if len({x[0] for x in cls})!=len(cls):
                raise ValueError("noninjective local incidence quotient")
        # Equal endpoint classes alone are not an edge identification.
        for cls in ec:
            ends={tuple(sorted((V.root((a,u)),V.root((a,v))))) for a,u,v in cls}
            if len(ends)!=1:raise ValueError("inconsistent quotient endpoints")
        return vc,ec,fc,tuple(sorted(faces-used))

    def record(self):
        vc,ec,fc,boundary=self.incidence()
        rows=[t.record() for t in self.transports]
        rows.sort(key=raw)
        counts={"vertices":len(vc),"edges":len(ec),"faces":len(fc),"cells":len(self.cells),"unattached_faces":len(boundary)}
        return {"profile":"wsqit-named-polyhedral-assembly/v1",
                "cells":[c.record() for c in sorted(self.cells,key=lambda c:c.id)],
                "transports":rows,"vertex_classes":vc,"edge_classes":ec,"face_classes":fc,
                "unattached_faces":boundary,
                "counts":{k:pack("Z",v) for k,v in counts.items()},
                "all_attached_corners_functional_match":all(r["all_corners_functional_match"] for r in rows),
                "all_attached_corners_collapse_match":all(r["all_corners_collapse_match"] for r in rows)}

    def canonical_bytes(self):return raw(self.record())
    def signature(self):return hashlib.sha256(self.canonical_bytes()).hexdigest()
