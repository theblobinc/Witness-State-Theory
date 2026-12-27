import os, json
from fractions import Fraction
LAB='/datastore2/xavi-wg/math/wst-collatz-lab'
ST=LAB+'/staging631'; os.makedirs(ST, exist_ok=True)
def PS(w):
    k=len(w); A=sum(w); P=3**k; D=2**A; S=0; Aj=0
    for j in range(k):
        S += 3**(k-1-j)*2**Aj; Aj += w[j]
    return P,D,S
def step(n):
    m=3*n+1; a=0
    while m%2==0: m//=2; a+=1
    return a,m
def least_realizer(w):
    P,D,S=PS(w); mod=2*D
    r=((D-(S%D))%D)*pow(P,-1,mod)%mod
    if r==0: r=mod
    # verify by engine; if mismatch search next class members
    for t in range(4):
        c=r+t*mod; n=c; ok=True
        for a in w:
            aa,nn=step(n)
            if aa!=a: ok=False; break
            n=nn
        if ok: return c
    return None
# GRI falsification sweep: genuine first-crossing words from odd n0 <= 200001.
# First crossing at step k>=2: D_{k-1} <= P_{k-1} and D_k > P_k. r = least realizer of the length-k word, r>1.
# GRI: r*(D_k-P_k) > (k-1)*P_{k-1} + D_{k-1} - 2*D_k  (over integers; automatic if RHS<=0 - counted separately)
seen=set(); tested=0; content=0; viol=0; min_margin=None; min_case=None; window=0
for n0 in range(3,200002,2):
    w=[]; n=n0; A=0
    for k in range(1,40):
        a,n=step(n); w.append(a); A+=a
        if 2**A > 3**k:  # first crossing at k (prefixes before were <= by loop order)
            if k>=2:
                key=tuple(w)
                if key not in seen:
                    seen.add(key)
                    P,D,S=PS(w); P1,D1,S1=PS(w[:-1])
                    r=least_realizer(w)
                    if r is not None and r>1:
                        tested+=1
                        rhs=(k-1)*P1 + D1 - 2*D
                        lhs=r*(D-P)
                        margin=lhs-rhs
                        if rhs>0:
                            content+=1
                            if lhs<=rhs: viol+=1
                        if min_margin is None or margin<min_margin:
                            min_margin=margin; min_case={'word':w,'r':r,'k':k,'lhs':lhs,'rhs':rhs,'m':S-(D-P)*r,'n_k':(P*r+S)//D}
                        # near-critical window probe (ii): prefix ratio in [1,4/3), a_k=2
                        if a==2 and D1*4>=P1*3 and D1>=P1: window+=1
            break
        if n<n0 or n==1: break
res={'gri_distinct_first_crossing_words':len(seen),'gri_tested_r_gt_1':tested,'gri_content_rhs_pos':content,'gri_violations':viol,'gri_min_margin':min_margin,'gri_min_case':min_case,'window_ak2_rho_1_to_4_3':window}
print(json.dumps(res))
open(ST+'/gri631.json','w').write(json.dumps(res,indent=1))
print('GRI631 done')
