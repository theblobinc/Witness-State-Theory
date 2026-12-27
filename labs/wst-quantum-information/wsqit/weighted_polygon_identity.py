"""Finite exact weighted polygon witnesses with explicitly declared symmetry.

Inspired by the APM grounding review, not a legacy adapter. Vertex labels,
weights and values travel together. Numeric observations do not define identity.
"""
from dataclasses import dataclass
from fractions import Fraction
import hashlib
import json
from .wst_scalar import pack

MAX_VERTICES = 128
PROFILES = frozenset(("anchored", "cyclic", "dihedral"))

@dataclass(frozen=True)
class Vertex:
    label: str
    weight: Fraction
    value: Fraction

    def __post_init__(self):
        if type(self.label) is not str or not self.label or len(self.label)>128:
            raise ValueError("vertex label")
        if type(self.weight) is not Fraction or type(self.value) is not Fraction:
            raise ValueError("exact rational carrier")

    def wire(self):
        return (self.label, pack("Q", self.weight), pack("Q", self.value))

def orbit(vertices, profile):
    """Return complete vertex records under the declared reindexing group."""
    if profile not in PROFILES or not isinstance(vertices, tuple):
        raise ValueError("profile or vertex sequence")
    if not 3 <= len(vertices) <= MAX_VERTICES or any(type(v) is not Vertex for v in vertices):
        raise ValueError("vertex count or carrier")
    if profile == "anchored":
        return (vertices,)
    out = [vertices[i:]+vertices[:i] for i in range(len(vertices))]
    if profile == "dihedral":
        rev = vertices[::-1]
        out.extend(rev[i:]+rev[:i] for i in range(len(vertices)))
    return tuple(out)

@dataclass(frozen=True)
class WeightedPolygon:
    vertices: tuple
    profile: str = "anchored"
    center: Fraction = Fraction(1)
    offset: Fraction = Fraction(1)

    def __post_init__(self):
        orbit(self.vertices, self.profile)
        if type(self.center) is not Fraction or type(self.offset) is not Fraction:
            raise ValueError("exact rational center and offset")

    def observable(self):
        return self.center - self.offset + sum((v.weight*v.value for v in self.vertices), Fraction())

    def record(self):
        seq = min(tuple(v.wire() for v in a) for a in orbit(self.vertices,self.profile))
        return {"schema":"wsqit-weighted-polygon/v1", "symmetry":self.profile,
                "center":pack("Q",self.center), "offset":pack("Q",self.offset),
                "vertices":seq}

    def canonical_bytes(self):
        return json.dumps(self.record(),sort_keys=True,separators=(",",":"),ensure_ascii=True).encode("ascii")

    def signature(self):
        return hashlib.sha256(self.canonical_bytes()).hexdigest()

    def compare(self, other):
        if type(other) is not WeightedPolygon:
            raise ValueError("polygon carrier")
        return {"same_witness":self.canonical_bytes()==other.canonical_bytes(),
                "same_observable":self.observable()==other.observable(),
                "observable_residual":pack("Q",self.observable()-other.observable())}
