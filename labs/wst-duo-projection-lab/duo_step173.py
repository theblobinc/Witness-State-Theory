"""Step 173 (prod4): rank-half rung 1' computational side.
Q-analogue Bareiss (no division, update piv*a - f*b over Q) has the
SAME pivot list as integer Bareiss (with //prev) -- pivots are a
zero-pattern property, so the Lean rank half can route through the
Q-analogue and avoid Sylvester divisibility. Local step-173 check
(seed 173): 5000/5000 exact agreement. Writes
results/step173_receipt.json; appends STATE Rev 168 entry (run AFTER
step 172, Rev 167).
"""
import json, pathlib, random
from fractions import Fraction
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
def bareiss_int(rows_in):
    rows=[list(r) for r in rows_in]
    if not rows: return []
    pivots,r,prev=[],0,1
    for c in range(len(rows[0])):
        off=next((i for i,row in enumerate(rows[r:]) if (row[c] if c<len(row) else 0)!=0),None)
        if off is None: continue
        j=r+off; rows[r],rows[j]=rows[j],rows[r]
        piv=rows[r][c]; prow=rows[r]
        for k in range(r+1,len(rows)):
            f=rows[k][c] if c<len(rows[k]) else 0
            rows[k]=[(piv*a-f*b)//prev for a,b in zip(rows[k],prow)]
        pivots.append(c); prev=piv; r+=1
        if r>=len(rows): break
    return pivots
def bareiss_q(rows_in):
    rows=[[Fraction(x) for x in r] for r in rows_in]
    if not rows: return []
    pivots,r=[],0
    for c in range(len(rows[0])):
        off=next((i for i,row in enumerate(rows[r:]) if row[c]!=0),None)
        if off is None: continue
        j=r+off; rows[r],rows[j]=rows[j],rows[r]
        piv=rows[r][c]; prow=list(rows[r])
        for k in range(r+1,len(rows)):
            f=rows[k][c]
            rows[k]=[piv*a-f*b for a,b in zip(rows[k],prow)]
        pivots.append(c); r+=1
        if r>=len(rows): break
    return pivots
def main():
    rng=random.Random(173); ok=0; tot=5000
    for _ in range(tot):
        nr=rng.randint(0,5); nc=rng.randint(1,6)
        M=[[rng.randint(-3,3) for _ in range(nc)] for _ in range(nr)]
        if bareiss_int(M)==bareiss_q(M): ok+=1
    rec={"step":173,"seed":173,"random_total":tot,"q_analogue_agree":ok,"engine_ok":ok==tot}
    (LAB/"results/step173_receipt.json").write_text(json.dumps(rec,indent=1))
    st=(LAB/"STATE.md").read_text()
    st+="\n\n## Rev 168 - 2026-12-21 (step 173)\n- Rank-half rung 1-prime computational side: Q-analogue (division-free) Bareiss pivots == integer Bareiss pivots %d/%d (seed 173). Pivots are a zero-pattern property; Lean route avoids Sylvester divisibility. Classification: computationally verified within stated bounds. Temporal claims remain scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope. Verdict: EXTENDING (serves priority temporal-reconstruction theorem / M(P,X,C); computational rung evidence, no formal discharge yet).\n"%(ok,tot)
    (LAB/"STATE.md").write_text(st)
    print(json.dumps(rec))
if __name__=="__main__": main()
