
import json, glob, os, subprocess
out={}
# tracked receipts
rec_dir=os.path.expanduser("~/.local/state/wst-fleet/receipts")
for pref in ["2c6802301237390b","41edf5284dd239ed"]:
    hits=glob.glob(os.path.join(rec_dir,"*"+pref+"*")) if os.path.isdir(rec_dir) else []
    out[pref]=hits[:3]
# Collatz first-crossing thresholds: for n in [1,N], k*=first t with odd-step count? Use standard: A_k = min over n of max prefix? Lab def: step-k threshold = min A such that... approximate: compute for each n the (P,D) at first crossing R>U; record min A per k*. Bounded exact census N=100000.
from fractions import Fraction
N=100000
best={}
for n0 in range(3,N+1,2):
    n=n0; P=0; D=0; steps=0
    # track sum: R_g = prod form; use logs-free exact: maintain a (#odd steps) and total steps; first crossing when 3^a > 2^(total) * something -- use lab proxy: first t where value exceeds n0 after t steps with a odd steps, record a
    a=0; t=0; m=n0
    while t<200:
        if m%2==1:
            m=3*m+1; a+=1
        else:
            m//=2
        t+=1
        if m>n0 and a>=4:
            k=a
            if k not in best or t<best[k][0]:
                best[k]=(t,n0)
            break
        if m==1: break
out["threshold_proxy"]={str(k):v for k,v in sorted(best.items()) if k<=24}
print(json.dumps(out)[:3000])
