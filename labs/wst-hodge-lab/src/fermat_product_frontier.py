"""Conditional Shioda transfer search, separate from explicit-cycle route.
Uses The Heavy Sack Theorem B as an unverified external comparison input.
Exact convolution and inverse difference are verified entrywise.
"""
from pathlib import Path
from collections import deque
import json,hashlib
import numpy as np
from fermat_surface_lattice import basis,digest
from fermat_cone_frontier import labels,delta,descriptor_row,LowRank
from orbit_saturation import Rank

def push(m,v,w):
    if (m**3)*int(np.max(np.abs(v)))*int(np.max(np.abs(w)))>=2**63:raise OverflowError('push')
    v=np.asarray(v,dtype=np.int64).reshape((m,)*3);w=np.asarray(w,dtype=np.int64).reshape((m,)*3)
    a=np.zeros((m,)*5,dtype=np.int64)
    for k in range(m):
        x=np.roll(v,(-k,)*3,axis=(0,1,2))
        y=np.roll(w[:,:,k],(-k,)*2,axis=(0,1))
        a+=x[:,:,:,None,None]*y[None,None,:,:]
    # Solve b(g)-b(g-h)=a(g), sum along the h-orbit zero.
    b=np.zeros_like(a)
    for k in range(m):b+=(m-1-k)*np.roll(a,(k,)*3,axis=(0,1,2))
    if np.any(b%m):raise ValueError('nonintegral product comparison')
    b//=m
    if not np.array_equal(b-np.roll(b,(1,)*3,axis=(0,1,2)),a):raise ValueError('inverse difference')
    if np.any(sum(np.roll(b,(k,)*3,axis=(0,1,2)) for k in range(m))):raise ValueError('glue mean')
    return b.ravel()
def actions(m):
    G=labels(m,True).astype(np.int32);power=np.array([m**i for i in range(4,-1,-1)])
    out=[]
    for j in range(10):
        z=G.copy()
        if j<5:z[:,j]+=1
        else:k=j-5;z[:,[k,k+1]]=z[:,[k+1,k]]
        out.append(((z[:,:5]-z[:,5:])%m)@power)
    return out
def run(cone,limit=10000,focused=False):
    m,p=cone['degree'],cone['prime'];target=cone['census']['hodge_rank']
    v,s=basis(m);g=labels(m);G=labels(m,True)
    power=np.array([m**i for i in range(4,-1,-1)])
    ix=g[:,:5].astype(np.int32)@power
    if s['basis_sha256']!=cone['surface']['basis_sha256']:raise ValueError('basis mismatch')
    R=Rank(p,len(g));A=actions(m)
    for d in cone['selected_descriptors']:
        if not R.add(descriptor_row(m,g,v,d)):raise ValueError('baseline')
    if R.rank!=cone['rank']:raise ValueError('baseline rank')
    # Line factor specialization is exactly cone(v) up to sign.
    d=delta(m);g3=np.array(list(__import__('itertools').product(range(m),repeat=3)))
    line=d[(g3[:,0]-g3[:,1])%m]*d[g3[:,2]]
    for row in v:
        lifted=row[((G[:,:3]+1)%m)@np.array([m*m,m,1])]*d[(G[:,3]-G[:,4])%m]
        if not np.array_equal(push(m,row,line),-lifted):raise ValueError('cone transfer specialization')
    print('cone controls',len(v),flush=True)
    groups=[];tested=0
    # Deterministic sparse-first ordering; exact product from basis rows.
    order=sorted(range(len(v)),key=lambda i:(int(np.max(np.abs(v[i]))),int(np.count_nonzero(v[i])),i))
    if focused:
        if m!=8:raise ValueError('focus is degree-eight specific')
        from fermat_surface_lattice import root_coeff
        from itertools import permutations
        root=root_coeff(m);active=set()
        for t in set(permutations((1,5,6)))|set(permutations((2,3,7))):
            f=v@root[-g3@np.array(t)%m]
            active.update(map(int,np.flatnonzero(np.any(f,axis=1))))
        order=[i for i in order if i in active]
        print('focused active rows',len(order),flush=True)
    for i in order:
        for j in order:
            if tested>=limit or R.rank==target:break
            tested+=1
            z=push(m,v[i],v[j])
            if not R.add(z[ix]):continue
            q=deque([(z,[])]);words=[[]];before=R.rank-1
            while q and R.rank<target:
                w,word=q.popleft()
                for k,a in enumerate(A):
                    r=w[a] # sign irrelevant for linear span
                    if R.add(r[ix]):
                        nw=word+[k];words.append(nw);q.append((r,nw))
                    if R.rank==target:break
            groups.append({'left':i,'right':j,'base_sha256':digest(z),'words':words,'before':before,'after':R.rank})
            print('gain',tested,i,j,before,R.rank,flush=True)
        if tested>=limit or R.rank==target:break
    Q=LowRank(p,len(g));h=hashlib.sha256()
    for d in cone['selected_descriptors']:
        if not Q.add(descriptor_row(m,g,v,d)):raise ValueError('baseline replay')
    for rec in groups:
        z=push(m,v[rec['left']],v[rec['right']])
        for word in rec['words']:
            r=z
            for k in word:r=r[A[k]]
            if not Q.add(r[ix]):raise ValueError('product replay')
            h.update(np.ascontiguousarray(r[ix]%p,dtype=np.uint8).tobytes())
    if Q.rank!=R.rank:raise ValueError('replay rank')
    return {'schema':'wst-hodge-general-product-frontier/v1','degree':m,'prime':p,'baseline_rank':cone['rank'],'rank':R.rank,'target':target,
      'line_factor_controls':len(v),'focused':focused,'active_rows':len(order),'products_tested':tested,'groups':groups,'added_mod_p_sha256':h.hexdigest(),'independent_rank_replay':True,
      'scope':'Arithmetic replay conditional on unverified external general Shioda transfer theorem B; no geometric division assumed.'}
if __name__=='__main__':
    import sys
    r=run(json.loads(Path(sys.argv[1]).read_bytes()),int(sys.argv[3]) if len(sys.argv)>3 else 10000, '--focused' in sys.argv[4:])
    Path(sys.argv[2]).write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n');print(r['rank'],r['products_tested'],flush=True)
