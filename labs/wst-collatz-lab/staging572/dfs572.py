
import sys, time
sys.setrecursionlimit(1000000)
from multiprocessing import Pool
from collections import Counter
DMAX=26; AMAX=5; SPLIT=12
pow3=[3**i for i in range(DMAX+1)]; pow2=[2**i for i in range(220)]
def lift(word):
    r=1; m=1; M=2; k=0
    for b in word:
        mod=2**b
        inv=pow(pow(3, k+1, mod), -1, mod) if mod>1 else 0
        q0=((2**(b-1) - (3*m+1)//2) * inv) % mod
        if q0==0 and m==1: q0=mod
        r=r+q0*M; m=(3*(m+2*(3**k)*q0)+1)//mod; M*=mod; k+=1
    return r,m
def simulate(n0, steps):
    n=n0; word=[]
    for _ in range(steps):
        x=3*n+1; a=(x & -x).bit_length()-1; x>>=a; word.append(a); n=x
    return word,n
def prefixes():
    out=[]; stack=[((),0,0)]
    while stack:
        w,A,S=stack.pop()
        if len(w)==SPLIT: out.append((w,A,S)); continue
        for a in range(1,AMAX+1):
            A2=A+a
            if pow2[A2]<=pow3[len(w)+1]:
                stack.append((w+(a,),A2,3*S+pow2[A]))
    return out
def work(arg):
    shard,plist=arg
    nodes=0; byd=Counter(); divhits=0; drop2=[]; fail_id=0; fail_sim=0
    for (w0,A0,S0) in plist:
        stack=[(list(w0),A0,S0)]
        while stack:
            word,A,S=stack.pop(); nodes+=1; j=len(word)
            if j>=1 and pow2[A]>pow3[j]:
                if j>=19:
                    byd[j]+=1
                    if j<26: continue
                    D=pow2[A]; P=pow3[j]
                    if (S+2*P)%(D-P)==0:
                        divhits+=1
                        R,nd=lift(word)
                        if R*(D-P)-S != (R-nd)*D: fail_id+=1
                        w2,nd2=simulate(R,j)
                        if w2!=word or nd2!=nd: fail_sim+=1
                        if R-nd==2: drop2.append((R,j,A,nd,tuple(word)))
                continue
            if j>=DMAX: continue
            for a in range(AMAX,0,-1):
                stack.append((word+[a], A+a, 3*S+pow2[A]))
    return shard,nodes,dict(byd),divhits,drop2,fail_id,fail_sim
if __name__=="__main__":
    t0=time.time()
    pf=prefixes()
    print("SPLIT prefixes at len", SPLIT, ":", len(pf), flush=True)
    NW=12; shards=[[] for _ in range(NW)]
    for i,p in enumerate(pf): shards[i%NW].append(p)
    with Pool(NW) as pool:
        res=pool.map(work, list(enumerate(shards)))
    nodes=sum(r[1] for r in res); byd=Counter()
    for r in res: byd.update(r[2])
    divhits=sum(r[3] for r in res); drop2=[x for r in res for x in r[4]]
    fid=sum(r[5] for r in res); fsim=sum(r[6] for r in res)
    print("DFS572 nodes (subtree, excl above-split):", nodes, "elapsed_s:", round(time.time()-t0,1))
    print("DFS572 dip words d19-24:", sorted(byd.items()), "total:", sum(byd.values()))
    print("DFS572 divisibility hits:", divhits)
    print("DFS572 drop2 words:", len(drop2))
    for t in sorted(drop2): print("DFS572 drop2 case:", t)
    print("DFS572 failures identity", fid, "simulation", fsim)
    print("DFS572 done rc0")
