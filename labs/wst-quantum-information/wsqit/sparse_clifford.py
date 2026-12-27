"""Exact rational sparse Pauli coefficients under Clifford operations.
No global matrix, polygon envelope, or approximate pruning. Not a general
stabilizer tableau: pure stabilizer states still use 2**n coefficients.
A coefficient dictionary alone is not a physical state certificate.
"""
from fractions import Fraction
from types import MappingProxyType
from dataclasses import dataclass
from itertools import product

H_MAP={"I":("I",1),"X":("Z",1),"Y":("Y",-1),"Z":("X",1)}
S_MAP={"I":("I",1),"X":("Y",1),"Y":("X",-1),"Z":("Z",1)}
CX_MAP=dict(zip(("".join(p) for p in product("IXYZ",repeat=2)),[
 ("II",1),("IX",1),("ZY",1),("ZZ",1),
 ("XX",1),("XI",1),("YZ",1),("YY",-1),
 ("YX",1),("YI",1),("XZ",-1),("XY",1),
 ("ZI",1),("ZX",1),("IY",1),("IZ",1)]))

@dataclass(frozen=True)
class ExactPauli:
    n:int
    values:object
    def __post_init__(self):
        if type(self.n) is not int or self.n<1: raise ValueError("qubit count")
        out={}
        for k,v in self.values.items():
            if type(k) is not str or len(k)!=self.n or any(c not in "IXYZ" for c in k): raise ValueError("Pauli label")
            if type(v) not in (int,Fraction): raise ValueError("exact rational required")
            v=Fraction(v)
            if abs(v)>1: raise ValueError("Pauli expectation outside [-1,1]")
            if v: out[k]=v
        if out.get("I"*self.n)!=1: raise ValueError("identity")
        object.__setattr__(self,"values",MappingProxyType(out))
    @classmethod
    def zero(cls,n):
        if type(n) is not int or not 1<=n<=16: raise ValueError("zero preparation resource limit: 1..16")
        return cls(n,{"".join(p):1 for p in product("IZ",repeat=n)})
    def _gate(self,axes,table):
        if len(set(axes))!=len(axes) or any(type(i) is not int or not 0<=i<self.n for i in axes): raise ValueError("axes")
        out={}
        for k,v in self.values.items():
            label,sgn=table["".join(k[i] for i in axes)]
            dst=list(k)
            for i,c in zip(axes,label): dst[i]=c
            out["".join(dst)]=sgn*v
        return ExactPauli(self.n,out)
    def h(self,i): return self._gate((i,),H_MAP)
    def s(self,i): return self._gate((i,),S_MAP)
    def cx(self,control,target): return self._gate((control,target),CX_MAP)
    def marginal(self,keep):
        keep=tuple(keep)
        if not keep or any(type(i) is not int or not 0<=i<self.n for i in keep) or tuple(sorted(set(keep)))!=keep: raise ValueError("axes")
        drop=set(range(self.n))-set(keep)
        return ExactPauli(len(keep),{"".join(k[i] for i in keep):v for k,v in self.values.items() if all(k[i]=="I" for i in drop)})
    def expectation(self,k):
        if type(k) is not str or len(k)!=self.n or any(c not in "IXYZ" for c in k): raise ValueError("label")
        return self.values.get(k,Fraction(0))
    def dense(self):
        if self.n>6: raise ValueError("dense debug limit")
        from .core import from_pauli
        return from_pauli({"".join(k):float(self.expectation("".join(k))) for k in product("IXYZ",repeat=self.n)},self.n)
