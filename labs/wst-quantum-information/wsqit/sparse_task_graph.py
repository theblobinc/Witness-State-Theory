"""Portable sparse contraction task graph and independently replayed worker receipts.

The coordinator verifies source ancestry, constructs occurrence-addressed tasks,
and admits only results that replay exactly. Worker requests contain the actual
input tables, not merely hashes. No network dispatch or worker authentication.
"""
import json,hashlib
from collections import defaultdict
from math import prod
from .sparse_tensor_planner import verify_plan
from .sparse_functional_tensor import _table,MAX_JOIN_WORK,MAX_TOTAL_WORK
from .functional_tensor import MAX_ENTRIES
from .functional_polygon_wire import _uw as uni_read,_uq,_q
from .multivariate_wire import _uw as multi_read
from .functional_witness import FunctionalWitness
from .multivariate_witness import MultivariateWitness
from .network_transport import Network,_uport
from .refined_network import RefinedNetwork
from .edge_witness import _raw
from .wst_scalar import pack,unpack,word,unword
PROFILE="WSQIT-sparse-task-graph-v1"
REQUEST="WSQIT-sparse-task-request-v1"
RECEIPT="WSQIT-sparse-task-receipt-v1"
COMPLETE="WSQIT-sparse-task-completion-v1"
LIMIT=32_000_000
def z(n):return pack("Z",n)
def h(o):return hashlib.sha256(_raw(o)).hexdigest()
def _load(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    o=json.loads(raw)
    if _raw(o)!=raw:raise ValueError("noncanonical bytes")
    return o

def graph(plan):
    verify_plan(plan);p=_load(plan)
    if p["status"]!="selected":raise ValueError("no selected plan")
    live=[("source:"+word(i),tuple(f["axes"])) for i,f in enumerate(p["factors"],1)]
    tasks=[]
    for axis in tuple(p["selected"]["elimination_order"])+(None,):
        group=list(live) if axis is None else [x for x in live if axis in x[1]]
        live=[] if axis is None else [x for x in live if axis not in x[1]]
        keep=tuple(p["output_axes"]) if axis is None else tuple(sorted({a for _,ax in group for a in ax}-{axis}))
        ident="task:"+word(len(tasks)+1)
        tasks.append({"id":ident,"inputs":[x for x,_ in group],"output_axes":list(keep),
                      "summed_axes":[] if axis is None else [axis]})
        live.append((ident,keep))
    return _raw({"profile":PROFILE,"plan":p,"plan_digest":hashlib.sha256(plan).hexdigest(),
        "tasks":tasks,"result":tasks[-1]["id"],"semantics":"occurrence-addressed-exact-sparse-dag"})

def _domain(o):
    if o["kind"]=="univariate":return FunctionalWitness,_uq(o["point"]),uni_read
    if o["kind"]=="multivariate":return MultivariateWitness,tuple(_uq(x) for x in o["point"]),multi_read
    raise ValueError("domain")
def _domain_wire(w):
    return {"kind":"multivariate","point":[_q(x) for x in w.point]} if isinstance(w.point,tuple) else {"kind":"univariate","point":_q(w.point)}

def _decode_table(o,sizes,dom):
    cls,p,read=_domain(dom);axes=tuple(o["axes"]);vals={}
    if len(set(axes))!=len(axes) or not set(axes)<=set(sizes):raise ValueError("table scope")
    neutral=cls(0,p)
    from .edge_witness import _function_wire
    default=_function_wire(neutral)
    if len(o["entries"])>MAX_ENTRIES:raise ValueError("table cap")
    for r in o["entries"]:
        k=tuple(unword(x) for x in r["index"])
        if len(k)!=len(axes) or k in vals or any(not 1<=i<=sizes[a] for a,i in zip(axes,k)):raise ValueError("table index")
        w=read(r["function"],p)
        if w.zero_type().kind=="identically-vanishing":raise ValueError("noncanonical support")
        vals[k]=w
    if _table(axes,vals,sizes,default)!=o:raise ValueError("table not canonical")
    return axes,vals,default

def worker(request,*,index_backend="python",memoize=False):
    if index_backend not in ("python","array_persistent") or type(memoize) is not bool:raise ValueError("worker backend")
    memo=None
    if memoize:
        from .witness_memo import WitnessMemo
        memo=WitnessMemo()
    o=_load(request)
    if o["profile"]!=REQUEST:raise ValueError("request profile")
    sizes={d["axis"]:unpack(d["extent"],"Z") for d in o["dimensions"]}
    if len(sizes)!=len(o["dimensions"]) or not 1<=len(sizes)<=16 or any(type(a) is not str or not a or not 1<=v<=64 for a,v in sizes.items()):raise ValueError("dimensions")
    cap=unpack(o["support_cap"],"Z")
    if not 1<=cap<=MAX_ENTRIES:raise ValueError("support cap")
    task=o["task"];ids=task["inputs"];rows=o["inputs"]
    if not 1<=len(ids)<=32 or len(ids)!=len(set(ids)) or ids!=[x["id"] for x in rows]:raise ValueError("input occurrences")
    cls,p,_=_domain(o["domain"]);group=[]
    for row in rows:
        if h(row["table"])!=row["digest"]:raise ValueError("input digest")
        axes,vals,neutral=_decode_table(row["table"],sizes,o["domain"])
        group.append((axes,vals))
    keep=tuple(task["output_axes"]);removed=tuple(task["summed_axes"])
    union={a for axes,_ in group for a in axes}
    if len(removed)>1 or len(set(keep+removed))!=len(keep+removed) or set(keep+removed)!=union:raise ValueError("task scope")
    if removed and any(removed[0] not in ax for ax,_ in group):raise ValueError("elimination group")
    if index_backend=="array_persistent":
        from .array_functional_factor import ArrayFactor,combine
        prepared=[(ax,ArrayFactor.from_mapping(ax,{k:memo.intern(w) if memo else w for k,w in vals.items()}),None) for ax,vals in group]
        ordered=sorted(enumerate(prepared),key=lambda it:(len(it[1][1]),it[0]))
        vals,work,peak,count,_=combine(ordered,keep,cls,p,cap,MAX_JOIN_WORK,memo=memo)
        table=_table(keep,vals,sizes,neutral,memo.wire) if memo else _table(keep,vals,sizes,neutral)
        return _raw({"profile":RECEIPT,"graph_digest":o["graph_digest"],"task_id":task["id"],
            "request_digest":hashlib.sha256(request).hexdigest(),"output":table,"output_digest":h(table),
            "join_multiplications":z(work),"peak_join_support":z(peak),"summed_assignments":z(count)})
    # Deliberately separate exact arithmetic from the monolithic executor.
    axes=();joined={():1};work=0;peak=1
    for _,(right,vals) in sorted(enumerate(group),key=lambda it:(len(it[1][1]),it[0])):
        common=tuple(a for a in axes if a in right)
        li=tuple(axes.index(a) for a in common);ri=tuple(right.index(a) for a in common)
        extra=tuple(a for a in right if a not in axes);ei=tuple(right.index(a) for a in extra)
        idx=defaultdict(list)
        for k,w in sorted(vals.items()):idx[tuple(k[i] for i in ri)].append((k,w.expr))
        nxt={}
        for k,e in sorted(joined.items()):
            for r,f in idx.get(tuple(k[i] for i in li),()):
                work+=1
                if work>MAX_JOIN_WORK:raise ValueError("join work limit")
                dest=k+tuple(r[i] for i in ei)
                if dest in nxt:raise ArithmeticError("duplicate assignment")
                nxt[dest]=memo.multiply(e,f) if memo else e*f
                if len(nxt)>cap:raise ValueError("support cap")
        axes+=extra;joined=nxt;peak=max(peak,len(joined))
    ix=tuple(axes.index(a) for a in keep);acc={}
    for k,e in sorted(joined.items()):
        dest=tuple(k[i] for i in ix);acc[dest]=acc.get(dest,0)+e
    vals={}
    for k,e in sorted(acc.items()):
        w=memo.normalize(cls,e,p) if memo else cls(e,p)
        if (memo.classify(w) if memo else w.zero_type()).kind!="identically-vanishing":vals[k]=w
    table=_table(keep,vals,sizes,neutral,memo.wire) if memo else _table(keep,vals,sizes,neutral)
    return _raw({"profile":RECEIPT,"graph_digest":o["graph_digest"],"task_id":task["id"],
        "request_digest":hashlib.sha256(request).hexdigest(),"output":table,"output_digest":h(table),
        "join_multiplications":z(work),"peak_join_support":z(peak),"summed_assignments":z(len(joined))})
def verify_receipt(request,receipt):
    if type(receipt) is not bytes or len(receipt)>LIMIT or worker(request)!=receipt:raise ValueError("worker receipt mismatch")
    return True

class Coordinator:
    def __init__(self,raw):
        o=_load(raw)
        if o["profile"]!=PROFILE or graph(_raw(o["plan"]))!=raw:raise ValueError("graph replay")
        self.raw=raw;self.digest=hashlib.sha256(raw).hexdigest();self.obj=o
        p=o["plan"];bundle=_raw(p["bundle"]);net=RefinedNetwork(bundle) if p["source_kind"]=="refined" else Network(bundle)
        self.sizes={d["axis"]:unpack(d["extent"],"Z") for d in p["dimensions"]}
        self.tables={};self.receipts={};self.domain=None;self.work=0
        from .edge_witness import _function_wire
        for i,f in enumerate(p["factors"],1):
            vals={}
            for r in f["ports"]:
                _,w=net.locate(_uport(r["port"]))
                if self.domain is None:self.domain=_domain_wire(w);neutral=_function_wire(type(w)(0,w.point))
                if w.zero_type().kind!="identically-vanishing":vals[tuple(unword(x) for x in r["index"])]=w
            self.tables["source:"+word(i)]=_table(tuple(f["axes"]),vals,self.sizes,neutral)
    def ready(self):
        return tuple(t["id"] for t in self.obj["tasks"] if t["id"] not in self.receipts and all(i in self.tables for i in t["inputs"]))
    def request(self,ident):
        if ident not in self.ready():raise ValueError("task not ready")
        task=next(t for t in self.obj["tasks"] if t["id"]==ident)
        return _raw({"profile":REQUEST,"graph_digest":self.digest,"task":task,"domain":self.domain,
            "dimensions":self.obj["plan"]["dimensions"],"support_cap":self.obj["plan"]["support_cap"],
            "inputs":[{"id":i,"table":self.tables[i],"digest":h(self.tables[i])} for i in task["inputs"]]})
    def admit(self,ident,receipt):
        request=self.request(ident);verify_receipt(request,receipt);r=_load(receipt)
        work=unpack(r["join_multiplications"],"Z")
        if self.work+work>MAX_TOTAL_WORK:raise ValueError("total work limit")
        self.work+=work;self.tables[ident]=r["output"];self.receipts[ident]=r
    def completion(self):
        if len(self.receipts)!=len(self.obj["tasks"]):raise ValueError("incomplete graph")
        result=self.tables[self.obj["result"]]
        return _raw({"profile":COMPLETE,"graph":self.obj,"graph_digest":self.digest,
            "receipts":[self.receipts[t["id"]] for t in self.obj["tasks"]],
            "result":result,"result_digest":h(result),"total_join_multiplications":z(self.work)})
def verify_completion(raw):
    try:
        o=_load(raw)
        if o["profile"]!=COMPLETE:raise ValueError("completion profile")
        c=Coordinator(_raw(o["graph"]))
        for r in o["receipts"]:c.admit(r["task_id"],_raw(r))
        if c.completion()!=raw:raise ValueError("noncanonical completion")
        return True
    except (KeyError,TypeError,IndexError,AttributeError,OverflowError,RecursionError) as e:raise ValueError("invalid completion") from e
