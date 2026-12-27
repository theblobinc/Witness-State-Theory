"""Small independent field-rank checks of the Pham presentation and enlarged Gram."""
import numpy as np
from independent_rank import rank_mod2,rank_mod3

def verify_ambient(g,m):
    if g.shape!=(1752,1752) or m.shape!=(1752,3126):
        raise ValueError("unexpected matrix shape")
    if np.max(np.abs(g))>127 or np.max(np.abs(m))>127:
        raise OverflowError("int8 model")
    if not np.array_equal(m[:,-1],g[:,0]):
        raise ValueError("degree-one plane pairing mismatch")
    a=g.astype(np.int8); c=m.astype(np.int8)
    s=np.eye(5,dtype=np.int8)-np.eye(5,k=1,dtype=np.int8)
    v=s
    for _ in range(4):v=np.kron(v,s)
    b=np.empty((3126,3126),dtype=np.int8)
    b[:-1,:-1]=v+v.T
    b[-1,:]=c[0];b[:,-1]=c[0]
    block=np.block([[b,c.T],[c,a]])
    out=[]
    for p,f in [(2,rank_mod2),(3,rank_mod3)]:
        r={"prime":p,"gram_rank":f(a),"inclusion_rank":f(c),"ambient_rank":f(b),"augmented_rank":f(block)}
        if r["ambient_rank"]!=2606 or r["augmented_rank"]!=2606:
            raise ValueError("Pham pairing compatibility failure")
        out.append(r)
    return out
