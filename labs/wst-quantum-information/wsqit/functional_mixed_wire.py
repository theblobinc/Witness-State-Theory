"""Native WST mixed functional polygon and replayable measurement record.
Profile separation prevents local PSD semantics from being mistaken for
the existing globally regular pure-density profile.
"""
import json,hashlib
import sympy as s
from .functional_mixed import FunctionalMixed,projective_measure
from .functional_polygon_wire import _q,_uq,_z,_uz,_vertex,_uterm,_uw,_w,_germ,_ugerm,_raw,LIMIT
from .wst_scalar import word,pack_status
PROFILE="WSQIT-functional-mixed-polygon-QI-v1"
MEASUREMENT="WSQIT-functional-projective-history-v1"

def encode(p):
    layers,incidence=p.layout()
    return _raw({"profile":PROFILE,"carrier":"QI-rational-function-real-parameter",
        "admissibility":"Hermitian-trace-unit-two-sided-local-PSD",
        "point":_q(p.point),"dims":[_z(d) for d in p.dims],
        "ordinal":"positive-bijective-one-based",
        "reference":_vertex(("I",)*len(p.dims),p.coordinates[("I",)*len(p.dims)]),
        "polygons":[{"support":[word(i+1) for i in layer["support"]],
            "vertices":[_vertex(v["term"],v["value"]) for v in layer["vertices"]],
            "edges":[[word(i+1) for i in e] for e in layer["edges"]]} for layer in layers],
        "incidence":[{k:[word(i+1) for i in v] for k,v in row.items()} for row in incidence]})

def decode(raw):
    if type(raw) is not bytes or len(raw)>LIMIT: raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE: raise ValueError("profile")
        p=_uq(o["point"]); dims=tuple(_uz(d) for d in o["dims"]); vals={}
        for v in [o["reference"]]+[v for layer in o["polygons"] for v in layer["vertices"]]:
            key=tuple(_uterm(x) for x in v["term"])
            if key in vals: raise ValueError("duplicate vertex")
            vals[key]=_uw(v["witness"],p)
        state=FunctionalMixed(dims,p,vals)
        if encode(state)!=raw: raise ValueError("noncanonical mixed polygon")
        return state
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e: raise ValueError("invalid wire") from e

def measurement_history(state,projector):
    p=s.Matrix(projector)
    branches=projective_measure(state,p)
    return _raw({"profile":MEASUREMENT,"source":json.loads(encode(state)),
        "projector":[[_germ(e) for e in row] for row in p.tolist()],
        "branches":[{"label":label,"probability":_w(b.probability),
            "conditional_scope":b.status,
            "reference_outcome":pack_status("Absent") if b.probability.collapse()==0 else "possible",
            "conditional_family":pack_status("Absent") if b.state is None else json.loads(encode(b.state))}
            for label,b in zip(("projector","complement"),branches)]})
def verify_history(raw):
    if type(raw) is not bytes or len(raw)>LIMIT: raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=MEASUREMENT: raise ValueError("profile")
        state=decode(_raw(o["source"]))
        p=s.Matrix([[_ugerm(e) for e in row] for row in o["projector"]])
        if measurement_history(state,p)!=raw: raise ValueError("invalid history")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e: raise ValueError("invalid history") from e
def signature(raw):
    if json.loads(raw).get("profile")==MEASUREMENT: verify_history(raw)
    else: decode(raw)
    return hashlib.sha256(raw).hexdigest()
