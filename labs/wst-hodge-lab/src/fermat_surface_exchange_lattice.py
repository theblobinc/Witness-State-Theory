"""Exact integral surface-stabilization test for Fermat six-words.

A surface lattice relation is only a sufficient geometric criterion:
join all Hodge four-word factors, permute, and contract their algebraic
duals. No division of the target word or numerical fitting is permitted.
"""
from collections import Counter, defaultdict
from math import gcd
from pathlib import Path
import argparse,json
from fermat_rational_descent import units, balanced
from fermat_stable_rescue import base,orbit
from fermat_packed_profile_census import packed_words

def surfaces(m):
    U=[u for u in units(m) if 2*u<m]
    b=(2*m).bit_length()
    c=[sum((u*x%m)<<(b*j) for j,u in enumerate(U)) for x in range(m)]
    for t in range(2,m+1):
        groups=defaultdict(list)
        for x in range(max(1,t-m+1),t//2+1):
            y=t-x
            groups[c[x]+c[y]].append((x,y))
        for pairs in groups.values():
            for a,b in pairs:
                for x,y in pairs:
                    if b+y<=m:
                        yield (a,b,m-y,m-x)

def signed(w,m):
    v=[0]*((m-1)//2)
    for r in w:
        if 2*r<m:v[r-1]+=1
        elif 2*r>m:v[m-r-1]-=1
    return v

def addmul(a,b,k):
    for i,x in b.items():
        if x:
            a[i]+=k*x
            if not a[i]:del a[i]

class Lattice:
    def __init__(self,m):
        self.m=m;self.rows={};self.words=[]
        for q in surfaces(m):
            v=signed(q,m)
            if not any(v):continue
            i=len(self.words);self.words.append(q)
            self.insert(v,Counter({i:1}))
    def insert(self,v,c):
        for p in range(len(v)):
            while v[p]:
                if v[p]<0:
                    v=[-x for x in v];c=Counter({i:-x for i,x in c.items()})
                if p not in self.rows:
                    self.rows[p]=(v,c);return
                b,d=self.rows[p]
                f=v[p]//b[p]
                if f:
                    v=[x-f*y for x,y in zip(v,b)];addmul(c,d,-f)
                if v[p]:
                    self.rows[p]=(v,c);v,c=b,d
        assert not any(v)
    def reduce(self,v,track=False):
        v=list(v);c=Counter()
        for p,(b,d) in sorted(self.rows.items()):
            f=v[p]//b[p]
            if f:
                v=[x-f*y for x,y in zip(v,b)]
                if track:addmul(c,d,f)
        return tuple(v),c
    def cls(self,w):return self.reduce(signed(w,self.m))[0]
    def certificate(self,a,s,conditional=False):
        m=self.m;U=units(m)
        d=[x-y for x,y in zip(signed(a,m),signed(s,m))]
        remainder,c=self.reduce(d,True)
        if any(remainder):return None
        pair=lambda r:(r,m-r)
        ref=pair(1)*2
        # a-s=sum c_i(q_i-ref)+sum d_r(pair(r)-pair(1)).
        w=Counter(a);w.subtract(s)
        left=Counter();right=Counter()
        for i,n in c.items():
            q=self.words[i]
            for r in q:w[r]-=n
            for r in ref:w[r]+=n
            if n>0:right[q]+=n;left[tuple(sorted(ref))]+=n
            elif n<0:left[q]+=-n;right[tuple(sorted(ref))]+=-n
        assert all(w[r]==w[m-r] for r in range(1,m))
        for r in range(2,m//2+1):
            n=w[r]
            if 2*r==m:
                assert n%2==0;n//=2
            q=tuple(sorted(pair(r)+pair(1)))
            if n>0:right[q]+=n;left[tuple(sorted(ref))]+=n
            elif n<0:left[q]+=-n;right[tuple(sorted(ref))]+=-n
        for q in set(left)&set(right):
            n=min(left[q],right[q]);left[q]-=n;right[q]-=n
        left=+left;right=+right
        A=Counter(a);B=Counter(s)
        for C,side in [(A,left),(B,right)]:
            for q,n in side.items():
                assert balanced(q,m,U) and n>0
                for r in q:C[r]+=n
        assert A==B
        assert sum(left.values())==sum(right.values())
        assert balanced(a,m,U) and balanced(s,m,U)
        assert conditional or base(s,m,U)[0]!='unresolved'
        return {'terminal':s,'conditional_on_terminal_algebraicity':base(s,m,U)[0]=='unresolved','terminal_witness':base(s,m,U),
                'left_surfaces':[[q,n] for q,n in sorted(left.items())],
                'right_surfaces':[[q,n] for q,n in sorted(right.items())],
                'surface_factors':sum(left.values())}

def scan(m,words,all_terminals=True):
    L=Lattice(m);U=units(m)
    terminal=(1,1,1,m-1,m-1,m-1)
    needed={L.cls(a) for a in words}
    found={L.cls(terminal):terminal}
    if all_terminals and not needed<=found.keys():
        for s in packed_words(m):
            k=L.cls(s)
            if k in needed and k not in found and base(s,m,U)[0]!='unresolved':
                found[k]=s
                if needed<=found.keys():break
    rows=[]
    seeds={}
    for a in words:
        k=L.cls(a)
        seed=seeds.setdefault(k,a)
        rows.append({'word':a,'class':k,'certificate':L.certificate(a,found[k]) if k in found else None,
                     'conditional_exchange':L.certificate(a,seed,True) if a!=seed and k not in found else None})
    return {'level':m,'phi':len(U),'signed_rank':len(L.rows),'nonzero_surface_generators':len(L.words),
            'pivots':[[p+1,b[p]] for p,(b,_) in sorted(L.rows.items())],
            'all_direct_terminals_searched':all_terminals,'rows':rows}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--frontier',type=Path,required=True)
    p.add_argument('--json-out',type=Path,required=True)
    p.add_argument('--max-level',type=int,default=200)
    p.add_argument('--paired-only',action='store_true')
    a=p.parse_args()
    by=defaultdict(list)
    for r in json.loads(a.frontier.read_text()):
        m=r['degree']
        for k in range(1,a.max_level//m+1):
            by[m*k].append(tuple(k*x for x in r['representative']))
    receipt=[]
    for m,words in sorted(by.items()):
        r=scan(m,sorted(set(words)),not a.paired_only);receipt.append(r)
        print('m=',m,'rank=',r['signed_rank'],'surfaces=',r['nonzero_surface_generators'],
              'certified=',sum(x['certificate'] is not None for x in r['rows']),'/',len(r['rows']),flush=True)
        a.json_out.write_text(json.dumps(receipt,separators=(',',':'),sort_keys=True)+'\n')

if __name__=='__main__':main()
