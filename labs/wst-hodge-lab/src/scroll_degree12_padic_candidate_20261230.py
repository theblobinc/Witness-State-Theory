#!/usr/bin/env python3
"""Candidate exact degree-12 dual synthesis, for seed-555 source only.
Requires numpy, scipy. Run in an empty dedicated scratch directory, with
the source file as argv[1]. Saves LU and resumable p-adic checkpoint locally;
writes dual.json only after exact full-matrix rational verification.
Do not treat any modular/lifting checkpoint as an exact certificate.
"""
import numpy as np, json, time, sys, os, math
from fractions import Fraction
from scipy.sparse import csr_matrix
from functools import lru_cache
from pathlib import Path
import hashlib
P=524287
block=64
C=[0, 0, -1, 1, 2, 1, -1, -4, 1, 2, -1, -2, 2, 0, 0, 0, 1, -1, 0, 1, 0, -1, 2, -1, 2, 0, -1, 3, 1, -2, 0, 0, 1, -2, 0, -1, 1, 3, -3, -3, -1, -2, 1, 1, 2, 1, -5, 4, 2, -8, 2, -1, -1, -4, 0, 3, -4, 2, 5, 2, 0, 1, 0, 2, -1, -3, 1, 2, 2, -2, -1, 0, 1, 3, 2, -1, -4, 1, -2, 0, -2, 0, 1, -2, 4, 0, 2, 5, 0, 1, 0, 4, -5, 0, 0, -1, 2, -4, -2, -2, -2, 0, 1, 4, 2, -2, -3, -2, 2, 1, 0, 3, -3, -1, -2, 3, 2, -2, -2, -1, -2, 2, 0, 1, 0, 0]
@lru_cache(None)
def mons(n,d):
 if n==1:return [(d,)]
 return [(i,)+e for i in range(d+1) for e in mons(n-1,d-i)]
def mod(x):
 # All inputs exact integers <=2^53. Quotient floor exact due to separation from integers.
 return x-np.floor(x/P)*P
def build():
 F={e:c for e,c in zip(mons(6,4),C) if c}
 M=mons(6,12); ix={e:i for i,e in enumerate(M)}
 rows=[]; cols=[]; vals=[]; r=1
 anchor=ix[(2,)*6];rows.append(0);cols.append(anchor);vals.append(1)
 for i in range(6):
  der={e[:i]+(e[i]-1,)+e[i+1:]:e[i]*c for e,c in F.items() if e[i]}
  for m in mons(6,9):
   for e,c in der.items():rows.append(r);cols.append(ix[tuple(a+b for a,b in zip(m,e))]);vals.append(c)
   r+=1
 return csr_matrix((np.array(vals,dtype=np.int64),(rows,cols)),shape=(r,len(M))), M
def lu(A):
 A=mod(A.toarray().astype(np.float64)); m,n=A.shape; perm=np.arange(m)
 for j in range(0,n,block):
  end=min(j+block,n)
  for i in range(j,end):
   hits=np.flatnonzero(A[i:,i])
   if not len(hits):raise ValueError(('rank/anchor failure',i))
   q=i+int(hits[0])
   if q!=i:A[[q,i]]=A[[i,q]];perm[[q,i]]=perm[[i,q]]
   inv=pow(int(A[i,i]),-1,P)
   if i+1<m:
    A[i+1:,i]=mod(A[i+1:,i]*inv)
    A[i+1:,i+1:end]=mod(A[i+1:,i+1:end]-A[i+1:,i,None]*A[i,None,i+1:end])
  # Solve unit lower panel for U trailing top
  for i in range(j+1,end):
   A[i,end:]=mod(A[i,end:]-A[i,j:i]@A[j:i,end:])
  if end<m and end<n:
   for k in range(end,m,256):
    A[k:k+256,end:]=mod(A[k:k+256,end:]-A[k:k+256,j:end]@A[j:end,end:])
  if j%512==0:print('LU',j,'elapsed',round(time.monotonic()-T,1),flush=True)
 return A[:n,:].astype(np.int64),perm[:n]
def solve(LU,b,inv):
 n=len(b);y=b.copy()%P
 for i in range(n):
  y[i]=(int(y[i])-int(LU[i,:i]@y[:i]))%P
 for i in range(n-1,-1,-1):
  y[i]=((int(y[i])-int(LU[i,i+1:]@y[i+1:]))*inv[i])%P
 return y
