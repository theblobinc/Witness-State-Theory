import hashlib,json
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode,_uw
from wsqit.edge_witness import assemble
from wsqit.edge_mesh import planar
from wsqit.adaptive_mesh import record,edge,double,midpoint,unpos
from wsqit.refinement_binding import derive,verify
from wsqit.refinement_transport import lift,verify as verify_lift
from wsqit.network_transport import Network,Port,Step
from wsqit.wst_scalar import pack_status
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,3,2)),2:(j,(0,),(1,2,3))})
e=next(iter(planar(1,1,"triangle").shared_edges()))
m=midpoint(*e);child=edge(double(e[0]),m);m2=midpoint(*child)
ref=record(bundle,((e,),(child,)))
proposals=((1,1,m),(1,2,m),(2,1,m2))
raw=derive(ref,proposals);o=json.loads(raw)
assert verify(raw) and derive(ref,tuple(reversed(proposals)))==raw
assert len(o["derivations"])==3
net=Network(bundle)
for i in (1,2):
    wa=net.locate(Port(i,e[0]))[1];wb=net.locate(Port(i,e[1]))[1]
    row=next(p for p in o["faces"][i-1]["ports"] if unpos(p["position"])==double(m))
    assert _uw(row["function"],wa.point).expr==wa.add(wb).expr/2 or s.cancel(_uw(row["function"],wa.point).expr-(wa.expr+wb.expr)/2)==0
    assert row["binding"]["kind"]=="derived-refinement-port"
row=next(p for p in o["faces"][0]["ports"] if unpos(p["position"])==m2)
wa=net.locate(Port(1,e[0]))[1];wb=net.locate(Port(1,e[1]))[1]
assert s.cancel(_uw(row["function"],wa.point).expr-(3*wa.expr+wb.expr)/4)==0
row=next(p for p in o["faces"][1]["ports"] if unpos(p["position"])==m2)
assert row["binding"]["status"]==pack_status("Absent") and "function" not in row
reject(lambda:derive(ref,((2,1,m2),)))
reject(lambda:derive(ref,((1,1,double(e[0])),)))
reject(lambda:derive(ref,(proposals[0],proposals[0])))
for change in ("function","digest","parent"):
    x=json.loads(raw)
    if change=="function":x["derivations"][0]["function"]["type"]["kind"]="forged"
    elif change=="digest":x["derivations"][0]["digest"]="forged"
    else:x["derivations"][0]["parents"][0]["binding_digest"]="forged"
    reject(lambda:verify(json.dumps(x,sort_keys=True,separators=(",",":")).encode()))
# Lift an original two-hop seam loop, retaining actual original transport.
u=Port(1,e[0]);v=Port(2,e[0])
p=net.record((Step("seam",u,v,((1,),)),Step("seam",v,u,((1,),))))
lr=lift(ref,p);lo=json.loads(lr);assert verify_lift(lr)
assert len(lo["lifted_steps"])==2
assert unpos(lo["lifted_steps"][0]["source"]["position"])==tuple(4*x for x in e[0])
assert lo["lifted_steps"][0]["surviving_seams"]
lo["lifted_steps"][0]["surviving_seams"]=[]
reject(lambda:verify_lift(json.dumps(lo,sort_keys=True,separators=(",",":")).encode()))
print("explicit midpoint functions, repeated ancestry, missing-parent rejection, absent new ports, canonical tamper rejection and original-path geometric lift")
