"""Step 179 (prod4): rung 1-prime row-scaling relation.
Deposits getAtI_map_mul / zero-iff / zeroPattern lemmas + RowScaled
inductive + zero-pattern & findPivotFrom invariance into
lean/BareissPivots.lean (requires step 178 segment present),
compiles + axiom-inspects. Engine: per-row nonzero-INTEGER scaling
invariant between Bareiss and division-free states after every pass
(seed 179, local: 8000/8000 systems, 15400 passes, 221769 entries).
Restores Lean file on compile failure. Writes
results/step179c_receipt.json; appends STATE Rev 175 (run AFTER step
178, Rev 173). Preservation of RowScaled under one paired pass and
the fuel induction are NOT claimed.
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
def run(M):
    rows=[list(r) for r in M]; rowsQ=[list(r) for r in M]
    if not rows: return 0,0
    r=0; prev=1; passes=0; entries=0
    for c in range(len(rows[0])):
        off=next((i for i,row in enumerate(rows[r:]) if c < len(row) and row[c]!=0),None)
        if off is None: continue
        j=r+off; rows[r],rows[j]=rows[j],rows[r]; rowsQ[r],rowsQ[j]=rowsQ[j],rowsQ[r]
        piv=rows[r][c]; prow=list(rows[r]); prowQ=list(rowsQ[r])
        rows=elim(rows,c,r,piv,prev,prow,True); rowsQ=elim(rowsQ,c,r,rowsQ[r][c],1,prowQ,False)
        passes+=1; prev=piv; r+=1; entries+=sum(len(x) for x in rows)
        for rb,rq in zip(rows,rowsQ):
            rs={Fraction(q,b) for b,q in zip(rb,rq) if b!=0}
            assert all(q==0 for b,q in zip(rb,rq) if b==0) and len(rs)<=1
            if rs:
                s=next(iter(rs)); assert s!=0 and s.denominator==1
        if r>=len(rows): break
    return passes,entries
def main():
    seg=(LAB/"results/step179c_segment.lean").read_text()
    lp=LAB/"lean/BareissPivots.lean"; orig=lp.read_text()
    assert "end DuoProj" in orig and "zeroPattern" in orig and "RowScaled" not in orig
    lp.write_text(orig.replace("end DuoProj", seg+"\nend DuoProj"))
    rc=subprocess.run([LEANBIN,str(lp)],capture_output=True,text=True)
    status="proved" if rc.returncode==0 else "failed_restored"
    ax=""
    if rc.returncode==0:
        names=["getAtI_map_mul","getAtI_map_mul_zero_iff","zeroPattern_map_mul_eq","rowScaled_zeroPatterns_eq","findPivotFrom_eq_of_rowScaled"]
        chk=LAB/"lean/BareissPivotsAxioms.lean"
        chk.write_text(lp.read_text()+"\n"+"\n".join("#print axioms DuoProj."+n for n in names)+"\n")
        ra=subprocess.run([LEANBIN,str(chk)],capture_output=True,text=True); ax=(ra.stdout+ra.stderr).strip()[-400:]; chk.unlink()
    else:
        lp.write_text(orig)
    rng=random.Random(179); tot=8000; ok=0; passes=0; entries=0
    for _ in range(tot):
        nr=rng.randint(0,5); nc=rng.randint(1,6)
        M=[[rng.randint(-3,3) for _ in range(nc)] for _ in range(nr)]
        try:
            p,e=run(M); ok+=1; passes+=p; entries+=e
        except AssertionError:
            pass
    du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
    rec={"step":179,"lean_status":status,"lean_rc":rc.returncode,"lean_err":(rc.stderr+rc.stdout).strip()[-400:],"axioms":ax,"systems":tot,"scaling_systems":ok,"elim_passes":passes,"entries_checked":entries,"math_du_mb":int(du)}
    (LAB/"results/step179c_receipt.json").write_text(json.dumps(rec,indent=1))
    st=LAB/"STATE.md"; s=st.read_text()
    s+="\n\n## Rev 175 - 2026-12-21 (step 179c)\n- Rank-half rung 1-prime row-scaling relation: getAtI_map_mul, getAtI_map_mul_zero_iff, zeroPattern_map_mul_eq, RowScaled (per-row nonzero-integer scaling), rowScaled_zeroPatterns_eq, findPivotFrom_eq_of_rowScaled in lean/BareissPivots.lean (status %s, see results/step179c_receipt.json). Engine (seed 179): per-row nonzero-integer scaling invariant %d/%d systems, %d passes, %d entries. Preservation of RowScaled under one paired pass + fuel induction NOT claimed - remaining rung 1-prime items. Classification: formally proved (scaling lemmas, if compiled) / computationally verified within stated bounds (invariant suite). Temporal claims remain scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope. Verdict: EXTENDING (serves priority temporal-reconstruction theorem / M(P,X,C)).\n"%(status,ok,tot,passes,entries)
    st.write_text(s); print(json.dumps(rec))
if __name__=="__main__": main()
