import sympy as s
from wsqit.functional_witness import FunctionalWitness,t
from wsqit.multivariate_witness import MultivariateWitness,parameters
from wsqit.witness_memo import WitnessMemo
from wsqit.edge_witness import _function_wire
from wsqit.sparse_functional_tensor import contract,verify
from verification.verify_persistent_array_tensor import fixture
m=WitnessMemo(entries=2,wire_bytes=4096)
a=FunctionalWitness(t,0);b=FunctionalWitness(-t,0);c=FunctionalWitness(t,1)
d=FunctionalWitness(t,0,(("named",t,1),))
assert a.collapse()==b.collapse() and m.classify(a)!=m.classify(b)
assert m.classify(a).kind=="finite-vanishing" and m.classify(c).kind=="nonvanishing"
for w in (a,b,c,d):
    assert m.wire(w)==_function_wire(w)
    altered=m.wire(w);altered["type"]["kind"]="forged"
    assert m.wire(w)==_function_wire(w)
assert m.wire(a)!=m.wire(d)
x,y=parameters(2);w=MultivariateWitness(x+y,(0,0))
assert m.wire(w)==_function_wire(w) and m.classify(w)==w.zero_type()
assert m.normalize(FunctionalWitness,t,0)==a
assert m.normalize(FunctionalWitness,t,0)==a and m.hits["normalized"]==1
assert all(len(x)<=2 for x in (m._types,m._wire,m._normalized)) and m.bytes<=4096
# Include exact cancellation, finite-order witnesses, different axis order and duplicate factors.
bundle,dims,fs,out,order=fixture()
for factors,output,elimination in [(fs,out,order),(fs,out,order[::-1]),(fs+[fs[0]],(),("a","d","b","c"))]:
    expected=contract(bundle,dims,factors,output,elimination)
    for mode in ("python","array_persistent"):
        actual=contract(bundle,dims,factors,output,elimination,index_backend=mode,memoize=True)
        assert actual==expected and verify(actual)
print("bounded exact memo, distinct equal-collapse germs, attribution, domain and point separation, immutable wire bytes, uncached canonical replay parity")
