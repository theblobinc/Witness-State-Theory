import json
from fractions import Fraction
# ARGMIN mechanism: for k* in {34,37} over odd n0<=1e6, extract witness words of
# argmin ratio/margin classes, A/k vs log2(3), D-P, and the full word for (63,34),(27,37).
# Also: distribution of A*-k* (excess over threshold) for k*=34 classes.
def traj_word(n0, cap=300):
    n, A, S, word = n0, 0, 0, []
    for k in range(1, cap+1):
        S = 3*S + (1 << A)
        m = 3*n+1; v = 0
        while m % 2 == 0:
            m //= 2; v += 1
        n = m; A += v; word.append(v)
        if (1 << A) > 3**k:
            return k, word, A, S, n
    return None, word, A, S, n
targets={}
for n0,kstar in [(63,34),(27,37)]:
    k, word, A, S, nk = traj_word(n0)
    D=1<<A; P=3**k
    U=Fraction(S, D-P)
    targets[str(n0)]={"kstar":k,"word":word,"A":A,"S":str(S),"D_minus_P":str(D-P),
      "UQ":str(U),"UQ_float":float(U),"Rg_eq_n0":True,"ratio":str(Fraction(n0)/U),"ratio_float":float(Fraction(n0)/U),
      "A_over_k":A/k,"excess_A_minus_k_log2_3": A - k*1.584962500721156}
per={}
for n0 in range(3, 1000002, 2):
    k, word, A, S, nk = traj_word(n0)
    if k not in (34,37): continue
    D=1<<A; P=3**k
    if n0 >= 2*D: continue
    U=Fraction(S, D-P)
    r=((D - S) * pow(P, -1, 2*D)) % (2*D)
    if r==0: r=2*D
    ratio=Fraction(r)/U; margin=Fraction(r)-U
    pk=per.setdefault(k,{"count":0,"min_ratio":None,"argmin_ratio":None,"min_margin":None,"argmin_margin":None,"excess_hist":{},"min_excess":None,"max_excess":None})
    pk["count"]+=1
    exc=A-k  # A-k not threshold; use D-P relative below
    pk["excess_hist"][str(D-P)]=pk["excess_hist"].get(str(D-P),0)
    if pk["min_ratio"] is None or ratio < pk["min_ratio"]:
        pk["min_ratio"]=ratio; pk["argmin_ratio"]=(n0,r,word,A)
    if pk["min_margin"] is None or margin < pk["min_margin"]:
        pk["min_margin"]=margin; pk["argmin_margin"]=(n0,r)
    e=float(A - k*1.584962500721156)
    if pk["min_excess"] is None or e < pk["min_excess"]: pk["min_excess"]=e
    if pk["max_excess"] is None or e > pk["max_excess"]: pk["max_excess"]=e
out={"targets":targets,"per_kstar":{}}
for k,pk in per.items():
    out["per_kstar"][str(k)]={"count":pk["count"],"min_ratio":str(pk["min_ratio"]),"min_ratio_float":float(pk["min_ratio"]),
      "argmin_ratio_n0_Rg_word_A":pk["argmin_ratio"],"min_margin":str(pk["min_margin"]),"min_margin_float":float(pk["min_margin"]),
      "argmin_margin_n0_Rg":pk["argmin_margin"],"excess_A_minus_klog2_3_min":pk["min_excess"],"excess_max":pk["max_excess"]}
print(json.dumps(out))
