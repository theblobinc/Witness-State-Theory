import math, json, time
from fractions import Fraction as F
t0=time.time()
L=math.log2(3)
cnt=0; viol=[]; minG=None; minR=None
for kp in range(1, 30001):
    Ap = int(kp*L)+1
    Pp=pow(3,kp); Dp=1<<Ap
    if 5*Pp > 3*Dp and 3*Pp < 2*Dp:
        cnt+=1
        G = 2*Dp - 3*Pp
        if G <= kp: viol.append([kp,Ap,G])
        if minG is None or G < minG[2]: minG=[kp,Ap,G]
        r=F(G,kp)
        if minR is None or r < minR[2]: minR=[kp,Ap,r]
out={"KMAX":30000,"zone_prefixes":cnt,"violations_G_le_kp":len(viol),"viol_examples":viol[:5],
 "min_G":minG,"min_G_over_kp":[minR[0],minR[1],str(minR[2]),float(minR[2])],
 "elapsed_s":round(time.time()-t0,1)}
print(json.dumps(out))
open("/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab/staging679/out679.json","w").write(json.dumps(out,indent=1))
