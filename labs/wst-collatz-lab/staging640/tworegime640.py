
import json, time
from fractions import Fraction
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
    if n0%100001==1:
        open('/datastore2/xavi-wg/math/wst-collatz-lab/staging640'+'/tworegime_progress.txt','w').write('census n0=%d distinct=%d elapsed=%.0f\n'%(n0,len(words),time.time()-t0))
rows=[]; settled=0; hard=[]
for w in words:
    k=len(w); A=0; S=0; pre=[]
    for j,a in enumerate(w):
        S=3*S+2**A; A+=a; pre.append((3**(j+1),2**A,S))
    P,D,Sf=pre[-1]
    if D<=P: continue
    mod=2*D; r=((D-Sf)*pow(P,-1,mod))%mod
    if r==0: r=mod
    Uq=Fraction(Sf,D-P); ratio=Fraction(r,1)/Uq
    gap_rel=Fraction(D-P,P); r_over_D=Fraction(r,D)
    # pre-crossing ceiling check: 3*S_{k-1} <= (k-1)*P_{k-1} ?
    ceil_ok=None
    if k>1:
        Pp,Dp,Sp=pre[-2]; ceil_ok = (3*Sp <= (k-1)*Pp)
    rows.append({'k':k,'A':A,'r':r,'Uq':float(Uq),'ratio':float(ratio),'gap_rel':float(gap_rel),'r_over_D':float(r_over_D),'ceil_ok':ceil_ok,'word':list(w)})
    if r>Uq: settled+=1
    else: hard.append(rows[-1])
rows.sort(key=lambda x:x['ratio'])
import statistics
med_gap=statistics.median(x['gap_rel'] for x in rows)
large=[x for x in rows if x['gap_rel']>=med_gap]; small=[x for x in rows if x['gap_rel']<med_gap]
def agg(v):
    return {'n':len(v),'min_ratio':min(x['ratio'] for x in v),'min_r_over_D':min(x['r_over_D'] for x in v),'max_Uq':max(x['Uq'] for x in v)} if v else None
n63=[x for x in rows if x['r']==63]
ceil_bad=sum(1 for x in rows if x['ceil_ok'] is False)
out={'distinct_words':len(words),'crossing_classes':len(rows),'settled_r_gt_UQ':settled,'hard_r_le_UQ':len(hard),
 'hard_sample':[{kk:h[kk] for kk in ('k','A','r','Uq','ratio')} for h in hard[:5]],
 'bottom50':[{kk:x[kk] for kk in ('k','A','r','Uq','ratio','gap_rel','r_over_D')} for x in rows[:50]],
 'median_gap_rel':med_gap,'large_gap_agg':agg(large),'small_gap_agg':agg(small),
 'n0_63_classes':[{kk:x[kk] for kk in ('k','A','r','Uq','ratio','gap_rel','r_over_D')} for x in n63],
 'ceil_violations':ceil_bad,'ceil_checked':sum(1 for x in rows if x['ceil_ok'] is not None),
 'k1_boundary':{'word':[2],'S':1,'U_Q':1.0,'least_n0_gt1_in_class_mod8':9,'traj_9_first_step':7,'descends_at_step1':True},
 'elapsed':round(time.time()-t0,1)}
open('/datastore2/xavi-wg/math/wst-collatz-lab'+'/data/tworegime640.json','w').write(json.dumps(out))
open('/datastore2/xavi-wg/math/wst-collatz-lab/staging640'+'/tworegime_progress.txt','w').write('TWOREGIME640 done classes=%d settled=%d hard=%d elapsed=%.0f\n'%(len(rows),settled,len(hard),time.time()-t0))
print('TWOREGIME640 done')
