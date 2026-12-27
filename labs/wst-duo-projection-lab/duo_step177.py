"""Step 177 (prod4): rung 1-prime scalar zero-pattern lemma.
Deposits div_zero_iff_of_dvd + entry corollaries into
lean/BareissPivots.lean (requires step 176 segment present), compiles +
axiom-inspects. Engine: per-step Bareiss divisibility invariant +
zero-iff + full zero-pattern agreement vs division-free analogue
(seed 177, local: 8000/8000 systems, 87470/87470 entries). Restores
Lean file on compile failure. Writes results/step177_receipt.json;
appends STATE Rev 172 (run AFTER step 176, Rev 171). The recursion
lift and the divisibility-invariant proof are NOT claimed.
"""
import json, pathlib, random, subprocess
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEANBIN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
def steps(rows_in):
    rows=[list(r) for r in rows_in]; rowsQ=[list(r) for r in rows_in]
    if not rows: return [], True, 0, 0
    piv=[]; r=0; prev=1; alldvd=True; zeq=0; ztot=0
    for c in range(len(rows[0])):
        off=next((i for i,row in enumerate(rows[r:]) if row[c]!=0),None)
        if off is None: continue
        j=r+off; rows[r],rows[j]=rows[j],rows[r]; rowsQ[r],rowsQ[j]=rowsQ[j],rowsQ[r]
        pv=rows[r][c]; prow=list(rows[r]); prowQ=list(rowsQ[r]); pvQ=rowsQ[r][c]
        for k in range(r+1,len(rows)):
            f=rows[k][c]
            nums=[pv*a-f*b for a,b in zip(rows[k],prow)]
            if prev!=0:
                for x in nums:
                    if x%prev!=0: alldvd=False
                    ztot+=1; zeq+=((x//prev==0)==(x==0))
            rows[k]=[x//prev for x in nums]
            rowsQ[k]=[pvQ*a-rowsQ[k][c]*b for a,b in zip(rowsQ[k],prowQ)]
        assert [[v==0 for v in row] for row in rows]==[[v==0 for v in row] for row in rowsQ]
        piv.append(c); prev=pv; r+=1
        if r>=len(rows): break
    return piv, alldvd, zeq, ztot
def main():
    seg=(LAB/"results/step177_segment.lean").read_text()
    lp=LAB/"lean/BareissPivots.lean"; orig=lp.read_text()
    assert "end DuoProj" in orig and "qbareiss" in orig and "div_zero_iff_of_dvd" not in orig
    lp.write_text(orig.replace("end DuoProj", seg+"\nend DuoProj"))
    rc=subprocess.run([LEANBIN,str(lp)],capture_output=True,text=True)
    status="proved" if rc.returncode==0 else "failed_restored"
    ax=""
    if rc.returncode==0:
        names=["div_zero_iff_of_dvd","bareiss_entry_zero_iff","bareiss_entry_ne_of_ne"]
        chk=LAB/"lean/BareissPivotsAxioms.lean"
        chk.write_text(lp.read_text()+"\n"+"\n".join("#print axioms DuoProj."+n for n in names)+"\n")
        ra=subprocess.run([LEANBIN,str(chk)],capture_output=True,text=True); ax=(ra.stdout+ra.stderr).strip()[-400:]; chk.unlink()
    else:
        lp.write_text(orig)
    rng=random.Random(177); tot=8000; okdvd=0; zeq=0; ztot=0; zp=0
    for _ in range(tot):
        nr=rng.randint(0,5); nc=rng.randint(1,6)
        M=[[rng.randint(-3,3) for _ in range(nc)] for _ in range(nr)]
        try:
            piv,dvd,z,t=steps(M); zp+=1
        except AssertionError:
            dvd=False; z=0; t=0
        okdvd+=dvd; zeq+=z; ztot+=t
    du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
    rec={"step":177,"lean_status":status,"lean_rc":rc.returncode,"lean_err":(rc.stderr+rc.stdout).strip()[-400:],"axioms":ax,"systems":tot,"alldvd_systems":okdvd,"zero_pattern_systems":zp,"zero_iff_entries":zeq,"entries_total":ztot,"math_du_mb":int(du)}
    (LAB/"results/step177_receipt.json").write_text(json.dumps(rec,indent=1))
    st=LAB/"STATE.md"; s=st.read_text()
    s+="\n\n## Rev 172 - 2026-12-21 (step 177)\n- Rank-half rung 1-prime scalar lemma: div_zero_iff_of_dvd (prev!=0, prev|x => x/prev=0 iff x=0) + Bareiss entry corollaries in lean/BareissPivots.lean (status %s, see results/step177_receipt.json). Engine (seed 177): per-step divisibility invariant %d/%d systems, zero-iff %d/%d numerator entries, full zero-pattern agreement after every step %d/%d systems. Recursion lift + divisibility-invariant proof NOT claimed - remaining rungs. Classification: formally proved (scalar lemma, if compiled) / computationally verified within stated bounds (invariant suites). Temporal claims remain scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope. Verdict: EXTENDING (serves priority temporal-reconstruction theorem / M(P,X,C)).\n"%(status,okdvd,tot,zeq,ztot,zp,tot)
    st.write_text(s); print(json.dumps(rec))
if __name__=="__main__": main()
