"""Independent bit-packed rank over F2 and F3 (no Smith elimination code)."""
import numpy as np

def bits(x):
    return int.from_bytes(np.packbits(x,bitorder="little").tobytes(),"little")

def rank_mod2(matrix):
    pivots={}
    for row in matrix:
        r=bits(row%2!=0)
        while r:
            j=r.bit_length()-1
            if j not in pivots:pivots[j]=r;break
            r^=pivots[j]
    return len(pivots)

def rank_mod3(matrix):
    mask=(1<<matrix.shape[1])-1
    pivots={}
    for row in matrix:
        a=bits(row%3==1);b=bits(row%3==2)
        while a|b:
            j=(a|b).bit_length()-1
            # Normalize the leading nonzero coefficient to 1.
            if b>>j&1:a,b=b,a
            if j not in pivots:pivots[j]=(a,b);break
            u,v=pivots[j]
            # Add -pivot (swap 1,2).
            u,v=v,u
            z=mask^(a|b);w=mask^(u|v)
            a,b=(a&w)|(z&u)|(b&v),(b&w)|(z&v)|(a&u)
    return len(pivots)
