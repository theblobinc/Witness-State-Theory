"""Step 176 (prod4): rank-half rung 1-prime Lean segment.
Deposits the division-free analogue (elimBelowQ/qbareiss/qbareissPivots)
into lean/BareissPivots.lean and kernel-checks (decide) its pivot-list
equality with integer Bareiss on the permanent regressions + two
multi-step matrices. Also runs the seed-176 engine suite (integer vs
division-free pivots, 8000 random + 500 stacks, local: 8000/8000,
500/500). Requires results/step176_segment.lean alongside (the segment
file). Restores the Lean file on compile failure. Writes
results/step176_receipt.json; appends STATE Rev 171 (run AFTER step
175, Rev 170). The universal zero-pattern induction is NOT claimed.
"""
import json, pathlib, random, subprocess
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEANBIN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
def pivots(rows_in, divide):
    rows=[list(r) for r in rows_in]
    if not rows: return []
    piv=[]; r=0; prev=1
    for c in range(len(rows[0])):
        off=next((i for i,row in enumerate(rows[r:]) if row[c]!=0),None)
        if off is None: continue
        j=r+off; rows[r],rows[j]=rows[j],rows[r]
        pv=rows[r][c]; prow=list(rows[r])
        for k in range(r+1,len(rows)):
            f=rows[k][c]
            rows[k]=[(pv*a-f*b)//prev if divide else pv*a-f*b for a,b in zip(rows[k],prow)]
        piv.append(c); prev=pv; r+=1
        if r>=len(rows): break
    return piv
def stack(A,P,k):
    n=len(A); rows=[]; M=[[1 if i==j else 0 for j in range(n)] for i in range(n)]
    for _ in range(k):
        for prow in P: rows.append([sum(prow[t]*M[t][j] for t in range(n)) for j in range(n)])
        M=[[sum(A[i][t]*M[t][j] for t in range(n)) for j in range(n)] for i in range(n)]
    return rows
def main():
    seg=(LAB/"results/step176_segment.lean").read_text()
    lp=LAB/"lean/BareissPivots.lean"; orig=lp.read_text()
    assert "end DuoProj" in orig and "qbareiss" not in orig
    lp.write_text(orig.replace("end DuoProj", seg+"\nend DuoProj"))
    rc=subprocess.run([LEANBIN,str(lp)],capture_output=True,text=True)
    status="proved" if rc.returncode==0 else "failed_restored"
    ax=""
    if rc.returncode==0:
        names=["qbareiss_eq_A","qbareiss_eq_B","qbareiss_eq_110","qbareiss_eq_empty","qbareiss_eq_zero_row","qbareiss_eq_single","qbareiss_eq_2345","qbareiss_eq_3x3","qbareiss_counterexampleA","qbareiss_counterexampleB"]
        chk=LAB/"lean/BareissPivotsAxioms.lean"
        chk.write_text(lp.read_text()+"\n"+"\n".join("#print axioms DuoProj."+n for n in names)+"\n")
        ra=subprocess.run([LEANBIN,str(chk)],capture_output=True,text=True); ax=(ra.stdout+ra.stderr).strip()[-400:]; chk.unlink()
    else:
        lp.write_text(orig)
    rng=random.Random(176); tot=8000; ok=0
    for _ in range(tot):
        nr=rng.randint(0,5); nc=rng.randint(1,6)
        M=[[rng.randint(-3,3) for _ in range(nc)] for _ in range(nr)]
        ok+= pivots(M,True)==pivots(M,False)
    rng2=random.Random(1760); ok2=0; tot2=500
    for _ in range(tot2):
        n=rng2.choice([2,3]); m=rng2.randint(1,n)
        A=[[rng2.randint(-2,2) for _ in range(n)] for _ in range(n)]
        P=[[rng2.randint(-2,2) for _ in range(n)] for _ in range(m)]
        O=stack(A,P,rng2.randint(1,4)); ok2+= pivots(O,True)==pivots(O,False)
    du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
    rec={"step":176,"lean_status":status,"lean_rc":rc.returncode,"lean_err":(rc.stderr+rc.stdout).strip()[-400:],"axioms":ax,"random_agree":ok,"random_total":tot,"stack_agree":ok2,"stack_total":tot2,"engine_ok":ok==tot and ok2==tot2,"math_du_mb":int(du)}
    (LAB/"results/step176_receipt.json").write_text(json.dumps(rec,indent=1))
    st=LAB/"STATE.md"; s=st.read_text()
    s+="\n\n## Rev 171 - 2026-12-21 (step 176)\n- Rank-half rung 1-prime Lean segment: division-free analogue qbareiss defined in lean/BareissPivots.lean; decide-checked pivot equality with integer Bareiss on permanent regressions + multi-step [[2,3],[4,5]] and [[2,4,6],[1,1,1],[3,0,2]] (status %s, see results/step176_receipt.json). Engine: integer vs division-free pivots %d/%d random (seed 176), %d/%d stacks. Universal zero-pattern induction NOT claimed - next rung. Classification: formally proved (finite decide instances, if compiled) / computationally verified within stated bounds (suites). Temporal claims remain scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope. Verdict: EXTENDING (serves priority temporal-reconstruction theorem / M(P,X,C)).\n"%(status,ok,tot,ok2,tot2)
    st.write_text(s); print(json.dumps(rec))
if __name__=="__main__": main()
