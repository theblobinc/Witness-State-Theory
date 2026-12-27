from wsqit.stabilizer import Stabilizer,Pauli
from wsqit.stabilizer_wire import equivalent
from wsqit.error_correction import *
from wsqit.core import pure
import numpy as np
for axis in "XYZ":
    for sign in [-1,1]:
        logical=Stabilizer(1,(Pauli.word(axis,sign),))
        encoded=encode_repetition(logical)
        assert syndrome(encoded)==(1,1)
        for word in ("III","XII","IXI","IIX"):
            damaged=pauli_error(encoded,word)
            s,recovered=recover(damaged)
            assert equivalent(encoded,recovered)
            assert equivalent(logical,decode_repetition(recovered))
            for check,outcome in zip(CHECKS,s):
                prob,post=damaged.measure(check,outcome)
                assert prob==1 and equivalent(post,damaged)
        # A logical Z is undetected; document the code distance limitation.
        if axis=="X":
            bad=pauli_error(encoded,"ZII")
            assert syndrome(bad)==(1,1) and not equivalent(logical,decode_repetition(bad))
# Dense oracle for encoded logical |+>.
p=encode_repetition(Stabilizer.zero(1).h(0))
assert np.allclose(p.expand().dense(),pure(np.array([1,0,0,0,0,0,0,1])/np.sqrt(2)))
print("24 exact logical/input error combinations, deterministic check measurements, dense GHZ oracle, undetected phase error counterexample")
