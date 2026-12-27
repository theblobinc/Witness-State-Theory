"""Geometric Type3 degree-twelve plane pairing via ternary Hilbert function.

Exact proper lengths, then six-phase sums for excess cases.
Independent comparison with the existing residue determinant pairing.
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
from math import gcd
from functools import lru_cache
mu=[cc.fp(cc.MU,k) for k in range(12)]
@lru_cache(None)
def mons(d):return [(i,j,d-i-j) for i in range(d+1) for j in range(d-i+1)]
def restrict(f,m,t):
 loc=[None]*6
 for k,((i,j),h) in enumerate(zip(m,t)):loc[i]=(k,2*h+1);loc[j]=(k,0)
 out={}
 for e,v in f.items():
  ee=tuple(sum(e[i] for i in range(6) if loc[i][0]==k) for k in range(3))
  s=sum(e[i]*loc[i][1] for i in range(6))%12
  out[ee]=cc.add(out.get(ee,cc.Z),cc.fm(v,mu[s]))
 return {e:v for e,v in out.items() if v!=cc.Z}
def rows(f,d,D):
 ms=mons(D); ix={e:i for i,e in enumerate(ms)};M=[]
 for a in mons(D-d):
  r=[cc.Z]*len(ms)
  for e,v in f.items():r[ix[tuple(x+y for x,y in zip(e,a))]]=v
  M.append(r)
 return M
def rank(M):
 n=len(M[0]);h=0
 for c in range(n):
  p=next((i for i in range(h,len(M)) if M[i][c]!=cc.Z),None)
  if p is None:continue
  M[h],M[p]=M[p],M[h]
  for i in range(h+1,len(M)):
   if M[i][c]==cc.Z:continue
   v,w=M[h][c],M[i][c]
   r=[cc.add(cc.fm(v,z),cc.scale(cc.fm(w,y),-1)) for z,y in zip(M[i],M[h])]
   g=0
   for z in r:
    for a in z:g=gcd(g,a)
   M[i]=r if g<=1 else [tuple(a//g for a in z) for z in r]
  h+=1
  if h==len(M):break
 return h
def coprime(f,d,g,e):
 M=rows(f,d,d+e-1)+rows(g,e,d+e-1)
 return rank(M)==len(M)
def length(m,t):
 a,b,c=(restrict(f,m,t) for f in first)
 if not coprime(a,2,b,2):
  if not any(coprime({e:cc.add(a.get(e,cc.Z),cc.scale(b.get(e,cc.Z),k)) for e in set(a)|set(b)},2,c,3) for k in range(4)):return None
 return len(mons(5))-rank(rows(a,2,5)+rows(b,2,5)+rows(c,3,5))
first=[p[0] for p in cc.factors('type3')];z=cc.residue('type3');P=cc.residue('linear')
def residue_pair(m,t):
 p=[sum(m,()).index(i) for i in range(6)];s=[0]*6
 for (i,j),h in zip(m,t):s[i]=-h
 sign=(-1)**sum(p[i]>p[j] for i in range(6) for j in range(i+1,6))
 acc=cc.Z
 for e,v in P.items():
  ee=tuple(e[j] for j in p);w=cc.scale(cc.fm(v,mu[(2*sum((ee[i]+1)*s[i] for i in range(6)))%12]),sign)
  acc=cc.add(acc,cc.fm(w,z.get(tuple(4-k for k in ee),cc.Z)))
 assert not any(acc[1:]);return 2-Fraction(acc[0],6**7)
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
    if len(unk)==1:a[unk[0]]=12-sum(a[u] for u in group if a[u] is not None);stats['filled']+=1;again=True
    elif not unk:assert sum(a[u] for u in group)==12
 for t,v in a.items():
  if v is None:remaining+=1;continue
  other=residue_pair(m,t);assert v==other,(m,t,v,other)
  stats[v]+=1
print(dict(stats),'remaining',remaining)
