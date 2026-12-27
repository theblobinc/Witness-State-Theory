"""Deferred exact expression DAG; normalization only at declared outputs.

Intermediate arithmetic expressions are not admitted functional witnesses.
All operations use exact decoded arithmetic; no numerical approximation.
"""
import json,itertools
import sympy as s
from .edge_witness import _raw,_function_wire
from .sparse_task_graph import _domain,_domain_wire
from .functional_witness import FunctionalWitness
from .multivariate_witness import MultivariateWitness
from .functional_expression_graph import digest,name,OPS,MAX_OCCURRENCES,MAX_NODES,MAX_BYTES,MAX_DEPTH
PROFILE="WSQIT-deferred-functional-expression-graph-v1"
MAX_TREE=4096
def record(sources,steps,outputs):
    sources=tuple(sources);steps=tuple(steps);outputs=tuple(outputs)
    if not sources or len(sources)+len(steps)>MAX_OCCURRENCES or not outputs or len(set(outputs))!=len(outputs):raise ValueError("graph size")
    first=sources[0][1]
    if type(first) not in (FunctionalWitness,MultivariateWitness):raise ValueError("carrier")
    domain=_domain_wire(first);cls,p,read=_domain(domain)
    nodes={};values={};refs={};depths={};weights={};occ=[]
    def add(ident,definition,e,parents,weight,depth,w=None):
        ident=name(ident)
        if ident in refs or depth>MAX_DEPTH or weight>MAX_TREE:raise ValueError("occurrence, depth or tree cap")
        h=digest({"profile":PROFILE,"domain":domain,"definition":definition})
        node={"id":h,"definition":definition}
        if w is not None:node["value"]=_function_wire(w)
        if h in nodes:
            if nodes[h]!=node:raise ValueError("content address collision")
        else:
            if len(nodes)>=MAX_NODES:raise ValueError("node cap")
            nodes[h]=node;values[h]=e
        refs[ident]=h;depths[ident]=depth;weights[ident]=weight
        occ.append({"id":ident,"node":h,"parents":list(parents)})
    for ident,w in sources:
        if type(w) is not cls or w.point!=p:raise ValueError("explicit domain alignment required")
        weight=len(list(itertools.islice(s.preorder_traversal(w.expr),MAX_TREE+1)))
        add(ident,{"op":"source","witness":_function_wire(w)},w.expr,(),weight,1,w)
    for ident,op,parents in steps:
        parents=tuple(parents)
        if op not in OPS or len(parents)!=OPS[op] or any(x not in refs for x in parents):raise ValueError("operation or ancestry")
        weight=1+sum(weights[x] for x in parents);depth=1+max(depths[x] for x in parents)
        if weight>MAX_TREE or depth>MAX_DEPTH:raise ValueError("expression tree or depth cap")
        ids=[refs[x] for x in parents];definition={"op":op,"inputs":ids}
        h=digest({"profile":PROFILE,"domain":domain,"definition":definition})
        if h in nodes:
            if nodes[h]["definition"]!=definition:raise ValueError("content address collision")
            e=values[h]
        else:
            a=values[ids[0]]
            e=-a if op=="neg" else a+values[ids[1]] if op=="add" else a*values[ids[1]]
        add(ident,definition,e,parents,weight,depth)
    if any(x not in refs for x in outputs):raise ValueError("output occurrence")
    for ident in outputs:
        h=refs[ident]
        if "value" not in nodes[h]:nodes[h]["value"]=_function_wire(cls(values[h],p))
    raw=_raw({"profile":PROFILE,"domain":domain,"nodes":[nodes[h] for h in sorted(nodes)],
        "occurrences":occ,"outputs":list(outputs),"semantics":"exact-operations-normalize-at-output-checkpoints"})
    if len(raw)>MAX_BYTES:raise ValueError("wire cap")
    return raw
def verify(raw):
    if type(raw) is not bytes or len(raw)>MAX_BYTES:raise ValueError("wire cap")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE or _raw(o)!=raw:raise ValueError("profile")
        cls,p,read=_domain(o["domain"])
        if not 1<=len(o["nodes"])<=MAX_NODES or not 1<=len(o["occurrences"])<=MAX_OCCURRENCES:raise ValueError("graph cap")
        nodes={n["id"]:n for n in o["nodes"]}
        if len(nodes)!=len(o["nodes"]):raise ValueError("duplicate node")
        sources=[];steps=[]
        for row in o["occurrences"]:
            d=nodes[row["node"]]["definition"]
            if d["op"]=="source":
                if steps or row["parents"]:raise ValueError("source order")
                sources.append((row["id"],read(d["witness"],p)))
            else:steps.append((row["id"],d["op"],tuple(row["parents"])))
        if record(sources,steps,o["outputs"])!=raw:raise ValueError("noncanonical deferred graph")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid deferred graph") from e
def results(raw):
    verify(raw);o=json.loads(raw);_,p,read=_domain(o["domain"])
    nodes={n["id"]:n for n in o["nodes"]};refs={r["id"]:r["node"] for r in o["occurrences"]}
    return {ident:read(nodes[refs[ident]]["value"],p) for ident in o["outputs"]}
