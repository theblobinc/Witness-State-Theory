
import sys, time
sys.setrecursionlimit(1000000)
def v2(n): return (n & -n).bit_length()-1
def engine_word(n0, k):
    w=[]; n=n0
    for _ in range(k):
        a=v2(3*n+1); w.append(a); n=(3*n+1)//(2**a)
    return tuple(w), n
OUT=open("/datastore2/xavi-wg/math/wst-collatz-lab/data/p2word478_progress.txt","w")
def log(*a):
    print(*a, file=OUT, flush=True); print(*a, flush=True)
KMAX=18; TAIL=40; WANT={17,18}
stats={}
def realizer_ratio(k, A, S, word):
    P=3**k; D=2**A; mod=2*D
    inv=pow(P, -1, mod)
    r=((D - S) * inv) % mod
    if r==0: r=mod
    for cc in (r, r+mod):
        if cc>0 and cc%2==1:
            w2,nk=engine_word(cc,k)
            if w2==tuple(word): return cc,nk,(D*nk == P*cc+S)
    return None
t0=time.time()
def dfs(k, A, S, word):
    if k==KMAX: return
    j=k+1; Pj=3**j
    a=1
    while True:
        A2=A+a; D2=2**A2
        if D2<=Pj:
            dfs(j, A2, 3*S + (2**A), word+[a]); a+=1; continue
        if j in WANT:
            st=stats.setdefault(j,[0,0.0,0,0,0.0,-1])
            for off in range(0, TAIL+1):
                aa=a+off; A3=A+aa; S3=3*S + (2**A); D3=2**A3
                rr=realizer_ratio(j, A3, S3, word+[aa])
                if rr is None: st[2]+=1; continue
                n0,nk,ident=rr
                if off==0:
                    st[0]+=1
                    if not ident: st[3]+=1
                    if nk/n0>st[1]: st[1]=nk/n0
                    if st[0]%2000==0: log(f"PROGRESS k={j} words={st[0]} elapsed={time.time()-t0:.0f}s")
                tr=nk/n0
                if tr>st[4]: st[4]=tr; st[5]=off
        break
dfs(0,0,0,[])
for k in sorted(stats):
    c,mr,f,idf,tm,to=stats[k]
    log(f"P2WORD478 k={k} words_at_amin={c} max_ratio_amin={mr:.6f} realizer_failures={f} identity_failures={idf} tail_max_ratio={tm:.6f} tail_argmax_offset={to} TAIL={TAIL}")
log(f"P2WORD478 done rc0 elapsed={time.time()-t0:.0f}s")
