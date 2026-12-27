"""Contiguous immutable positive-ordinal support tables.

Structural indices only: coefficients remain exact symbolic objects.
Inputs are validated once, then internal natural joins preserve uniqueness.
No conversion to a floating-point or reduced mathematical carrier.
"""
from dataclasses import dataclass
import numpy as np
from .numpy_sparse_index import MAX_ROWS,MAX_AXES,MAX_PAIRS

@dataclass(frozen=True,slots=True,init=False)
class IndexRows:
    axes:tuple
    _data:bytes
    n:int
    def __init__(self,axes,rows):
        axes=tuple(axes)
        if len(axes)>MAX_AXES or any(type(a) is not str or not a for a in axes) or len(set(axes))!=len(axes):raise ValueError("axes")
        if isinstance(rows,np.ndarray):
            if rows.dtype.kind not in "iu" or rows.ndim!=2 or rows.shape[1]!=len(axes) or len(rows)>MAX_ROWS:raise ValueError("array shape or type")
            if np.any(rows<1) or np.any(rows>64):raise ValueError("ordinal range")
            a=np.ascontiguousarray(rows,dtype=np.uint8)
        else:
            rows=tuple(rows)
            if len(rows)>MAX_ROWS or any(len(r)!=len(axes) or any(type(x) is not int or not 1<=x<=64 for x in r) for r in rows):raise ValueError("ordinal rows")
            a=np.asarray(rows,dtype=np.uint8).reshape(len(rows),len(axes))
        if len(a)>1 and (not axes or len(np.unique(a,axis=0))!=len(a)):raise ValueError("duplicate rows")
        self._init(axes,a)
    def _init(self,axes,a):
        object.__setattr__(self,"axes",tuple(axes));object.__setattr__(self,"n",len(a))
        object.__setattr__(self,"_data",a.tobytes(order="C"))
    @property
    def array(self):return np.frombuffer(self._data,dtype=np.uint8).reshape(self.n,len(self.axes))
    @classmethod
    def _from_unique(cls,axes,a):
        # Internal only: uniqueness follows from the natural join of two
        # unique full assignments. Projection uses a separate unique step.
        out=object.__new__(cls);out._init(axes,a);return out
    def tuples(self):return tuple(map(tuple,self.array.tolist()))

def _pairs(a,b,li,ri,limit):
    if type(limit) is not int or not 1<=limit<=MAX_PAIRS:raise ValueError("pair cap")
    if not len(a) or not len(b):return np.empty((0,2),dtype=np.int64)
    if not li:
        if len(a)*len(b)>limit:raise ValueError("pair limit")
        return np.column_stack((np.repeat(np.arange(len(a),dtype=np.int64),len(b)),np.tile(np.arange(len(b),dtype=np.int64),len(a))))
    keys=np.concatenate((a[:,li],b[:,ri]),axis=0)
    if len(li)<=10:
        codes=np.zeros(len(keys),dtype=np.uint64)
        for col in range(len(li)):codes=(codes<<np.uint64(6))|(keys[:,col].astype(np.uint64)-np.uint64(1))
    else:
        _,codes=np.unique(keys,axis=0,return_inverse=True);codes=codes.reshape(-1)
    lcode=codes[:len(a)];rcode=codes[len(a):]
    order=np.argsort(rcode,kind="stable")
    sorted_codes=rcode[order]
    lo=np.searchsorted(sorted_codes,lcode,"left");hi=np.searchsorted(sorted_codes,lcode,"right")
    counts=hi-lo;n=int(counts.sum(dtype=np.int64))
    if n>limit:raise ValueError("pair limit")
    if not n:return np.empty((0,2),dtype=np.int64)
    left=np.repeat(np.arange(len(a),dtype=np.int64),counts)
    start=np.repeat(np.cumsum(counts,dtype=np.int64)-counts,counts)
    right=order[np.repeat(lo,counts)+np.arange(n,dtype=np.int64)-start]
    return np.column_stack((left,right))

def match(left,right,limit=MAX_PAIRS):
    common=tuple(a for a in left.axes if a in right.axes)
    li=tuple(left.axes.index(a) for a in common);ri=tuple(right.axes.index(a) for a in common)
    return _pairs(left.array,right.array,li,ri,limit)

def join(left,right,limit=MAX_ROWS):
    if type(limit) is not int or not 1<=limit<=MAX_ROWS:raise ValueError("support cap")
    extra=tuple(a for a in right.axes if a not in left.axes)
    axes=left.axes+extra
    if len(axes)>MAX_AXES:raise ValueError("joint scope")
    ei=tuple(right.axes.index(a) for a in extra)
    pairs=match(left,right,limit)
    arr=np.concatenate((left.array[pairs[:,0]],right.array[pairs[:,1]][:,ei]),axis=1)
    # Match the reference executor's sorted full row order before the next
    # join or symbolic sum. Reorder coefficient pair indices in lockstep.
    if len(arr)>1 and axes:
        order=np.lexsort(tuple(arr[:,i] for i in reversed(range(len(axes)))))
        arr=arr[order];pairs=pairs[order]
    return IndexRows._from_unique(axes,arr),pairs

def project(table,axes):
    axes=tuple(axes)
    if len(set(axes))!=len(axes) or not set(axes)<=set(table.axes):raise ValueError("projection scope")
    if not table.n:return IndexRows(axes,np.empty((0,len(axes)),dtype=np.uint8)),np.empty(0,dtype=np.int64)
    if not axes:return IndexRows((),[()]),np.zeros(table.n,dtype=np.int64)
    arr=table.array[:,tuple(table.axes.index(a) for a in axes)]
    unique,inverse=np.unique(arr,axis=0,return_inverse=True)
    return IndexRows._from_unique(axes,unique),inverse.reshape(-1)

def join_group(ordered,cap,work_limit):
    table=IndexRows((),[()]);exprs=[1];work=0;peak=1
    for _,(axes,vals,h) in ordered:
        keys=tuple(sorted(vals));right=IndexRows(axes,keys);rhs=[vals[k].expr for k in keys]
        # Match count checked before allocation; cumulative work is checked
        # before symbolic multiplication.
        remaining=work_limit-work
        if remaining<=0:
            if len(match(table,right,1)):raise ValueError("sparse join work limit")
            next_table,pairs=join(table,right,cap)
        else:
            next_table,pairs=join(table,right,min(cap,remaining))
        work+=len(pairs)
        exprs=[exprs[i]*rhs[j] for i,j in pairs]
        table=next_table;peak=max(peak,table.n)
    return table,exprs,work,peak
