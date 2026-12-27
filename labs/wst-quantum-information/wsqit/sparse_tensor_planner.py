"""Support-aware planning for the exact sparse functional tensor executor.

Support joins ignore possible algebraic cancellations. The modeled projected
support is an overapproximation, but join-order costs are estimates: actual
cancellation may also change the executor's internal join ordering.
"""
import json,hashlib,itertools
from collections import defaultdict
from math import prod
from .sparse_functional_tensor import contract,MAX_JOIN_WORK,MAX_TOTAL_WORK
from .functional_tensor import MAX_AXES,MAX_FACTORS,MAX_ENTRIES
from .network_transport import Network,_port,_uport
from .refined_network import RefinedNetwork
from .edge_witness import _raw
from .wst_scalar import pack,unpack,word,unword,pack_status
PROFILE="WSQIT-sparse-functional-plan-v1"
EXECUTION="WSQIT-planned-sparse-functional-contraction-v1"
LIMIT=32_000_000
EXACT_AXES=5
MAX_PLANNING_WORK=2_000_000
class BudgetExceeded(Exception):pass
def z(n):return pack("Z",n)
def _extent(axes,sizes):return prod(sizes[a] for a in axes)
def _score(cost,order):return (*cost,order)
def _cost(cost,metrics):
    peak,mul,adds=cost;p,m,a,_=metrics
    return max(peak,p),mul+m,adds+a

def _step(tables,axis,output,cap,budget):
    group=list(tables) if axis is None else [x for x in tables if axis in x[0]]
    rest=[] if axis is None else [x for x in tables if axis not in x[0]]
    union=tuple(sorted({a for ax,_ in group for a in ax}))
    keep=tuple(output) if axis is None else tuple(a for a in union if a!=axis)
    if not group or set(keep)!=set(union)-({axis} if axis is not None else set()):raise ArithmeticError("scope")
    ordered=sorted(enumerate(group),key=lambda x:(len(x[1][1]),x[0]))
    axes=();rows={()};work=0;peak=1
    def charge(n):
        budget[0]+=n
        if budget[0]>MAX_PLANNING_WORK:raise BudgetExceeded
    for _,(right,keys) in ordered:
        common=tuple(a for a in axes if a in right)
        li=tuple(axes.index(a) for a in common);ri=tuple(right.index(a) for a in common)
        extra=tuple(a for a in right if a not in axes);ei=tuple(right.index(a) for a in extra)
        idx=defaultdict(list)
        charge(len(keys)+len(rows))
        for r in sorted(keys):idx[tuple(r[i] for i in ri)].append(r)
        nxt=set()
        for k in sorted(rows):
            for r in idx.get(tuple(k[i] for i in li),()):
                charge(1);work+=1
                if work>MAX_JOIN_WORK:return None
                nxt.add(k+tuple(r[i] for i in ei))
                if len(nxt)>cap:return None
        rows=nxt;axes+=extra;peak=max(peak,len(rows))
    ix=tuple(axes.index(a) for a in keep);charge(len(rows))
    projected=frozenset(tuple(k[i] for i in ix) for k in rows)
    return tuple(rest+[(keep,projected)]),(peak,work,len(rows),len(projected))

def _inputs(bundle,dimensions,factors,output,refined,cap,beam):
    if type(refined) is not bool:raise ValueError("source kind")
    sizes=dict(dimensions);output=tuple(output);factors=tuple(factors)
    if not 1<=len(sizes)<=MAX_AXES or any(type(a) is not str or not a or len(a)>64 or type(d) is not int or not 1<=d<=64 for a,d in sizes.items()):raise ValueError("dimensions")
    if len(set(output))!=len(output) or not set(output)<=set(sizes):raise ValueError("output")
    if not 1<=len(factors)<=MAX_FACTORS or type(cap) is not int or not 1<=cap<=MAX_ENTRIES or type(beam) is not int or not 1<=beam<=128:raise ValueError("bounds")
    net=RefinedNetwork(bundle) if refined else Network(bundle)
    tables=[];sources=[];domain=None;used=set();classified={}
    for axes,ports in factors:
        axes=tuple(axes);used.update(axes)
        if len(set(axes))!=len(axes) or not set(axes)<=set(sizes):raise ValueError("scope")
        n=_extent(axes,sizes)
        if n>MAX_ENTRIES or len(ports)!=n:raise ValueError("complete bounded input coverage")
        if any(any(type(i) is not int for i in k) for k in ports):raise ValueError("index type")
        support=set();rows=[]
        for k in itertools.product(*(range(1,sizes[a]+1) for a in axes)):
            if k not in ports:raise ValueError("missing coefficient")
            p=ports[k]
            if p not in classified:
                _,w=net.locate(p)
                classified[p]=((type(w),w.point),w.zero_type().kind)
            d,kind=classified[p]
            if domain is None:domain=d
            if d!=domain:raise ValueError("explicit domain alignment required")
            if kind!="identically-vanishing":support.add(k)
            rows.append({"index":[word(i) for i in k],"port":_port(p),"classification":kind})
        tables.append((axes,frozenset(support)))
        sources.append({"axes":list(axes),"ports":rows,"logical_extent":z(n),"retained_support":z(len(support))})
    if used!=set(sizes):raise ValueError("unused axis")
    return sizes,output,tuple(tables),sources,net.obj

