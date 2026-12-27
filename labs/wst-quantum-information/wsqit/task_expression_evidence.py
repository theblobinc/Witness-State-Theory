"""Optional bounded expression-level evidence for existing sparse task receipts.

Evidence is additional to, not a replacement for, independent worker replay.
Every source occurrence references an exact request table entry. A completed
task graph connects these entries transitively to verified polygon ports.
"""
import hashlib,json
from .edge_witness import _raw
from .sparse_task_graph import (Coordinator,_load,_domain,_decode_table,verify_receipt,
    verify_completion,h,z,MAX_JOIN_WORK)
from .functional_expression_graph import record as expression_record,MAX_OCCURRENCES
from .wst_scalar import unpack,word,unword
PROFILE="WSQIT-task-expression-evidence-v1"
COMPLETE="WSQIT-task-expression-completion-v1"
DEFERRED="WSQIT-deferred-task-expression-evidence-v1"
DEFERRED_COMPLETE="WSQIT-deferred-task-expression-completion-v1"
LIMIT=32_000_000

def task_evidence(request,receipt,*,candidate_lookup=None,deferred=False):
    if type(deferred) is not bool or (deferred and candidate_lookup is not None):raise ValueError("evidence mode")
    # Independently replay the canonical task first, including its resource caps.
    verify_receipt(request,receipt)
    o=_load(request);r=_load(receipt)
    sizes={v["axis"]:unpack(v["extent"],"Z") for v in o["dimensions"]}
    cls,p,_=_domain(o["domain"])
    sources=[("unit",cls(1,p))];bindings=[];steps=[];group=[]
    def check():
        if len(sources)+len(steps)>MAX_OCCURRENCES:raise ValueError("expression evidence occurrence cap")
    def step(op,parents):
        ident="op:"+word(len(steps)+1)
        steps.append((ident,op,tuple(parents)));check()
        return ident
    for row in o["inputs"]:
        axes,vals,_=_decode_table(row["table"],sizes,o["domain"])
        refs={}
        for k,w in sorted(vals.items()):
            ident="leaf:"+word(len(bindings)+1)
            sources.append((ident,w));check()
            bindings.append({"occurrence":ident,"input":row["id"],"table_digest":row["digest"],"index":[word(i) for i in k]})
            refs[k]=ident
        group.append((axes,refs))
    axes=();joined={(): "unit"};work=0;peak=1
    cap=unpack(o["support_cap"],"Z")
    for _,(right,refs) in sorted(enumerate(group),key=lambda v:(len(v[1][1]),v[0])):
        common=tuple(a for a in axes if a in right)
        li=tuple(axes.index(a) for a in common);ri=tuple(right.index(a) for a in common)
        extra=tuple(a for a in right if a not in axes);ei=tuple(right.index(a) for a in extra)
        idx={}
        for k,ident in sorted(refs.items()):idx.setdefault(tuple(k[i] for i in ri),[]).append((k,ident))
        nxt={}
        for k,ident in sorted(joined.items()):
            for rk,rid in idx.get(tuple(k[i] for i in li),()):
                work+=1
                if work>MAX_JOIN_WORK or len(nxt)>=cap:raise ValueError("expression evidence join limit")
                dest=k+tuple(rk[i] for i in ei)
                if dest in nxt:raise ArithmeticError("duplicate assignment")
                nxt[dest]=step("mul",(ident,rid))
        axes+=extra;joined=nxt;peak=max(peak,len(joined))
    keep=tuple(o["task"]["output_axes"]);ix=tuple(axes.index(a) for a in keep)
    roots={}
    for k,ident in sorted(joined.items()):
        dest=tuple(k[i] for i in ix)
        roots[dest]=step("add",(roots[dest],ident)) if dest in roots else ident
    if (z(work),z(peak),z(len(joined)))!=(r["join_multiplications"],r["peak_join_support"],r["summed_assignments"]):
        raise ArithmeticError("structural receipt mismatch")
    expected={tuple(unword(i) for i in e["index"]):e["function"] for e in r["output"]["entries"]}
    outputs=[];retained={}
    if roots:
        if deferred:
            from .deferred_expression_graph import record as deferred_record
            raw=deferred_record(sources,steps,[roots[k] for k in sorted(roots)])
        else:raw=expression_record(sources,steps,[roots[k] for k in sorted(roots)],candidate_lookup=candidate_lookup)
        graph=json.loads(raw);nodes={x["id"]:x for x in graph["nodes"]};refs={x["id"]:x["node"] for x in graph["occurrences"]}
        for k,ident in sorted(roots.items()):
            value=nodes[refs[ident]]["value"];kind=value["type"]["kind"]
            if kind!="identically-vanishing":retained[k]=value
            outputs.append({"index":[word(i) for i in k],"occurrence":ident,"classification":kind})
        status="expression-graph"
    else:
        # No compatible assignments is a structural fact, not a fabricated
        # observed coefficient or an identically vanishing source witness.
        graph=None;status="no-compatible-assignments"
    if retained!=expected:raise ValueError("expression and reference receipt differ")
    return _raw({"profile":DEFERRED if deferred else PROFILE,"request_digest":hashlib.sha256(request).hexdigest(),
        "receipt_digest":hashlib.sha256(receipt).hexdigest(),"task":o["task"]["id"],
        "source_bindings":bindings,"unit_occurrence":"unit","graph_status":status,
        "graph":graph,"outputs":outputs,"semantics":"exact-compatible-products-and-projected-sums"})
def verify_task_evidence(request,receipt,evidence):
    o=_load(evidence)
    if o["profile"] not in (PROFILE,DEFERRED) or task_evidence(request,receipt,deferred=o["profile"]==DEFERRED)!=evidence:
        raise ValueError("noncanonical task expression evidence")
    return True

def completion_evidence(completion,*,candidate_lookup=None,deferred=False):
    if type(deferred) is not bool or (deferred and candidate_lookup is not None):raise ValueError("evidence mode")
    verify_completion(completion);o=_load(completion);c=Coordinator(_raw(o["graph"]));rows=[]
    for receipt in o["receipts"]:
        raw=_raw(receipt);ident=receipt["task_id"];req=c.request(ident)
        rows.append(json.loads(task_evidence(req,raw,candidate_lookup=candidate_lookup,deferred=deferred)))
        c.admit(ident,raw)
    if c.completion()!=completion:raise ValueError("completion mismatch")
    return _raw({"profile":DEFERRED_COMPLETE if deferred else COMPLETE,"completion":o,"completion_digest":hashlib.sha256(completion).hexdigest(),
       "task_evidence":rows,"semantics":"verified-task-expression-ancestry-to-bound-source-ports"})
def verify_completion_evidence(raw):
    try:
        o=_load(raw)
        if o["profile"] not in (COMPLETE,DEFERRED_COMPLETE) or completion_evidence(_raw(o["completion"]),deferred=o["profile"]==DEFERRED_COMPLETE)!=raw:
            raise ValueError("noncanonical expression completion")
        return True
    except (KeyError,TypeError,IndexError,AttributeError,OverflowError,RecursionError) as e:
        raise ValueError("invalid expression completion") from e
