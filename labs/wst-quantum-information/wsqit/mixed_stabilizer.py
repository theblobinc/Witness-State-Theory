"""Normalized projector states of signed commuting Pauli subgroups.
Rank r generators on n qubits represent rho=2^-n sum_{g in G} g.
This is a restricted mixed-state carrier, not arbitrary mixtures.
"""
from dataclasses import dataclass
from fractions import Fraction
from .stabilizer import Pauli, Stabilizer, _basis
from .sparse_clifford import ExactPauli,H_MAP,S_MAP,CX_MAP
import json,hashlib

@dataclass(frozen=True)
class MixedStabilizer:
    n:int
    generators:tuple
    def __post_init__(self):
        if type(self.n) is not int or not 1<=self.n<=256: raise ValueError("qubit resource limit")
        rows=tuple(self.generators)
        if len(rows)>self.n or any(not isinstance(g,Pauli) or g.n!=self.n for g in rows): raise ValueError("generator shape")
        for i,g in enumerate(rows):
            g.sign()
            if any(not g.commutes(h) for h in rows[:i]): raise ValueError("noncommuting generators")
        _basis(rows,self.n)
        object.__setattr__(self,"generators",rows)
    @classmethod
    def from_pure(cls,p): return cls(p.n,p.generators)
    @property
    def rank(self): return len(self.generators)
    @property
    def entropy_bits(self): return self.n-self.rank
    def expectation(self,w):
        p=Pauli.word(w)
        if p.n!=self.n: raise ValueError("dimension")
        piv=_basis(self.generators,self.n)
        while p.vector():
            k=p.vector().bit_length()-1
            if k not in piv: return 0
            p=p.mul(piv[k])
        return p.sign()
    def _gate(self,axes,table):
        if len(set(axes))!=len(axes) or any(type(i) is not int or not 0<=i<self.n for i in axes): raise ValueError("axes")
        return MixedStabilizer(self.n,tuple(p.conjugate(axes,table) for p in self.generators))
    def h(self,i): return self._gate((i,),H_MAP)
    def s(self,i): return self._gate((i,),S_MAP)
    def cx(self,c,t): return self._gate((c,t),CX_MAP)
    def measure(self,w,outcome):
        if type(outcome) is not int or outcome not in (-1,1): raise ValueError("outcome")
        p=Pauli.word(w,outcome)
        if p.n!=self.n: raise ValueError("dimension")
        e=self.expectation(w)
        if e: return (Fraction(1),self) if e==outcome else (Fraction(0),None)
        rows=list(self.generators)
        anti=[i for i,g in enumerate(rows) if not p.commutes(g)]
        if anti:
            old=rows[anti[0]]
            for i in anti[1:]: rows[i]=rows[i].mul(old)
            rows[anti[0]]=p
        else: rows.append(p)
        return Fraction(1,2),MixedStabilizer(self.n,tuple(rows))
    def marginal(self,keep):
        keep=tuple(keep)
        if not keep or any(type(i) is not int or not 0<=i<self.n for i in keep) or tuple(sorted(set(keep)))!=keep: raise ValueError("axes")
        # Kernel of projection onto discarded X/Z columns. Row operations
        # preserve the signed group; only rows in the kernel survive.
        rows=list(self.generators)
        drop=set(range(self.n))-set(keep)
        for bit in [i for i in sorted(drop)]+[self.n+i for i in sorted(drop)]:
            hits=[j for j,p in enumerate(rows) if (p.vector()>>bit)&1]
            if hits:
                pivot=rows[hits[0]]
                for j in hits[1:]: rows[j]=rows[j].mul(pivot)
                rows.pop(hits[0])
        return MixedStabilizer(len(keep),tuple(Pauli.word("".join(p.label()[i] for i in keep),p.sign()) for p in rows))
    def tensor(self,b):
        return MixedStabilizer(self.n+b.n,tuple(Pauli.word(p.label()+"I"*b.n,p.sign()) for p in self.generators)+tuple(Pauli.word("I"*self.n+p.label(),p.sign()) for p in b.generators))
    def expand(self):
        if self.n>16: raise ValueError("explicit expansion limit")
        group=[Pauli(self.n,0,0)]
        for g in self.generators: group += [p.mul(g) for p in group]
        return ExactPauli(self.n,{p.label():p.sign() for p in group})
    def pure(self):
        if self.rank!=self.n: raise ValueError("not pure")
        return Stabilizer(self.n,self.generators)

def encode_mixed(state):
    from .stabilizer_wire import canonical_generators
    rows=canonical_generators(state)
    return json.dumps({"profile":"WSQIT-mixed-projector-rref-v1","basis":"computational-ordered","qubits":state.n,"generators":[{"word":p.label(),"sign":p.sign(),"support":[i for i,c in enumerate(p.label()) if c!="I"]} for p in rows]},sort_keys=True,separators=(",",":")).encode("ascii")

def decode_mixed(raw):
    if type(raw) is not bytes or len(raw)>2_000_000: raise ValueError("wire limit")
    try:
        o=json.loads(raw)
        p=MixedStabilizer(o["qubits"],tuple(Pauli.word(g["word"],g["sign"]) for g in o["generators"]))
        if encode_mixed(p)!=raw: raise ValueError("noncanonical wire")
        return p
    except (KeyError,TypeError,UnicodeError,AttributeError,OverflowError) as e: raise ValueError("invalid wire") from e

def mixed_signature(state): return hashlib.sha256(encode_mixed(state)).hexdigest()
