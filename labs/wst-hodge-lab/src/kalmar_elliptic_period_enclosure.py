"""Integer-dyadic rectangular complex enclosures of genus-one periods.

No floating point, numerical roots, or externally supplied period values.
The contour is polygonal, with analytic Taylor integration on short segments.
"""
import argparse,json,hashlib
from math import isqrt,comb
from fractions import Fraction as Q
from pathlib import Path
from kalmar_conductor_surface_family import table

BITS=384
D=1<<BITS
N=320

def ceil(a,b): return -((-a)//b)
def I(v):
    v=Q(v);return (v.numerator*D//v.denominator,ceil(v.numerator*D,v.denominator))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[1],-a[0])
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    v=[x*y for x in a for y in b];return (min(v)//D,ceil(max(v),D))
def sq(a):
    lo=0 if a[0]<=0<=a[1] else min(a[0]**2,a[1]**2)
    return (lo//D,ceil(max(a[0]**2,a[1]**2),D))
def div(a,b):
    assert b[0]>0
    return mul(a,(D*D//b[1],ceil(D*D,b[0])))
def root(a):
    assert a[0]>=0
    lo=isqrt(a[0]*D);hi=isqrt(a[1]*D)
    return (lo,hi+(hi*hi<a[1]*D))
def absup(a):return max(abs(a[0]),abs(a[1]))
def abslo(a):return 0 if a[0]<=0<=a[1] else min(abs(a[0]),abs(a[1]))
def Z(a=0,b=0):return I(a),I(b)
def za(a,b):return add(a[0],b[0]),add(a[1],b[1])
def zn(a):return neg(a[0]),neg(a[1])
def zs(a,b):return za(a,zn(b))
def zm(a,b):return sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))
def scale(a,q):return mul(a[0],I(q)),mul(a[1],I(q))
def zi(a):
    t=add(sq(a[0]),sq(a[1]));assert t[0]>0
    return div(a[0],t),div(neg(a[1]),t)
def zd(a,b):return zm(a,zi(b))
def zroot(a):
    # Choose a stable nonzero coordinate; the other follows from 2uv=Im.
    r=root(add(sq(a[0]),sq(a[1])))
    if a[0][0]>=0:
        u=root(mul(add(r,a[0]),I(Q(1,2))))
        return u,div(a[1],mul(I(2),u))
    if a[0][1]<=0:
        v=root(mul(sub(r,a[0]),I(Q(1,2))))
        return div(a[1],mul(I(2),v)),v
    # If real sign uncertain, both coordinates are safe unless a includes zero.
    u=root(mul(add(r,a[0]),I(Q(1,2))))
    return u,div(a[1],mul(I(2),u))
def upper(a):return absup(a[0])+absup(a[1])
def lower(a):return max(abslo(a[0]),abslo(a[1]))
def dot(a,b):return add(mul(a[0],b[0]),mul(a[1],b[1]))
def power(a,k):
    r=Z(1)
    for _ in range(k):r=zm(r,a)
    return r
def poly_shift(a,c,d):
    return [sumz(zm(scale(a[j],comb(j,k)),zm(power(c,j-k),power(d,k))) for j in range(k,len(a))) for k in range(len(a))]
def sumz(v):
    r=Z()
    for a in v:r=za(r,a)
    return r
def evalp(a,t):return sumz(zm(v,power(t,k)) for k,v in enumerate(a))
def convolution(a,b):
    return [sumz(zm(a[j],b[k-j]) for j in range(max(0,k-len(b)+1),min(k+1,len(a)))) for k in range(len(a)+len(b)-1)]
def widen(z,e):return tuple((v[0]-e,v[1]+e) for v in z)
def serial(z):return [[str(t) for t in v] for v in z]
def coefficients(T,x,derivative=0):
    return [Z(sum(Q(T[i][j])*x**(i-derivative)* (1 if derivative==0 else i if derivative==1 else i*(i-1)) for i in range(derivative,5))) for j in range(5)]

def branch_disks(a,xx):
    # Fixed rational disks. Rouché comparison with the degree-one term.
    centers=[(-211,174),(-211,-174),(109,217),(109,-217)] if xx==0 else [(-206,170),(-206,-170),(105,212),(105,-212)]
    centers=[(Q(r,1024),Q(s,1024)) for r,s in centers];rad=Q(1,128)
    checks=[]
    for i,(r,s) in enumerate(centers):
        for j,(u,v) in enumerate(centers):
            if j<i:assert (r-u)**2+(s-v)**2>(2*rad)**2
        b=poly_shift(a,Z(r,s),Z(rad))
        lhs=upper(b[0])+sum(upper(z) for z in b[2:]);rhs=lower(b[1])
        assert lhs<rhs
        checks.append({'center':[str(r),str(s)],'radius':str(rad),'rouche_upper':str(lhs),'rouche_lower':str(rhs)})
    return centers,rad,checks

def series(p,alpha):
    # (1+p)g'=-alpha*p'*g, g(0)=1, p[0]=0.
    c=[Z(1)]
    for n in range(1,N+1):
        v=sumz(scale(zm(p[k],c[n-k]),Q(n-k)+alpha*k) for k in range(1,min(n+1,len(p))))
        c.append(scale(v,Q(-1,n)))
    return c

def integral(c,num):
    # Integral -1..1 of product truncated series and exact polynomial.
    return sumz(scale(zm(v,a),Q(2,k+j+1)) for k,v in enumerate(c) for j,a in enumerate(num) if (k+j)%2==0)

def analyze_segment(a,ax,axx,c,d):
    b=poly_shift(a,c,d);p=[Z()]+[zd(v,b[0]) for v in b[1:]]
    q=sum(upper(v)*2**k for k,v in enumerate(p))
    if 2*q>D:return None
    # On |t|<=2, |p|<=1/2. Cauchy bound |g|<=8 for all 3 powers.
    # Uniform remainder on |t|<=1: <= 8*2^-N.
    w=zroot(b[0]);iw=zi(w);iw3=power(iw,3);iw5=power(iw,5)
    bs=poly_shift(ax,c,d);bt=poly_shift(axx,c,d)
    terms=[(Q(1,2),[Z(1)],iw,0),(Q(3,2),[scale(v,Q(-1,2)) for v in bs],iw3,1),
           (Q(5,2),[scale(v,Q(3,4)) for v in convolution(bs,bs)],iw5,2),(Q(3,2),[scale(v,Q(-1,2)) for v in bt],iw3,2)]
    cs={alpha:series(p,alpha) for alpha in (Q(1,2),Q(3,2),Q(5,2))}
    # Endpoint branch values from series for inverse square root, with certified tails.
    tail=ceil(8*D,2**N)
    ends=[zi(zm(iw,widen(sumz(scale(v,t**k) for k,v in enumerate(cs[Q(1,2)])),tail))) for t in (-1,1)]
    out=[Z(),Z(),Z()]
    for alpha,num,factor,j in terms:
        e=ceil(2*tail*sum(upper(v) for v in num),D)
        out[j]=za(out[j],zm(d,zm(factor,widen(integral(cs[alpha],num),e))))
    return ends,out,q

def rectangle(T,xx,box):
    a,ax,axx=[coefficients(T,xx,j) for j in range(3)]
    centers,rad,disks=branch_disks(a,xx)
    l,r,b,t=box
    inside=[]
    for i,(x,y) in enumerate(centers):
        if l+rad<x<r-rad and b+rad<y<t-rad:inside.append(i)
        else:assert x+rad<l or x-rad>r or y+rad<b or y-rad>t
    assert len(inside)==2
    vertices=[(l,b),(r,b),(r,t),(l,t),(l,b)]
    def rec(v,u,depth=0):
        assert depth<15
        mid=tuple((s+t)/2 for s,t in zip(v,u))
        d=tuple((t-s)/2 for s,t in zip(v,u))
        res=analyze_segment(a,ax,axx,Z(*mid),Z(*d))
        if res is None:return rec(v,mid,depth+1)+rec(mid,u,depth+1)
        return [(v,u,res)]
    segments=[]
    for v,u in zip(vertices,vertices[1:]):segments+=rec(v,u)
    sums=[Z(),Z(),Z()];first=None;last=None;maxq=0
    for v,u,(ends,vals,q) in segments:
        if last is not None:
            z=dot(last,ends[0])
            assert z[0]>0 or z[1]<0
            if z[1]<0:ends=list(map(zn,ends));vals=list(map(zn,vals))
            # Same exact root, hence enclosures must overlap componentwise.
            assert all(max(e[0],f[0])<=min(e[1],f[1]) for e,f in zip(last,ends[0]))
        if first is None:first=ends[0]
        last=ends[1];sums=[za(s,v) for s,v in zip(sums,vals)];maxq=max(q,maxq)
    assert dot(first,last)[0]>0 and all(max(e[0],f[0])<=min(e[1],f[1]) for e,f in zip(first,last))
    return sums,{'x':str(xx),'rectangle':list(map(str,box)),'inside_branch_disks':inside,'branch_disks':disks,'segments':len(segments),'max_q_over_dyadic_scale':str(maxq),'period_derivatives':list(map(serial,sums))}

def run(exact):
    rows=[]
    orig=next(r for r in exact['pencils'] if r['primes']==[2,3]);T=table(2,3)
    triple=orig['scalar_coefficients_high_to_low']
    boxes=[tuple(Q(v,64) for v in (-22,-3,-18,18)),tuple(Q(v,64) for v in (-22,15,4,22))]
    for xx in (Q(0),Q(1,50)):
        periods=[]
        for box in boxes:
            s,row=rectangle(T,xx,box);periods.append(s)
            coeff=[sum(Q(v)*xx**(len(p)-i-1) for i,v in enumerate(p)) for p in triple]
            assert coeff[0]
            terms=[scale(s[2-j],v/coeff[0]) for j,v in enumerate(coeff)]
            residual=sumz(terms);assert all(v[0]<=0<=v[1] for v in residual)
            denom=sum(lower(t) for t in terms);assert denom>0
            rel=Q(upper(residual),denom)
            row['monic_ode_residual']=serial(residual);row['relative_residual_upper']=str(rel)
            assert rel<Q(1,10**75)
            print(str(xx),row['inside_branch_disks'],row['segments'],float(rel),flush=True)
            rows.append(row)
        # Independently certify two genuine complex periods are R-linearly independent.
        cross=sub(mul(periods[0][0][0],periods[1][0][1]),mul(periods[0][0][1],periods[1][0][0]))
        assert not cross[0]<=0<=cross[1]
        rows[-1]['period_real_linear_independence_determinant']=list(map(str,cross))
    return {'schema':'wst-kalmar-elliptic-period-enclosure/v1','dyadic_scale_bits':BITS,'taylor_degree':N,'pencils':[[2,3]],'rows':rows,'scope':'certified rectangular dyadic enclosures of periods and first two derivatives on two contours at each of two x values; independently closed contours, 2 roots each, linearly independent periods; not a certified Taylor transport between x values'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--exact',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args();r=run(json.loads(a.exact.read_text()));r['exact_input_sha256']=hashlib.sha256(a.exact.read_bytes()).hexdigest();a.json_out.write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n')
