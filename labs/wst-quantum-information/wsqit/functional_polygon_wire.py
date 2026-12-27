"""Canonical typed functional-polygon wire. Uses exact upstream WST1 E/B10U
scalar grammar; the digit in B10U is a profile identifier, not a numeral.
Canonical polynomial ratios use a monic denominator over Q(i).
No raw numerical JSON values; structural indices are positive ordinal words.
"""
import json,hashlib
from fractions import Fraction
import sympy as s
from .functional_witness import FunctionalWitness,rational_germ,t,MAX_DEGREE
from .functional_polygon import FunctionalPolygon
from .wst_scalar import pack,unpack,word,unword
PROFILE="WSQIT-functional-polygon-QI-v1"
LIMIT=8_000_000
def _q(x): return pack("Q",Fraction(x))
def _uq(x):
    v=unpack(x,"Q"); return s.Rational(v.numerator,v.denominator)
def _z(x): return pack("Z",int(x))
def _uz(x): return unpack(x,"Z")
def _c(x): return {"real":_q(s.re(x)),"imag":_q(s.im(x))}
def _uc(x): return _uq(x["real"])+s.I*_uq(x["imag"])
def _poly(p):
    return [{"power":_z(k[0]),"coefficient":_c(c)} for k,c in p.terms() if c!=0]
def _upoly(a):
    if len(a)>MAX_DEGREE+1: raise ValueError("degree")
    result=s.S.Zero; seen=set()
    for r in a:
        k=_uz(r["power"])
        if not 0<=k<=MAX_DEGREE or k in seen: raise ValueError("power")
        seen.add(k); result+=_uc(r["coefficient"])*t**k
    return result
def _germ(e):
    n,d=s.fraction(rational_germ(e)); p=s.Poly(n,t,extension=s.I); q=s.Poly(d,t,extension=s.I)
    lead=q.LC()
    return {"numerator":_poly(s.Poly(p.as_expr()/lead,t,extension=s.I)),
            "denominator":_poly(s.Poly(q.as_expr()/lead,t,extension=s.I))}
def _ugerm(o):
    n=_upoly(o["numerator"]); d=_upoly(o["denominator"])
    if d==0: raise ValueError("denominator")
    return rational_germ(n/d)
def _type(w):
    z=w.zero_type()
    out={"kind":z.kind}
    if z.order is not None: out.update(order=_z(z.order),leading=_c(z.lead))
    if z.attribution: out["attribution"]=[{"name":name,"order":_z(k)} for name,k in z.attribution]
    return out
def _w(w):
    return {"germ":_germ(w.expr),"type":_type(w),"factors":[{"name":name,"germ":_germ(f),"power":_z(k)} for name,f,k in w.factors]}
def _uw(o,p):
    w=FunctionalWitness(_ugerm(o["germ"]),p,tuple((f["name"],_ugerm(f["germ"]),_uz(f["power"])) for f in o["factors"]))
    if _w(w)!=o: raise ValueError("forged or noncanonical function witness")
    return w
def _term(x):
    if x=="I": return "I"
    if x.startswith("D"): return "D:"+word(int(x[1:]))
    i,j=map(int,x[1:].split(":")); return x[0]+":"+word(i+1)+":"+word(j+1)
def _uterm(x):
    a=x.split(":")
    if a==["I"]: return "I"
    if len(a)==2 and a[0]=="D": return "D"+str(unword(a[1]))
    if len(a)==3 and a[0] in ("S","A"): return a[0]+str(unword(a[1])-1)+":"+str(unword(a[2])-1)
    raise ValueError("term")
def _vertex(key,w): return {"term":[_term(x) for x in key],"witness":_w(w)}
def _raw(o):
    b=json.dumps(o,sort_keys=True,separators=(",",":"),ensure_ascii=True,allow_nan=False).encode("ascii")
    if len(b)>LIMIT: raise ValueError("wire limit")
    return b
def encode(p):
    layers,incidence=p.layout()
    return _raw({"profile":PROFILE,"carrier":"QI-rational-function-real-parameter",
        "admissibility":"pure-Hermitian-idempotent-trace-unit",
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
        f=FunctionalPolygon(dims,p,vals)
        if encode(f)!=raw: raise ValueError("noncanonical polygon")
        return f
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e: raise ValueError("invalid wire") from e
def signature(raw):
    decode(raw); return hashlib.sha256(raw).hexdigest()
