import itertools, json, os
from fractions import Fraction
ST='/datastore2/xavi-wg/math/wst-collatz-lab/staging630'
def PS(w):
    k=len(w); A=sum(w); P=3**k; D=2**A; S=0; Aj=0
    for j in range(k):
        S += 3**(k-1-j)*2**Aj; Aj += w[j]
    return P,D,S
def engine_word(n0, k):
    w=[]; n=n0
    for _ in range(k):
        m=3*n+1; a=0
        while m%2==0: m//=2; a+=1
        w.append(a); n=m
    return w, n
tested=0; excluded=0; admitted=0; viol=0; admit_checked=0
for k in range(1,8):
    for w in itertools.product(range(1,9), repeat=k):
        P,D,S=PS(w)
        if D<=P: continue
        # least genuine realizer via mod 2D inverse (Lean 068 form)
        mod=2*D
        r=((D - (S % D)) % D) * pow(P, -1, mod) % mod
        if r==0: r=mod
        # adjust: candidates r, r+... r in [0,2D); genuine least positive: try r and r+2D... r itself should be the realizer if formula right; verify
        cand=r
        ew,_=engine_word(cand,k)
        if tuple(ew)!=w:
            # search small multiples
            found=None
            for t in range(3):
                c=r+t*mod
                if c>0 and tuple(engine_word(c,k)[0])==w: found=c; break
            if found is None: continue
            cand=found
        R=cand
        tested+=1
        Uq=Fraction(S, D-P)
        if R>Uq:
            excluded+=1
            # complete check: class members n<=Uq (n = R + t*2D) - none since R>Uq and members increase; also any realizer < R none by minimality. Verify no member <= Uq exists:
            n=R
            while n<=Uq:
                ew,en=engine_word(n,k)
                if tuple(ew)==w and en>=n: viol+=1
                n+=2*D
        else:
            admitted+=1
            ew,en=engine_word(R,k)
            if tuple(ew)==w:
                admit_checked+=1
                # R<=Uq implies endpoint >= R (nd-n = ((P-D)R+S)/D >=0 iff R<=Uq) - verify numerically
                if en<R: viol+=1
res={'cut2_words_DgtP_tested':tested,'cut2_excluded_RgtUq':excluded,'cut2_admitted_RleUq':admitted,'cut2_admitted_endpoint_verified':admit_checked,'cut2_violations':viol}
print(json.dumps(res))
open(ST+'/bb630b.json','w').write(json.dumps(res,indent=1))
print('BB630B done')
