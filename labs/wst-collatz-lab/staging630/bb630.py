import os, json
from fractions import Fraction
LAB='/datastore2/xavi-wg/math/wst-collatz-lab'
ST=LAB+'/staging630'; os.makedirs(ST, exist_ok=True)
def traj(n):
    w=[]; ns=[n]
    while n>1 and len(w)<60:
        m=3*n+1; a=(m & -m).bit_length()-1 if False else None
        a=0; mm=m
        while mm%2==0: mm//=2; a+=1
        w.append(a); n=mm; ns.append(n)
    return w, ns
def PS(w):
    k=len(w); A=sum(w); P=3**k; D=2**A
    S=0; Aj=0
    for j in range(k):
        S += 3**(k-1-j) * 2**Aj
        Aj += w[j]
    return P,D,S
def least_realizer(w):
    # least positive n0 whose trajectory begins with word w; search in residue class mod 2^(A+1) by brute up to 2^(A+1)
    A=sum(w); M=2**(A+1)
    for n0 in range(1, M+1, 2):
        n=n0; ok=True
        for a in w:
            m=3*n+1; aa=0
            while m%2==0: m//=2; aa+=1
            if aa!=a: ok=False; break
            n=m
        if ok: return n0
    return None
cut2_tested=0; cut2_viol=0; cut3_tested=0; cut3_viol=0; cut3_both=0
sub_offsets=[]; sub_count=0
seen=set()
for n0 in range(3, 20002, 2):
    w, ns = traj(n0)
    # prefixes up to and including first descent step
    pref=[]
    for j,a in enumerate(w):
        pref.append(a)
        key=tuple(pref)
        if key in seen: 
            if ns[j+1] < n0: break
            continue
        seen.add(key)
        P,D,S = PS(pref)
        if sum(pref)>20: continue
        R = least_realizer(pref)
        if R is None: continue
        nd = (P*R+S)//D
        drop = R - nd
        # cut3 equivalence (only when D>P so D-P>0)
        if D>P:
            lhs = (S+2*P) % (D-P) == 0
            rhs = (drop-2) % (D-P) == 0
            cut3_tested += 1
            if lhs!=rhs: cut3_viol += 1
            if lhs and rhs: cut3_both += 1
        # subthreshold (pre-crossing: D<=P) family021 offset: distance from R to next genuine realizer is 2^(A+1) period; offset of n0 above R within its class
        if D<=P:
            sub_count += 1
            sub_offsets.append((n0-R) % (2**(sum(pref)+1)))
        if ns[j+1] < n0: break
    # cut2: non-descending prefixes of this trajectory
    for j in range(len(w)):
        if all(ns[t]>=n0 for t in range(1,j+2)):
            pref=w[:j+1]
            P,D,S=PS(pref)
            if D>P:
                cut2_tested+=1
                if not (n0*(D-P) <= S): cut2_viol+=1
        else:
            break
res={'cut2_tested':cut2_tested,'cut2_violations':cut2_viol,
 'cut3_tested':cut3_tested,'cut3_violations':cut3_viol,'cut3_both_true':cut3_both,
 'distinct_prefixes':len(seen),'subthreshold_prefixes':sub_count,
 'sub_offset_max':max(sub_offsets) if sub_offsets else None}
print(json.dumps(res))
open(ST+'/bb630.json','w').write(json.dumps(res,indent=1))
print('BB630 done')
