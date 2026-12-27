"""Canonical native WST multivariate polygon profile.
Full polynomial coefficients and homogeneous types retained. All scalar
payloads use WST1 E/B10U; positive structural ordinals use bijective words.
"""
import json,hashlib
import sympy as s
from .multivariate_witness import MultivariateWitness,parameters,MAX_TOTAL_DEGREE
from .multivariate_polygon import MultivariatePolygon
from .functional_polygon_wire import _q,_uq,_z,_uz,_c,_uc,_term,_uterm,_raw,LIMIT
from .wst_scalar import word
PROFILE="WSQIT-functional-multivariate-polygon-QI-v1"
def _poly(p):
    return [{"powers":[_z(j) for j in m],"coefficient":_c(c)} for m,c in p.terms() if c!=0]
def _upoly(rows,xs):
    if len(rows)>1820: raise ValueError("term count")
    seen=set(); out=s.S.Zero
    for r in rows:
        m=tuple(_uz(j) for j in r["powers"])
        if len(m)!=len(xs) or any(j<0 for j in m) or sum(m)>MAX_TOTAL_DEGREE or m in seen: raise ValueError("monomial")
        seen.add(m); out+=_uc(r["coefficient"])*s.prod(x**j for x,j in zip(xs,m))
    return out
def _w(w):
    a,b=w.polynomials(); z=w.zero_type(); typ={"kind":z.kind}
    if z.degree is not None: typ.update(degree=_z(z.degree),leading=_poly(s.Poly(z.leading,*w.variables,extension=s.I)))
    return {"numerator":_poly(a),"denominator":_poly(b),"type":typ}
def _uw(o,p):
    xs=parameters(len(p)); a=_upoly(o["numerator"],xs); b=_upoly(o["denominator"],xs)
    if b==0: raise ValueError("denominator")
    w=MultivariateWitness(a/b,p)
    if _w(w)!=o: raise ValueError("forged or noncanonical function")
    return w
def _v(k,w): return {"term":[_term(x) for x in k],"witness":_w(w)}
def encode(state):
    layers,inc=state.layout()
    return _raw({"profile":PROFILE,"domain":"ordered-real-parameters","point":[_q(x) for x in state.point],
      "admissibility":"pure-Hermitian-idempotent-trace-unit-regular-local",
      "dims":[_z(d) for d in state.dims],"ordinal":"positive-bijective-one-based",
      "reference":_v(("I",)*len(state.dims),state.coordinates[("I",)*len(state.dims)]),
      "polygons":[{"support":[word(i+1) for i in a["support"]],"vertices":[_v(v["term"],v["value"]) for v in a["vertices"]],
                   "edges":[[word(i+1) for i in e] for e in a["edges"]]} for a in layers],
      "incidence":[{k:[word(i+1) for i in v] for k,v in a.items()} for a in inc]})
def decode(raw):
    if type(raw) is not bytes or len(raw)>LIMIT: raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE: raise ValueError("profile")
        p=tuple(_uq(x) for x in o["point"]); ds=tuple(_uz(d) for d in o["dims"]); vals={}
        for v in [o["reference"]]+[v for a in o["polygons"] for v in a["vertices"]]:
            k=tuple(_uterm(x) for x in v["term"])
            if k in vals: raise ValueError("duplicate vertex")
            vals[k]=_uw(v["witness"],p)
        st=MultivariatePolygon(ds,p,vals)
        if encode(st)!=raw: raise ValueError("noncanonical wire")
        return st
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e: raise ValueError("invalid wire") from e
def signature(raw):
    decode(raw); return hashlib.sha256(raw).hexdigest()
