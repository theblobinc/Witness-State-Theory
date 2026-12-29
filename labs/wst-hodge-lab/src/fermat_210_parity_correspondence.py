"""Integer-only parity barrier and shortened degree210 stable correspondences.
The geometric inputs are explicit: Lefschetz (1,1), Aoki's prime-standard
classes, degree-pullback and iterated Shioda join/cancel. No Lean geometry
or algebraicity proof for the degree70 anchor is produced here.
"""
from collections import Counter, defaultdict
from math import gcd
import argparse, json
from itertools import combinations

M=210
A=(1,79,109,121,151,169)
B=(2,9,129,142,168,180)
ANCHOR70=(1,20,24,42,61,62)
ODD_SUPPORT=frozenset((42,70,84,126,140,168))

def units(m):
    return tuple(u for u in range(1,m) if gcd(u,m)==1)

def balanced(m,w):
    return len(w)%2==0 and all(0<x<m for x in w) and all(sum(u*x%m for x in w)==len(w)*m//2 for u in units(m))

def parity(w,m=M):
    assert M%m==0
    return sum(x*(M//m) in ODD_SUPPORT for x in w)%2

def orbit(m,w):
    return min(tuple(sorted(u*x%m for x in w)) for u in units(m))

def balanced_words(m,k):
    """Enumerate sorted balanced 2k-words (k=2,3) via carry-free profiles.
    Split into sorted halves L and reflected D; profiles and sums agree.
    The boundary max(L)+max(D)<=m guarantees their ordered concatenation.
    Opposite units have complementary residue profiles, so half suffice.
    """
    assert k in (2,3)
    U=tuple(u for u in units(m) if 2*u<m)
    bits=(k*m).bit_length()
    code=[sum((u*x%m)<<(bits*j) for j,u in enumerate(U))
          for x in range(m)]
    for total in range(k,k*m//2+1):
        groups=defaultdict(list)
        for a in range(max(1,total-(k-1)*(m-1)),min(m-1,total//k)+1):
            if k==2:
                t=(a,total-a)
                groups[sum(code[x] for x in t)].append(t)
            else:
                for b in range(max(a,total-a-(m-1)),min(m-1,(total-a)//2)+1):
                    t=(a,b,total-a-b)
                    groups[sum(code[x] for x in t)].append(t)
        for ts in groups.values():
            for L in ts:
                for D in ts:
                    if L[-1]+D[-1]<=m:
                        yield L+tuple(m-x for x in reversed(D))

def standard(d,a,sign=1):
    assert d in (2,3,5,7) and M%d==0
    w=tuple((a+j*(M//d))%M for j in range(d))+((-d*a)%M,)+((M//2,) if d==2 else ())
    if sign<0:w=tuple(M-x for x in w)
    return w

def sf(w):
    w=tuple(w);assert len(w)==4 and balanced(M,w)
    g=gcd(M,*w)
    lower=tuple(x//g for x in w)
    assert balanced(M//g,lower)
    return dict(kind='surface',word=w,conductor=M//g,lower_word=lower)

def std(d,a,sign=1):
    w=standard(d,a,sign);assert balanced(M,w)
    g=gcd(M//d,a)
    assert all(x%g==0 for x in w)
    assert gcd(a//g,(M//d)//g)==1
    return dict(kind='surface_standard' if d in (2,3) else 'prime_standard',
                d=d,a=a,sign=sign,word=w,conductor=M//g)

def cancel(w):
    c=Counter(w);pairs=[]
    for x in range(1,M//2+1):
        y=M-x
        n=c[x]//2 if x==y else min(c[x],c[y])
        for _ in range(n):
            c[x]-=1;c[y]-=1;pairs.append((x,y))
    out=tuple(sorted(c.elements()))
    assert Counter(w)==Counter(out)+Counter(x for p in pairs for x in p)
    return out,pairs

def chain(target,factors):
    todo=list(range(len(factors)));cur=();stages=[];peak=0
    while todo:
        i=min(todo,key=lambda j:(len(cancel(cur+tuple(factors[j]['word']))[0]),j))
        todo.remove(i);full=cur+tuple(factors[i]['word']);out,pairs=cancel(full)
        assert balanced(M,full) and balanced(M,out)
        peak=max(peak,len(full))
        stages.append(dict(factor=i,input=full,output=out,pairs=pairs));cur=out
    assert cur==target
    return dict(target=target,factors=factors,stages=stages,
        joined_length=sum(len(x['word']) for x in factors),peak_join_length=peak,
        cancelled_pairs=sum(len(x['pairs']) for x in stages))

def direct(m,w):
    if any(w[i]+w[j]==m for i,j in combinations(range(6),2)):
        return True
    for I in combinations(range(6),3):
        if 0 not in I:continue
        b=tuple(w[i] for i in I)
        if sum(b)%m==0:return True
        r=(-sum(b))%m
        if balanced(m,b+(r,)):return True
    return False

def classify_parity(m):
    odd=[w for w in balanced_words(m,3) if parity(w,m)]
    orbits=Counter(orbit(m,w) for w in odd)
    for w in odd:
        assert balanced(m,w) and not direct(m,w)
    return dict(degree=m,odd_words=len(odd),odd_orbits=[dict(word=w,multisets=n) for w,n in sorted(orbits.items())])

def run():
    assert gcd(M,*A)==gcd(M,*B)==1
    assert orbit(M,A)==A and orbit(M,B)==B
    assert A!=B
    assert all({u*x%M for x in ODD_SUPPORT}==ODD_SUPPORT for u in units(M))
    assert all(M-x in ODD_SUPPORT for x in ODD_SUPPORT)
    surfaces=list(balanced_words(M,2))
    # Every yielded word verified directly.  Uniqueness plus the complete
    # split construction establishes the exhaustive finite obstruction.
    assert len(surfaces)==len(set(surfaces))==6125
    assert all(balanced(M,w) and parity(w)==0 for w in surfaces)
    counts={}
    for d in (2,3,5,7):
        words=[standard(d,a) for a in range(1,M)]
        words=[w for w in words if balanced(M,w)]
        assert all(parity(w)==0 for w in words)
        counts[d]=len(words)
    C=[classify_parity(m) for m in range(3,M+1) if M%m==0]
    for c in C:
        m=c['degree']
        expected=[ANCHOR70] if m==70 else [B,tuple(3*x for x in ANCHOR70)] if m==210 else []
        assert [v['word'] for v in c['odd_orbits']]==expected
    chA=chain(A,[std(3,1),std(3,11),std(3,19,-1),std(7,6),std(7,11,-1),
                 sf((3,54,159,204)),sf((33,69,144,174)),sf((42,84,133,161)),sf((24,114,129,153))])
    anchor=tuple(M-3*x for x in ANCHOR70)
    assert parity(anchor)==1 and balanced(M,anchor)
    chB=chain(B,[std(3,2),std(5,3),std(7,6),
                 sf((15,60,165,180)),sf(tuple(M-x for x in (27,66,156,171))),
                 sf((9,114,123,174)),
                 dict(kind='complement_of_power_pullback',word=anchor,anchor_degree=70,anchor=ANCHOR70)])
    assert all(parity(x['word'])==0 for x in chA['factors'])
    assert sum(parity(x['word']) for x in chB['factors'])==1
    reverse=chain(tuple(sorted(anchor)),[
        dict(kind='degree210_target_assumed_algebraic',word=B)]+[
        dict(kind='dual_of_verified_input',word=tuple(M-x for x in f['word']))
        for f in chB['factors'] if f['kind']!='complement_of_power_pullback'])
    return dict(schema='wst-hodge-degree210-parity-correspondence/v1',
       support=sorted(ODD_SUPPORT),surface_words=len(surfaces),standard_parameter_counts=counts,
       target_parities=[dict(target=A,parity=parity(A)),dict(target=B,parity=parity(B))],
       divisor_level_census=C,chains=[chA,chB],reverse_anchor_chain=reverse,
       scope='Exact integer proof and literal chains. Geometry invokes Lefschetz (1,1), Aoki prime-standard classes, power pullback and iterated Shioda join/cancel; degree70 anchor remains an input.')
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--json-out')
    a=p.parse_args();out=json.dumps(run(),sort_keys=True,separators=(',',':'))+'\n'
    if a.json_out:
        open(a.json_out,'w').write(out)
    else:print(out,end='')
