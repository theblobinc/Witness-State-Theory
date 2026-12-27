import itertools,json,hashlib
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.edge_mesh import planar
from wsqit.network_transport import Network,Port
from wsqit.sparse_tensor_planner import plan,execute,verify_plan,verify_execution
from wsqit.sparse_functional_tensor import contract
from wsqit.tensor_planner import plan as dense_plan
from wsqit.wst_scalar import unpack,pack
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0));q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,2,3)),2:(j,(0,),(1,2,3))})
mesh=planar(1,1,"triangle");net=Network(bundle)
ps=[Port(1,v) for v in mesh.faces[0].vertices]
zero=next(p for p in ps if net.locate(p)[1].expr==0)
f=next(p for p in ps if net.locate(p)[1].zero_type().kind=="finite-vanishing")
u=next(p for p in ps if net.locate(p)[1].zero_type().kind=="nonvanishing")
g=next(p for p in [Port(2,v) for v in mesh.faces[1].vertices] if s.cancel(net.locate(p)[1].expr+net.locate(f)[1].expr)==0)
d={"i":8,"j":2,"k":4,"l":2};out=("i","l");scopes=(("i","j"),("j","k"),("k","l"))
fs=[(scopes[0],{(i,j):f if (i,j)==(1,1) else zero for i in range(1,9) for j in (1,2)}),
    (scopes[1],{(j,k):u for j in (1,2) for k in range(1,5)}),
    (scopes[2],{(k,l):u for k in range(1,5) for l in (1,2)})]
assert json.loads(dense_plan(d,scopes,out))["selected"]["elimination_order"]==["k","j"]
raw=plan(bundle,d,fs,out);p=json.loads(raw)
assert verify_plan(raw) and p["selected"]["elimination_order"]==["j","k"]
assert p["search_scope"]=="exhaustive-support-model"
assert p["factors"][0]["ports"][0]["classification"]=="finite-vanishing"
# Independent oracle: count actual sparse arithmetic for every order in a
# noncancelling network, including final assembly.
costs=[]
for order in itertools.permutations(("j","k")):
    c=json.loads(contract(bundle,d,fs,out,order))
    peak=max([8]+[unpack(x["peak_join_support"],"Z") for x in c["trace"]])
    mult=sum(unpack(x["join_multiplications"],"Z") for x in c["trace"])
    adds=sum(unpack(x["summed_assignments"],"Z") for x in c["trace"])
    costs.append((peak,mult,adds,order))
best=min(costs);cost=p["selected"]["cost"]
assert best==tuple(unpack(cost[x],"Z") for x in ("peak_modeled_support","join_multiplications","summed_assignments"))+(("j","k"),)
rr=execute(bundle,d,fs,out);o=json.loads(rr)
assert verify_execution(rr)
assert o["contraction"]["result"]==json.loads(contract(bundle,d,fs,out,("k","j")))["result"]
# Support projection ignores cancellation; execution recomputes it.
cf=[(("j",),{(1,):f,(2,):g})]
c=json.loads(execute(bundle,{"j":2},cf,()))
assert unpack(c["plan"]["selected"]["steps"][0]["projected_support"],"Z")==1
assert unpack(c["contraction"]["result"]["retained_entries"],"Z")==0
assert c["contraction"]["result"]["omitted_function"]["type"]["kind"]=="identically-vanishing"
# Model failure is not a claim of mathematical impossibility.
assert json.loads(plan(bundle,d,fs,out,cap=1))["status"]=="no-plan-within-support-model"
axes=tuple("abcdef");factors=[((a,),{(1,):u}) for a in axes]
assert json.loads(plan(bundle,{a:1 for a in axes},factors,(),beam=2))["search_scope"]=="bounded-beam"
reject(lambda:plan(bundle,{"j":2},[(("j",),{(1,):f})],()))
for key in ("plan_digest","contraction_digest","classification"):
    v=json.loads(rr)
    if key=="classification":v["plan"]["factors"][0]["ports"][0]["classification"]="identically-vanishing"
    else:v[key]="forged"
    reject(lambda:verify_execution(json.dumps(v,sort_keys=True,separators=(",",":")).encode()))
print("sparse versus dense order reversal, exhaustive execution oracle, finite-order retention, cancellation overapproximation, bounded search and replay rejection")
print("actual sparse order costs",costs)
