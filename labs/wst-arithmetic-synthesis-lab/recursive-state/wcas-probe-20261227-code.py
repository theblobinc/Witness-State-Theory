
import json
from fractions import Fraction
import random
T={4:7,5:8,6:10,7:12,8:13,13:21,14:23,15:24,16:26,17:27,18:29}
rows=[]
for k in sorted(T):
    A=T[k]; c=0
    while (1<<c) <= 3**k: c+=1
    rows.append({"k":k,"A_empirical_min":A,"counting_bound_min_A":c,"excess":A-c})
random.seed(742)
ok=0; tot=0
for _ in range(500):
    P=random.randint(1,10**6); D=P+random.randint(1,10**6); S=random.randint(1,10**9)
    gap=Fraction(D-P,P); Uq=Fraction(S,D-P)
    tot+=1; ok+=(Fraction(S,D)/gap==Fraction(P,D)*Uq)
print(json.dumps({"thresholds":rows,"identity_check":{"trials":tot,"equal":ok}}))
