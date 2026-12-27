
import json, time, statistics
from fractions import Fraction
from collections import Counter
t0=time.time()
def traj_word(n0):
    w=[]; n=n0
    while True:
        m=3*n+1; a=0
        while m%2==0: m//=2; a+=1
        w.append(a); n=m
        if n<n0: return w
        if len(w)>10000: return None
words={}
for n0 in range(1,1000002,2):
    w=traj_word(n0)
    if w: words.setdefault(tuple(w), n0)
rows=[]
for w,n0 in words.items():
    k=len(w); A=0; S=0
    for a in w: S=3*S+2**A; A+=a
    P=3**k; D=2**A
    if D<=P: continue
    mod=2*D; r=((D-S)*pow(P,-1,mod))%mod
    if r==0: r=mod
    Uq=Fraction(S,D-P); ratio=float(Fraction(r,1)/Uq)
    # exact crossing step: first j with 2^{A_j} >= 3^j  (A_j/j >= log2(3))
    Aj=0; cj=None
    for j,a in enumerate(w,1):
        Aj+=a
        if cj is None and (1<<Aj) >= 3**j: cj=j
    rows.append({'w':w,'n0':n0,'k':k,'A':A,'r':r,'ratio':ratio,
                 'gap_rel':float(Fraction(D-P,P)),'r_over_D':float(Fraction(r,D)),
                 'cross':cj,'late':(cj==k)})
def quart(vals):
    s=sorted(vals); return s[len(s)//4]
gq=quart([x['gap_rel'] for x in rows]); rq=quart([x['r_over_D'] for x in rows])
hard=[x for x in rows if x['gap_rel']<=gq and x['r_over_D']<=rq]
rest=[x for x in rows if not (x['gap_rel']<=gq and x['r_over_D']<=rq)]
def summ(xs):
    if not xs: return {'n':0}
    rs=sorted(x['ratio'] for x in xs)
    return {'n':len(xs),'min_ratio':rs[0],'p10_ratio':rs[len(rs)//10],'median_ratio':statistics.median(rs),
            'late_n':sum(1 for x in xs if x['late']),'late_frac':round(sum(1 for x in xs if x['late'])/len(xs),4)}
hl=[x for x in hard if x['late']]; he=[x for x in hard if not x['late']]
rl=[x for x in rest if x['late']]; re_=[x for x in rest if not x['late']]
def bottom(xs,n=15):
    return [{'n0':x['n0'],'k':x['k'],'A':x['A'],'r':x['r'],'ratio':x['ratio'],'cross':x['cross'],'late':x['late'],'w':list(x['w'])} for x in sorted(xs,key=lambda y:y['ratio'])[:n]]
# threshold scan inside hard cell: for ratio cutoffs, what fraction of sub-cutoff classes are late?
scan={}
for cut in (2.0,2.5,3.0,4.0,5.0):
    sub=[x for x in hard if x['ratio']<cut]
    scan[str(cut)]={'n':len(sub),'late_frac':round(sum(1 for x in sub if x['late'])/len(sub),4) if sub else None}
out={'classes':len(rows),'hard_n':len(hard),'gap_q1':gq,'roverD_q1':rq,
 'hard_late':summ(hl),'hard_early':summ(he),'rest_late':summ(rl),'rest_early':summ(re_),
 'hard_bottom20':bottom(hard,20),'hard_late_bottom10':bottom(hl,10),'hard_early_bottom10':bottom(he,10),
 'threshold_scan':scan,
 'cross_hist_hard':dict(sorted(Counter(x['k']-x['cross'] for x in hard).items())),
 'elapsed':round(time.time()-t0,1)}
open('/datastore2/xavi-wg/math/wst-collatz-lab'+'/data/latecross643.json','w').write(json.dumps(out))
print('LATE643 classes=%d hard=%d hard_late n=%d min=%.6f | hard_early n=%d min=%.6f | rest_late min=%.4f rest_early min=%.4f elapsed=%.0f'%(
 len(rows),len(hard),out['hard_late']['n'],out['hard_late'].get('min_ratio',-1),out['hard_early']['n'],out['hard_early'].get('min_ratio',-1),
 out['rest_late'].get('min_ratio',-1),out['rest_early'].get('min_ratio',-1),time.time()-t0))
