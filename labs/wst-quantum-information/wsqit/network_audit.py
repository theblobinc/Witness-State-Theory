"""Deterministic spanning-forest audit of declared functional transport rules.

The undirected graph is built only from explicitly declared directed steps.
Missing reverse directions are reported, not invented. Fundamental cycles
and directed round trips are distinct from arbitrary directed-cycle search.
"""
from collections import deque
import hashlib,json
import sympy as s
from .network_transport import Network,Port,Step,_port,_step_obj,_ustep,_domain,_rat,MAX_STEPS
from .edge_witness import _raw,_uz
from .wst_scalar import pack,unword

PROFILE="WSQIT-functional-network-audit-v1"
MAX_RULES=256
LIMIT=32_000_000
def key(p):return (p.face,p.position)
def edge(a,b):return tuple(sorted((a,b),key=key))
def z(n):return pack("Z",n)

def forest(vertices,edges):
    """Deterministic BFS spanning forest plus one fundamental cycle per chord."""
    adj={v:[] for v in vertices}
    for a,b in edges:adj[a].append(b);adj[b].append(a)
    seen=set();tree=set();components=[]
    for root in sorted(vertices,key=key):
        if root in seen:continue
        seen.add(root);q=deque([root]);component=[]
        while q:
            a=q.popleft();component.append(a)
            for b in sorted(adj[a],key=key):
                if b not in seen:
                    seen.add(b);q.append(b);tree.add(edge(a,b))
        components.append(tuple(sorted(component,key=key)))
    tadj={v:[] for v in vertices}
    for a,b in tree:tadj[a].append(b);tadj[b].append(a)
    def route(a,b):
        parents={a:None};q=deque([a])
        while q:
            p=q.popleft()
            if p==b:break
            for x in sorted(tadj[p],key=key):
                if x not in parents:parents[x]=p;q.append(x)
        if b not in parents:raise ArithmeticError("forest disconnected")
        out=[b]
        while out[-1]!=a:out.append(parents[out[-1]])
        return tuple(reversed(out))
    cycles=[]
    for a,b in sorted(set(edges)-tree,key=lambda e:(key(e[0]),key(e[1]))):
        cycles.append((a,)+route(b,a))
    return components,tree,cycles

def audit(bundle,rules):
    net=Network(bundle)
    vertices={Port(unword(f["face"]),tuple(_uz(x) for x in p)) for f in net.obj["faces"] for p in f["vertices"]}
    return _audit(net,rules,vertices,{"profile":PROFILE,"bundle_digest":hashlib.sha256(bundle).hexdigest(),"bundle":net.obj})

def _audit(net,rules,vertices,header):
    rules=tuple(rules)
    if len(rules)>MAX_RULES:raise ValueError("rule limit")
    declared={};local=[]
    for st in rules:
        if not isinstance(st,Step):raise ValueError("rule")
        pair=(st.source,st.target)
        if pair in declared:raise ValueError("duplicate directed rule")
        # Single-hop path validation also checks domain shapes and geometry.
        p,_=net.path((st,))
        declared[pair]=st
        local.append((pair,p["trace"][0]))
    local.sort(key=lambda item:tuple(map(key,item[0])))
    edges={edge(a,b) for a,b in declared}
    components,tree,cycles=forest(vertices,edges)
    def evaluate_route(ports):
        pairs=tuple(zip(ports,ports[1:]))
        missing=[{"source":_port(a),"target":_port(b)} for a,b in pairs if (a,b) not in declared]
        if missing:return {"status":"missing-directed-rule","missing":missing}
        if len(pairs)>MAX_STEPS:return {"status":"path-resource-limit"}
        p,_=net.path(tuple(declared[e] for e in pairs))
        return {"status":"verified","path":p}
    roundtrips=[]
    for a,b in sorted(edges,key=lambda e:tuple(map(key,e))):
        roundtrips.append({"edge":[_port(a),_port(b)],"forward":evaluate_route((a,b,a)),"reverse":evaluate_route((b,a,b))})
    basis=[]
    for ports in cycles:
        basis.append({"ports":[_port(p) for p in ports],"forward":evaluate_route(ports),"reverse":evaluate_route(tuple(reversed(ports)))})
    reports=[r[d] for r in roundtrips+basis for d in ("forward","reverse")]
    complete=all(r["status"]=="verified" for r in reports)
    maps_identity=complete and all(r["path"]["loop"]=="identity-map" for r in reports)
    local_equal=all(t["declared_local_comparison"]["kind"]=="identical-function" for _,t in local)
    geometric_seams={(Port(i,p),Port(j,p)) for i,j,p in net.seams}
    uncovered=sorted(geometric_seams-set(declared),key=lambda e:tuple(map(key,e)))
    # Claim applies only to declared graph. Vacuous no-rule audits are explicit.
    status=("no-declared-rules" if not rules else "incomplete" if not complete else
            "identity-map-consistent" if maps_identity else "nonidentity-cycle")
    return _raw({**header,
        "scope":"declared-transport-graph","counts":{"ports":z(len(vertices)),"undirected_edges":z(len(edges)),
          "directed_rules":z(len(rules)),"components":z(len(components)),"cycle_rank":z(len(cycles)),
          "uncovered_geometric_directions":z(len(uncovered))},
        "components":[[_port(p) for p in c] for c in components],
        "tree_edges":[[_port(a),_port(b)] for a,b in sorted(tree,key=lambda e:tuple(map(key,e)))],
        "rules":[t for _,t in local],"uncovered_geometric_directions":[{"source":_port(a),"target":_port(b)} for a,b in uncovered],
        "roundtrips":roundtrips,"fundamental_cycles":basis,"map_status":status,
        "local_witness_status":"no-declared-rules" if not rules else "all-match" if local_equal else "mismatch"})

def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE:raise ValueError("profile")
        if audit(_raw(o["bundle"]),tuple(_ustep(t["step"]) for t in o["rules"]))!=raw:raise ValueError("noncanonical audit")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid audit") from e
