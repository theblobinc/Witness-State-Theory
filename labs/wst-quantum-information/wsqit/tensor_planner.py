"""Deterministic dense contraction-order planning for declared functional tensors.

Cost is a structural model (scalar operations and logical table entries),
not measured runtime, RAM bytes, or a sparsity estimate. Small searches
are exhaustive; wider searches use a bounded beam.
"""
import json,itertools,hashlib
from math import prod
from .functional_tensor import contract,verify as verify_contract,MAX_AXES,MAX_ENTRIES,MAX_FACTORS
from .edge_witness import _raw
from .network_transport import _port,_uport
from .wst_scalar import pack,unpack,word,unword,pack_status
PROFILE="WSQIT-functional-tensor-plan-v1"
EXECUTION="WSQIT-planned-functional-contraction-v1"
LIMIT=32_000_000
EXACT_AXES=6

def z(x):return pack("Z",x)
def _validate(dimensions,scopes,output,cap,beam):
    sizes=dict(dimensions);scopes=tuple(tuple(s) for s in scopes);output=tuple(output)
    if not 1<=len(sizes)<=MAX_AXES or any(type(a) is not str or not a or len(a)>64 or type(d) is not int or not 1<=d<=64 for a,d in sizes.items()):raise ValueError("dimensions")
    if not 1<=len(scopes)<=MAX_FACTORS or any(len(set(s))!=len(s) or not set(s)<=set(sizes) for s in scopes):raise ValueError("factor scopes")
    if set(a for s in scopes for a in s)!=set(sizes) or len(set(output))!=len(output) or not set(output)<=set(sizes):raise ValueError("axis coverage")
    if type(cap) is not int or not 1<=cap<=MAX_ENTRIES or type(beam) is not int or not 1<=beam<=128:raise ValueError("planning bounds")
    if any(prod(sizes[a] for a in s)>cap for s in scopes) or prod(sizes[a] for a in output)>cap:raise ValueError("input or output exceeds cap")
    return sizes,scopes,output

def _combine(sizes,scopes,axis,cap):
    group=list(scopes) if axis is None else [s for s in scopes if axis in s]
    rest=[] if axis is None else [s for s in scopes if axis not in s]
    union=tuple(sorted({a for s in group for a in s}))
    keep=tuple(a for a in union if a!=axis)
    n=prod(sizes[a] for a in union);out=prod(sizes[a] for a in keep)
    if n>cap:return None
    # The current executor multiplies each operand into an accumulator
    # and adds every term, even the first term of each output entry.
    mul=n*len(group);add=n
    live=sum(prod(sizes[a] for a in s) for s in scopes)+out
    return tuple(rest+[keep]),(n,out,mul,add,live)

def _score(cost,order):
    peak,live,mul,add=cost
    return (peak,live,mul+add,order)
def _advance(cost,metrics):
    peak,live,mul,add=cost;n,out,m,a,l=metrics
    return max(peak,n),max(live,l),mul+m,add+a

def estimate(dimensions,scopes,output,order,cap=MAX_ENTRIES):
    sizes,scopes,output=_validate(dimensions,scopes,output,cap,1)
    order=tuple(order)
    if len(set(order))!=len(order) or set(order)!=set(sizes)-set(output):raise ValueError("elimination order")
    cost=(max(prod(sizes[a] for a in s) for s in scopes),sum(prod(sizes[a] for a in s) for s in scopes),0,0)
    trace=[]
    for a in order+(None,):
        v=_combine(sizes,scopes,a,cap)
        if v is None:return None
        scopes,m=v;cost=_advance(cost,m);trace.append((a,m))
    return cost,trace

