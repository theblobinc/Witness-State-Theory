"""Signed binary symplectic stabilizer generators for pure n-qubit states.
Polynomial-size representation; exact Pauli queries and projective measurement.
No spherical geometry. Generator sets are not canonical state identities.
"""
from dataclasses import dataclass
from fractions import Fraction
from .sparse_clifford import ExactPauli,H_MAP,S_MAP,CX_MAP

def parity(a): return a.bit_count() & 1
@dataclass(frozen=True)
class Pauli:
    n:int
    x:int
    z:int
    phase:int=0 # i**phase X**x Z**z
    def __post_init__(self):
        if type(self.n) is not int or self.n<1 or any(type(v) is not int or not 0<=v<1<<self.n for v in (self.x,self.z)) or type(self.phase) is not int or not 0<=self.phase<4:
            raise ValueError("invalid binary Pauli")
    @classmethod
    def word(cls,w,sign=1):
        if type(w) is not str or not w or any(c not in "IXYZ" for c in w) or type(sign) is not int or sign not in (-1,1): raise ValueError("invalid word")
        x=sum(1<<i for i,c in enumerate(w) if c in "XY")
        z=sum(1<<i for i,c in enumerate(w) if c in "YZ")
        return cls(len(w),x,z,(w.count("Y")+(2 if sign<0 else 0))%4)
    def label(self):
        return "".join("IXZY"[((self.x>>i)&1)+2*((self.z>>i)&1)] for i in range(self.n))
    def sign(self):
        p=(self.phase-(self.x&self.z).bit_count())%4
        if p not in (0,2): raise ValueError("not Hermitian")
        return 1 if p==0 else -1
    def mul(self,b):
        if self.n!=b.n: raise ValueError("dimension mismatch")
        return Pauli(self.n,self.x^b.x,self.z^b.z,(self.phase+b.phase+2*parity(self.z&b.x))%4)
    def commutes(self,b):
        if self.n!=b.n: raise ValueError("dimension mismatch")
        return parity((self.x&b.z)^(self.z&b.x))==0
    def vector(self): return self.x|(self.z<<self.n)
    def conjugate(self,axes,table):
        w=self.label(); target,sgn=table["".join(w[i] for i in axes)]
        out=list(w)
        for i,c in zip(axes,target): out[i]=c
        return Pauli.word("".join(out),self.sign()*sgn)

def _basis(rows,n):
    """GF(2) elimination retaining exact signed Pauli products."""
    piv={}
    for p in rows:
        while p.vector():
            k=p.vector().bit_length()-1
            if k not in piv: piv[k]=p; break
            p=p.mul(piv[k])
        else: raise ValueError("dependent generators")
    return piv

@dataclass(frozen=True)
class Stabilizer:
    n:int
    generators:tuple
    def __post_init__(self):
        if type(self.n) is not int or not 1<=self.n<=256: raise ValueError("resource limit: 1..256 qubits")
        rows=tuple(self.generators)
        if len(rows)!=self.n or any(not isinstance(p,Pauli) or p.n!=self.n for p in rows): raise ValueError("generator shape")
        for i,p in enumerate(rows):
            p.sign()
            if any(not p.commutes(q) for q in rows[:i]): raise ValueError("noncommuting generators")
        _basis(rows,self.n)
        object.__setattr__(self,"generators",rows)
    @classmethod
    def zero(cls,n):
        if type(n) is not int or not 1<=n<=256: raise ValueError("resource limit")
        return cls(n,tuple(Pauli(n,0,1<<i) for i in range(n)))
    def _gate(self,axes,table):
        if len(set(axes))!=len(axes) or any(type(i) is not int or not 0<=i<self.n for i in axes): raise ValueError("axes")
        return Stabilizer(self.n,tuple(p.conjugate(axes,table) for p in self.generators))
    def h(self,i): return self._gate((i,),H_MAP)
    def s(self,i): return self._gate((i,),S_MAP)
    def cx(self,c,t): return self._gate((c,t),CX_MAP)
    def expectation(self,w):
        p=Pauli.word(w)
        if p.n!=self.n: raise ValueError("dimension")
        piv=_basis(self.generators,self.n)
        while p.vector():
            k=p.vector().bit_length()-1
            if k not in piv: return 0
            p=p.mul(piv[k])
        return p.sign()
    def measure(self,w,outcome):
        """Conditional projective Pauli measurement; return probability and state.
        Explicit +/-1 outcome, no RNG. Impossible outcome returns (0,None).
        """
        if type(outcome) is not int or outcome not in (-1,1): raise ValueError("outcome")
        p=Pauli.word(w,outcome)
        if p.n!=self.n: raise ValueError("dimension")
        anti=[i for i,g in enumerate(self.generators) if not p.commutes(g)]
        if not anti:
            return (Fraction(1),self) if self.expectation(w)==outcome else (Fraction(0),None)
        rows=list(self.generators); old=rows[anti[0]]
        for i in anti[1:]: rows[i]=rows[i].mul(old)
        rows[anti[0]]=p
        return Fraction(1,2),Stabilizer(self.n,tuple(rows))
    def expand(self):
        if self.n>16: raise ValueError("explicit expansion limit")
        group=[Pauli(self.n,0,0)]
        for g in self.generators: group += [p.mul(g) for p in group]
        return ExactPauli(self.n,{p.label():p.sign() for p in group})
    def polygon_generators(self):
        """Compact labeled support records, not the full coefficient polygons."""
        return {"profile":"WSQIT-stabilizer-generator-polygons-v1","qubits":self.n,
                "generators":[{"word":p.label(),"sign":p.sign(),"support":[i for i,c in enumerate(p.label()) if c!="I"]} for p in self.generators],
                "omission":"all coefficients derived by signed group membership; not zero omission"}
