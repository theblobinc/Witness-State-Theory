"""Rigorous rational trigamma enclosures and linear combinations.

The Euler–Maclaurin remainder is bounded by a rational coefficient
majorant of the periodic Bernoulli polynomial. No floating point,
special-function library, or uncertified decimal is used.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb
from pathlib import Path
import argparse,json


@lru_cache(maxsize=None)
def bernoulli(n):
    """B_0=1, sum_{j=0}^n binom(n+1,j) B_j=0 for n>0."""
    if n==0:return F(1)
    return -sum((comb(n+1,j)*bernoulli(j) for j in range(n)),F())/ (n+1)


def floor(x):
    return x.numerator//x.denominator


def ceil(x):
    return -floor(-x)


def tail(x,p):
    # ∑_{j>=0}(x+j)^-2 = 1/x+1/(2x²)+∑ B_{2k}/x^(2k+1)+R.
    # |B_{2p}(t)| <= sum_j |binom(2p,j) B_j| for 0<=t<=1.
    # Integrating |f^(2p)| and dividing by (2p)! gives x^-(2p+1).
    t=1/x+1/(2*x*x)+sum((bernoulli(2*k)/x**(2*k+1) for k in range(1,p+1)),F())
    c=sum((abs(comb(2*p,j)*bernoulli(j)) for j in range(2*p+1)),F())
    err=c/x**(2*p+1)
    return t-err,t+err,err


def enclosure(a,bits=300,terms=None,order=None):
    a=F(a)
    if a<=0 or bits<1:raise ValueError("positive argument and precision required")
    p=order if order is not None else max(8,bits//8+4)
    N=terms if terms is not None else 2*p+16
    if N<1 or p<1:raise ValueError("positive cutoffs required")
    grid=bits+4
    S=1<<grid
    work=grid+N.bit_length()+8
    W=1<<work
    total=sum(floor(F(W)/(a+j)**2) for j in range(N))
    tlo,thi,err=tail(a+N,p)
    lo=F(total,W)+tlo
    hi=F(total+N,W)+thi
    L=floor(lo*S);U=ceil(hi*S)
    if U-L>1<<(grid-bits):
        raise ArithmeticError("target width not reached; raise terms/order")
    return {"a":str(a),"bits":bits,"grid_bits":grid,"lower":L,"upper":U,
            "terms":N,"order":p,"work_bits":work}


def endpoints(row):
    return (F(row["lower"],1<<row["grid_bits"]),
            F(row["upper"],1<<row["grid_bits"]))


def combine(rows_coeffs,constant=F(0)):
    lo=hi=F(constant)
    for row,c in rows_coeffs:
        x,y=endpoints(row);c=F(c)
        if c>=0:lo+=c*x;hi+=c*y
        else:lo+=c*y;hi+=c*x
    return lo,hi


def verify(row):
    assert row==enclosure(F(row["a"]),row["bits"],row["terms"],row["order"])
    lo,hi=endpoints(row)
    assert 0<lo<=hi and hi-lo<=F(1,1<<row["bits"])


def same_value(x,y):
    l1,u1=endpoints(x);l2,u2=endpoints(y)
    return max(l1,l2)<=min(u1,u2)


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--degrees",default="6,27")
    p.add_argument("--anchors",help="explicit comma-separated rational arguments instead of degree grid")
    p.add_argument("--bits",type=int,default=300)
    p.add_argument("--json-out",type=Path,required=True)
    args=p.parse_args()
    if args.anchors:values={F(x) for x in args.anchors.split(",")}
    else:values={F(k,m) for m in map(int,args.degrees.split(",")) for k in range(1,m)}
    rows=[]
    for a in sorted(values):
        r=enclosure(a,args.bits)
        verify(r)
        # Independent cutoff/order control, still using the same proved remainder.
        alt=enclosure(a,args.bits,r["terms"]+11,r["order"]+3)
        assert same_value(r,alt)
        rows.append(r)
    result={"schema":"wst-hodge-trigamma-dyadic/v1","bits":args.bits,
            "source":"Euler-Maclaurin with rational Bernoulli-polynomial remainder majorant",
            "cutoff_overlap_controls":len(rows),"anchors":rows}
    args.json_out.write_text(json.dumps(result,sort_keys=True,separators=(",",":"))+"\n")


if __name__=="__main__":main()
