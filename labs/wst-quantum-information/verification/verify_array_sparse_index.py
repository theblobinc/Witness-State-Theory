import itertools,random
import numpy as np
from wsqit.array_sparse_index import IndexRows,match,join,project
from wsqit.numpy_sparse_index import match as tuple_match
def reject(f):
    try:f()
    except ValueError:return
    raise AssertionError("invalid accepted")
rng=random.Random(519)
for _ in range(100):
    n=rng.randrange(1,9);m=rng.randrange(1,9);k=rng.randrange(min(n,m)+1)
    a=tuple("a"+str(i) for i in range(n));b=tuple(reversed(a[:k]))+tuple("b"+str(i) for i in range(m-k))
    x=tuple(sorted({tuple(rng.randrange(1,5) for _ in a) for j in range(20)}))
    y=tuple(sorted({tuple(rng.randrange(1,5) for _ in b) for j in range(20)}))
    left=IndexRows(a,x);right=IndexRows(b,y)
    shared=tuple(i for i in a if i in b);li=tuple(a.index(i) for i in shared);ri=tuple(b.index(i) for i in shared)
    expected=tuple_match(x,y,li,ri)
    assert np.array_equal(match(left,right),expected)
    table,pairs=join(left,right)
    extra=tuple(i for i in b if i not in a)
    rows=sorted((x[i]+tuple(y[j][b.index(e)] for e in extra),(i,j)) for i,j in expected)
    assert table.tuples()==tuple(r for r,p in rows)
    assert pairs.tolist()==[list(p) for r,p in rows]
    keep=tuple(reversed(table.axes[::2]))
    projected,inverse=project(table,keep)
    assert projected.tuples()==tuple(sorted({tuple(r[table.axes.index(i)] for i in keep) for r in table.tuples()}))
    assert all(projected.tuples()[j]==tuple(r[table.axes.index(i)] for i in keep) for r,j in zip(table.tuples(),inverse))
x=np.array([[1,64],[2,63]],dtype=np.int16);r=IndexRows(("a","b"),x);x[:]=9
assert r.tuples()==((1,64),(2,63))
reject(lambda:r.array.setflags(write=True))
reject(lambda:IndexRows(("a",),np.array([[257]],dtype=np.int64)))
reject(lambda:IndexRows(("a",),np.array([[1.0]])))
reject(lambda:IndexRows(("a",),[(1,),(1,)]))
reject(lambda:IndexRows((),[(),()]))
reject(lambda:join(IndexRows(("a",),[(1,),(2,)]),IndexRows(("b",),[(1,),(2,)]),3))
assert join(IndexRows((),[()]),IndexRows((),[()]))[0].tuples()==((),)
assert join(IndexRows(("a",),[]),IndexRows(("b",),[(1,)]))[0].array.shape==(0,2)
for n in (10,11,16):
    axes=tuple(str(i) for i in range(n));r=IndexRows(axes,[(1,)*n,(64,)*n])
    assert match(r,r).tolist()==[[0,0],[1,1]]
print("100 seeded natural join and projection cases, full-width boundary, immutable backing, ordinal and allocation rejection")
