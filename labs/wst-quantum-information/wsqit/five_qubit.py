"""[[5,1,3]] perfect code: definite single-Pauli error syndrome recovery.
Logical inputs are pure single-qubit stabilizer states.
"""
from .stabilizer import Pauli,Stabilizer
from .error_correction import pauli_error
CHECKS=("XZZXI","IXZZX","XIXZZ","ZXIXZ")
LOGICAL={"X":"XXXXX","Y":"YYYYY","Z":"ZZZZZ"}
ERRORS=("IIIII",)+tuple("I"*i+c+"I"*(4-i) for i in range(5) for c in "XYZ")
def error_syndrome(word):
    p=Pauli.word(word)
    if p.n!=5: raise ValueError("dimension")
    return tuple(1 if p.commutes(Pauli.word(g)) else -1 for g in CHECKS)
RECOVERY={error_syndrome(w):w for w in ERRORS}
if len(RECOVERY)!=16: raise RuntimeError("nonunique syndrome")
def encode_five(logical):
    if logical.n!=1: raise ValueError("logical dimension")
    p=logical.generators[0]
    return Stabilizer(5,tuple(Pauli.word(w) for w in CHECKS)+(Pauli.word(LOGICAL[p.label()],p.sign()),))
def syndrome(state):
    if state.n!=5: raise ValueError("dimension")
    s=tuple(state.expectation(w) for w in CHECKS)
    if any(x not in (-1,1) for x in s): raise ValueError("indefinite syndrome")
    return s
def recover(state):
    s=syndrome(state)
    return s,pauli_error(state,RECOVERY[s])
def decode_five(state):
    if syndrome(state)!=(1,1,1,1): raise ValueError("nontrivial syndrome")
    for axis,w in LOGICAL.items():
        v=state.expectation(w)
        if v: return Stabilizer(1,(Pauli.word(axis,v),))
    raise ValueError("logical marginal not pure stabilizer")
