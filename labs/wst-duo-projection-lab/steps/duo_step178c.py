"""Step 178 (prod4): rung 1-prime recursion lift at row/pass level.
Deposits zeroPattern + zipWith/mapIdxI lift lemmas + elimBelow
corollary into lean/BareissPivots.lean (requires step 177 segment
present), compiles + axiom-inspects. Engine: pass-level zero-pattern
agreement between Bareiss (exact division) and the division-free
analogue USING EACH RECURSION'S OWN PIVOT (seed 178, local: 8000/8000
systems, 15520 passes, 54141 rows; using the other recursion's pivot
in the Q pass BREAKS the pattern - counterexample in step178 notes).
Restores Lean file on compile failure. Writes
results/step178c_receipt.json; appends STATE Rev 173 (run AFTER step
177, Rev 172). The fuel-recursion lift and the divisibility
invariant proof are NOT claimed.
"""
import json, pathlib, random, subprocess
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEANBIN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
def elim(rows,c,r,piv,prev,prow,divide):
    out=[]
    for j,row in enumerate(rows):
        if j>r:
            f=row[c] if c < len(row) else 0
            if divide: out.append([(piv*a-f*b)//prev for a,b in zip(row,prow)])
            else: out.append([piv*a-f*b for a,b in zip(row,prow)])
        else: out.append(list(row))
    return out
def zp(rows): return [[v==0 for v in row] for row in rows]
def run(M):
    rows=[list(r) for r in M]; rowsQ=[list(r) for r in M]
    if not rows: return 0,0
    r=0; prev=1; passes=0; rc=0
    for c in range(len(rows[0])):
        off=next((i for i,row in enumerate(rows[r:]) if c < len(row) and row[c]!=0),None)
        if off is None: continue
        j=r+off; rows[r],rows[j]=rows[j],rows[r]; rowsQ[r],rowsQ[j]=rowsQ[j],rowsQ[r]
        piv=rows[r][c]; prow=list(rows[r]); prowQ=list(rowsQ[r])
        ni=elim(rows,c,r,piv,prev,prow,True); nq=elim(rowsQ,c,r,rowsQ[r][c],1,prowQ,False)
        assert zp(ni)==zp(nq)
        passes+=1; rc+=len(rows); rows,rowsQ=ni,nq; prev=piv; r+=1
        if r>=len(rows): break
    return passes,rc
def main():
    seg=(LAB/"results/step178c_segment.lean").read_text()
    lp=LAB/"lean/BareissPivots.lean"; orig=lp.read_text()
    assert "end DuoProj" in orig and "div_zero_iff_of_dvd" in orig and "zeroPattern" not in orig
    lp.write_text(orig.replace("end DuoProj", seg+"\nend DuoProj"))
    rc=subprocess.run([LEANBIN,str(lp)],capture_output=True,text=True)
    status="proved" if rc.returncode==0 else "failed_restored"
    ax=""
    if rc.returncode==0:
        names=["zipWith_zeroPattern_eq","mapIdxI_zeroPattern_eq","elimBelow_zeroPattern_eq"]
        chk=LAB/"lean/BareissPivotsAxioms.lean"
        chk.write_text(lp.read_text()+"\n"+"\n".join("#print axioms DuoProj."+n for n in names)+"\n")
        ra=subprocess.run([LEANBIN,str(chk)],capture_output=True,text=True); ax=(ra.stdout+ra.stderr).strip()[-400:]; chk.unlink()
    else:
        lp.write_text(orig)
    rng=random.Random(178); tot=8000; ok=0; passes=0; rows_checked=0
    for _ in range(tot):
        nr=rng.randint(0,5); nc=rng.randint(1,6)
        M=[[rng.randint(-3,3) for _ in range(nc)] for _ in range(nr)]
        try:
            p,n=run(M); ok+=1; passes+=p; rows_checked+=n
        except AssertionError:
            pass
    du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
    rec={"step":"178c","lean_status":status,"lean_rc":rc.returncode,"lean_err":(rc.stderr+rc.stdout).strip()[-400:],"axioms":ax,"systems":tot,"pass_agree_systems":ok,"elim_passes":passes,"rows_checked":rows_checked,"math_du_mb":int(du)}
    (LAB/"results/step178c_receipt.json").write_text(json.dumps(rec,indent=1))
    st=LAB/"STATE.md"; s=st.read_text()
    s+="\n\n## Rev 173 - 2026-12-21 (step 178)\n- Rank-half rung 1-prime recursion lift (row/pass level; 178c fix: zipWith_cons missing in core 4.35.0 and the equation-lemma simp left goals unsolved - the cons case now closes by a definitional show + rw [hab, ih]): zeroPattern, zipWith_zeroPattern_eq, mapIdxI_zeroPattern_eq, elimBelow_zeroPattern_eq in lean/BareissPivots.lean (status %s, see results/step178c_receipt.json). Engine (seed 178): pass-level zero-pattern agreement %d/%d systems, %d elimination passes, %d rows - with EACH recursion using its OWN pivot (cross-pivot use breaks the pattern: counterexample recorded step 178). Fuel-recursion lift + divisibility-invariant proof NOT claimed - remaining rung 1-prime items. Classification: formally proved (lift lemmas, if compiled) / computationally verified within stated bounds (pass suites). Temporal claims remain scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope. Verdict: EXTENDING (serves priority temporal-reconstruction theorem / M(P,X,C)).\n"%(status,ok,tot,passes,rows_checked)
    st.write_text(s); print(json.dumps(rec))
if __name__=="__main__": main()
