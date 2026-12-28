"""Certified real spanning work-lists for trigamma grids at m=6 and 27.

Reflection and multiplication identify all rational grid values over
Qbar from zeta(2) and odd primitive pair differences. No assertion of
linear independence over Qbar is made.
"""
from fractions import Fraction as F
from pathlib import Path
from math import gcd,factorial
import argparse,json
from fermat_trigamma_dyadic import enclosure,endpoints,floor,ceil

def add(x,y):return x[0]+y[0],x[1]+y[1]
def scale(x,c):return (x[0]*c,x[1]*c) if c>=0 else (x[1]*c,x[0]*c)
def sub(x,y):return add(x,scale(y,-1))
def div(x,y):
    assert x[0]>0 and y[0]>0
    return x[0]/y[1],x[1]/y[0]
def interval_sum(xs):
    a=(F(0),F(0))
    for x in xs:a=add(a,x)
    return a
def dyadic(x,bits=304):
    s=1<<bits
    return {'grid_bits':bits,'lower':floor(x[0]*s),'upper':ceil(x[1]*s)}
def cos_from_squared(Y,n=100):
    # cos(sqrt(Y)); evaluate on interval via exact coefficients.
    # For 0<=Y<10 the terms from k=1 onward decrease.
    assert 0<=Y[0]<=Y[1]<10 and n>=1
    c=(F(1),F(1))
    for k in range(1,n+1):
        c=add(c,scale((Y[0]**k,Y[1]**k),F((-1)**k,factorial(2*k))))
    e=Y[1]**(n+1)/factorial(2*n+2)
    return (c[0]-e,c[1]+e)
def reflection(a,pi2):
    Y=scale(pi2,4*a*a)
    c=cos_from_squared(Y)
    s2=scale(sub((F(1),F(1)),c),F(1,2))
    return div(pi2,s2)

def run(bits=300):
    work=bits+40
    zrow=enclosure(F(1),work);z=endpoints(zrow);pi2=scale(z,6)
    assert pi2[1]<10
    out=[]
    for m in (6,27):
        p=3 if m==6 else 27
        diff={};raw_generators=[zrow]
        for k in range(1,(p+1)//2):
            if gcd(k,p)!=1:continue
            a,b=enclosure(F(k,p),work),enclosure(F(p-k,p),work)
            raw_generators.extend([a,b]);diff[k]=sub(endpoints(a),endpoints(b))
        prim={}
        for k,D in diff.items():
            E=scale(z,8) if p==3 else reflection(F(k,p),pi2)
            prim[k]=scale(add(E,D),F(1,2));prim[p-k]=scale(sub(E,D),F(1,2))
        reconstructed={}
        for k in range(1,m):
            if m==6:
                A,B=prim[1],prim[2]
                v={1:sub(scale(A,4),B),2:A,3:scale(z,3),4:B,5:sub(scale(B,4),A)}[k]
            else:
                g=gcd(k,m);a=k//g;q=m//g
                v=scale(interval_sum(prim[a+j*q] for j in range(g)),F(1,g*g))
            d=dyadic(v,bits+4);x,y=endpoints(d)
            direct=enclosure(F(k,m),bits);l,u=endpoints(direct)
            assert max(x,l)<=min(y,u) and y-x<=F(1,1<<bits)
            reconstructed[str(F(k,m))]={'derived':d,'direct':direct}
        out.append({'degree':m,'coordinate_count':1+len(diff),'basis_independence_claimed':False,
                    'coordinate_intervals':{'zeta2':dyadic(z,work),**{f'D_{k}/{p}':dyadic(v,work) for k,v in diff.items()}},
                    'raw_generator_enclosures':raw_generators,'reconstructed':reconstructed})
    return {'schema':'wst-hodge-trigamma-spanning-worklist/v1','bits':bits,'work_bits':work,
            'method':'Reflection, multiplication, exact rational Taylor remainder; no algebraic independence claim','degrees':out}
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--bits',type=int,default=300);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    r=run(a.bits)
    a.json_out.write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n')
    for d in r['degrees']:print(d['degree'],d['coordinate_count'],len(d['reconstructed']),'reconstructed and independently checked')