def plan(dimensions,scopes,output,cap=MAX_ENTRIES,beam=32):
    sizes,scopes,output=_validate(dimensions,scopes,output,cap,beam)
    axes=tuple(sorted(set(sizes)-set(output)))
    initial=(max(prod(sizes[a] for a in s) for s in scopes),sum(prod(sizes[a] for a in s) for s in scopes),0,0)
    states=[((),scopes,initial,())];pruned=False;expanded=0
    for _ in axes:
        nxt=[]
        for order,ss,cost,trace in states:
            for a in axes:
                if a in order:continue
                expanded+=1;v=_combine(sizes,ss,a,cap)
                if v is None:continue
                new,m=v;nxt.append((order+(a,),new,_advance(cost,m),trace+((a,m),)))
        nxt.sort(key=lambda v:_score(v[2],v[0]))
        if len(axes)>EXACT_AXES and len(nxt)>beam:
            pruned=True;nxt=nxt[:beam]
        states=nxt
        if not states:break
    results=[]
    for order,ss,cost,trace in states:
        if len(order)!=len(axes):continue
        expanded+=1;v=_combine(sizes,ss,None,cap)
        if v is not None:
            _,m=v;results.append((order,_advance(cost,m),trace+((None,m),)))
    results.sort(key=lambda v:_score(v[1],v[0]))
    def row(v):
        order,(peak,live,mul,add),trace=v
        return {"elimination_order":list(order),"cost":{"peak_joint_entries":z(peak),"peak_logical_table_entries":z(live),"multiplications":z(mul),"additions":z(add)},
          "steps":[{"axis":a if a is not None else "final-output","kind":"eliminate" if a is not None else "assemble-output",
            "joint_entries":z(n),"output_entries":z(o),"multiplications":z(m),"additions":z(ad),"logical_table_entries":z(l)} for a,(n,o,m,ad,l) in trace]}
    return _raw({"profile":PROFILE,"dimensions":[{"axis":a,"extent":z(d)} for a,d in sorted(sizes.items())],
      "factor_scopes":[list(s) for s in scopes],"output_axes":list(output),"entry_cap":z(cap),"beam_width":z(beam),
      "objective":"peak-joint-then-logical-table-then-scalar-operations-then-lexical",
      "search_scope":"bounded-beam" if pruned else "exhaustive-feasible-orders","expanded":z(expanded),
      "status":"selected" if results else "no-plan-within-search" if pruned else "no-feasible-order",
      "selected":row(results[0]) if results else {"status":pack_status("Absent")}})

def _plan_args(o):
    return ({x["axis"]:unpack(x["extent"],"Z") for x in o["dimensions"]},
      o["factor_scopes"],o["output_axes"],unpack(o["entry_cap"],"Z"),unpack(o["beam_width"],"Z"))

def verify_plan(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE or plan(*_plan_args(o))!=raw:raise ValueError("noncanonical plan")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid plan") from e

def execute(bundle,dimensions,factors,output,refined=False,cap=MAX_ENTRIES,beam=32):
    factors=tuple((tuple(axes),ports) for axes,ports in factors)
    p=plan(dimensions,[axes for axes,_ in factors],output,cap,beam);o=json.loads(p)
    if o["status"]!="selected":raise ValueError("no selected contraction order")
    result=contract(bundle,dimensions,factors,output,o["selected"]["elimination_order"],refined)
    return _raw({"profile":EXECUTION,"plan":o,"plan_digest":hashlib.sha256(p).hexdigest(),
      "contraction":json.loads(result),"contraction_digest":hashlib.sha256(result).hexdigest()})

def verify_execution(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=EXECUTION:raise ValueError("profile")
        p=o["plan"];c=o["contraction"];sizes,scopes,output,cap,beam=_plan_args(p)
        fs=[(tuple(f["axes"]),{tuple(unword(i) for i in x["index"]):_uport(x["port"]) for x in f["ports"]}) for f in c["factors"]]
        if execute(_raw(c["bundle"]),sizes,fs,output,c["source_kind"]=="refined",cap,beam)!=raw:raise ValueError("noncanonical planned execution")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid planned execution") from e
