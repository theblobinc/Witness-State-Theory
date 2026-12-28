"""Certified Taylor transport across four ordinary-point disks.
Input: certified contour enclosure and exact scalar operator.
No floating-point arithmetic enters any certificate.
"""
import argparse,json,hashlib
from math import comb
from fractions import Fraction as Q
from pathlib import Path
from kalmar_elliptic_period_enclosure import D,BITS,N,I,Z,za,zs,zn,zm,scale,sumz,upper,lower,widen,serial,poly_shift

def decode(z):return tuple(tuple(map(int,v)) for v in z)
def overlap(a,b):return all(max(v[0],w[0])<=min(v[1],w[1]) for v,w in zip(a,b))
def intersect(a,b):
    assert overlap(a,b)
    return tuple((max(v[0],w[0]),min(v[1],w[1])) for v,w in zip(a,b))
def ceil(a,b):return -((-a)//b)
def shift(p,x,R):
    return [sum(Q(v)*comb(len(p)-1-j,k)*x**(len(p)-1-j-k)*R**k for j,v in enumerate(p) if len(p)-1-j>=k) for k in range(len(p))]

def step(P,center,state):
    R=Q(1,100);h=Q(1,2)
    a,b,c=[shift(p,center,R) for p in P]
    b=[R*v for v in b];c=[R*R*v for v in c]
    # u=(x-center)/R: a F''(u)+b F'(u)+c F(u)=0.
    L=abs(a[0])-sum(map(abs,a[1:]));assert L>0
    M=max(Q(1),(sum(map(abs,b))+sum(map(abs,c)))/L)
    # First-order vector (F,F_u), max-component norm. Picard iteration
    # bounds it on |u|<=1 by B exp(M)<=B 2^ceil(2M).
    expbound=2**ceil(2*M.numerator,M.denominator)
    B=max(upper(state[0]),upper(scale(state[1],R)))
    v=[state[0],scale(state[1],R)]
    aa=[t/a[0] for t in a];bb=[t/a[0] for t in b];cc=[t/a[0] for t in c]
    for n in range(N-1):
        terms=[scale(v[n-k+2],aa[k]*(n-k+2)*(n-k+1)) for k in range(1,min(n+1,len(aa)))]
        terms += [scale(v[n-k+1],bb[k]*(n-k+1)) for k in range(min(n+1,len(bb)))]
        terms += [scale(v[n-k],cc[k]) for k in range(min(n+1,len(cc)))]
        v.append(scale(sumz(terms),Q(-1,(n+1)*(n+2))))
    assert len(v)==N+1
    y=sumz(scale(t,h**k) for k,t in enumerate(v))
    dy=sumz(scale(v[k],k*h**(k-1)) for k in range(1,N+1))
    # Cauchy tails for F and F_u independently.
    e=ceil(B*expbound,2**N);ed=ceil(B*expbound,2**(N-1))
    y=widen(y,e);dy=scale(widen(dy,ed),1/R)
    return (y,dy),{'center':str(center),'ordinary_disk_radius':str(R),'step':str(h*R),
                   'leading_lower_over_constant':str(L/abs(a[0])),'first_order_norm_bound':str(M),'exponential_bound':expbound,
                   'output':list(map(serial,(y,dy)))}

def root_isotopy(initial,terminal):
    # Rouché's theorem uniformly for real x on eight closed subintervals.
    from kalmar_conductor_surface_family import table
    T=table(2,3);rad=Q(1,64)
    centers=[(Q(r,1024),Q(s,1024)) for r,s in [(-211,174),(-211,-174),(109,217),(109,-217)]]
    for i,(r,s) in enumerate(centers):
        for u,v in centers[:i]:assert (r-u)**2+(s-v)**2>(2*rad)**2
        for row in initial+terminal:
            l,h,b,t=map(Q,row['rectangle'])
            if i in row['inside_branch_disks']:assert l+rad<r<h-rad and b+rad<s<t-rad
            else:assert r+rad<l or r-rad>h or s+rad<b or s-rad>t
            disk=row['branch_disks'][i];u,v=map(Q,disk['center']);rr=Q(disk['radius'])
            assert rad>rr and (r-u)**2+(s-v)**2<(rad-rr)**2
    minmargin=None
    for i in range(8):
        lo,hi=Q(i,400),Q(i+1,400)
        xx=((I(lo)[0],I(hi)[1]),I(0));A=[]
        for j in range(5):
            a=Z()
            for k in range(4,-1,-1):a=za(zm(a,xx),Z(T[k][j]))
            A.append(a)
        for r,s in centers:
            b=poly_shift(A,Z(r,s),Z(rad))
            margin=lower(b[1])-upper(b[0])-sum(upper(z) for z in b[2:])
            assert margin>0
            minmargin=margin if minmargin is None else min(minmargin,margin)
    return {'subintervals':8,'disk_centers':[[str(r),str(s)] for r,s in centers],
            'disk_radius':str(rad),'rouche_checks':32,'minimum_margin_numerator':str(minmargin),
            'scope':'Four separated simple branch roots stay within fixed disks disjoint from both contours over entire real path. Thus direct terminal and transported cycles agree up to sheet sign.'}

def run(exact,data):
    assert data['dyadic_scale_bits']==BITS
    P=next(r['scalar_coefficients_high_to_low'] for r in exact['pencils'] if r['primes']==[2,3])
    initial=[r for r in data['rows'] if r['x']=='0'];terminal=[r for r in data['rows'] if r['x']=='1/50'];assert len(initial)==len(terminal)==2
    isotopy=root_isotopy(initial,terminal)
    initial_states=[list(map(decode,v['period_derivatives'][:2])) for v in initial]
    W=zs(zm(initial_states[0][0],initial_states[1][1]),zm(initial_states[1][0],initial_states[0][1]))
    assert lower(W)>0
    rows=[]
    for k,(a,b) in enumerate(zip(initial,terminal)):
        assert a['rectangle']==b['rectangle']
        state=tuple(initial_states[k]);steps=[]
        for i in range(4):
            state,r=step(P,Q(i,200),state);steps.append(r)
        target=tuple(map(decode,b['period_derivatives'][:2]))
        signs=[sgn for sgn in (1,-1) if all(overlap(v,scale(w,sgn)) for v,w in zip(state,target))]
        assert len(signs)==1
        target=tuple(scale(t,signs[0]) for t in target)
        widths=[max(v[1]-v[0] for v in z) for z in state]
        assert max(widths)*10**75<D
        rows.append({'contour':a['rectangle'],'steps':steps,'terminal_contour_sign':signs[0],
                     'terminal_intersection':list(map(serial,(intersect(v,w) for v,w in zip(state,target)))),
                     'terminal_max_component_width_numerator':str(max(widths))})
        print(k,'steps',len(steps),'sign',signs[0],'width',float(Q(max(widths),D)),flush=True)
    return {'schema':'wst-kalmar-elliptic-taylor-transport/v1','dyadic_scale_bits':BITS,'taylor_degree':N,
            'initial_wronskian':serial(W),'root_isotopy':isotopy,'rows':rows,'scope':'Exact interval Taylor transport from x=0 to 1/50; analytic ordinary-point disks, Cauchy tails, two independent solutions and intersection with direct terminal contour enclosures up to unique sign. No Fermat bridge.'}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--exact',type=Path,required=True);p.add_argument('--contours',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    r=run(json.loads(a.exact.read_text()),json.loads(a.contours.read_text()));r['exact_input_sha256']=hashlib.sha256(a.exact.read_bytes()).hexdigest();r['contour_input_sha256']=hashlib.sha256(a.contours.read_bytes()).hexdigest();a.json_out.write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n')
