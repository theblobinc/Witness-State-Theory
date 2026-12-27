
import json, math, random, sys
sys.setrecursionlimit(100000)
def inv(a,m): return pow(a,-1,m)
def step(n):
    x=3*n+1; a=0
    while x%2==0: x//=2; a+=1
    return x,a
def lift_word(W):
    b=W[0]; seed=None
    for n0 in range(3, 2**(b+2)+3, 2):
        x,a=step(n0)
        if a==b and (len(W)==1 or x!=1): seed=(n0,x); break
    if seed is None: return None
    r,m=seed; A=b; k=1
    for b in W[1:]:
        M=2**(A+1); base=(3*m+1)//2; mod=2**b
        rhs=(2**(b-1)-base)%mod; q0=(rhs*inv(pow(3,k+1,mod),mod))%mod
        mq=m+2*(3**k)*q0; x,a=step(mq)
        if a!=b: return ("LIFTFAIL",r)
        if x==1 and k+1<len(W):
            q2=q0+mod; mq2=m+2*(3**k)*q2; x2,a2=step(mq2)
            if a2!=b: return ("LIFTFAIL2",r)
            r=r+q2*M; m=x2; A+=b; k+=1
        else:
            r=r+q0*M; m=x; A+=b; k+=1
    return (r,m,A)
def trace(R,W):
    # prefix trace of R under its own word: first dip below R, first crossing step
    n=R; A=0; first_dip=None; first_cross=None
    for j,b in enumerate(W,1):
        n,a=step(n); A+=b
        if first_dip is None and n<R: first_dip=j
        if first_cross is None and 2**A>3**j: first_cross=j
    return {'first_dip_step':first_dip,'first_cross_step':first_cross,'endpoint':n,'A':A}
def words_for(p,q):
    n2=q-p; n1=2*p-q; base=[2]*n2+[1]*n1
    out={'desc':tuple(sorted(base,reverse=True)),'asc':tuple(sorted(base))}
    alt=[]; a1=n1; a2=n2
    while a1+a2>0:
        if a2>0: alt.append(2); a2-=1
        if a1>0: alt.append(1); a1-=1
    out['alt']=tuple(alt)
    rng=random.Random(640)
    for i in range(3):
        w=base[:]; rng.shuffle(w); out['rand%d'%i]=tuple(w)
    return out
res={}
for (p,q) in [(2,3),(7,11),(12,19),(53,84),(306,485)]:
    rows=[]
    for name,W in words_for(p,q).items():
        lw=lift_word(list(W))
        if lw is None or isinstance(lw[0],str): rows.append({'ord':name,'lift':str(lw)}); continue
        r,m,A=lw; tr=trace(r,list(W))
        rows.append({'ord':name,'R_g':r,'R_digits':len(str(r)),'endpoint':m,'A':A,'modulus_bits':A+1,**tr,'binds_standalone': tr['first_dip_step'] is None})
    res['%d,%d'%(p,q)]=rows
    print('ATOM',p,q,'done', flush=True)
open('/datastore2/xavi-wg/math/wst-collatz-lab'+'/data/atoms640.json','w').write(json.dumps(res))
print('ATOMS640 done')
