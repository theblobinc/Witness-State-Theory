import numpy as np
from wsqit.core import *
r=pure([1,0,0,0]); r=channel(r,[tensor(H,I)]); r=channel(r,[CNOT])
assert np.allclose(r,pure(np.array([1,0,0,1])/np.sqrt(2)))
assert np.allclose(channel(r,[CNOT]),tensor(pure([1/np.sqrt(2),1/np.sqrt(2)]),pure([1,0])))
print("Bell circuit and inverse CNOT")
