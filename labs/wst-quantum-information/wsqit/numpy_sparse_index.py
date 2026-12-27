"""Exact integer sparse natural-join index kernel.

NumPy handles only structural positive ordinals. Symbolic coefficients remain
in their exact witness carrier. No float conversion, approximate matching,
or assumption that a reference-point additive identity is absent.
"""
import numpy as np
MAX_ROWS=4096
MAX_AXES=16
MAX_PAIRS=65536

def match(left,right,li,ri,limit=MAX_PAIRS):
    """Return matching row pairs in left-major/right-major order.

    Inputs are ordered unique tuples of 1..64 ordinals. No common columns
    means Cartesian product. Count matches before allocating pair arrays.
    """
    left=tuple(left);right=tuple(right);li=tuple(li);ri=tuple(ri)
    if type(limit) is not int or not 1<=limit<=MAX_PAIRS:raise ValueError("pair cap")
    if len(left)>MAX_ROWS or len(right)>MAX_ROWS:raise ValueError("row cap")
    if len(li)!=len(ri) or len(set(li))!=len(li) or len(set(ri))!=len(ri):raise ValueError("join columns")
    def array(rows,cols):
        width=len(rows[0]) if rows else 0
        if width>MAX_AXES or any(type(c) is not int or c<0 or (rows and c>=width) for c in cols):raise ValueError("column bounds")
        if any(len(r)!=width or any(type(x) is not int or not 1<=x<=64 for x in r) for r in rows):raise ValueError("ordinal rows")
        if len(set(rows))!=len(rows):raise ValueError("duplicate rows")
        return np.asarray(rows,dtype=np.uint8).reshape(len(rows),width)
    a=array(left,li);b=array(right,ri)
    if not left or not right:return np.empty((0,2),dtype=np.int64)
    if not li:
        if len(left)*len(right)>limit:raise ValueError("sparse join pair limit")
        return np.column_stack((np.repeat(np.arange(len(left)),len(right)),np.tile(np.arange(len(right)),len(left))))
    # Lexicographic equivalence IDs over the complete common tuple. This
    # supports all 16 axes without mixed-radix overflow or hash collisions.
    keys=np.concatenate((a[:,li],b[:,ri]),axis=0)
    if len(li)<=10:
        # Exact 6-bit ordinal fields: 1..64 maps bijectively to 0..63.
        # At most 60 bits; no overflow or collisions. Wider joins retain
        # complete tuple comparison rather than truncating coordinates.
        packed=np.zeros(len(keys),dtype=np.uint64)
        for col in range(len(li)):
            packed=(packed<<np.uint64(6))|(keys[:,col].astype(np.uint64)-np.uint64(1))
        lcode=packed[:len(left)];rcode=packed[len(left):]
    else:
        _,inverse=np.unique(keys,axis=0,return_inverse=True)
        lcode=inverse[:len(left)].reshape(-1);rcode=inverse[len(left):].reshape(-1)
    order=np.argsort(rcode,kind="stable");sorted_codes=rcode[order]
    lo=np.searchsorted(sorted_codes,lcode,side="left");hi=np.searchsorted(sorted_codes,lcode,side="right")
    counts=hi-lo;n=int(counts.sum(dtype=np.int64))
    if n>limit:raise ValueError("sparse join pair limit")
    if not n:return np.empty((0,2),dtype=np.int64)
    ix=np.repeat(np.arange(len(left),dtype=np.int64),counts)
    start=np.repeat(np.cumsum(counts,dtype=np.int64)-counts,counts)
    pos=np.repeat(lo,counts)+np.arange(n,dtype=np.int64)-start
    return np.column_stack((ix,order[pos]))
