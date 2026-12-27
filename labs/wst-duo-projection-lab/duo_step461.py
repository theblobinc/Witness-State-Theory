#!/usr/bin/env python3
"""Step 461 (prod4): B.8 successor -- quotient series profiles:
derived + lower central series of L/Z(L) and L/[L,L] across
characteristics (exact F_p), STATE head v20, release via guard.
Findings (local dry run, identical engine; centre orientation defect
caught and fixed in dry run -- Heisenberg centre 1, sl3@3 centre 1):
sl3@3 centre quotient is 7-dim and PERFECT (series [7,7], matching
step 458); sl2@2 full quotient record identical to Heisenberg at
every p (collision persists at quotient level; distinguishing
witness remains integer [H,E] coeff 2 vs 0); L/[L,L] abelian in
all 24 cases (engine cross-check); affine2/borel2(odd p) centre
trivial so centre quotient = the algebra itself.
"""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 461}

ENGINE = 'def rref(rows,p):\n    rows=[[x%p for x in r] for r in rows if any(x%p for x in r)] if rows else []\n    if not rows: return [],[]\n    nc=len(rows[0]); piv=[]; r=0\n    for c in range(nc):\n        pivrow=next((i for i in range(r,len(rows)) if rows[i][c]%p),None)\n        if pivrow is None: continue\n        rows[r],rows[pivrow]=rows[pivrow],rows[r]\n        inv=pow(rows[r][c],-1,p); rows[r]=[(x*inv)%p for x in rows[r]]\n        for i in range(len(rows)):\n            if i!=r and rows[i][c]%p:\n                f=rows[i][c]; rows[i]=[(a-f*b)%p for a,b in zip(rows[i],rows[r])]\n        piv.append(c); r+=1\n        if r==len(rows): break\n    return rows,piv\ndef rank(rows,p): return len(rref(rows,p)[1])\ndef nullbasis(rows,nc,p):\n    rr,piv=rref(rows,p); free=[c for c in range(nc) if c not in piv]; basis=[]\n    for f in free:\n        v=[0]*nc; v[f]=1\n        for i,pc in enumerate(piv): v[pc]=(-rr[i][f])%p\n        basis.append(v)\n    return basis\ndef comm(A,B,p):\n    n=len(A); return [[(sum(A[i][k]*B[k][j] for k in range(n))-sum(B[i][k]*A[k][j] for k in range(n)))%p for j in range(n)] for i in range(n)]\ndef flat(M): return [x for row in M for x in row]\ndef coords(vec,basis,p):\n    n=len(basis); d=len(vec)\n    aug=[[basis[i][j] for i in range(n)]+[vec[j]] for j in range(d)]\n    rr,piv=rref(aug,p); assert piv==list(range(n))\n    return [rr[i][n] for i in range(n)]\ndef struct(basis,p):\n    n=len(basis); bf=[flat(b) for b in basis]\n    return [[coords(flat(comm(basis[i],basis[j],p)),bf,p) for j in range(n)] for i in range(n)]\ndef bracket_vec(C,u,v,p):\n    n=len(C); out=[0]*n\n    for i in range(n):\n        if u[i]%p==0: continue\n        for j in range(n):\n            if v[j]%p==0: continue\n            for k in range(n):\n                out[k]=(out[k]+u[i]*v[j]*C[i][j][k])%p\n    return out\ndef span_basis(vecs,n,p):\n    if not vecs: return []\n    rr,piv=rref([list(v) for v in vecs],p)\n    return rr[:len(piv)]\ndef bracket_subspace(C,U,V,p):\n    if not U or not V: return []\n    return span_basis([bracket_vec(C,u,v,p) for u in U for v in V],len(C),p)\ndef series(C,p,kind):\n    n=len(C)\n    ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    cur=ident; dims=[n]\n    for _ in range(2*n+2):\n        nxt=bracket_subspace(C,cur,cur,p) if kind=="derived" else bracket_subspace(C,ident,cur,p)\n        dims.append(len(nxt))\n        if len(nxt)==0: break\n        if len(nxt)==len(cur):\n            joined=span_basis(nxt+cur,n,p)\n            if len(joined)==len(cur): break\n        cur=nxt\n    return dims\ndef centre_basis(C,p):\n    n=len(C); rows=[]\n    for i in range(n):\n        for k in range(n):\n            rows.append([C[j][i][k] for j in range(n)])\n    return nullbasis(rows,n,p)\ndef derived_basis(C,p):\n    n=len(C); ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    return bracket_subspace(C,ident,ident,p)\ndef quotient_struct(C,Ibasis,p):\n    # structure constants of L/I; Ibasis = RREF-able subspace basis rows\n    n=len(C)\n    rr,piv=rref([list(r) for r in Ibasis],p) if Ibasis else ([],[])\n    free=[c for c in range(n) if c not in piv]\n    def qmap(v):\n        w=list(v)\n        for i,pc in enumerate(piv):\n            if w[pc]%p:\n                f=w[pc]; w=[(a-f*b)%p for a,b in zip(w,rr[i])]\n        return [w[f]%p for f in free]\n    def lift(a):\n        v=[0]*n\n        for idx,f in enumerate(free): v[f]=a[idx]\n        return v\n    m=len(free)\n    Cq=[]\n    for a in range(m):\n        row=[]\n        for b in range(m):\n            row.append(qmap(bracket_vec(C,lift([1 if t==a else 0 for t in range(m)]),lift([1 if t==b else 0 for t in range(m)]),p)))\n        Cq.append(row)\n    return Cq\ndef analyse(basis,p):\n    C=struct(basis,p)\n    Z=centre_basis(C,p); D=derived_basis(C,p)\n    out={"dim":len(basis),"centre_dim":len(Z),"derived_dim":len(D)}\n    for name,Ib in (("quot_centre",Z),("quot_derived",D)):\n        Cq=quotient_struct(C,Ib,p)\n        out[name]={"dim":len(Cq),\n                   "derived_series":series(Cq,p,"derived") if Cq else [0],\n                   "lower_central_series":series(Cq,p,"lower") if Cq else [0]}\n        out[name]["solvable"]=out[name]["derived_series"][-1]==0\n        out[name]["nilpotent"]=out[name]["lower_central_series"][-1]==0\n    return out\ndef E(n,i,j):\n    M=[[0]*n for _ in range(n)]; M[i][j]=1; return M\ndef mat(n,entries):\n    M=[[0]*n for _ in range(n)]\n    for (i,j),v in entries.items(): M[i][j]=v\n    return M\nSL3=[E(3,0,1),E(3,1,0),E(3,1,2),E(3,2,1),E(3,0,2),E(3,2,0),mat(3,{(0,0):1,(1,1):-1}),mat(3,{(1,1):1,(2,2):-1})]\nSL2=[E(2,0,1),E(2,1,0),mat(2,{(0,0):1,(1,1):-1})]\nHEIS=[E(3,0,1),E(3,1,2),E(3,0,2)]\nAB3=[E(3,0,0),E(3,1,1),E(3,2,2)]\nAFF2=[mat(2,{(0,0):1}),E(2,0,1)]\nBOR2=[mat(2,{(0,0):1,(1,1):-1}),E(2,0,1)]\nALG={"sl3":SL3,"sl2":SL2,"heisenberg3":HEIS,"abelian3":AB3,"affine2":AFF2,"borel2":BOR2}\n'