def reconstruct(a,M):
 bound=math.isqrt(M//2);r,s=M,a%M;t,u=0,1
 while s>bound:
  q,r,s=r//s,s,r%s;t,u=u,t-q*u
 if u<0:s,u=-s,-u
 if u==0 or abs(u)>bound or abs(s)>bound or math.gcd(s,u)!=1 or (a*u-s)%M:return None
 return Fraction(s,u)
def main():
 global T;T=time.monotonic()
 A,Mons=build();n=A.shape[1];print(A.shape,A.nnz,flush=True)
 if Path('lu.npy').exists():
  if Path('cache-source.txt').read_text().strip()!=digest:raise ValueError('LU source mismatch')
  LU=np.load('lu.npy');perm=np.load('perm.npy')
 else:
  LU,perm=lu(A);np.save('lu.npy',LU);np.save('perm.npy',perm);Path('cache-source.txt').write_text(digest+'\n')
 print('LU completed',time.monotonic()-T,flush=True)
 Inv=[pow(int(x),-1,P) for x in np.diag(LU)]
 # all constraints monitored, all p-adic residuals exact
 b=np.zeros(A.shape[0],dtype=np.int64);b[0]=1
 x=[0]*n;power=1
 if Path('checkpoint.json').exists():
  obj=json.load(open('checkpoint.json'));assert obj.get('source')==digest;x=[int(z) for z in obj['x']];power=int(obj['power']);b=np.array(obj['b'],dtype=np.int64);start=obj['k']
 else:start=0
 for k in range(start,1300):
  digit=solve(LU,b[perm],Inv);res=b-A@digit
  if np.any(res%P):raise ValueError(('not annihilated modulo p',k,np.count_nonzero(res%P)))
  b=res//P
  x=[u+power*int(v) for u,v in zip(x,digit)];power*=P
  if k%32==31:
   print('lift',k+1,'bits',power.bit_length(),'time',round(time.monotonic()-T,1),flush=True)
   json.dump(dict(source=digest,x=[str(v) for v in x],power=str(power),b=b.tolist(),k=k+1),open('checkpoint.tmp','w'));os.replace('checkpoint.tmp','checkpoint.json')
   probes=[reconstruct(x[i],power) for i in [0,1,2,n//2,n-1]]
   print('probe denominators',[a.denominator.bit_length() if a is not None else None for a in probes],flush=True)
   if any(z is None for z in probes):continue
   y=[reconstruct(v,power) for v in x]
   if any(z is None for z in y):continue
   # exact all sparse constraints, avoid expensive denominator growth by common denominator conversion
   den=math.lcm(*(a.denominator for a in y));ints=[a.numerator*(den//a.denominator) for a in y]
   ok=True
   for r in range(A.shape[0]):
    l,h=A.indptr[r:r+2]
    s=sum(int(c)*ints[i] for i,c in zip(A.indices[l:h],A.data[l:h]))
    if s!=(den if r==0 else 0):ok=False;break
   if not ok:continue
   # integer scale is permitted, avoids storing fractions. Divide common gcd.
   g=math.gcd(*ints);ints=[z//g for z in ints]
   cert={'schema':'wcas-scroll-degree12-dual/v1','source_sha256':'cbd9379907a2267a75c90e08d671928660c9812ad5fd1027952913794a5720cd','dual':[[e,str(v)] for e,v in zip(Mons,ints) if v]}
   json.dump(cert,open('dual.json','w'),separators=(',',':'))
   print('EXACT SUCCESS',len(cert['dual']),'maxbits',max(abs(z).bit_length() for z in ints),'elapsed',time.monotonic()-T,flush=True);return
 print('no exact reconstruction at bound',flush=True)
if __name__=='__main__':
 if len(sys.argv)!=2: raise SystemExit("usage: script.py /path/source.json")
 raw=Path(sys.argv[1]).read_bytes()
 digest=hashlib.sha256(raw).hexdigest()
 if digest!='cbd9379907a2267a75c90e08d671928660c9812ad5fd1027952913794a5720cd':raise ValueError("source digest mismatch")
 F={tuple(e):Fraction(c) for e,c in json.loads(raw)['F']}
 if any(F.get(e,0)!=c for e,c in zip(mons(6,4),C)):raise ValueError("hardcoded coefficient readback mismatch")
 sys.set_int_max_str_digits(0);main()
