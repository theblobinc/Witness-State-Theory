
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
    Aj=0; best=0.0; argj=None
    for j,a in enumerate(w,1):
        Aj+=a
        if j<k:
            d=(2.0**Aj)/(3.0**j)
            if d>best: best=d; argj=j
    rows.append({'n0':n0,'k':k,'ratio':ratio,'gap_rel':float(Fraction(D-P,P)),'r_over_D':float(Fraction(r,D)),'close':best,'argj':argj})
def quart(vals):
    s=sorted(vals); return s[len(s)//4]
gq=quart([x['gap_rel'] for x in rows]); rq=quart([x['r_over_D'] for x in rows])
hard=[x for x in rows if x['gap_rel']<=gq and x['r_over_D']<=rq]
def spear(xs,xk,yk):
    if len(xs)<3: return None
    rx={id(x):i for i,x in enumerate(sorted(xs,key=lambda y:y[xk]))}; ry={id(x):i for i,x in enumerate(sorted(xs,key=lambda y:y[yk]))}
    a=[rx[id(x)] for x in xs]; b=[ry[id(x)] for x in xs]; ma=sum(a)/len(a); mb=sum(b)/len(b)
    num=sum((x-ma)*(y-mb) for x,y in zip(a,b)); den=(sum((x-ma)**2 for x in a)*sum((y-mb)**2 for y in b))**0.5
    return round(num/den,4) if den else None
def summ(xs):
    cs=sorted(x['close'] for x in xs); rs=sorted(x['ratio'] for x in xs)
    return {'n':len(xs),'close_median':statistics.median(cs),'close_p90':cs[int(len(cs)*0.9)],'close_max':cs[-1],'min_ratio':rs[0],'median_ratio':statistics.median(rs),'spearman_close_vs_ratio':spear(xs,'close','ratio')}
buckets={}
for lo,hi in [(0,0.5),(0.5,0.8),(0.8,0.95),(0.95,0.99),(0.99,1.0)]:
    sub=[x for x in hard if lo<=x['close']<hi]
    if sub: buckets[f'{lo}-{hi}']={'n':len(sub),'min_ratio':min(x['ratio'] for x in sub),'median_ratio':statistics.median([x['ratio'] for x in sub])}
bottom=sorted(hard,key=lambda y:y['ratio'])[:20]; topclose=sorted(hard,key=lambda y:-y['close'])[:20]
out={'classes':len(rows),'hard_n':len(hard),'hard':summ(hard),'buckets_hard':buckets,
 'bottom20':[{'n0':x['n0'],'k':x['k'],'ratio':round(x['ratio'],4),'close':round(x['close'],4),'argj':x['argj']} for x in bottom],
 'topclose20':[{'n0':x['n0'],'k':x['k'],'ratio':round(x['ratio'],4),'close':round(x['close'],4),'argj':x['argj']} for x in topclose],
 'elapsed':round(time.time()-t0,1)}
open('/datastore2/xavi-wg/math/wst-collatz-lab/data/nearcross644.json','w').write(json.dumps(out))
print('NEAR2_644 classes=%d hard=%d spearman=%s buckets=%s elapsed=%.0f'%(len(rows),len(hard),out['hard']['spearman_close_vs_ratio'],buckets,time.time()-t0))
print('BOTTOM',out['bottom20'][:5]); print('TOPCLOSE',out['topclose20'][:5])