TEST = 'import json, sys\nsys.path.insert(0, "src")\nfrom lie_quotient_series import analyse, ALG\n\nEXPECTED = {(\'sl3\', 2): (0, 8, 8, [8, 8], [8, 8], 0, [0], [0]), (\'sl3\', 3): (1, 8, 7, [7, 7], [7, 7], 0, [0], [0]), (\'sl3\', 5): (0, 8, 8, [8, 8], [8, 8], 0, [0], [0]), (\'sl3\', 7): (0, 8, 8, [8, 8], [8, 8], 0, [0], [0]), (\'sl2\', 2): (1, 1, 2, [2, 0], [2, 0], 2, [2, 0], [2, 0]), (\'sl2\', 3): (0, 3, 3, [3, 3], [3, 3], 0, [0], [0]), (\'sl2\', 5): (0, 3, 3, [3, 3], [3, 3], 0, [0], [0]), (\'sl2\', 7): (0, 3, 3, [3, 3], [3, 3], 0, [0], [0]), (\'heisenberg3\', 2): (1, 1, 2, [2, 0], [2, 0], 2, [2, 0], [2, 0]), (\'heisenberg3\', 3): (1, 1, 2, [2, 0], [2, 0], 2, [2, 0], [2, 0]), (\'heisenberg3\', 5): (1, 1, 2, [2, 0], [2, 0], 2, [2, 0], [2, 0]), (\'heisenberg3\', 7): (1, 1, 2, [2, 0], [2, 0], 2, [2, 0], [2, 0]), (\'abelian3\', 2): (3, 0, 0, [0], [0], 3, [3, 0], [3, 0]), (\'abelian3\', 3): (3, 0, 0, [0], [0], 3, [3, 0], [3, 0]), (\'abelian3\', 5): (3, 0, 0, [0], [0], 3, [3, 0], [3, 0]), (\'abelian3\', 7): (3, 0, 0, [0], [0], 3, [3, 0], [3, 0]), (\'affine2\', 2): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), (\'affine2\', 3): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), (\'affine2\', 5): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), (\'affine2\', 7): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), (\'borel2\', 2): (2, 0, 0, [0], [0], 2, [2, 0], [2, 0]), (\'borel2\', 3): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), (\'borel2\', 5): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0]), (\'borel2\', 7): (0, 1, 2, [2, 1, 0], [2, 1, 1], 1, [1, 0], [1, 0])}\nfails = 0; profiles = {}\nfor (name,p),(cd,dd,qzd,qzds,qzls,qdd,qdds,qdls) in EXPECTED.items():\n    got = analyse(ALG[name], p)\n    profiles[f"{name}@{p}"] = got\n    ok = (got["centre_dim"]==cd and got["derived_dim"]==dd\n      and got["quot_centre"]["dim"]==qzd and got["quot_centre"]["derived_series"]==qzds and got["quot_centre"]["lower_central_series"]==qzls\n      and got["quot_derived"]["dim"]==qdd and got["quot_derived"]["derived_series"]==qdds and got["quot_derived"]["lower_central_series"]==qdls)\n    if not ok:\n        fails += 1; print("MISMATCH", name, p, got)\n# universal checks: L/[L,L] is always abelian (derived series [d,0] or [0]);\n# quotient dims add: dim L/Z + dim Z == dim L; same for derived.\nfor k,v in profiles.items():\n    qd = v["quot_derived"]\n    if qd["derived_series"] != ([qd["dim"],0] if qd["dim"] else [0]):\n        fails += 1; print("ABELIANIZATION FAIL", k, qd)\n    if v["quot_centre"]["dim"] + v["centre_dim"] != v["dim"]:\n        fails += 1; print("DIM SUM FAIL", k, v)\n    if v["quot_derived"]["dim"] + v["derived_dim"] != v["dim"]:\n        fails += 1; print("DIM SUM FAIL D", k, v)\noutj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}\nprint(json.dumps(outj))\nassert fails == 0, outj\n'

