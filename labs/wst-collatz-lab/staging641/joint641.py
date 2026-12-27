
import json, time, math, statistics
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
for w in words:
    k=len(w); A=0; S=0
    for a in w: S=3*S+2**A; A+=a
    P=3**k; D=2**A
    if D<=P: continue
    mod=2*D; r=((D-S)*pow(P,-1,mod))%mod
    if r==0: r=mod
    Uq=Fraction(S,D-P); ratio=float(Fraction(r,1)/Uq)
    rows.append({'k':k,'A':A,'r':r,'ratio':ratio,'gap_rel':float(Fraction(D-P,P)),'r_over_D':float(Fraction(r,D)),'dist':abs(A/k-math.log2(3))})
rows.sort(key=lambda x:x['ratio'])
# convergent (k,A) pairs of log2(3): CF convergents + semiconvergents with denom<=600
x=math.log2(3); convs=set(); a=[]; xx=x
for _ in range(12):
    ai=int(xx); a.append(ai); xx=1/(xx-ai) if xx!=ai else 0
    if xx==0: break
p0,p1=0,1; q0,q1=1,0
for ai in a:
    for t in range(1,ai+1):
        convs.add((t*q1+q0, t*p1+p0))
    p0,p1=p1,ai*p1+p0; q0,q1=q1,ai*q1+q0
def isconv(rw): return (rw['k'],rw['A']) in convs
for rw in rows: rw['conv']=isconv(rw)
# quartile cross-tab gap_rel x r_over_D
def quart(vals):
    s=sorted(vals); return [s[len(s)//4], s[len(s)//2], s[3*len(s)//4]]
gq=quart([x['gap_rel'] for x in rows]); rq=quart([x['r_over_D'] for x in rows])
def cell(v,qs): return sum(1 for q in qs if v>q)
grid={}
for rw in rows:
    key=(cell(rw['gap_rel'],gq), cell(rw['r_over_D'],rq))
    g=grid.setdefault(key, {'n':0,'min_ratio':1e18})
    g['n']+=1; g['min_ratio']=min(g['min_ratio'], rw['ratio'])
grid={str(k):v for k,v in sorted(grid.items())}
conv_rows=[x for x in rows if x['conv']]; nonconv=[x for x in rows if not x['conv']]
bottom200=[{kk:x[kk] for kk in ('k','A','r','ratio','gap_rel','r_over_D','dist','conv')} for x in rows[:200]]
out={'classes':len(rows),'grid_gapXroverD':grid,'gap_quartiles':gq,'roverD_quartiles':rq,
 'conv':{'n':len(conv_rows),'min_ratio':min((x['ratio'] for x in conv_rows), default=None),'bottom50_conv_count':sum(1 for x in rows[:50] if x['conv'])},
 'nonconv':{'n':len(nonconv),'min_ratio':min((x['ratio'] for x in nonconv), default=None)},
 'bottom10':bottom200[:10],'bottom200_conv_count':sum(1 for x in rows[:200] if x['conv']),
 'dist_bottom50_median':statistics.median(x['dist'] for x in rows[:50]),'dist_all_median':statistics.median(x['dist'] for x in rows),
 'elapsed':round(time.time()-t0,1)}
open('/datastore2/xavi-wg/math/wst-collatz-lab'+'/data/joint641.json','w').write(json.dumps(out))
print('JOINT641 done classes=%d conv_n=%d conv_min=%s bottom50conv=%d elapsed=%.0f'%(len(rows),len(conv_rows),out['conv']['min_ratio'],out['conv']['bottom50_conv_count'],time.time()-t0))
