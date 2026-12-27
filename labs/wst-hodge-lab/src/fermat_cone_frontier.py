"""General cone and split-support census, bad-prime streamed rank.
Rows are primitive period functions. Geometric transfer remains a premise."""
from itertools import combinations,product
from pathlib import Path
from collections import Counter
from math import gcd
import json,hashlib
import numpy as np
from fermat_surface_lattice import basis,chars,units,digest
from fermat_degree_scan import matchings,linear_support
from orbit_saturation import Rank
from independent_rank import bits

def census(m):
    H=chars(m,4);L=linear_support(m)
    cone={a for a in H if any(a[i]+a[j]==m for i,j in combinations(range(6),2))}
    splits=[I for I in combinations(range(6),3) if 0 in I];U=units(m)
    split={a for a in H if any(all(m<sum(k*a[i]%m for i in I)<2*m for k in U) for I in splits)}
    rem=Counter(tuple(sorted(a)) for a in H-cone)
    return {'degree':m,'surface_rank':len(chars(m,2)),'hodge_rank':len(H),'linear_rank':len(L),
         'cone_support_rank':len(cone),'product_support_rank':len(split),'unreached':len(H-cone-split),
         'cone_deficit_orbits':[{'multiset':list(a),'size':n} for a,n in sorted(rem.items())],
         'linear_subset_of_cones':L<=cone}

def labels(m,full=False):
    n=m if full else m-1
    g=np.array(list(product(range(n),repeat=5)),dtype=np.int16)
    return np.column_stack([g,np.zeros(len(g),dtype=np.int16)])
def delta(m):
    d=np.zeros(m,dtype=np.int8);d[0]=1;d[1]=-1;return d
def plane_iter(m,g):
    d=delta(m)
    for pairs in matchings(tuple(range(6))):
        diff=[(g[:,i]-g[:,j])%m for i,j in pairs]
        # The final translate of each factor is minus the sum of the others.
        for t in product(range(m-1),repeat=3):
            yield ('plane',tuple(tuple(x) for x in pairs),t),d[(diff[0]+t[0])%m]*d[(diff[1]+t[1])%m]*d[(diff[2]+t[2])%m]
def cone_iter(m,g,v):
    d=delta(m)
    # Coordinate permutation signs do not affect the span. Shift of the
    # base's first three phases by 1 is absorbed in the full surface lattice.
    for pair in combinations(range(6),2):
        i,j=pair; rest=[q for q in range(6) if q not in pair]
        idx=((g[:,rest[:3]]-g[:,rest[3]:rest[3]+1])%m).astype(np.int32)@np.array([m*m,m,1],dtype=np.int32)
        diff=(g[:,i]-g[:,j])%m
        for t in range(m-1):
            w=d[(diff+t)%m]
            for k,row in enumerate(v):
                yield ('cone',pair,t,k),row[idx]*w

class LowRank:
    """Independent replay using least significant pivot rather than high."""
    def __init__(self,p,n):self.p=p;self.mask=(1<<n)-1;self.rows={}
    def add(self,v):
        if self.p==2:
            a=bits(v%2!=0)
            while a:
                j=(a&-a).bit_length()-1
                if j not in self.rows:self.rows[j]=a;return True
                a^=self.rows[j]
        else:
            a,b=bits(v%3==1),bits(v%3==2)
            while a|b:
                c=a|b;j=(c&-c).bit_length()-1
                if b>>j&1:a,b=b,a
                if j not in self.rows:self.rows[j]=(a,b);return True
                u,w=self.rows[j];z=self.mask^(a|b);t=self.mask^(u|w)
                a,b=(a&t)|(z&w)|(b&u),(b&t)|(z&u)|(a&w)
        return False
    @property
    def rank(self):return len(self.rows)

def descriptor_row(m,g,v,rec):
    if rec[0]=='plane':
        _,pairs,t=rec;d=delta(m)
        return np.prod([d[(g[:,i]-g[:,j]+z)%m] for (i,j),z in zip(pairs,t)],axis=0)
    if rec[0]=='cone':
        _,pair,t,k=rec;i,j=pair;rest=[q for q in range(6) if q not in pair]
        idx=((g[:,rest[:3]]-g[:,rest[3]:rest[3]+1])%m).astype(np.int32)@np.array([m*m,m,1],dtype=np.int32)
        return v[k,idx]*delta(m)[(g[:,i]-g[:,j]+t)%m]
    raise ValueError('descriptor')

def run(m,p):
    c=census(m);v,s=basis(m);g=labels(m)
    if m%p or p not in (2,3):raise ValueError('bad prime')
    R=Rank(p,len(g));selected=[];seen=0;progress=[]
    for name,gen,target in [('plane',plane_iter(m,g),c['linear_rank']),('cone',cone_iter(m,g,v),c['cone_support_rank'])]:
        count=0
        for desc,row in gen:
            count+=1
            if R.add(row):selected.append(desc)
            if R.rank==target:break
            if count%2000==0:print(m,p,name,count,R.rank,flush=True)
        progress.append({'family':name,'rank':R.rank,'tested':count,'support_bound':target,'rank_reached_bound':R.rank==target})
        print(m,p,progress[-1],flush=True)
    # Replay exactly selected rows using the opposite-pivot engine.
    Q=LowRank(p,len(g));h=hashlib.sha256()
    for desc in selected:
        row=descriptor_row(m,g,v,desc);h.update(np.ascontiguousarray(row%p,dtype=np.uint8).tobytes())
        if not Q.add(row):raise ValueError('replay dependence')
    if Q.rank!=R.rank:raise ValueError('rank replay')
    return {'schema':'wst-hodge-cone-frontier/v1','degree':m,'prime':p,'affine_columns':len(g),'census':c,'surface':s,
       'stages':progress,'selected_descriptors':selected,'selected_mod_p_sha256':h.hexdigest(),'independent_low_pivot_replay':True,
       'rank':R.rank,'scope':'Exact arithmetic for predicted cone period formula; geometric general-degree cone identification is a separate premise. Mod-p rank upper bounds from rational support.'}
if __name__=='__main__':
    import sys
    m,p=map(int,sys.argv[1:3]);r=run(m,p);Path(sys.argv[3]).write_text(json.dumps(r,sort_keys=True,separators=(',',':'))+'\n')
