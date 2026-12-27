import hashlib,itertools,json
import sympy as s
from wsqit.functional_witness import t
from wsqit.functional_polygon import FunctionalPolygon
from wsqit.functional_polygon_wire import encode
from wsqit.edge_mesh import planar
from wsqit.edge_witness import assemble
from wsqit.network_transport import Network,Port
from wsqit.sparse_functional_tensor import contract,verify
from wsqit.array_functional_factor import ArrayFactor,combine
from wsqit.array_sparse_index import IndexRows
def fixture(n=2,constant=False):
    a=(1-t*t)/(1+t*t);b=2*s.I*t/(1+t*t)
    r=encode(FunctionalPolygon.from_ket([1,0] if constant else [a,b],(2,),0))
    q=encode(FunctionalPolygon.from_ket([1,0] if constant else [a,-b],(2,),0))
    h=hashlib.sha256(r).hexdigest();j=hashlib.sha256(q).hexdigest()
    bundle=assemble("triangle",(1,1),{h:r,j:q},{1:(h,(0,),(1,2,3)),2:(j,(0,),(1,2,3))})
    net=Network(bundle);mesh=planar(1,1,"triangle")
    ps=[Port(1,p) for p in mesh.faces[0].vertices]
    zero=next(p for p in ps if net.locate(p)[1].expr==0)
    u=next(p for p in ps if net.locate(p)[1].zero_type().kind=="nonvanishing")
    f=u if constant else next(p for p in ps if net.locate(p)[1].zero_type().kind=="finite-vanishing")
    g=u if constant else next(p for p in [Port(2,p) for p in mesh.faces[1].vertices] if s.cancel(net.locate(p)[1].expr+net.locate(f)[1].expr)==0)
    d=dict.fromkeys(("a","b","c","d"),n)
    fs=[(("a","b"),{(i,j):f if i==j else zero for i,j in itertools.product(range(1,n+1),repeat=2)}),
        (("b","c"),{(i,j):u if i==j else g for i,j in itertools.product(range(1,n+1),repeat=2)}),
        (("c","d"),{(i,j):u if i==j else zero for i,j in itertools.product(range(1,n+1),repeat=2)})]
    return bundle,d,fs,("d","a"),("b","c")
def main():
    bundle,d,fs,out,order=fixture()
    for factors,output,elimination in [(fs,out,order),(fs,out,order[::-1]),(fs+[fs[0]],(),("a","d","b","c"))]:
        old=contract(bundle,d,factors,output,elimination)
        result=contract(bundle,d,factors,output,elimination,index_backend="array_persistent")
        assert old==result and verify(result)
        assert len(json.loads(result)["trace"])==len(elimination)+1
    # Cancellation at an elimination boundary leaves empty support, not an
    # absent coefficient. Subsequent factors cannot restore that support.
    net=Network(bundle)
    f=fs[0][1][(1,1)];g=fs[1][1][(1,2)];u=fs[2][1][(1,1)]
    _,w=net.locate(f);_,v=net.locate(g);_,z=net.locate(u)
    first=ArrayFactor(IndexRows(("x",),[(1,),(2,)]),(w,v))
    empty,work,peak,n,cancelled=combine([(0,(("x",),first,"first"))],(),type(w),w.point,4096,65536)
    assert len(empty)==0 and cancelled==1 and n==2
    second=ArrayFactor(IndexRows(("y",),[(1,)]),(z,))
    last,*_=combine([(0,((),empty,"empty")),(1,(("y",),second,"second"))],("y",),type(w),w.point,4096,65536)
    assert len(last)==0 and last.support.array.shape==(0,1)
    print("multi-elimination byte parity, permuted output, repeated factors, exact cancellation propagated across boundaries")
if __name__=="__main__":main()
