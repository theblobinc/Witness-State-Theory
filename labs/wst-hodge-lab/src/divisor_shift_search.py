"""Deterministic heuristic nearest-lattice search; output is replayed exactly.
No optimality claim. Run with OPENBLAS_NUM_THREADS=1.
"""
from divisor_curve_lattice import curve_rows
from shioda_surface import lattice,G3,hodge
from cone_completion import Z,mul,pairing
import numpy as np
from fractions import Fraction
from math import lcm
import json
import sys
from pathlib import Path
if len(sys.argv)!=2:raise SystemExit("usage: divisor_shift_search.py OUTPUT.json")
rows,desc=curve_rows(("line","aoki","diagonal","weighted"));v=lattice()[0][53]
a=np.array(hodge(2)); ix=(-G3@a[:,:3].T)%6; U=Z[ix]
F=np.einsum('ij,jkl->ikl',np.vstack([v,rows]),U);den=[]
for aa in a:
 d=(1,0)
 for z in aa:d=mul(d,np.array([1,0])-Z[z])
 den.append(216*d[0])
L=lcm(*den);x=F[:,:,0];y=F[:,:,1];g=-((x*(L//np.array(den)))@(x+y).T+(y*(L//np.array(den)))@y.T)
rng=np.random.default_rng(20261227);mat=g[1:,1:];diag=mat.diagonal();n=len(rows);best=None
signed_mat=np.block([[mat,-mat],[-mat,mat]]);dd=np.tile(diag,2)
for trial in range(300):
 c=np.zeros(n,dtype=int);b=g[0,1:].copy();q=g[0,0]
 for i in range(250):
  gains=np.hstack([2*b+diag,-2*b+diag])
  js=np.flatnonzero(gains>0)
  if not len(js):
   # exact pair moves among signed rows
   sg=np.hstack([b,-b]);m=signed_mat
   gg=2*(sg[:,None]+sg[None,:])+dd[:,None]+dd[None,:]+2*m
   j,k=np.unravel_index(np.argmax(gg),gg.shape)
   if gg[j,k]<=0:break
   for z in (j,k):
    s=1 if z<n else -1;z%=n;q+=2*s*b[z]+diag[z];b+=s*mat[z];c[z]+=s
   continue
  j=int(js[np.argmax(gains[js])] if trial==0 or rng.random()<0.65 else rng.choice(js,p=gains[js]/gains[js].sum()))
  s=1 if j<n else -1;j%=n;q+=2*s*b[j]+diag[j];b+=s*mat[j];c[j]+=s
 if best is None or q>best[0]:
  best=(q,c.copy());degree=sum(int(k)*d["degree"] for k,d in zip(c,desc));w=v+c@rows
  assert pairing(w,w,2)==Fraction(int(q),L)
  out={'primitive_square':str(Fraction(int(q),L)),'degree_before_hyperplane':degree,'terms':[dict(d, coefficient=int(k)) for k,d in zip(c,desc) if k],'periods':w.tolist(),'trial':trial,'l1':int(sum(abs(c)))}
  Path(sys.argv[1]).write_text(json.dumps(out,indent=2)+'\n')
  print(trial,out['primitive_square'],degree,out['l1'],flush=True)