def plan(bundle,dimensions,factors,output,refined=False,cap=MAX_ENTRIES,beam=16):
    sizes,output,tables,sources,obj=_inputs(bundle,dimensions,factors,output,refined,cap,beam)
    axes=tuple(sorted(set(sizes)-set(output)))
    init=(max(1,max(len(k) for _,k in tables)),0,0)
    states=[((),tables,init,())];pruned=False;budget=[0];expanded=0;limited=False;results=[]
    try:
        for _ in axes:
            nxt=[]
            for order,t,co,trace in states:
                for a in axes:
                    if a in order:continue
                    expanded+=1;v=_step(t,a,output,cap,budget)
                    if v is None:continue
                    nt,m=v;c=_cost(co,m)
                    if c[1]>MAX_TOTAL_WORK:continue
                    nxt.append((order+(a,),nt,c,trace+((a,m),)))
            nxt.sort(key=lambda x:_score(x[2],x[0]))
            if len(axes)>EXACT_AXES and len(nxt)>beam:
                pruned=True;nxt=nxt[:beam]
            states=nxt
            if not states:break
        for order,t,co,trace in states:
            if len(order)!=len(axes):continue
            expanded+=1;v=_step(t,None,output,cap,budget)
            if v is None:continue
            _,m=v;c=_cost(co,m)
            if c[1]<=MAX_TOTAL_WORK:results.append((order,c,trace+((None,m),)))
    except BudgetExceeded:limited=True
    results.sort(key=lambda x:_score(x[1],x[0]))
    def row(r):
        order,(peak,mul,adds),trace=r
        return {"elimination_order":list(order),"cost":{"peak_modeled_support":z(peak),"join_multiplications":z(mul),"summed_assignments":z(adds)},
            "steps":[{"kind":"eliminate" if a is not None else "assemble-output","axis":a if a is not None else "final-output",
                "peak_join_support":z(p),"join_multiplications":z(m),"summed_assignments":z(ad),"projected_support":z(o)} for a,(p,m,ad,o) in trace]}
    return _raw({"profile":PROFILE,"source_kind":"refined" if refined else "original","bundle":obj,
        "bundle_digest":hashlib.sha256(bundle).hexdigest(),"dimensions":[{"axis":a,"extent":z(d)} for a,d in sorted(sizes.items())],
        "factors":sources,"output_axes":list(output),"support_cap":z(cap),"beam_width":z(beam),
        "planning_work_limit":z(MAX_PLANNING_WORK),"planning_work":z(budget[0]),"expanded":z(expanded),
        "search_scope":"planning-budget-limited" if limited else "bounded-beam" if pruned else "exhaustive-support-model",
        "status":"selected" if results else "no-plan-within-search" if limited or pruned else "no-plan-within-support-model",
        "objective":"modeled-peak-support-then-join-multiplications-then-summed-assignments-then-lexical",
        "model":"verified-input-support-ignore-algebraic-cancellation",
        "selected":row(results[0]) if results else {"status":pack_status("Absent")}})
def _args(o):
    if o["source_kind"] not in ("original","refined"):raise ValueError("source kind")
    sizes={x["axis"]:unpack(x["extent"],"Z") for x in o["dimensions"]}
    fs=[(tuple(f["axes"]),{tuple(unword(i) for i in p["index"]):_uport(p["port"]) for p in f["ports"]}) for f in o["factors"]]
    return (_raw(o["bundle"]),sizes,fs,o["output_axes"],o["source_kind"]=="refined",unpack(o["support_cap"],"Z"),unpack(o["beam_width"],"Z"))
def verify_plan(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE or plan(*_args(o))!=raw:raise ValueError("noncanonical sparse plan")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid sparse plan") from e
def execute(bundle,dimensions,factors,output,refined=False,cap=MAX_ENTRIES,beam=16):
    factors=tuple((tuple(axes),ports) for axes,ports in factors);output=tuple(output)
    raw=plan(bundle,dimensions,factors,output,refined,cap,beam);p=json.loads(raw)
    if p["status"]!="selected":raise ValueError("no selected order in support model")
    r=contract(bundle,dimensions,factors,output,p["selected"]["elimination_order"],refined);c=json.loads(r)
    if any(unpack(t["peak_join_support"],"Z")>cap for t in c["trace"]):raise ValueError("actual support exceeds requested cap")
    return _raw({"profile":EXECUTION,"plan":p,"plan_digest":hashlib.sha256(raw).hexdigest(),
        "contraction":c,"contraction_digest":hashlib.sha256(r).hexdigest()})
def verify_execution(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=EXECUTION or execute(*_args(o["plan"]))!=raw:raise ValueError("noncanonical sparse execution")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid sparse execution") from e
