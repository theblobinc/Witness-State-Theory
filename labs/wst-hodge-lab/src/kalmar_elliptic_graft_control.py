"""Corrected rational Taylor series and independent contour verification.
Direct derivatives under a fixed closed contour avoid moving endpoints
and branch-tracking finite-difference artifacts. Numeric evidence only.
"""
import argparse,json,hashlib
from pathlib import Path
from fractions import Fraction as R
from itertools import combinations
import mpmath as mp
from kalmar_conductor_surface_family import table

def series(triple,a,b,N=40):
    S=[list(map(R,reversed(v))) for v in triple]
    c=[R(a),R(b)]
    for n in range(N-2):
        z=sum(S[0][i]*(n-i+2)*(n-i+1)*c[n-i+2] for i in range(1,min(n+1,len(S[0]))))
        z+=sum(S[1][i]*(n-i+1)*c[n-i+1] for i in range(min(n+1,len(S[1]))))
        z+=sum(S[2][i]*c[n-i] for i in range(min(n+1,len(S[2]))))
        c.append(-z/(S[0][0]*(n+2)*(n+1)))
    for n in range(N-2):
        assert sum(S[0][i]*(n-i+2)*(n-i+1)*c[n-i+2] for i in range(min(n+1,len(S[0]))))+sum(S[1][i]*(n-i+1)*c[n-i+1] for i in range(min(n+1,len(S[1]))))+sum(S[2][i]*c[n-i] for i in range(min(n+1,len(S[2]))))==0
    return list(map(str,c))

def contour(triple,delivered,N,xx='0'):
    mp.mp.dps=70;X=mp.mpf(xx);T=table(2,3)
    a=[sum(T[i][j]*X**i for i in range(5)) for j in range(5)]
    ax=[sum(i*T[i][j]*X**(i-1) for i in range(1,5)) for j in range(5)]
    axx=[sum(i*(i-1)*T[i][j]*X**(i-2) for i in range(2,5)) for j in range(5)]
    roots=mp.polyroots(list(reversed(a)),maxsteps=1000,error=False)
    cand=[]
    for i,j in combinations(range(4),2):
        center=(roots[i]+roots[j])/2;lo=abs(roots[i]-center)
        outside=[roots[k] for k in range(4) if k not in (i,j)]
        hi=min(abs(r-center) for r in outside)
        if hi>lo:cand.append((hi/lo,center,mp.sqrt(lo*hi),[roots[i],roots[j]],outside))
    _,c,r,inside,outside=max(cand,key=lambda q:q[0])
    I=[mp.mpc(0)]*3
    for n in range(N):
        e=mp.exp(2j*mp.pi*n/N);Y=c+r*e;dy=1j*r*e*2*mp.pi/N
        w=mp.sqrt(a[4])*r*e
        for v in inside:w*=mp.sqrt(1+(c-v)/(r*e))
        for v in outside:w*=mp.sqrt(c-v)*mp.sqrt(1+r*e/(c-v))
        F=mp.polyval(list(reversed(a)),Y);Fx=mp.polyval(list(reversed(ax)),Y);Fxx=mp.polyval(list(reversed(axx)),Y)
        assert abs(w*w-F)<mp.mpf('1e-60')*max(1,abs(F))
        I[0]+=dy/w;I[1]+=-dy*Fx/(2*w**3);I[2]+=dy*(3*Fx*Fx/(4*w**5)-Fxx/(2*w**3))
    def residual(P):
        coeff=[mp.polyval(list(map(mp.mpf,v)),X) for v in P]
        t=[coeff[i]*I[2-i] for i in range(3)]
        return mp.nstr(abs(sum(t))/sum(map(abs,t)),12)
    return {'x':xx,'contour_nodes':N,'corrected_relative_ode_residual':residual(triple),
            'delivered_relative_ode_residual':residual(delivered)}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--exact',type=Path,required=True);p.add_argument('--report',type=Path,required=True);p.add_argument('--json-out',type=Path,required=True);a=p.parse_args()
    r=json.loads(a.exact.read_text());row=next(v for v in r['pencils'] if v['primes']==[2,3]);T=row['scalar_coefficients_high_to_low'];raw=json.loads(a.report.read_text())['picard_fuchs']
    delivered=[list(map(int,raw[k+'_coeffs_high_to_low'])) for k in ('A2','A1','A0')]
    checks=[contour(T,delivered,n,xx) for xx in ('0','0.02') for n in (128,512)]
    for c in checks:print(c,flush=True)
    out={'schema':'wst-kalmar-corrected-elliptic-graft/v1','solution_1':series(T,1,0),'solution_2':series(T,0,1),'contour_checks':checks,
         'scope':'40 exact coefficients each, recurrence replay; numeric contour checks evidence only, exact operator established by direct reduction'}
    a.json_out.write_text(json.dumps(out,sort_keys=True,separators=(',',':'))+'\n')
