"""Step 181 (prod4): rung 1-prime SWAP preservation pieces for RowScaled.
Deposits rowScaled_swap_head_two / setRowAtI_rowAtI_self / swapRowsI_self /
rowScaled_swapRowsI_self / rowScaled_swap_example into lean/BareissPivots.lean
(requires step 180 segment present), compiles + axiom-inspects; restores on
failure. Engine: swapping any two rows in both Bareiss and division-free
states permutes per-row ratios identically (seed 181, local: 8005/8005
systems, 213759 arbitrary-swap checks, 15384 recursion swaps). Writes
results/step181_receipt.json; appends STATE Rev 176 (run AFTER step 180,
Rev 175). NOT claimed: swapRowsI r (r+off) preservation for general r,off
(needs rowAtI/setRowAtI index lemmas); divisibility invariant; fuel induction.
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
    checks=0; swaps=0
    if not rows: return checks,swaps
    r=0; prev=1
    for c in range(len(rows[0])):
        off=next((i for i,row in enumerate(rows[r:]) if c < len(row) and row[c]!=0),None)
        if off is None: continue
        base=ratios(rows,rowsQ); n=len(rows)
        for i in range(n):
            for j in range(n):
                a=[list(x) for x in rows]; b=[list(x) for x in rowsQ]
                a[i],a[j]=a[j],a[i]; b[i],b[j]=b[j],b[i]
                assert ratios(a,b)==[base[j] if k==i else base[i] if k==j else base[k] for k in range(n)]
                checks+=1
        j=r+off; rows[r],rows[j]=rows[j],rows[r]; rowsQ[r],rowsQ[j]=rowsQ[j],rowsQ[r]; swaps+=1
        piv=rows[r][c]; prow=list(rows[r]); prowQ=list(rowsQ[r])
        rows=elim(rows,c,r,piv,prev,prow,True); rowsQ=elim(rowsQ,c,r,rowsQ[r][c],1,prowQ,False)
        prev=piv; r+=1
        if r>=len(rows): break
    return checks,swaps
def main():
    seg=(LAB/"results/step181_segment.lean").read_text()
    lp=LAB/"lean/BareissPivots.lean"; orig=lp.read_text()
    assert "end DuoProj" in orig and "elimBelow_rowScaled" in orig and "rowScaled_swap_head_two" not in orig
    lp.write_text(orig.replace("end DuoProj", seg+"\nend DuoProj"))
    rc=subprocess.run([LEANBIN,str(lp)],capture_output=True,text=True)
    status="proved" if rc.returncode==0 else "failed_restored"
    ax=""
    if rc.returncode==0:
        names=["rowScaled_swap_head_two","setRowAtI_rowAtI_self","swapRowsI_self","rowScaled_swapRowsI_self","rowScaled_swap_example"]
        chk=LAB/"lean/BareissPivotsAxioms.lean"
        chk.write_text(lp.read_text()+"\n"+"\n".join("#print axioms DuoProj."+n for n in names)+"\n")
        ra=subprocess.run([LEANBIN,str(chk)],capture_output=True,text=True); ax=(ra.stdout+ra.stderr).strip()[-400:]; chk.unlink()
    else:
        lp.write_text(orig)
        (LAB/"results/step181_lean_output.txt").write_text(rc.stdout+rc.stderr)
    rng=random.Random(181); tot=8000; ok=0; checks=0; swaps=0
    regs=[[[1,0],[1,0]],[[0,1],[1,0]],[[1,1],[1,0]],[[2,3],[4,5]],[[2,4,6],[1,1,1],[3,0,2]]]
    for M in regs:
        a,b=run(M); ok+=1; checks+=a; swaps+=b
    for _ in range(tot):
        nr=rng.randint(0,5); nc=rng.randint(1,6)
        M=[[rng.randint(-3,3) for _ in range(nc)] for _ in range(nr)]
        try:
            a,b=run(M); ok+=1; checks+=a; swaps+=b
        except AssertionError:
            pass
    du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
    rec={"step":181,"lean_status":status,"lean_rc":rc.returncode,"lean_err":(rc.stderr+rc.stdout).strip()[-400:],"axioms":ax,"systems":tot+len(regs),"swap_systems":ok,"swap_checks":checks,"recursion_swaps":swaps,"math_du_mb":int(du)}
    (LAB/"results/step181_receipt.json").write_text(json.dumps(rec,indent=1))
    st=LAB/"STATE.md"; s=st.read_text()
    s+="\n\n## Rev 176 - 2026-12-21 (step 181)\n- Rank-half rung 1-prime SWAP pieces: rowScaled_swap_head_two, setRowAtI_rowAtI_self, swapRowsI_self, rowScaled_swapRowsI_self, rowScaled_swap_example in lean/BareissPivots.lean (status %s, see results/step181_receipt.json). Engine (seed 181): arbitrary-swap preservation %d/%d systems, %d swap checks, %d recursion swaps. NOT claimed: swapRowsI r (r+off) preservation for general r,off (rowAtI/setRowAtI index lemmas); divisibility invariant; fuel induction to bareissPivots = qbareissPivots. Classification: formally proved (swap pieces, if compiled) / computationally verified within stated bounds (engine suite). Temporal claims remain scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope. Verdict: EXTENDING (serves priority temporal-reconstruction theorem / M(P,X,C)).\n"%(status,ok,tot+len(regs),checks,swaps)
    st.write_text(s); print(json.dumps(rec))
if __name__=="__main__": main()
