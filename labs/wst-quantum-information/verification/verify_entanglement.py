import numpy as np
from wsqit.core import *
plus=pure(np.array([1,0,0,1])/np.sqrt(2))
minus=pure(np.array([1,0,0,-1])/np.sqrt(2))
for r in [plus,minus]:
    for k in [(0,),(1,)]: assert np.allclose(partial_trace(r,(2,2),k),I/2)
    assert abs(negativity(r,2,2)-.5)<1e-12
    assert abs(entropy(r))<1e-12
assert expectation(plus,tensor(X,X))>.999999
assert expectation(minus,tensor(X,X))<-.999999
assert negativity(pure([1,0,0,0]),2,2)<1e-12
assert abs(entropy(I/2)-1)<1e-12
print("Bell marginal collision, joint distinction, negativity and entropy")
