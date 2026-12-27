
import json, time, statistics, math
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
rows=[]
for w,n0 in words.items():
    k=len(w); A=0; S=0
    for a in w: S=3*S+2**A; A+=a
    P=3**k; D=2**A
    if D<=P: continue
    mod=2*D; r=((D-S)*pow(P,-1,mod))%mod
    if r==0: r=mod
    Uq=Fraction(S,D-P)
    rows.append({'n0':n0,'k':k,'A':A,'r':r,'ratio':float(Fraction(r,1)/Uq),
      'gap_rel':float(Fraction(D-P,P)),'r_over_D':float(Fraction(r,D)),
      'DmP':D-P,'S':S,'Uq':float(Uq),'a_last':w[-1],'a_first':w[0],
      'logUq':math.log(float(Uq)),'logDmP':math.log(D-P),'logS':math.log(S),
      'logD':A*math.log(2),'gap_over_S':float(Fraction(D-P,S))})
def quart(vals):
    s=sorted(vals); return s[len(s)//4]
gq=quart([x['gap_rel'] for x in rows]); rq=quart([x['r_over_D'] for x in rows])
hard=[x for x in rows if x['gap_rel']<=gq and x['r_over_D']<=rq]
rest=[x for x in rows if not (x['gap_rel']<=gq and x['r_over_D']<=rq)]
def spearman(xs, key):
    if len(xs)<3: return None
    nr={id(x):i for i,x in enumerate(sorted(xs,key=lambda y:y[key]))}
    rr={id(x):i for i,x in enumerate(sorted(xs,key=lambda y:y['ratio']))}
    a=[nr[id(x)] for x in xs]; b=[rr[id(x)] for x in xs]
    ma=sum(a)/len(a); mb=sum(b)/len(b)
    num=sum((u-ma)*(v-mb) for u,v in zip(a,b)); den=(sum((u-ma)**2 for u in a)*sum((v-mb)**2 for v in b))**0.5
    return round(num/den,4) if den else None
def med(xs,key): return statistics.median([x[key] for x in xs]) if xs else None
bottom=sorted(hard,key=lambda y:y['ratio'])[:50]
hardrest=[x for x in hard if x not in bottom]
keys=['logUq','logDmP','logS','a_last','k','A','gap_over_S']
corr_hard={key: spearman(hard,key) for key in keys}
profile={'bottom50_median':{key: med(bottom,key) for key in keys+['ratio','r']},
         'hardrest_median':{key: med(hardrest,key) for key in keys+['ratio','r']},
         'rest_median':{key: med(rest,key) for key in keys+['ratio','r']}}
# a_last distribution bottom vs hardrest
from collections import Counter
al_b=Counter(x['a_last'] for x in bottom); al_h=Counter(x['a_last'] for x in hardrest)
# buckets by a_last inside hard: min ratio per a_last value present
ab={}
for x in hard: ab.setdefault(x['a_last'],[]).append(x['ratio'])
ab={str(a):{'n':len(v),'min_ratio':min(v),'median_ratio':statistics.median(v)} for a,v in sorted(ab.items())}
out={'classes':len(rows),'hard_n':len(hard),'gap_q1':gq,'roverD_q1':rq,
 'spearman_hard_ratio_vs':corr_hard,'profile':profile,
 'a_last_bottom50':dict(sorted(al_b.items())),'a_last_hardrest_top':al_h.most_common(6),
 'a_last_buckets_hard':ab,
 'bottom20':[{'n0':x['n0'],'k':x['k'],'A':x['A'],'ratio':round(x['ratio'],4),'Uq':round(x['Uq'],3),'a_last':x['a_last'],'r':x['r']} for x in bottom[:20]],
 'elapsed':round(time.time()-t0,1)}
open('/datastore2/xavi-wg/math/wst-collatz-lab/data/termprof645.json','w').write(json.dumps(out))
print('TERM645 classes=%d hard=%d corr=%s elapsed=%.0f'%(len(rows),len(hard),corr_hard,time.time()-t0))
print('PROFILE', json.dumps(profile)[:900])
print('ALAST_BUCKETS', json.dumps(ab)[:700])
print('BOTTOM', out['bottom20'][:5])
