"""Geometric Aoki–Shioda / linear-plane pairing via proper intersection lengths.

Run `python src/aoki_plane_intersections.py` from the lab directory.
The geometric calculation does not use the residue determinant; the final
comparison is independent. See docs/NONLINEAR_PLANE_INTERSECTION_CHECK.md.
"""
from itertools import product
from fractions import Fraction
from collections import Counter
import cycle_certificates as cc
def matches(xs):
 if not xs:yield ();return
 for j in xs[1:]:
  for m in matches([i for i in xs[1:] if i!=j]):yield ((xs[0],j),)+m
PHASES=list(product(range(6),repeat=3))
q,r,l=[p[0] for p in cc.factors('aoki-shioda')]
mu=[cc.fp(cc.MU,k) for k in range(12)]
def restrict(f,loc):
 n=sum(next(iter(f)));a=[cc.Z]*(n+1)
 for e,v in f.items():
  if any(e[i] and loc[i] is None for i in range(6)):continue
  j=sum(e[i] for i in range(6) if loc[i] is not None and loc[i][0]==1)
  k=sum(e[i]*loc[i][1] for i in range(6) if loc[i] is not None)%12
  a[j]=cc.add(a[j],cc.fm(v,mu[k]))
 return a
def length(m,t):
 x=[None]*6
 for k,((i,j),h) in enumerate(zip(m,t)):
  x[i]=(k,2*h+1);x[j]=(k,0)
 a,u=x[4];b,v=x[5]
 if a==b:
  if (u-v-1)%12==0:return None
  loc=[None if k==a else (k-(k>a),w) for k,w in x]
 else:loc=[(b-(b>a),(w+1+v-u)%12) if k==a else (k-(k>a),w) for k,w in x]
 Q,R=restrict(q,loc),restrict(r,loc)
 if not any(z!=cc.Z for z in Q+R):return None
 M=[]
 for f,n in [(Q,3),(R,2)]:
  for i in range(n):M.append([cc.Z]*i+f+[cc.Z]*(5-i-len(f)))
 rank=0
 for c in range(5):
  p=next((i for i in range(rank,5) if M[i][c]!=cc.Z),None)
  if p is None:continue
  M[rank],M[p]=M[p],M[rank]
  for i in range(rank+1,5):
   if M[i][c]!=cc.Z:M[i]=[cc.add(cc.fm(M[rank][c],z),cc.scale(cc.fm(M[i][c],w),-1)) for z,w in zip(M[i],M[rank])]
  rank+=1
 return 5-rank
z=cc.residue('aoki-shioda')
def residue_pair(m,t):
 p=[sum(m,()).index(i) for i in range(6)];s=[0]*6
 for (i,j),h in zip(m,t):s[i]=-h
 sign=(-1)**sum(p[i]>p[j] for i in range(6) for j in range(i+1,6))
 acc=cc.Z
 for e,v in P.items():
  ee=tuple(e[j] for j in p);w=cc.scale(cc.fm(v,mu[(2*sum((ee[i]+1)*s[i] for i in range(6)))%12]),sign)
  acc=cc.add(acc,cc.fm(w,z.get(tuple(4-k for k in ee),cc.Z)))
 assert not any(acc[1:]);return 1-Fraction(acc[0],6**7)
P=cc.residue('linear')
stats=Counter();remaining=0
for m in matches(list(range(6))):
 a={t:length(m,t) for t in PHASES};stats['proper']+=sum(v is not None for v in a.values());again=True
 while again:
  again=False
  for k in range(3):
   for t in PHASES:
    if t[k]!=0:continue
    group=[t[:k]+(j,)+t[k+1:] for j in range(6)]
    unk=[u for u in group if a[u] is None]
    if len(unk)==1:a[unk[0]]=6-sum(a[u] for u in group if a[u] is not None);stats['filled']+=1;again=True
    elif not unk:assert sum(a[u] for u in group)==6
 for t,v in a.items():
  if v is None:remaining+=1;continue
  other=residue_pair(m,t);assert v==other,(m,t,v,other)
  stats[v]+=1
print(dict(stats),'remaining',remaining)