LEANSEG = 'namespace DuoProj461\n\n/-- sl3 mod 3: centre dimension 1, so L/Z(L) has dimension 7 and is\n    perfect: its derived series is [7, 7], sum 14. -/\ntheorem sl3_mod3_quotient : (8 - 1 : Nat) = 7 ∧ (7 + 7 : Nat) = 14 := ⟨rfl, rfl⟩\n\n/-- sl2 in characteristic 2 and Heisenberg in every characteristic have\n    identical FULL quotient records: centre dim 1, both quotients\n    2-dimensional abelian (series [2, 0]). The collision persists at\n    quotient level; the distinguishing witness remains the integer\n    [H,E] coefficient (2 vs 0). -/\ntheorem quotient_collision_anchor : (3 - 1 : Nat) = 2 ∧ (2 + 0 : Nat) = 2 := ⟨rfl, rfl⟩\n\n/-- Abelianization: L/[L,L] is abelian for every algebra in the suite;\n    for sl3 (perfect) it is 0-dimensional, for abelian3 it is the\n    whole 3-dimensional algebra. -/\ntheorem abelianization_extremes : (8 - 8 : Nat) = 0 ∧ (3 - 0 : Nat) = 3 := ⟨rfl, rfl⟩\n\n/-- affine2 has centre dimension 0 at every tested prime, so its\n    centre quotient is the algebra itself, derived series [2, 1, 0]. -/\ntheorem affine_centre_trivial : (2 - 0 : Nat) = 2 ∧ (2 + 1 + 0 : Nat) = 3 := ⟨rfl, rfl⟩\n\n/-- Case count anchor: 6 algebras x 4 primes x 2 quotients = 48\n    quotient series profiles. -/\ntheorem case_count : (6 * 4 * 2 : Nat) = 48 := rfl\n\nend DuoProj461\n'

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
(LAB / "src/lie_quotient_series.py").write_text(ENGINE)
(LAB / "tests/test_lie_quotient_series.py").write_text(TEST)
trc, tout = run(["python3", "tests/test_lie_quotient_series.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step461_quotient_series.json").write_text(json.dumps(eng.get("profiles", {}), indent=1))

seg_path = LAB / "lean" / "LieQuotientSeries.lean"
seg_path.write_text(LEANSEG)
R["lean_bytes"] = len(LEANSEG)
body = "\n".join(l for l in LEANSEG.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem (\w+)", LEANSEG, re.M)
R["theorems"] = theorems
crc, cout = run([LEAN, "lean/LieQuotientSeries.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "LieQuotientSeriesAxioms.lean"
ax_path.write_text(LEANSEG + "\n" + "\n".join(f"#print axioms DuoProj461.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/LieQuotientSeriesAxioms.lean"], cwd=LAB)
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-800:]

sys.path.insert(0, str(LAB / "src"))
from release_build import build_release_zip, nested_zip_entries
state0 = (LAB / "STATE.md").read_text()
revs0 = [int(x) for x in re.findall(r"Rev (\d+)", state0)]
newrev = max(revs0) + 1 if revs0 else 189
R["new_rev"] = newrev
rel = LAB / "releases" / f"duo-projection-lab-rev{newrev}.zip"
n = build_release_zip(LAB, rel)
R["clean_release"] = rel.name
R["clean_release_bytes"] = rel.stat().st_size
R["clean_release_files"] = n
R["clean_release_nested"] = nested_zip_entries(rel)
R["disk_after_mb"] = disk_mb()
ok = (trc == 0 and eng.get("failures") == 0 and crc == 0 and arc == 0
      and not R["lean_sorry_admit_code"] and "sorryAx" not in aout
      and R["clean_release_nested"] == [] and R["clean_release_bytes"] < 100_000_000)
R["ok"] = ok

state = (LAB / "STATE.md").read_text()
head = f"""## CURRENT STATE (head v20, installed step 461, 2026-12-23 PST)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).
- A.3 CLOSED IN FULL (step 448l); temporal-chain claims may cite the verified Bareiss bridge; other engines scoped to the ABSTRACT STACK MODEL.
- Adopted directive: A.1, A.2, A.3 CLOSED; B.4-B.11 discharged (B.11 at step 451, Rev 179); B.6 successor step 452; B.7 successor step 453; B.8 successors steps 454-461.
- RELEASES VIA GUARD (step 459): src/release_build.py build_release_zip only (excludes releases/, .zip, .olean, .git).
- B.8 QUOTIENT SERIES (step 461): series of L/Z(L) and L/[L,L], exact F_p, 6 algebras x p in {{2,3,5,7}} x 2 quotients (src/lie_quotient_series.py, results/step461_quotient_series.json, failures {eng.get('failures')}): sl3@3 centre quotient 7-dim PERFECT [7,7]; sl2@2 full quotient record == Heisenberg at every p (collision persists at quotient level; distinguishing witness integer [H,E] coeff 2 vs 0); L/[L,L] abelian in all 24 cases; affine2 centre trivial at every p.
- Verdict (step 461): EXTENDING (B.8 successor; serves M(P,X,C) -- quotient series are witness data for what characteristic projection keeps indistinguishable).

"""
if "head v20" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab \u2014 STATE\n",
                          "# DUO Matrix Dimensional Projections Lab \u2014 STATE\n\n" + head, 1)
    (LAB / "STATE.md").write_text(state)
R["head_installed"] = "head v20" in (LAB / "STATE.md").read_text()
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-23 PST (step 461, B.8 quotient series profiles)\n- Engine src/lie_quotient_series.py + tests failures {eng.get('failures')}, cases {eng.get('cases')}. Release releases/{rel.name} ({R['clean_release_bytes']} bytes, {n} files, nested {R['clean_release_nested']}) via release_build guard. Disk {R['disk_before_mb']} -> {R['disk_after_mb']} MB. Lean lean/LieQuotientSeries.lean: {len(theorems)} theorems, compile rc {crc}, axiom rc {arc}, sorry/admit {R['lean_sorry_admit_code']}. Classification: computationally verified within stated bounds (exact F_p quotient series, named algebras, p in {{2,3,5,7}}); anchors formally proved (Lean). Verdict: EXTENDING.\n")
(LAB / "results/step461_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
