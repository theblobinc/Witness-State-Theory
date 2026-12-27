"""Step 180 (prod4): rung 1-prime RowScaled PRESERVATION under one
paired elimBelowI/elimBelowQ pass. Deposits zipWith_update_scaled /
elimBelow_rowScaled / elimBelowI_Q_rowScaled into
lean/BareissPivots.lean (requires step 179 segment present),
compiles + axiom-inspects; restores on failure. Engine: after every
paired pass, updated rows have ratio exactly s*sp*prev and untouched
rows keep s (seed 180, local: 8000/8000 systems, 50029 row checks,
18829 updated-row checks). Writes results/step180c_receipt.json;
appends STATE Rev 175 (run AFTER step 179, Rev 174). NOT claimed:
the divisibility invariant itself, and the fuel induction to
bareissPivots = qbareissPivots.
"""
import json, pathlib, random, subprocess
from fractions import Fraction
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEANBIN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
def elim(rows,c,r,piv,prev,prow,divide):
    out=[]
    for j,row in enumerate(rows):
        if j>r:
            f=row[c] if c < len(row) else 0
            out.append([(piv*a-f*b)//prev if divide else piv*a-f*b for a,b in zip(row,prow)])
        else: out.append(list(row))
    return out
def ratios(rows,rowsQ):
    rs=[]
    for rb,rq in zip(rows,rowsQ):
        s={Fraction(q,b) for b,q in zip(rb,rq) if b!=0}
        assert all(q==0 for b,q in zip(rb,rq) if b==0) and len(s)<=1
        rs.append(next(iter(s)) if s else None)
    return rs
def run(M):
    rows=[list(r) for r in M]; rowsQ=[list(r) for r in M]
    if not rows: return 0,0
    r=0; prev=1; checks=0; upd=0
    for c in range(len(rows[0])):
        off=next((i for i,row in enumerate(rows[r:]) if c < len(row) and row[c]!=0),None)
        if off is None: continue
        j=r+off; rows[r],rows[j]=rows[j],rows[r]; rowsQ[r],rowsQ[j]=rowsQ[j],rowsQ[r]
        before=ratios(rows,rowsQ); sp=before[r]
        assert sp is not None and sp.denominator==1 and sp!=0
        pivI=rows[r][c]; pivQ=rowsQ[r][c]
        assert pivQ==sp*pivI
        prow=list(rows[r]); prowQ=list(rowsQ[r])
        rows2=elim(rows,c,r,pivI,prev,prow,True); rowsQ2=elim(rowsQ,c,r,pivQ,1,prowQ,False)
        after=ratios(rows2,rowsQ2)
        for idx,(sb,sa) in enumerate(zip(before,after)):
            if sa is None: continue
            if idx>r:
                if sb is not None:
                    assert sa==sb*sp*prev; upd+=1
            else:
                if sb is not None: assert sa==sb
            checks+=1
        rows,rowsQ=rows2,rowsQ2; prev=pivI; r+=1
        if r>=len(rows): break
    return checks,upd
def main():
    seg=(LAB/"results/step180c_segment.lean").read_text()
    lp=LAB/"lean/BareissPivots.lean"; orig=lp.read_text()
    assert "end DuoProj" in orig and "RowScaled" in orig and "elimBelow_rowScaled" not in orig
    lp.write_text(orig.replace("end DuoProj", seg+"\nend DuoProj"))
    rc=subprocess.run([LEANBIN,str(lp)],capture_output=True,text=True)
    status="proved" if rc.returncode==0 else "failed_restored"
    ax=""
    if rc.returncode==0:
        names=["zipWith_update_scaled","elimBelow_rowScaled","elimBelowI_Q_rowScaled"]
        chk=LAB/"lean/BareissPivotsAxioms.lean"
        chk.write_text(lp.read_text()+"\n"+"\n".join("#print axioms DuoProj."+n for n in names)+"\n")
        ra=subprocess.run([LEANBIN,str(chk)],capture_output=True,text=True); ax=(ra.stdout+ra.stderr).strip()[-400:]; chk.unlink()
    else:
        lp.write_text(orig)
        (LAB/"results/step180c_lean_output.txt").write_text(rc.stdout+rc.stderr)
    rng=random.Random(180); tot=8000; ok=0; checks=0; upd=0
    for _ in range(tot):
        nr=rng.randint(0,5); nc=rng.randint(1,6)
        M=[[rng.randint(-3,3) for _ in range(nc)] for _ in range(nr)]
        try:
            a,b=run(M); ok+=1; checks+=a; upd+=b
        except AssertionError:
            pass
    du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
    rec={"step":180,"lean_status":status,"lean_rc":rc.returncode,"lean_err":(rc.stderr+rc.stdout).strip()[-400:],"axioms":ax,"systems":tot,"preservation_systems":ok,"row_checks":checks,"updated_row_checks":upd,"math_du_mb":int(du)}
    (LAB/"results/step180c_receipt.json").write_text(json.dumps(rec,indent=1))
    st=LAB/"STATE.md"; s=st.read_text()
    s+="\n\n## Rev 175 - 2026-12-21 (step 180)\n- Rank-half rung 1-prime PRESERVATION: zipWith_update_scaled, elimBelow_rowScaled, elimBelowI_Q_rowScaled in lean/BareissPivots.lean (status %s, see results/step180c_receipt.json). RowScaled is preserved by one paired elimBelowI/elimBelowQ pass (each pass its own pivot; updated-row scaling s*sp*prev) under prev != 0 + pointwise divisibility. Engine (seed 180): preservation %d/%d systems, %d row checks, %d updated-row checks. NOT claimed: divisibility invariant; fuel induction to bareissPivots = qbareissPivots (last rung 1-prime items). Classification: formally proved (preservation, if compiled) / computationally verified within stated bounds (engine suite). Temporal claims remain scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope. Verdict: EXTENDING (serves priority temporal-reconstruction theorem / M(P,X,C)).\n"%(status,ok,tot,checks,upd)
    st.write_text(s); print(json.dumps(rec))
if __name__=="__main__": main()
