"""Exact rational-complex matrix serialization, distinct from floating approximations.
This codec alone does not certify density admissibility."""
from fractions import Fraction
import json,hashlib
def component(x):
    if type(x) not in (int,Fraction): raise TypeError("exact rational required")
    q=Fraction(x); return [q.numerator,q.denominator]
def encode(matrix,dims):
    dims=tuple(dims)
    if not dims or any(type(d) is not int or d<2 for d in dims): raise ValueError("dimensions")
    from math import prod
    n=prod(dims)
    if len(matrix)!=n or any(len(row)!=n for row in matrix): raise ValueError("shape")
    obj={"version":"WSQIT-QC-1","carrier":"Q(i)","basis":"computational-big-endian","dims":list(dims),"entries":[[[component(z[0]),component(z[1])] for z in row] for row in matrix]}
    return json.dumps(obj,sort_keys=True,separators=(",",":"),allow_nan=False).encode("ascii")
def decode(raw):
    if type(raw) is not bytes or len(raw)>8_000_000: raise ValueError("wire limit")
    o=json.loads(raw)
    m=tuple(tuple(tuple(Fraction(*q) for q in z) for z in row) for row in o["entries"])
    dims=tuple(o["dims"])
    if encode(m,dims)!=raw: raise ValueError("noncanonical or unsupported record")
    return m,dims
def signature(raw):
    decode(raw); return hashlib.sha256(raw).hexdigest()
