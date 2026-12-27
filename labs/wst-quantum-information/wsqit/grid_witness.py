"""Verified assembly binding grid ports to actual support polygons.
A grid node selects one nonempty support from a canonical functional record.
Topology does not define a tensor product, Hamiltonian or quantum channel.
"""
import json,hashlib
from .polygon_grid import PolygonGrid,encode as grid_encode,decode as grid_decode
from .functional_polygon_wire import decode as pure_decode,PROFILE as PURE
from .functional_mixed_wire import decode as mixed_decode,PROFILE as MIXED
from .multivariate_wire import decode as multi_decode,PROFILE as MULTI
from .wst_scalar import pack,unpack,word,unword
PROFILE="WSQIT-functional-grid-bundle-v1"
LIMIT=32_000_000
def _raw(o):
    b=json.dumps(o,sort_keys=True,separators=(",",":"),ensure_ascii=True).encode("ascii")
    if len(b)>LIMIT:raise ValueError("bundle limit")
    return b
def assemble(grid,records,supports):
    """records maps SHA-256 to bytes; supports maps positions to support tuples."""
    if not isinstance(grid,PolygonGrid):raise ValueError("grid")
    by={n.position:n for n in grid.nodes}
    if set(supports)!=set(by):raise ValueError("binding coverage")
    if set(records)!={n.witness for n in grid.nodes}:raise ValueError("record coverage")
    parsed={}
    for h,raw in records.items():
        if type(raw) is not bytes or hashlib.sha256(raw).hexdigest()!=h:raise ValueError("digest mismatch")
        obj=json.loads(raw); profile=obj.get("profile")
        if profile not in (PURE,MIXED,MULTI):raise ValueError("unsupported witness profile")
        state={PURE:pure_decode,MIXED:mixed_decode,MULTI:multi_decode}[profile](raw)
        parsed[h]=(obj,{tuple(p["support"]):len(p["vertices"]) for p in state.layout()[0]})
    bindings=[]
    for n in grid.nodes:
        support=tuple(supports[n.position])
        if any(type(i) is not int or i<0 for i in support) or parsed[n.witness][1].get(support)!=n.sides:raise ValueError("support or arity mismatch")
        bindings.append({"position":[pack("Z",i) for i in n.position],"support":[word(i+1) for i in support]})
    return _raw({"profile":PROFILE,"grid":json.loads(grid_encode(grid)),
                 "records":[{"digest":h,"witness":parsed[h][0]} for h in sorted(parsed)],
                 "bindings":bindings})
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("bundle limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE:raise ValueError("profile")
        grid=grid_decode(_raw(o["grid"]))
        records={r["digest"]:_raw(r["witness"]) for r in o["records"]}
        supports={tuple(unpack(x,"Z") for x in b["position"]):tuple(unword(x)-1 for x in b["support"]) for b in o["bindings"]}
        if assemble(grid,records,supports)!=raw:raise ValueError("noncanonical bundle")
        return grid
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid bundle") from e
