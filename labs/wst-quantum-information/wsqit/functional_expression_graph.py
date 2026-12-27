"""Content-addressed exact functional DAG with separate occurrence ancestry.

Source witnesses are declared, not externally authenticated. Each operation
normalizes in its exact carrier; this is not a symbolic expression parser.
"""
import hashlib,json,re
from .edge_witness import _raw,_function_wire
from .sparse_task_graph import _domain,_domain_wire
from .functional_witness import FunctionalWitness
from .multivariate_witness import MultivariateWitness
PROFILE="WSQIT-functional-expression-graph-v1"
MAX_OCCURRENCES=512
MAX_NODES=512
MAX_BYTES=16_000_000
MAX_DEPTH=64
OPS={"add":2,"mul":2,"neg":1}
def digest(o):return hashlib.sha256(_raw(o)).hexdigest()
def name(x):
    if type(x) is not str or not re.fullmatch("[A-Za-z][A-Za-z0-9_.:-]{0,95}",x):raise ValueError("occurrence name")
    return x
def record(sources,steps,outputs,*,candidate_lookup=None):
    """Build canonical bytes. A candidate lookup is untrusted until verify()."""
    sources=tuple(sources);steps=tuple(steps);outputs=tuple(outputs)
    if not sources or len(sources)+len(steps)>MAX_OCCURRENCES or not outputs or len(outputs)>MAX_OCCURRENCES:raise ValueError("graph size")
    first=sources[0][1]
    if type(first) not in (FunctionalWitness,MultivariateWitness):raise ValueError("carrier")
    domain=_domain_wire(first);cls,p,read=_domain(domain)
    nodes={};values={};occ=[];refs={};depths={}
    def add(ident,definition,w,parents,depth):
        ident=name(ident)
        if ident in refs or depth>MAX_DEPTH:raise ValueError("occurrence duplicate or depth")
        h=digest({"profile":PROFILE,"domain":domain,"definition":definition})
        node={"id":h,"definition":definition,"value":_function_wire(w)}
        if h in nodes:
            if nodes[h]!=node:raise ValueError("content address collision")
        else:
            if len(nodes)>=MAX_NODES:raise ValueError("node cap")
            nodes[h]=node;values[h]=w
        refs[ident]=h;depths[ident]=depth
        occ.append({"id":ident,"node":h,"parents":list(parents)})
    for ident,w in sources:
        if type(w) is not cls or w.point!=p:raise ValueError("explicit domain alignment required")
        add(ident,{"op":"source","witness":_function_wire(w)},w,(),1)
    for ident,op,parents in steps:
        parents=tuple(parents)
        if op not in OPS or len(parents)!=OPS[op] or any(x not in refs for x in parents):raise ValueError("operation or ancestry")
        ids=[refs[x] for x in parents]
        definition={"op":op,"inputs":ids}
        h=digest({"profile":PROFILE,"domain":domain,"definition":definition})
        if h in nodes:
            if nodes[h]["definition"]!=definition:raise ValueError("content address collision")
            w=values[h]
        else:
            cached=candidate_lookup(domain,definition) if candidate_lookup is not None else None
            if cached is not None:
                # Typed canonical decoding is not proof of the operation.
                # The ordinary verifier never supplies this lookup.
                w=read(cached,p)
            else:
                a=values[ids[0]]
                if op=="neg":w=cls(-a.expr,p)
                elif op=="add":w=a.add(values[ids[1]])
                else:w=a.mul(values[ids[1]])
        add(ident,definition,w,parents,1+max(depths[x] for x in parents))
    if len(set(outputs))!=len(outputs) or any(x not in refs for x in outputs):raise ValueError("output occurrence")
    o={"profile":PROFILE,"domain":domain,"nodes":[nodes[h] for h in sorted(nodes)],
       "occurrences":occ,"outputs":list(outputs),
       "semantics":"ordered-exact-operations-distinct-occurrence-ancestry"}
    raw=_raw(o)
    if len(raw)>MAX_BYTES:raise ValueError("graph wire cap")
    return raw
def verify(raw):
    if type(raw) is not bytes or len(raw)>MAX_BYTES:raise ValueError("graph wire cap")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE or _raw(o)!=raw:raise ValueError("graph profile")
        cls,p,read=_domain(o["domain"])
        if not 1<=len(o["nodes"])<=MAX_NODES or not 1<=len(o["occurrences"])<=MAX_OCCURRENCES:raise ValueError("graph cap")
        nodes={n["id"]:n for n in o["nodes"]}
        if len(nodes)!=len(o["nodes"]):raise ValueError("duplicate node")
        sources=[];steps=[]
        for row in o["occurrences"]:
            node=nodes[row["node"]];d=node["definition"]
            if d["op"]=="source":
                if steps or row["parents"]:raise ValueError("source order")
                sources.append((row["id"],read(d["witness"],p)))
            else:steps.append((row["id"],d["op"],tuple(row["parents"])))
        if record(sources,steps,o["outputs"])!=raw:raise ValueError("noncanonical graph or forged ancestry")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid graph") from e
def results(raw):
    verify(raw);o=json.loads(raw);_,p,read=_domain(o["domain"])
    nodes={r["id"]:r for r in o["nodes"]};refs={r["id"]:r["node"] for r in o["occurrences"]}
    return {ident:read(nodes[refs[ident]]["value"],p) for ident in o["outputs"]}
