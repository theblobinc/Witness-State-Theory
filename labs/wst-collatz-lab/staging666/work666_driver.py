
import os, json, subprocess
from fractions import Fraction
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
def v2(n):
    a=0
    while n%2==0: n//=2; a+=1
    return a
def traj(n0, maxk=100000):
    # returns list of (k, n_k, a_k, A_k)
    out=[]; n=n0; A=0
    for k in range(1, maxk+1):
        m=3*n+1; a=v2(m); n=m//(2**a); A+=a; out.append((k,n,a,A))
        if n==1: break
    return out
def word_params(word):
    k=len(word); A=sum(word); P=3**k; D=2**A
    S=0; Aj=0
    for j,a in enumerate(word):
        S+= (3**(k-1-j))*(2**Aj); Aj+=a
    return k,A,P,D,S
def min_realizer(word):
    k,A,P,D,S=word_params(word)
    mod=2*D
    r=((D-S)*pow(P,-1,mod))%mod
    if r%2==0: r+=0  # parity handled by mod 2D: least positive residue; check odd below
    cands=[r, r+mod]
    for c in cands:
        if c>0 and c%2==1:
            # verify first len(word) witnesses match
            t=traj(c, maxk=len(word))
            if [x[2] for x in t[:len(word)]]==list(word): return c
    return r
res={}
# A) boundary case n0=9 (review claim: k=1/r=1 boundary) -- exact engine check
t9=traj(9)
cross=None
for (k,n,a,A) in t9:
    if 2**A>3**k: cross=(k,n,a,A); break
k,n,a,A=cross
word9=[x[2] for x in t9[:k]]
kk,AA,P,D,S=word_params(word9)
Uq=Fraction(S, D-P)
Rg9=min_realizer(word9)
res['boundary_n0_9']={'trajectory_prefix':[x[1] for x in t9[:k+2]],'first_crossing_k':k,'word':word9,'A':AA,'P':P,'D':D,'S':S,'U_Q':str(Uq),'U_Q_float':float(Uq),'R_g':Rg9,'margin_Rg_minus_Uq':str(Fraction(Rg9)-Uq),'ratio_Rg_over_Uq':float(Fraction(Rg9)/Uq),'n0_equals_Rg':Rg9==9,'descent_at_crossing': n<9}
# B) convergent-word prefix traces: upper words a_i = ceil((i+1)L)-ceil(iL), L=log2(3), computed exactly:
# ceil(j*L) = smallest A with 2^A >= 3^j  (for j>=1, strict since irrational)
def ceilA(j):
    A=0
    while (1<<A) < 3**j: A+=1
    return A
def upper_word(k):
    return [ceilA(i+1)-ceilA(i) for i in range(k)]
def trace(k):
    w=upper_word(k); A=sum(w)
    R=min_realizer(w)
    t=traj(R, maxk=k)
    got=[x[2] for x in t[:k]]
    match = got==w
    # prefix binding: for each j, prefix minimal realizer R_j; binding holds if R = R_j mod 2^{A_j+1}
    Aj=0; breakstep=None; breakkind=None
    for j in range(1,k+1):
        Aj+=w[j-1]
        Rj=min_realizer(w[:j])
        if R % (2**(Aj+1)) != Rj % (2**(Aj+1)):
            breakstep=j; breakkind='realizer_not_bound'; break
        nj=t[j-1][1]
        if nj < R:
            breakstep=j; breakkind='prefix_descent'; break
    kk,AA,P,D,S=word_params(w)
    Uq=Fraction(S, D-P) if D>P else None
    return {'k':k,'A':A,'word_head':w[:12],'R_g':R,'word_matches_trajectory':match,'first_break_step':breakstep,'break_kind':breakkind,'U_Q_float':float(Uq) if Uq else None,'R_over_Uq':float(Fraction(R)/Uq) if Uq else None,'n_at_k':t[k-1][1] if len(t)>=k else None,'descends_at_k': (t[k-1][1]<R) if len(t)>=k else None}
res['trace_12_19']=trace(12)
res['trace_53_84']=trace(53)
res['trace_306_485']=trace(306)
# C) margin scan over stored datasets
import glob
scan={}
for p in glob.glob(LAB+'/data/*.json'):
    try: d=json.load(open(p))
    except Exception: continue
    if isinstance(d,dict):
        scan[os.path.basename(p)]={'keys':list(d.keys())[:8]}
    elif isinstance(d,list) and d and isinstance(d[0],dict):
        scan[os.path.basename(p)]={'list_len':len(d),'keys':list(d[0].keys())[:10]}
res['dataset_scan']=scan
m664=LAB+'/data/p2_cluster_members664.json'
if os.path.exists(m664):
    d=json.load(open(m664)); res['p2_members664_type']=str(type(d))[:40]; res['p2_members664_head']=str(d)[:1200]
open(LAB+'/data/run666_core.json','w').write(json.dumps(res,indent=1,default=str))
# D) status
st={}
st['probe651']=subprocess.run(["bash","-c","ps -p 3540137 -o pid,etime --no-headers || echo NOT_RUNNING"],capture_output=True,text=True).stdout.strip()
st['ef28']=subprocess.run(["bash","-c","ps -p 3385019 -o pid,etime --no-headers || echo NOT_RUNNING"],capture_output=True,text=True).stdout.strip()
st['disk_mb']=subprocess.run(["bash","-c","du -sm /datastore2/xavi-wg/math | cut -f1"],capture_output=True,text=True).stdout.strip()
open(LAB+'/data/run666_status.json','w').write(json.dumps(st,indent=1))
open(LAB+'/staging666/work666.done','w').write('done')
