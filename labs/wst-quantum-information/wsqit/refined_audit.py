"""Reuse the declared-graph audit and route selection for refined ports."""
import json,hashlib
from .refined_network import RefinedNetwork
from .network_audit import _audit,z,key
from .network_routing import _select
from .network_transport import _port,_uport,_ustep
from .edge_witness import _raw
from .wst_scalar import unpack
PROFILE="WSQIT-refined-network-audit-v1"
ROUTE="WSQIT-refined-network-route-v1"
LIMIT=32_000_000
def _run(net,rules):
    bound={p for p,(_,w) in net.ports.items() if w is not None}
    absent=sorted(set(net.ports)-bound,key=key)
    return _audit(net,rules,bound,{"profile":PROFILE,
        "binding_digest":hashlib.sha256(net.raw).hexdigest(),"binding":net.obj,
        "excluded_absent_ports":[_port(p) for p in absent],
        "absent_count":z(len(absent))})
def audit(binding,rules):return _run(RefinedNetwork(binding),rules)
def select(binding,rules,start,end,max_candidates=8,max_expansions=512):
    net=RefinedNetwork(binding)
    au=json.loads(_run(net,rules))
    return _select(net,au,start,end,max_candidates,max_expansions,ROUTE)
def verify(raw):
    if type(raw) is not bytes or len(raw)>LIMIT:raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        if o["profile"]==PROFILE:
            expected=audit(_raw(o["binding"]),tuple(_ustep(t["step"]) for t in o["rules"]))
        elif o["profile"]==ROUTE:
            a=o["audit"]
            expected=select(_raw(a["binding"]),tuple(_ustep(t["step"]) for t in a["rules"]),
                _uport(o["start"]),_uport(o["end"]),unpack(o["bounds"]["candidates"],"Z"),unpack(o["bounds"]["expansions"],"Z"))
        else:raise ValueError("profile")
        if expected!=raw:raise ValueError("noncanonical refined audit")
        return True
    except (KeyError,TypeError,AttributeError,IndexError,OverflowError,RecursionError) as e:raise ValueError("invalid refined audit") from e
