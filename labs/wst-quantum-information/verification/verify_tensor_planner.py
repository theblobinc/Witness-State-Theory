import json,hashlib,itertools
import sympy as s
from wsqit.tensor_planner import plan,estimate,verify_plan,execute,verify_execution
from wsqit.functional_tensor import contract
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.edge_mesh import planar
from wsqit.network_transport import Port
from wsqit.wst_scalar import unpack,pack
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
# A bad order exceeds the executor's joint iteration cap, while another fits.
scopes=(("i","j"),("j","k"),("k","l"))
out=("i","l");dims={"i":64,"j":2,"k":64,"l":2}
raw=plan(dims,scopes,out);o=json.loads(raw)
assert verify_plan(raw) and o["selected"]["elimination_order"]==["k","j"]
assert estimate(dims,scopes,out,("j","k")) is None
assert unpack(o["selected"]["cost"]["peak_joint_entries"],"Z")==256
# Independent exhaustive oracle across a set of heterogeneous dimensions.
for extents in ((2,3,4,2),(4,2,3,5),(3,2,6,2)):
    d=dict(zip(("i","j","k","l"),extents))
    raw=plan(d,scopes,out);o=json.loads(raw)
    expected=[]
    for order in itertools.permutations(("j","k")):
        cost,trace=estimate(d,scopes,out,order)
        # independent direct dense arithmetic count for these chain scopes
        i,j,k,l=extents
        n1,n2=(i*j*k,i*k*l) if order[0]=="j" else (j*k*l,i*j*l)
        assert cost[2]==2*n1+2*n2+i*l and cost[3]==n1+n2+i*l
        expected.append(((cost[0],cost[1],cost[2]+cost[3],order),order))
    assert tuple(o["selected"]["elimination_order"])==min(expected)[1]
    assert verify_plan(raw)
# All possible first eliminations exceed joint cap.
bad=json.loads(plan({"a":17,"b":17,"c":17},(("a","b"),("b","c"),("c","a")),()))
assert bad["status"]=="no-feasible-order"
names=tuple("abcdefg")
beam=json.loads(plan({a:1 for a in names},tuple((a,) for a in names),(),beam=2))
assert beam["search_scope"]=="bounded-beam" and beam["status"]=="selected"
# Actual exact contraction of source ports, with variable index dimensions.
r=encode(FunctionalPolygon.from_ket([1,0],(2,),0));h=hashlib.sha256(r).hexdigest()
bundle=assemble("triangle",(1,1),{h:r},{1:(h,(0,),(1,2,3)),2:(h,(0,),(1,2,3))})
ports=[Port(1,p) for p in planar(1,1,"triangle").faces[0].vertices]
d={"i":4,"j":2,"k":5,"l":2}
fs=[(ax,{k:ports[sum(k)%3] for k in itertools.product(*(range(1,d[a]+1) for a in ax))}) for ax in scopes]
raw=execute(bundle,d,fs,out)
o=json.loads(raw);assert verify_execution(raw)
assert o["contraction"]["result"]==json.loads(contract(bundle,d,fs,out,("j","k")))["result"]
assert o["plan"]["selected"]["elimination_order"]==["k","j"]
for field in ("plan_digest","contraction_digest","plan"):
    v=json.loads(raw)
    if field=="plan":v[field]["selected"]["cost"]["multiplications"]=pack("Z",1)
    else:v[field]="forged"
    reject(lambda:verify_execution(json.dumps(v,sort_keys=True,separators=(",",":")).encode()))
print("dense cap-aware order selection, exhaustive arithmetic oracle, bounded beam, no feasible order, exact planned contraction and tamper rejection")
