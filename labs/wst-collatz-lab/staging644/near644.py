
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
    Uq=Fraction(S,D-P); ratio=float(Fraction(r,1)/Uq)
    # near-crossing depth over proper prefixes j<k: depth_j = 3^j / 2^{A_j} (<1 for all proper j by run643, = crossing ratio)
    # max depth and its argmax; also log-margin min_j (A_j - j*log2(3))
    Aj=0; best=0.0; argj=None; minlog=None
    for j,a in enumerate(w,1):
        Aj+=a
        if j<k:
            d=(3.0**j)/(2.0**Aj)
            if d>best: best=d; argj=j
            lm=Aj-j*math.log2(3)
            if minlog is None or lm<minlog: minlog=lm
    rows.append({'w':list(w),'n0':n0,'k':k,'A':A,'r':r,'ratio':ratio,'gap_rel':float(Fraction(D-P,P)),'r_over_D':float(Fraction(r,D)),'near':best,'argj':argj,'minlog':minlog})
def quart(vals):
    s=sorted(vals); return s[len(s)//4]
gq=quart([x['gap_rel'] for x in rows]); rq=quart([x['r_over_D'] for x in rows])
hard=[x for x in rows if x['gap_rel']<=gq and x['r_over_D']<=rq]
rest=[x for x in rows if not (x['gap_rel']<=gq and x['r_over_D']<=rq)]
def corr(xs):
    if len(xs)<3: return None
    xs2=sorted(xs, key=lambda y:y['near']); 
    # Spearman: rank near vs rank ratio
    import statistics as st
    nr={id(x):i for i,x in enumerate(sorted(xs,key=lambda y:y['near']))}
    rr={id(x):i for i,x in enumerate(sorted(xs,key=lambda y:y['ratio']))}
    a=[nr[id(x)] for x in xs]; b=[rr[id(x)] for x in xs]
    ma=sum(a)/len(a); mb=sum(b)/len(b)
    num=sum((x-ma)*(y-mb) for x,y in zip(a,b)); den=(sum((x-ma)**2 for x in a)*sum((y-mb)**2 for y in b))**0.5
    return round(num/den,4) if den else None
def summ(xs):
    if not xs: return {'n':0}
    ns=sorted(x['near'] for x in xs); rs=sorted(x['ratio'] for x in xs)
    return {'n':len(xs),'near_median':statistics.median(ns),'near_p90':ns[int(len(ns)*0.9)],'near_max':ns[-1],'min_ratio':rs[0],'median_ratio':statistics.median(rs),'spearman_near_vs_ratio':corr(xs)}
# buckets by near depth inside hard
buckets={}
for lo,hi in [(0,0.5),(0.5,0.75),(0.75,0.9),(0.9,0.99),(0.99,1.01)]:
    sub=[x for x in hard if lo<=x['near']<hi]
    if sub: buckets[f'{lo}-{hi}']={'n':len(sub),'min_ratio':min(x['ratio'] for x in sub),'median_ratio':statistics.median([x['ratio'] for x in sub])}
bottom=sorted(hard,key=lambda y:y['ratio'])[:20]
topnear=sorted(hard,key=lambda y:-y['near'])[:20]
out={'classes':len(rows),'hard_n':len(hard),'gap_q1':gq,'roverD_q1':rq,'hard':summ(hard),'rest':summ(rest),'buckets_hard':buckets,
 'bottom20':[{'n0':x['n0'],'k':x['k'],'ratio':round(x['ratio'],4),'near':round(x['near'],4),'argj':x['argj']} for x in bottom],
 'topnear20':[{'n0':x['n0'],'k':x['k'],'ratio':round(x['ratio'],4),'near':round(x['near'],4),'argj':x['argj']} for x in topnear],
 'elapsed':round(time.time()-t0,1)}
open('/datastore2/xavi-wg/math/wst-collatz-lab/data/nearcross644.json','w').write(json.dumps(out))
print('NEAR644 classes=%d hard=%d hard_spearman=%s buckets=%s elapsed=%.0f'%(len(rows),len(hard),out['hard']['spearman_near_vs_ratio'],buckets,time.time()-t0))
print('BOTTOM', out['bottom20'][:5]); print('TOPNEAR', out['topnear20'][:5])
