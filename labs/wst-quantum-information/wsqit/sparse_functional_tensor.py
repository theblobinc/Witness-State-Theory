"""Exact sparse tensor contraction over verified polygon ports.

Every input slot is explicitly bound. Only a complete identically vanishing
function may be omitted from arithmetic support. Missing observations are
not coefficients. Sparse joins operate on compatible index assignments.
"""
import json,hashlib,itertools
from collections import defaultdict
from math import prod
from .functional_tensor import MAX_AXES,MAX_FACTORS,MAX_ENTRIES,_hash
from .network_transport import Network,_port,_uport
from .refined_network import RefinedNetwork
from .edge_witness import _raw,_function_wire
from .functional_polygon_wire import _q
from .wst_scalar import pack,unpack,word,unword
PROFILE="WSQIT-sparse-functional-tensor-v1"
LIMIT=32_000_000
MAX_JOIN_WORK=65536
MAX_TOTAL_WORK=524288

def z(n):return pack("Z",n)
def _extent(axes,sizes):return prod(sizes[a] for a in axes)
def _table(axes,vals,sizes,neutral,wire=_function_wire):
    extent=_extent(axes,sizes)
    if len(vals)>MAX_ENTRIES:raise ValueError("sparse table limit")
    return {"axes":list(axes),"logical_extent":z(extent),"retained_entries":z(len(vals)),
        "omitted_entries":z(extent-len(vals)),"omission_rule":"identically-vanishing-function",
        "omitted_function":neutral,"entries":[{"index":[word(i) for i in k],"function":wire(w)} for k,w in sorted(vals.items())]}

