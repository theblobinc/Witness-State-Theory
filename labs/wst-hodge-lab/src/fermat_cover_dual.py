#!/usr/bin/env python3
"""Exact all-multiplicity dual certificates for trivalent Fermat charts."""
import itertools as it, math, json, argparse
from fractions import Fraction
from functools import lru_cache
M=210
WORD=(2,9,129,142,168,180)
def trees(m,word):
    @lru_cache(None)
    def rec(ids):
        if len(ids)==1:return ((),)
        res=[]
        for r in range(len(ids)-1):
            for rest in it.combinations(ids[1:],r):
                A=(ids[0],)+rest;B=tuple(i for i in ids if i not in A)
                a=sum(word[i] for i in A)%m;b=sum(word[i] for i in B)%m
                if not a or not b or (a+b)%m==0:continue
                t=tuple(sorted((a,b,(-a-b)%m)))
                for u,v in it.product(rec(A),rec(B)):
                    res.append(tuple(sorted((t,)+u+v)))
        return tuple(res)
    return sorted(set(rec(tuple(range(len(word)-1)))))
def verify(m,T,prices,scale):
    assert type(scale) is int and scale>0 and len(T)==len(prices)>0
    assert all(len(t)==len(p)==3 and sum(t)%m==0 and all(0<a<m for a in t) for t,p in zip(T,prices))
    assert all(type(c) is int for p in prices for c in p)
    INF=1+m*m*scale*len(T);dp=[INF]*m
    for t,p in zip(T,prices):
        assert min(p)>=0 and sum(p)==scale*m
        nd=dp[:]
        for a,c in zip(t,p):
            for k in range(1,m//math.gcd(a,m)+1):
                w=k*a%m;cost=k*c
                nd[w]=min(nd[w],cost)
                for r,x in enumerate(dp):
                    if x<INF:nd[(r+w)%m]=min(nd[(r+w)%m],x+cost)
        dp=nd
    margin=min(x-scale*math.gcd(m,r) for r,x in enumerate(dp))
    return margin>=0,margin
def discover(m,T):
    import numpy as np
    from scipy.optimize import linprog
    n=len(T);A=[];b=[];seen=set()
    def add(row):
        row=tuple(row)
        if row in seen:return
        seen.add(row); A.append(row)
        b.append(math.gcd(m,sum(row[i]*T[i//3][i%3] for i in range(3*n))))
    for pat in it.product(range(4),repeat=n):
        if any(pat):add([int(pat[i]==j+1) for i in range(n) for j in range(3)])
    eq=np.zeros((n,3*n))
    for i in range(n):eq[i,3*i:3*i+3]=1
    for iteration in range(100):
        lp=linprog(np.zeros(3*n),A_ub=-np.asarray(A),b_ub=-np.asarray(b),A_eq=eq,b_eq=np.full(n,m),bounds=(0,None),method='highs')
        if not lp.success:return None,len(A),lp.message
        frac=[Fraction(float(x)).limit_denominator(1000000) for x in lp.x]
        d=math.lcm(*(v.denominator for v in frac)); p=[int(x*d) for x in frac]
        R=np.arange(m);big=1e20
        dp=np.full(m,big);witnesses=np.zeros((m,3*n),dtype=int)
        for i,t in enumerate(T):
            nd=dp.copy();nw=witnesses.copy()
            for j,a in enumerate(t):
                for k in range(1,m//math.gcd(m,a)+1):
                    w=k*a%m;c=k*lp.x[3*i+j];q=np.roll(dp,w)+c
                    mask=q<nd-1e-8;nd[mask]=q[mask]
                    nw[mask]=witnesses[(R[mask]-w)%m];nw[mask,3*i+j]=k
                    if c<nd[w]-1e-8:
                        nd[w]=c;nw[w]=0;nw[w,3*i+j]=k
            dp,witnesses=nd,nw
        bad=[r for r in range(m) if dp[r]<math.gcd(m,r)-1e-7]
        if not bad:
            pp=[p[i:i+3] for i in range(0,len(p),3)]
            ok,margin=verify(m,T,pp,d)
            if ok:return dict(triples=T,scale=d,prices=pp,margin=margin),len(A),"proved"
            return None,len(A),"rounding failed"
        before=len(A)
        for r in bad:add(witnesses[r])
        if len(A)==before:return None,len(A),"numerical no progress"
    return None,len(A),"iteration limit"
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--discover',action='store_true');ap.add_argument('--json-out');ap.add_argument('--verify');args=ap.parse_args()
    T=trees(M,WORD)
    if args.verify:
        d=json.load(open(args.verify));assert d['word']==list(WORD) and d['degree']==M
        c=d['certificates'];allT={tuple(map(tuple,i['triples'])) for i in c};assert len(allT)==len(c)
        assert allT<=set(T) and d["chart_count"]==len(T)
        assert all(sum(u*a%M for a in WORD)==3*M for u in range(1,M) if math.gcd(u,M)==1)
        assert not any(all(k*a%M for a in WORD) and sum(k*a%M for a in WORD)==M for k in range(1,M))
        for item in c:
            ok,margin=verify(M,item['triples'],item['prices'],item['scale']);assert ok and margin==item['margin']
        assert len(set(T)-allT)==d['unresolved_chart_count']
        print('verified',len(c),'of',len(T),'distinct trivalent chart types; unresolved',len(set(T)-allT))
        return
    assert args.discover
    results=[];unresolved=[]
    for i,t in enumerate(T):
        result,count,msg=discover(M,t)
        print(i+1,'/',len(T),msg,count,flush=True)
        if result:results.append(result)
        else:unresolved.append(dict(triples=t,reason=msg,rows=count))
    out=dict(degree=M,word=WORD,chart_count=len(T),certificates=results,unresolved_chart_count=len(unresolved),unresolved=unresolved)
    if args.json_out:open(args.json_out,'w').write(json.dumps(out,separators=(',',':'))+'\n')
if __name__=='__main__':main()
