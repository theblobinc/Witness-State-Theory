import numpy as np
from wsqit.core import *
r=pure([0,1]); g=.31
k0=np.diag([1,np.sqrt(1-g)]); k1=np.array([[0,np.sqrt(g)],[0,0]])
assert np.allclose(channel(r,[k0,k1]),np.diag([g,1-g]))
assert np.allclose(channel(r,[X]),pure([1,0]))
assert np.allclose(measurement(r,[np.diag([1,0]),np.diag([0,1])]),[0,1])
for f in [lambda:channel(r,[I/2]),lambda:measurement(r,[I/2]),lambda: density(np.diag([1.1,-.1]))]:
    try: f()
    except ValueError: pass
    else: raise AssertionError("invalid object accepted")
print("amplitude damping, unitary channel, POVM and invalid inputs")
