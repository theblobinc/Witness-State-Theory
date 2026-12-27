
import os, json, resource
resource.setrlimit(resource.RLIMIT_AS, (12*1024**3, 12*1024**3))
from fractions import Fraction
LAB='/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab'
def v2(n):
    a=0
    while n%2==0: n//=2; a+=1
    return a
def traj(n0, maxk):
    out=[]; n=n0; A=0
    for k in range(1, maxk+1):
        m=3*n+1; a=v2(m); n=m//(2**a); A+=a; out.append((k,n,a,A))
        if n==1: break
    return out
def word_params(word):
    k=len(word); A=sum(word); P=3**k; D=2**A; S=0; Aj=0
    for j,a in enumerate(word):
        S+=(3**(k-1-j))*(2**Aj); Aj+=a
    return k,A,P,D,S
def min_realizer(word):
    k,A,P,D,S=word_params(word); mod=2*D
    r=((D-S)*pow(P,-1,mod))%mod
    for c in (r, r+mod):
        if c>0 and c%2==1:
            t=traj(c, len(word))
            if len(t)>=len(word) and [x[2] for x in t[:len(word)]]==list(word): return c
    return r
def dump(name, obj):
    open(LAB+'/data/run666_'+name+'.json','w').write(json.dumps(obj,indent=1,default=str))
res={}
t9=traj(9, 100)
cross=None
for (k,n,a,A) in t9:
    if 2**A>3**k: cross=(k,n,a,A); break
k,n,a,A=cross; word9=[x[2] for x in t9[:k]]
kk,AA,P,D,S=word_params(word9); Uq=Fraction(S, D-P); Rg9=min_realizer(word9)
res={'trajectory_prefix':[x[1] for x in t9[:k+2]],'first_crossing_k':k,'word':word9,'A':AA,'U_Q':str(Uq),'U_Q_float':float(Uq),'R_g':Rg9,'margin_Rg_minus_Uq':str(Fraction(Rg9)-Uq),'ratio_Rg_over_Uq':float(Fraction(Rg9)/Uq),'n0_equals_Rg':Rg9==9,'descent_at_crossing':n<9}
dump('boundary', res)
def ceilA(j):
    A=0
    while (1<<A) < 3**j: A+=1
    return A
def upper_word(k): return [ceilA(i+1)-ceilA(i) for i in range(k)]
def trace(k, prefix_loop=True):
    w=upper_word(k); R=min_realizer(w); t=traj(R, k)
    got=[x[2] for x in t[:k]]; match=(got==w and len(t)>=k)
    breakstep=None; breakkind=None
    if prefix_loop:
        Aj=0
        for j in range(1,k+1):
            Aj+=w[j-1]; Rj=min_realizer(w[:j])
            if R % (2**(Aj+1)) != Rj % (2**(Aj+1)): breakstep=j; breakkind='realizer_not_bound'; break
            if t[j-1][1] < R: breakstep=j; breakkind='prefix_descent'; break
    kk,AA,P,D,S=word_params(w); Uq=Fraction(S, D-P) if D>P else None
    return {'k':k,'A':AA,'R_g':R,'word_matches':match,'first_break_step':breakstep,'break_kind':breakkind,'U_Q_float':float(Uq) if Uq else None,'R_over_Uq':float(Fraction(R)/Uq) if Uq else None,'n_at_k':t[k-1][1] if len(t)>=k else None,'descends_at_k':(t[k-1][1]<R) if len(t)>=k else None}
dump('trace12', trace(12))
dump('trace53', trace(53))
dump('trace306', trace(306, prefix_loop=False))
st={'probe651':subprocess.run(["bash","-c","ps -p 3540137 -o pid,etime --no-headers || echo NOT_RUNNING"],capture_output=True,text=True).stdout.strip(),
 'ef28':subprocess.run(["bash","-c","ps -p 3385019 -o pid,etime --no-headers || echo NOT_RUNNING"],capture_output=True,text=True).stdout.strip(),
 'disk_mb':subprocess.run(["bash","-c","du -sm /datastore2/xavi-wg/math | cut -f1"],capture_output=True,text=True).stdout.strip()}
dump('status', st)
open(LAB+'/staging666/work666b.done','w').write('done')
