
import json, time, math, statistics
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
    rows.append({'w':w,'n0':n0,'k':k,'A':A,'r':r,'ratio':ratio,'gap_rel':float(Fraction(D-P,P)),'r_over_D':float(Fraction(r,D))})
def quart(vals):
    s=sorted(vals); return s[len(s)//4]
gq=quart([x['gap_rel'] for x in rows]); rq=quart([x['r_over_D'] for x in rows])
hard=[x for x in rows if x['gap_rel']<=gq and x['r_over_D']<=rq]
rest=[x for x in rows if not (x['gap_rel']<=gq and x['r_over_D']<=rq)]
def feats(xs):
    if not xs: return {}
    all_a=[a for x in xs for a in x['w']]
    return {'n':len(xs),'k_med':statistics.median(x['k'] for x in xs),'k_max':max(x['k'] for x in xs),
     'a_mean':round(statistics.mean(all_a),4),'a1_frac':round(sum(1 for a in all_a if a==1)/len(all_a),4),
     'a2_frac':round(sum(1 for a in all_a if a==2)/len(all_a),4),'age3_frac':round(sum(1 for a in all_a if a>=3)/len(all_a),4),
     'amax_med':statistics.median(max(x['w']) for x in xs),
     'first_a_counter':dict(Counter(x['w'][0] for x in xs)),
     'last_a_counter':dict(Counter(x['w'][-1] for x in xs)),
     'min_ratio':min(x['ratio'] for x in xs)}
# prefix behaviour for hard words: earliest prefix j where partial avg A_j/j >= log2(3) (crossing of average), and where partial D_j>P_j
def prefix_stats(xs):
    thr=math.log2(3); cross=[]; early1=0
    for x in xs:
        A=0; cj=None
        for j,a in enumerate(x['w'],1):
            A+=a
            if cj is None and A/j>=thr: cj=j
        cross.append(cj if cj else -1)
        if x['w'][0]==1: early1+=1
    return {'cross_step_med':statistics.median(cross),'cross_at_final_frac':round(sum(1 for c in cross if c==len(x['w']))/len(xs),4) if xs else None,'first_is_1_frac':round(early1/len(xs),4) if xs else None}
out={'classes':len(rows),'hard_n':len(hard),'gap_q1':gq,'roverD_q1':rq,
 'hard_feats':feats(hard),'rest_feats':feats(rest),
 'hard_prefix':prefix_stats(hard),'rest_prefix':prefix_stats(rest),
 'hard_k_counter':dict(sorted(Counter(x['k'] for x in hard).items())),
 'bottom50':[{'n0':x['n0'],'k':x['k'],'A':x['A'],'r':x['r'],'ratio':x['ratio'],'w':list(x['w'])} for x in sorted(hard,key=lambda y:y['ratio'])[:50]],
 'elapsed':round(time.time()-t0,1)}
open('/datastore2/xavi-wg/math/wst-collatz-lab'+'/data/hardcell642.json','w').write(json.dumps(out))
print('HARD642 classes=%d hard=%d hard_min=%.6f rest_min=%.6f elapsed=%.0f'%(len(rows),len(hard),out['hard_feats']['min_ratio'],out['rest_feats']['min_ratio'],time.time()-t0))
