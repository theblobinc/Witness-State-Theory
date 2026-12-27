"""Exact corner-wise transport across a declared oriented polyhedral face glue.

The reference APM supplies conceptual face incidence, not the implementation.
Transport is mathematical pullback, not physical transmission or bonding.
"""
from dataclasses import dataclass
from fractions import Fraction
import hashlib
import sympy as s
from .weighted_polyhedron import FaceGlue
from .weighted_functional_identity import raw
from .multivariate_witness import MultivariateWitness
from .multivariate_wire import _q,_w
from .edge_transport import pullback

def weighted(face,key):
    v=face.polygon.vertices[face.boundary.index(key)]
    return MultivariateWitness(s.Rational(v.weight)*v.witness.expr,face.polygon.point)

def relation(r):
    return {"functional_match":r.zero_type().kind=="identically-vanishing",
            "collapse_match":r.collapse()==0,"residual":_w(r)}

@dataclass(frozen=True)
class FaceTransport:
    glue:FaceGlue
    matrix:tuple
    scale:Fraction=Fraction(1)
    offset:Fraction=Fraction(0)

    def __post_init__(self):
        if type(self.glue) is not FaceGlue:raise ValueError("oriented glue required")
        a,b=self.faces()
        if type(self.matrix) is not tuple or len(self.matrix)!=len(a.polygon.point):
            raise ValueError("domain map rows")
        if any(type(r) is not tuple or len(r)!=len(b.polygon.point) or any(type(x) is not Fraction for x in r) for r in self.matrix):
            raise ValueError("exact rectangular domain map")
        if type(self.scale) is not Fraction or type(self.offset) is not Fraction:
            raise ValueError("exact affine value map")

    def faces(self):
        g=self.glue
        return g.source.face(g.source_face),g.target.face(g.target_face)

    def record(self):
        a,b=self.faces()
        rows=[]; transported=[]; targets=[]
        for u,v in sorted(self.glue.pairs):
            src=weighted(a,u); dst=weighted(b,v)
            out,residual=pullback(src,dst,self.matrix,self.scale,self.offset)
            rows.append({"source_corner":u,"target_corner":v,"transported":_w(out),**relation(residual)})
            transported.append(out.expr); targets.append(dst.expr)
        # The corner sum is deliberately separate from the face's own center
        # and offset; a per-corner affine offset acts once at every corner.
        point=b.polygon.point
        corner_sum=MultivariateWitness(s.Add(*transported)-s.Add(*targets),point)
        # Face aggregate is a separate operation, with its affine offset applied once.
        face_out,face_res=pullback(a.polygon.observable(),b.polygon.observable(),
                                  self.matrix,self.scale,self.offset)
        return {"profile":"wsqit-oriented-face-functional-transport/v1",
                "glue":self.glue.record(),
                "matrix":[[_q(s.Rational(x)) for x in r] for r in self.matrix],
                "scale":_q(s.Rational(self.scale)),"offset":_q(s.Rational(self.offset)),
                "corners":rows,
                "all_corners_functional_match":all(r["functional_match"] for r in rows),
                "all_corners_collapse_match":all(r["collapse_match"] for r in rows),
                "corner_sum_relation":relation(corner_sum),
                "aggregate_transport":{"transported":_w(face_out),**relation(face_res)}}

    def canonical_bytes(self):return raw(self.record())
    def signature(self):return hashlib.sha256(self.canonical_bytes()).hexdigest()
