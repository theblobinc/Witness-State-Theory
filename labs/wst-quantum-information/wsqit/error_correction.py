"""Three-qubit bit-flip repetition code, exact stabilizer-compatible path.
This code corrects at most one X error; it is not a general single-qubit code.
Logical inputs are pure one-qubit stabilizer states.
"""
from fractions import Fraction
from .stabilizer import Pauli, Stabilizer
from .stabilizer_wire import equivalent

CHECKS=("ZZI","IZZ")
SYNDROME_TO_X={(1,1):None,(-1,1):0,(-1,-1):1,(1,-1):2}

def pauli_error(state,word):
    e=Pauli.word(word)
    if e.n!=state.n: raise ValueError("dimension")
    return Stabilizer(state.n,tuple(Pauli(g.n,g.x,g.z,(g.phase+(0 if g.commutes(e) else 2))%4) for g in state.generators))

def encode_repetition(logical):
    if logical.n!=1: raise ValueError("one logical qubit required")
    g=logical.generators[0]
    rows=(Pauli.word(g.label()+"II",g.sign()),Pauli.word("IZI"),Pauli.word("IIZ"))
    return Stabilizer(3,rows).cx(0,1).cx(0,2)

def syndrome(state):
    if state.n!=3: raise ValueError("three qubits required")
    s=tuple(state.expectation(w) for w in CHECKS)
    if any(x not in (-1,1) for x in s): raise ValueError("not a definite syndrome; measurement required")
    return s

def recover(state):
    s=syndrome(state); i=SYNDROME_TO_X[s]
    corrected=state if i is None else pauli_error(state,"".join("X" if j==i else "I" for j in range(3)))
    return s,corrected

def decode_repetition(state):
    if syndrome(state)!=(1,1): raise ValueError("nontrivial syndrome")
    p=state.cx(0,2).cx(0,1)
    for w in "XYZ":
        v=p.expectation(w+"II")
        if v:
            return Stabilizer(1,(Pauli.word(w,v),))
    raise ValueError("logical marginal not pure stabilizer")
