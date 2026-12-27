from itertools import product
import numpy as np
from wsqit.stabilizer import Stabilizer,Pauli
from wsqit.stabilizer_wire import equivalent
from wsqit.five_qubit import *
from wsqit.core import PAULI,tensor
def mat(w):return tensor(*(PAULI["IXYZ".index(c)] for c in w))
assert len(RECOVERY)==16
assert [sum((v<0)*2**(3-i) for i,v in enumerate(error_syndrome(w))) for w in ERRORS]==[0,1,11,10,8,13,5,12,14,2,6,15,9,3,7,4]
proj=np.eye(32,dtype=complex)
for w in CHECKS:proj=proj@(np.eye(32)+mat(w))/2
assert np.allclose(proj@proj,proj) and np.isclose(np.trace(proj),2)
# Knill-Laflamme for all 16 Pauli representatives, including identity.
for a,b in product(ERRORS,repeat=2):
    assert np.allclose(proj@mat(a).conj().T@mat(b)@proj,proj if a==b else 0,atol=1e-12)
for axis in "XYZ":
    for sign in (-1,1):
        logical=Stabilizer(1,(Pauli.word(axis,sign),))
        encoded=encode_five(logical)
        # Independent dense code projector with the corresponding logical eigenspace.
        rho=proj@(np.eye(32)+sign*mat(LOGICAL[axis]))/2
        assert np.allclose(encoded.expand().dense(),rho)
        for w in ERRORS:
            damaged=pauli_error(encoded,w)
            s,corrected=recover(damaged)
            assert s==error_syndrome(w) and equivalent(corrected,encoded)
            assert equivalent(decode_five(corrected),logical)
print("256 Knill-Laflamme matrix checks; 96 exact logical-state/error recoveries; 16 distinct syndromes")
