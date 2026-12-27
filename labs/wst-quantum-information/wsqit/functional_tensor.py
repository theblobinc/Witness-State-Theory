"""Exact finite tensor contraction over bound polygon witness ports.
Declared index sharing, not geometric adjacency, defines contraction.
All coefficients share a parameter carrier and reference point.
"""
import json,hashlib,itertools
from math import prod
from .network_transport import Network,Port,_port,_uport
from .refined_network import RefinedNetwork
from .edge_witness import _raw,_function_wire
from .wst_scalar import pack,unpack,word,unword
PROFILE="WSQIT-functional-tensor-contraction-v1"
MAX_AXES=16
MAX_ENTRIES=4096
MAX_FACTORS=32
LIMIT=32_000_000

def _keys(axes,sizes):
    if prod(sizes[a] for a in axes)>MAX_ENTRIES:raise ValueError("tensor extent limit")
    return itertools.product(*(range(1,sizes[a]+1) for a in axes))
def _table(axes,vals):
    return {"axes":list(axes),"entries":[{"index":[word(i) for i in k],"function":_function_wire(w)} for k,w in sorted(vals.items())]}
def _hash(obj):return hashlib.sha256(_raw(obj)).hexdigest()
def contract(bundle,dimensions,factors,output,elimination,refined=False):
    """factors: ordered (axis names, complete index -> bound Port) pairs.
    output: ordered free axes; elimination: explicit order of summed axes.
    """
    if type(refined) is not bool:raise ValueError("profile flag")
    net=RefinedNetwork(bundle) if refined else Network(bundle)
    sizes=dict(dimensions);output=tuple(output);elimination=tuple(elimination);factors=tuple(factors)
    if not 1<=len(sizes)<=MAX_AXES or any(type(a) is not str or not a or len(a)>64 or type(d) is not int or not 1<=d<=64 for a,d in sizes.items()):raise ValueError("dimensions")
    if len(set(output+elimination))!=len(output+elimination) or set(output+elimination)!=set(sizes):raise ValueError("axis partition")
    if not 1<=len(factors)<=MAX_FACTORS:raise ValueError("factor count")
    tables=[];source=[];domain=None;used=set()
    for axes,ports in factors:
        axes=tuple(axes);used.update(axes)
        if len(set(axes))!=len(axes) or not set(axes)<=set(sizes):raise ValueError("factor axes")
        keys=set(_keys(axes,sizes))
        if set(ports)!=keys or any(any(type(i) is not int for i in k) for k in ports):raise ValueError("factor coverage")
        vals={};rows=[]
        for k in sorted(keys):
            port=ports[k];_,w=net.locate(port)
            d=(type(w),w.point)
            if domain is None:domain=d
            if d!=domain:raise ValueError("explicit domain alignment required")
            vals[k]=w
            rows.append({"index":[word(i) for i in k],"port":_port(port)})
        obj=_table(axes,vals);h=_hash(obj)
        # Distinct factor occurrences remain distinct even if their values match.
        tables.append((axes,vals,h))
        source.append({"axes":list(axes),"ports":rows,"table":obj,"digest":h})
    if used!=set(sizes):raise ValueError("unused axis")
    cls,point=domain
    trace=[]
    def combine(group,keep,removed):
        union=tuple(sorted(set(a for axes,_,_ in group for a in axes)))
        if set(keep)|set(removed)!=set(union) or set(keep)&set(removed):raise ArithmeticError("axis mismatch")
        # Bound the actual summation work, not only output cardinality.
        allkeys=_keys(union,sizes)
        acc={}
        for index in allkeys:
            env=dict(zip(union,index))
            value=1
            for axes,vals,_ in group:value*=vals[tuple(env[a] for a in axes)].expr
            k=tuple(env[a] for a in keep);acc[k]=acc.get(k,0)+value
        vals={k:cls(v,point) for k,v in acc.items()}
        obj=_table(keep,vals);h=_hash(obj)
        trace.append({"summed_axes":list(removed),"inputs":[h0 for _,_,h0 in group],"output":obj,"digest":h})
        return (keep,vals,h)
    for axis in elimination:
        group=[t for t in tables if axis in t[0]]
        if not group:raise ArithmeticError("missing axis")
        tables=[t for t in tables if axis not in t[0]]
        keep=tuple(sorted({a for axes,_,_ in group for a in axes}-{axis}))
        tables.append(combine(group,keep,(axis,)))
    _,result,h=combine(tables,output,())
    return _raw({"profile":PROFILE,"source_kind":"refined" if refined else "original","bundle":net.obj,
      "bundle_digest":hashlib.sha256(bundle).hexdigest(),"dimensions":[{"axis":a,"extent":pack("Z",d)} for a,d in sorted(sizes.items())],
      "factors":source,"output_axes":list(output),"elimination_order":list(elimination),"trace":trace,
      "result":_table(output,result),"result_digest":h,"semantics":"declared-scalar-tensor-contraction-not-quantum-admissibility"})
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE or o["source_kind"] not in ("original","refined"):raise ValueError("profile")
        sizes={r["axis"]:unpack(r["extent"],"Z") for r in o["dimensions"]}
        fs=[(tuple(f["axes"]),{tuple(unword(i) for i in p["index"]):_uport(p["port"]) for p in f["ports"]}) for f in o["factors"]]
        if contract(_raw(o["bundle"]),sizes,fs,o["output_axes"],o["elimination_order"],o["source_kind"]=="refined")!=raw:raise ValueError("noncanonical contraction")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid tensor evidence") from e