def contract(bundle,dimensions,factors,output,elimination,refined=False,*,index_backend="python",memoize=False):
    if type(memoize) is not bool:raise ValueError("memoization flag")
    memo=None
    if memoize:
        from .witness_memo import WitnessMemo
        memo=WitnessMemo()
    classify=memo.classify if memo else lambda w:w.zero_type()
    wire=memo.wire if memo else _function_wire
    normalize=memo.normalize if memo else lambda cls,expr,point:cls(expr,point)
    if index_backend not in ("python","numpy","array","array_persistent","auto"):raise ValueError("index backend")
    if index_backend=="auto":index_backend="python"  # conservative measured default
    if type(refined) is not bool:raise ValueError("profile flag")
    net=RefinedNetwork(bundle) if refined else Network(bundle)
    sizes=dict(dimensions);output=tuple(output);elimination=tuple(elimination);factors=tuple(factors)
    if not 1<=len(sizes)<=MAX_AXES or any(type(a) is not str or not a or len(a)>64 or type(d) is not int or not 1<=d<=64 for a,d in sizes.items()):raise ValueError("dimensions")
    if len(set(output+elimination))!=len(output+elimination) or set(output+elimination)!=set(sizes):raise ValueError("axis partition")
    if not 1<=len(factors)<=MAX_FACTORS:raise ValueError("factor count")
    tables=[];sources=[];domain=None;used=set()
    for axes,ports in factors:
        axes=tuple(axes)
        if len(set(axes))!=len(axes) or not set(axes)<=set(sizes):raise ValueError("factor axes")
        used.update(axes)
        extent=_extent(axes,sizes)
        if extent>MAX_ENTRIES or len(ports)!=extent:raise ValueError("complete bounded input coverage required")
        vals={};rows=[]
        for k in itertools.product(*(range(1,sizes[a]+1) for a in axes)):
            if k not in ports:raise ValueError("missing coefficient")
            p=ports[k];_,w=net.locate(p)
            d=(type(w),w.point)
            if domain is None:domain=d;neutral=_function_wire(type(w)(0,w.point))
            if d!=domain:raise ValueError("explicit domain alignment required")
            kind=classify(w).kind
            if kind!="identically-vanishing":vals[k]=memo.intern(w) if memo else w
            rows.append({"index":[word(i) for i in k],"port":_port(p),"classification":kind})
        if any(any(type(i) is not int for i in k) for k in ports):raise ValueError("index type")
        table=_table(axes,vals,sizes,neutral,wire);h=_hash(table)
        if index_backend=="array_persistent":
            from .array_functional_factor import ArrayFactor
            vals=ArrayFactor.from_mapping(axes,vals)
        tables.append((axes,vals,h))
        sources.append({"axes":list(axes),"ports":rows,"table":table,"digest":h})
    if used!=set(sizes):raise ValueError("unused axis")
    cls,point=domain
    trace=[];total_work=0
    def combine(group,keep,removed):
        nonlocal total_work
        union=tuple(sorted({a for axes,_,_ in group for a in axes}))
        if set(keep)|set(removed)!=set(union) or set(keep)&set(removed):raise ArithmeticError("axis mismatch")
        # Join in deterministic increasing support size (stable occurrence order).
        ordered=sorted(enumerate(group),key=lambda it:(len(it[1][1]),it[0]))
        if index_backend=="array_persistent":
            from .array_functional_factor import combine as array_combine
            vals,work,peak,joined_count,cancelled=array_combine(ordered,keep,cls,point,MAX_ENTRIES,min(MAX_JOIN_WORK,MAX_TOTAL_WORK-total_work),memo=memo)
            total_work+=work
            obj=_table(keep,vals,sizes,neutral,wire);h=_hash(obj)
            trace.append({"summed_axes":list(removed),"inputs":[h0 for _,_,h0 in group],
                "join_order":[word(i+1) for i,_ in ordered],"logical_joint_extent":z(_extent(union,sizes)),
                "join_multiplications":z(work),"summed_assignments":z(joined_count),"peak_join_support":z(peak),
                "cancelled_output_entries":z(cancelled),"output":obj,"digest":h})
            return keep,vals,h
        axes=();joined={():1};work=0;peak=1
        if index_backend=="array":
            from .array_sparse_index import join_group
            table,exprs,work,peak=join_group(ordered,MAX_ENTRIES,min(MAX_JOIN_WORK,MAX_TOTAL_WORK-total_work))
            axes=table.axes;joined=dict(zip(table.tuples(),exprs));total_work+=work
        for _,(right,vals,h) in (() if index_backend=="array" else ordered):
            common=tuple(a for a in axes if a in right)
            li=tuple(axes.index(a) for a in common);ri=tuple(right.index(a) for a in common)
            extra=tuple(a for a in right if a not in axes);ei=tuple(right.index(a) for a in extra)
            if index_backend=="numpy":
                from .numpy_sparse_index import match
                lk=tuple(sorted(joined));rk=tuple(sorted(vals))
                pairs=match(lk,rk,li,ri,limit=MAX_ENTRIES)
                rows=((lk[i],joined[lk[i]],rk[j],vals[rk[j]].expr) for i,j in pairs)
            else:
                idx=defaultdict(list)
                for k,w in sorted(vals.items()):idx[tuple(k[i] for i in ri)].append((k,w.expr))
                rows=((k,e,r,f) for k,e in sorted(joined.items()) for r,f in idx.get(tuple(k[i] for i in li),()))
            nxt={}
            for k,e,r,f in rows:
                work+=1;total_work+=1
                if work>MAX_JOIN_WORK or total_work>MAX_TOTAL_WORK:raise ValueError("sparse join work limit")
                key=k+tuple(r[i] for i in ei)
                # Natural joins of complete unique indexed relations have unique assignments.
                if key in nxt:raise ArithmeticError("duplicate join assignment")
                nxt[key]=memo.multiply(e,f) if memo else e*f
                if len(nxt)>MAX_ENTRIES:raise ValueError("sparse intermediate support limit")
            axes=axes+extra;joined=nxt;peak=max(peak,len(joined))
        if set(axes)!=set(union):raise ArithmeticError("join scope")
        ix=tuple(axes.index(a) for a in keep);acc={}
        for k,e in sorted(joined.items()):
            dest=tuple(k[i] for i in ix);acc[dest]=acc.get(dest,0)+e
        vals={};cancelled=0
        for k,e in sorted(acc.items()):
            w=normalize(cls,e,point)
            if classify(w).kind=="identically-vanishing":cancelled+=1
            else:vals[k]=w
        obj=_table(keep,vals,sizes,neutral,wire);h=_hash(obj)
        trace.append({"summed_axes":list(removed),"inputs":[h0 for _,_,h0 in group],
            "join_order":[word(i+1) for i,_ in ordered],"logical_joint_extent":z(_extent(union,sizes)),
            "join_multiplications":z(work),"summed_assignments":z(len(joined)),"peak_join_support":z(peak),
            "cancelled_output_entries":z(cancelled),"output":obj,"digest":h})
        return keep,vals,h
    for a in elimination:
        group=[t for t in tables if a in t[0]]
        if not group:raise ArithmeticError("missing axis")
        tables=[t for t in tables if a not in t[0]]
        keep=tuple(sorted({x for ax,_,_ in group for x in ax}-{a}))
        tables.append(combine(group,keep,(a,)))
    _,result,h=combine(tables,output,())
    return _raw({"profile":PROFILE,"source_kind":"refined" if refined else "original","bundle":net.obj,
        "bundle_digest":hashlib.sha256(bundle).hexdigest(),
        "dimensions":[{"axis":a,"extent":z(d)} for a,d in sorted(sizes.items())],
        "domain":{"kind":"multivariate" if isinstance(point,tuple) else "univariate","point":[_q(p) for p in point] if isinstance(point,tuple) else _q(point)},
        "factors":sources,"output_axes":list(output),"elimination_order":list(elimination),"trace":trace,
        "result":_table(output,result,sizes,neutral,wire),"result_digest":h,
        "semantics":"complete-bound-inputs-exact-identically-vanishing-sparsity"})
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE or o["source_kind"] not in ("original","refined"):raise ValueError("profile")
        dims={r["axis"]:unpack(r["extent"],"Z") for r in o["dimensions"]}
        fs=[(tuple(f["axes"]),{tuple(unword(i) for i in p["index"]):_uport(p["port"]) for p in f["ports"]}) for f in o["factors"]]
        if contract(_raw(o["bundle"]),dims,fs,o["output_axes"],o["elimination_order"],o["source_kind"]=="refined")!=raw:raise ValueError("noncanonical sparse contraction")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid sparse contraction") from e
