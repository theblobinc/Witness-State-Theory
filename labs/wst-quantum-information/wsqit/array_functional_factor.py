"""Persistent contiguous support and exact coefficient sidecars.

Projection grouping is structural only; every resulting function is normalized
and classified in the existing exact carrier before support is retained.
"""
from dataclasses import dataclass
import numpy as np
from .array_sparse_index import IndexRows,join,project,match

@dataclass(frozen=True,slots=True)
class ArrayFactor:
    support:IndexRows
    values:tuple
    def __post_init__(self):
        if not isinstance(self.support,IndexRows) or type(self.values) is not tuple or len(self.values)!=self.support.n:
            raise ValueError("factor alignment")
    def __len__(self):return self.support.n
    @classmethod
    def from_mapping(cls,axes,vals):
        keys=tuple(sorted(vals))
        return cls(IndexRows(axes,keys),tuple(vals[k] for k in keys))
    def items(self):
        return zip(self.support.tuples(),self.values)

def combine(ordered,keep,cls,point,cap,work_limit,*,memo=None):
    table=IndexRows((),[()]);exprs=(1,);work=0;peak=1
    for _,(axes,right,h) in ordered:
        if tuple(axes)!=right.support.axes:raise ArithmeticError("factor scope")
        remaining=work_limit-work
        if remaining<=0:
            if len(match(table,right.support,1)):raise ValueError("sparse join work limit")
            table,pairs=join(table,right.support,cap)
        else:
            table,pairs=join(table,right.support,min(cap,remaining))
        work+=len(pairs);peak=max(peak,table.n)
        exprs=tuple(memo.multiply(exprs[i],right.values[j].expr) if memo else exprs[i]*right.values[j].expr for i,j in pairs)
    joined_count=table.n
    projected,inverse=project(table,keep)
    acc=[0]*projected.n
    # Join sorts full assignments lexicographically, exactly matching the
    # reference summation order even when output axes are permuted.
    for i,e in zip(inverse,exprs):acc[int(i)]+=e
    retained=[];values=[];cancelled=0
    for i,e in enumerate(acc):
        w=memo.normalize(cls,e,point) if memo else cls(e,point)
        if (memo.classify(w) if memo else w.zero_type()).kind=="identically-vanishing":cancelled+=1
        else:retained.append(i);values.append(w)
    rows=projected.array[np.asarray(retained,dtype=np.int64)]
    # Projection is unique and stable subselection preserves uniqueness.
    out=ArrayFactor(IndexRows._from_unique(tuple(keep),rows),tuple(values))
    return out,work,peak,joined_count,cancelled
