import hashlib,json,itertools
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_witness import assemble
from wsqit.edge_mesh import planar
from wsqit.network_transport import Network,Port
from wsqit.functional_tensor import contract as dense
from wsqit.sparse_functional_tensor import contract,verify
from wsqit.adaptive_mesh import record,midpoint
from wsqit.refinement_binding import derive
from wsqit.wst_scalar import unpack
def reject(fn):
    try:fn()
    except ValueError:return
    raise AssertionError("invalid accepted")
a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
r=encode(FunctionalPolygon.from_ket([a,b],(2,),0))
q=encode(FunctionalPolygon.from_ket([a,-b],(2,),0))
h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,2,3)),2:(j,(0,),(1,2,3))})
mesh=planar(1,1,"triangle");net=Network(bundle)
p1=[Port(1,x) for x in mesh.faces[0].vertices]
p2=[Port(2,x) for x in mesh.faces[1].vertices]
zero=next(p for p in p1 if net.locate(p)[1].expr==0)
f=next(p for p in p1 if net.locate(p)[1].zero_type().kind=="finite-vanishing")
g=next(p for p in p2 if s.cancel(net.locate(p)[1].expr+net.locate(f)[1].expr)==0)
u=next(p for p in p1 if net.locate(p)[1].zero_type().kind=="nonvanishing")
assert net.locate(f)[1].collapse()==0
# Dense-equivalent matrix product. Expand only the verified sparse default.
fs=[(("i","j"),{(1,1):f,(1,2):zero,(2,1):u,(2,2):g}),
    (("j","k"),{(1,1):u,(1,2):zero,(2,1):f,(2,2):g})]
d={"i":2,"j":2,"k":2}
raw=contract(bundle,d,fs,("i","k"),("j",));o=json.loads(raw)
assert verify(raw)
def compare(o,dense_obj):
    r=o["result"]; sparse={tuple(x["index"]):x["function"] for x in r["entries"]}
    assert all(sparse.get(tuple(x["index"]),r["omitted_function"])==x["function"] for x in dense_obj["result"]["entries"])
compare(o,json.loads(dense(bundle,d,fs,("i","k"),("j",))))
assert any(x["classification"]=="finite-vanishing" for x in o["factors"][0]["ports"])
assert unpack(o["factors"][0]["table"]["retained_entries"],"Z")==3
# Exact cancellation is typed identically vanishing, not an absent result.
c=json.loads(contract(bundle,{"j":2},[(("j",),{(1,):f,(2,):g})],(),("j",)))
assert unpack(c["trace"][0]["cancelled_output_entries"],"Z")==1
assert c["result"]["entries"]==[] and c["result"]["omitted_function"]["type"]["kind"]=="identically-vanishing"
# Repeated factors retain occurrence multiplicity.
rep=[(("j",),{(1,):f,(2,):zero})]*2
compare(json.loads(contract(bundle,{"j":2},rep,(),("j",))),json.loads(dense(bundle,{"j":2},rep,(),("j",))))
# 8192 logical assignments: dense cap rejects, sparse joins need only two multiplies.
dims={"i":64,"j":2,"k":64}
big=[(("i","j"),{(i,j):f if (i,j)==(1,1) else zero for i in range(1,65) for j in (1,2)}),
     (("j","k"),{(j,k):u if (j,k)==(1,1) else zero for j in (1,2) for k in range(1,65)})]
reject(lambda:dense(bundle,dims,big,("i","k"),("j",)))
o=json.loads(contract(bundle,dims,big,("i","k"),("j",)))
assert unpack(o["trace"][0]["logical_joint_extent"],"Z")==8192
assert unpack(o["trace"][0]["join_multiplications"],"Z")==2
assert unpack(o["result"]["retained_entries"],"Z")==1
assert unpack(o["result"]["omitted_entries"],"Z")==4095
# Missing mappings and absent ports must not be silently filled with neutral.
reject(lambda:contract(bundle,{"j":2},[(("j",),{(1,):f})],(),("j",)))
e=next(iter(mesh.shared_edges()));m=midpoint(*e)
ref=derive(record(bundle,((e,),)),((1,1,m),))
assert verify(contract(ref,{"j":1},[(("j",),{(1,):Port(1,m)})],(),("j",),True))
reject(lambda:contract(ref,{"j":1},[(("j",),{(1,):Port(2,m)})],(),("j",),True))
for field in ("classification","default","count"):
    v=json.loads(raw)
    if field=="classification":v["factors"][0]["ports"][0]["classification"]="identically-vanishing"
    elif field=="default":v["result"]["omitted_function"]["type"]["kind"]="forged"
    else:v["trace"][0]["join_multiplications"]="forged"
    reject(lambda:verify(json.dumps(v,sort_keys=True,separators=(",",":")).encode()))
print("dense parity, exact cancellation, finite-order support, 8192-to-2 join example, refined and absent ports, repeated factors and tamper rejection")
