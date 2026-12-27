"""Exact expression graphs rooted in independently verified polygon ports.

The entire source bundle is retained. Binding identity is separate from
expression identity; even equal functions at different ports stay distinct.
"""
import hashlib,json
from .edge_witness import _raw
from .network_transport import Network,_port,_uport
from .refined_network import RefinedNetwork
from .functional_polygon_wire import _term
from .functional_expression_graph import record as expression_record,results as expression_results,MAX_OCCURRENCES
PROFILE="WSQIT-port-bound-expression-graph-v1"
LIMIT=32_000_000

def record(bundle,sources,steps,outputs,refined=False):
    if type(refined) is not bool:raise ValueError("source kind")
    sources=tuple(sources)
    if not 1<=len(sources)<=MAX_OCCURRENCES:raise ValueError("source count")
    net=RefinedNetwork(bundle) if refined else Network(bundle)
    rows=[];values=[]
    for ident,port in sources:
        identity,w=net.locate(port)
        if refined:
            binding=identity
        else:
            face=net.obj["faces"][port.face-1]
            binding={"kind":"original-witness-port","record_digest":face["digest"],"term":[_term(x) for x in identity]}
        rows.append({"occurrence":ident,"port":_port(port),"binding":binding})
        values.append((ident,w))
    graph=expression_record(values,steps,outputs)
    return _raw({"profile":PROFILE,"source_kind":"refined" if refined else "original",
        "bundle":net.obj,"bundle_digest":hashlib.sha256(bundle).hexdigest(),
        "sources":rows,"graph":json.loads(graph),"graph_digest":hashlib.sha256(graph).hexdigest(),
        "semantics":"verified-port-functions-distinct-occurrence-ancestry"})
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE or o["source_kind"] not in ("original","refined") or _raw(o)!=raw:raise ValueError("profile")
        g=o["graph"];sources=[(r["occurrence"],_uport(r["port"])) for r in o["sources"]]
        nodes={n["id"]:n for n in g["nodes"]}
        steps=[(r["id"],nodes[r["node"]]["definition"]["op"],tuple(r["parents"])) for r in g["occurrences"] if nodes[r["node"]]["definition"]["op"]!="source"]
        if record(_raw(o["bundle"]),sources,steps,g["outputs"],o["source_kind"]=="refined")!=raw:raise ValueError("port binding or graph mismatch")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid bound expression graph") from e

def results(raw):
    verify(raw)
    return expression_results(_raw(json.loads(raw)["graph"]))
