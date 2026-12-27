"""Canonical signed stabilizer generator records via binary reduced row echelon form.
The wire is canonical for pure stabilizer density operators in the declared
ordered computational basis, not for arbitrary quantum states or preparation history.
"""
import json, hashlib
from .stabilizer import Stabilizer, Pauli, _basis

PROFILE="WSQIT-pure-stabilizer-rref-v1"
MAX_WIRE=2_000_000

def canonical_generators(state):
    piv=_basis(state.generators,state.n)
    # Remove each lower pivot from all higher rows. Products commute and
    # retain their exact phases. Fixed column order: x bits then z bits.
    for k in sorted(piv):
        for j in sorted(piv):
            if j>k and ((piv[j].vector()>>k)&1):
                piv[j]=piv[j].mul(piv[k])
    return tuple(piv[k] for k in sorted(piv,reverse=True))

def encode_stabilizer(state):
    rows=canonical_generators(state)
    obj={"profile":PROFILE,"basis":"computational-ordered","qubits":state.n,
         "generators":[{"word":p.label(),"sign":p.sign(),
                        "support":[i for i,c in enumerate(p.label()) if c!="I"]} for p in rows]}
    return json.dumps(obj,sort_keys=True,separators=(",",":"),ensure_ascii=True).encode("ascii")

def decode_stabilizer(raw):
    if type(raw) is not bytes or len(raw)>MAX_WIRE: raise ValueError("wire limit/type")
    try:
        o=json.loads(raw)
        if o["profile"]!=PROFILE or o["basis"]!="computational-ordered": raise ValueError("profile")
        n=o["qubits"]
        if type(n) is not int or not 1<=n<=256 or len(o["generators"])!=n: raise ValueError("size")
        rows=tuple(Pauli.word(r["word"],r["sign"]) for r in o["generators"])
        state=Stabilizer(n,rows)
        if encode_stabilizer(state)!=raw: raise ValueError("noncanonical wire")
        return state
    except (KeyError,TypeError,UnicodeError,AttributeError,OverflowError) as e:
        raise ValueError("invalid wire") from e

def signature(state):
    return hashlib.sha256(encode_stabilizer(state)).hexdigest()

def equivalent(a,b):
    return encode_stabilizer(a)==encode_stabilizer(b)
