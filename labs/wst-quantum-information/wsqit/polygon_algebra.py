"""Direct algebra on support-indexed operator coefficients (no global matrix
needed for tensor, marginal, local channel or expectation). Sparse zero omission
is exact at the stored float level, not a lossy threshold. Coordinate records
alone are not PSD certificates. For external inputs use from_density or
validate_density; internally composed records inherit mathematical admissibility
only under the declared valid-state and CPTP hypotheses.
"""
from dataclasses import dataclass
from itertools import product
from math import prod,isfinite
from types import MappingProxyType
import numpy as np
from .core import dims_checked,density
from .qudit import local_basis,operator_basis,coordinates,reconstruct
from .geometry import _support_polygons

def _labels(dims):
    return tuple(tuple(x[0] for x in local_basis(d)) for d in dims)
def _indices(axes,n):
    axes=tuple(axes)
    if any(type(i) is not int or i<0 or i>=n for i in axes) or tuple(sorted(set(axes)))!=axes:
        raise ValueError("axes must be unique and ascending")
    return axes

@dataclass(frozen=True)
class PolygonCoordinates:
    dims: tuple
    values: object
    def __post_init__(self):
        dims=dims_checked(self.dims); labels=_labels(dims); vals={}
        for k,v in self.values.items():
            if not isinstance(k,tuple) or len(k)!=len(dims) or any(x not in ls for x,ls in zip(k,labels)):
                raise ValueError("invalid operator word")
            if isinstance(v,(bool,np.bool_)) or not np.isscalar(v) or not np.isrealobj(v) or not isfinite(v):
                raise ValueError("invalid real value")
            if v!=0: vals[k]=float(v)
        identity=("I",)*len(dims)
        if abs(vals.get(identity,0)-1)>1e-10: raise ValueError("identity must be one")
        object.__setattr__(self,"dims",dims); object.__setattr__(self,"values",MappingProxyType(vals))
    @classmethod
    def from_density(cls,rho,dims):
        dims=dims_checked(dims)
        return cls(dims,coordinates(rho,dims))
    def full(self):
        return {k:self.values.get(k,0.) for k in product(*_labels(self.dims))}
    def validate_density(self):
        return reconstruct(self.full(),self.dims)
    def polygon_record(self):
        c=self.full(); layers,incidence=_support_polygons(self.dims,c)
        return {"profile":"WSQIT-polygon-qudit-v2","dims":list(self.dims),
                "reference":{"term":["I"]*len(self.dims),"value":c[("I",)*len(self.dims)]},
                "layers":layers,"incidence":incidence,
                "projection":"planar integer moment curve per support; edges layout only; incidence subset relations"}
    def tensor(self,other):
        return PolygonCoordinates(self.dims+other.dims,{a+b:x*y for a,x in self.values.items() for b,y in other.values.items()})
    def marginal(self,keep):
        keep=_indices(keep,len(self.dims))
        if not keep: raise ValueError("empty marginal is a scalar, not a polygon state")
        drop=set(range(len(self.dims)))-set(keep)
        return PolygonCoordinates(tuple(self.dims[i] for i in keep),
            {tuple(k[i] for i in keep):v for k,v in self.values.items() if all(k[i]=="I" for i in drop)})
    def expectation_word(self,key):
        key=tuple(key)
        if len(key)!=len(self.dims) or any(x not in ls for x,ls in zip(key,_labels(self.dims))): raise ValueError("invalid operator word")
        return self.values.get(key,0.)
    def local_channel(self,axes,kraus):
        """Apply a local channel directly via its small Heisenberg transfer matrix."""
        axes=_indices(axes,len(self.dims))
        if not axes: raise ValueError("empty channel axes")
        subdims=tuple(self.dims[i] for i in axes)
        size=prod(subdims); ks=[np.asarray(k,complex) for k in kraus]
        if not ks or any(k.shape!=(size,size) or not np.isfinite(k).all() for k in ks): raise ValueError("invalid local Kraus shape")
        if not np.allclose(sum(k.conj().T@k for k in ks),np.eye(size),atol=1e-10,rtol=0):
            raise ValueError("not trace preserving")
        basis=list(operator_basis(subdims)); columns={}
        for dst,b,_ in basis:
            adj=sum(k.conj().T@b@k for k in ks)
            for src,a,norm in basis:
                z=np.trace(adj@a)/norm
                if abs(z.imag)>1e-10: raise ValueError("nonreal transfer")
                if z.real!=0: columns.setdefault(src,[]).append((dst,float(z.real)))
        result={}
        for key,val in self.values.items():
            src=tuple(key[i] for i in axes)
            for dst,w in columns.get(src,()):
                out=list(key)
                for i,label in zip(axes,dst): out[i]=label
                out=tuple(out); result[out]=result.get(out,0.)+w*val
        return PolygonCoordinates(self.dims,result)
