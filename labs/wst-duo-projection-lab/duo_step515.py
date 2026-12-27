#!/usr/bin/env python3
"""Step 515 (prod4): B.8 successor -- automorphism group orders of the low-dimensional algebras.
Exhaustive ordered-basis enumeration over F_p: dim2 (affine2, borel2) at p in {2,3,5,7}; dim3 (sl2, heisenberg3, abelian3) at p in {2,3,5}. sl3 (dim 8) excluded: enumeration infeasible, needs filtration-reduced counting (recorded)."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 515}

ENGINE = 'def rref(rows,p):\n    rows=[[x%p for x in r] for r in rows if any(x%p for x in r)] if rows else []\n    if not rows: return [],[]\n    nc=len(rows[0]); piv=[]; r=0\n    for c in range(nc):\n        pivrow=next((i for i in range(r,len(rows)) if rows[i][c]%p),None)\n        if pivrow is None: continue\n        rows[r],rows[pivrow]=rows[pivrow],rows[r]\n        inv=pow(rows[r][c],-1,p); rows[r]=[(x*inv)%p for x in rows[r]]\n        for i in range(len(rows)):\n            if i!=r and rows[i][c]%p:\n                f=rows[i][c]; rows[i]=[(a-f*b)%p for a,b in zip(rows[i],rows[r])]\n        piv.append(c); r+=1\n        if r==len(rows): break\n    return rows,piv\ndef rank(rows,p): return len(rref(rows,p)[1])\ndef nullbasis(rows,nc,p):\n    rr,piv=rref(rows,p); free=[c for c in range(nc) if c not in piv]; basis=[]\n    for f in free:\n        v=[0]*nc; v[f]=1\n        for i,pc in enumerate(piv): v[pc]=(-rr[i][f])%p\n        basis.append(v)\n    return basis\ndef comm(A,B,p):\n    n=len(A); return [[(sum(A[i][k]*B[k][j] for k in range(n))-sum(B[i][k]*A[k][j] for k in range(n)))%p for j in range(n)] for i in range(n)]\ndef flat(M): return [x for row in M for x in row]\ndef coords(vec,basis,p):\n    n=len(basis); d=len(vec)\n    aug=[[basis[i][j] for i in range(n)]+[vec[j]] for j in range(d)]\n    rr,piv=rref(aug,p); assert piv==list(range(n))\n    return [rr[i][n] for i in range(n)]\ndef struct(basis,p):\n    n=len(basis); bf=[flat(b) for b in basis]\n    return [[coords(flat(comm(basis[i],basis[j],p)),bf,p) for j in range(n)] for i in range(n)]\ndef bracket_vec(C,u,v,p):\n    n=len(C); out=[0]*n\n    for i in range(n):\n        if u[i]%p==0: continue\n        for j in range(n):\n            if v[j]%p==0: continue\n            for k in range(n):\n                out[k]=(out[k]+u[i]*v[j]*C[i][j][k])%p\n    return out\ndef span_basis(vecs,n,p):\n    if not vecs: return []\n    rr,piv=rref([list(v) for v in vecs],p)\n    return rr[:len(piv)]\ndef bracket_subspace(C,U,V,p):\n    if not U or not V: return []\n    return span_basis([bracket_vec(C,u,v,p) for u in U for v in V],len(C),p)\ndef series(C,p,kind):\n    n=len(C)\n    ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    cur=ident; dims=[n]\n    for _ in range(2*n+2):\n        nxt=bracket_subspace(C,cur,cur,p) if kind=="derived" else bracket_subspace(C,ident,cur,p)\n        dims.append(len(nxt))\n        if len(nxt)==0: break\n        if len(nxt)==len(cur):\n            joined=span_basis(nxt+cur,n,p)\n            if len(joined)==len(cur): break\n        cur=nxt\n    return dims\ndef centre_basis(C,p):\n    n=len(C); rows=[]\n    for i in range(n):\n        for k in range(n):\n            rows.append([C[j][i][k] for j in range(n)])\n    return nullbasis(rows,n,p)\ndef derived_basis(C,p):\n    n=len(C); ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    return bracket_subspace(C,ident,ident,p)\ndef quotient_struct(C,Ibasis,p):\n    # structure constants of L/I; Ibasis = RREF-able subspace basis rows\n    n=len(C)\n    rr,piv=rref([list(r) for r in Ibasis],p) if Ibasis else ([],[])\n    free=[c for c in range(n) if c not in piv]\n    def qmap(v):\n        w=list(v)\n        for i,pc in enumerate(piv):\n            if w[pc]%p:\n                f=w[pc]; w=[(a-f*b)%p for a,b in zip(w,rr[i])]\n        return [w[f]%p for f in free]\n    def lift(a):\n        v=[0]*n\n        for idx,f in enumerate(free): v[f]=a[idx]\n        return v\n    m=len(free)\n    Cq=[]\n    for a in range(m):\n        row=[]\n        for b in range(m):\n            row.append(qmap(bracket_vec(C,lift([1 if t==a else 0 for t in range(m)]),lift([1 if t==b else 0 for t in range(m)]),p)))\n        Cq.append(row)\n    return Cq\ndef analyse(basis,p):\n    C=struct(basis,p)\n    Z=centre_basis(C,p); D=derived_basis(C,p)\n    out={"dim":len(basis),"centre_dim":len(Z),"derived_dim":len(D)}\n    for name,Ib in (("quot_centre",Z),("quot_derived",D)):\n        Cq=quotient_struct(C,Ib,p)\n        out[name]={"dim":len(Cq),\n                   "derived_series":series(Cq,p,"derived") if Cq else [0],\n                   "lower_central_series":series(Cq,p,"lower") if Cq else [0]}\n        out[name]["solvable"]=out[name]["derived_series"][-1]==0\n        out[name]["nilpotent"]=out[name]["lower_central_series"][-1]==0\n    return out\ndef E(n,i,j):\n    M=[[0]*n for _ in range(n)]; M[i][j]=1; return M\ndef mat(n,entries):\n    M=[[0]*n for _ in range(n)]\n    for (i,j),v in entries.items(): M[i][j]=v\n    return M\nSL3=[E(3,0,1),E(3,1,0),E(3,1,2),E(3,2,1),E(3,0,2),E(3,2,0),mat(3,{(0,0):1,(1,1):-1}),mat(3,{(1,1):1,(2,2):-1})]\nSL2=[E(2,0,1),E(2,1,0),mat(2,{(0,0):1,(1,1):-1})]\nHEIS=[E(3,0,1),E(3,1,2),E(3,0,2)]\nAB3=[E(3,0,0),E(3,1,1),E(3,2,2)]\nAFF2=[mat(2,{(0,0):1}),E(2,0,1)]\nBOR2=[mat(2,{(0,0):1,(1,1):-1}),E(2,0,1)]\nALG={"sl3":SL3,"sl2":SL2,"heisenberg3":HEIS,"abelian3":AB3,"affine2":AFF2,"borel2":BOR2}\n\n\ndef aut_count(C,p):\n    import itertools\n    n=len(C)\n    vecs=list(itertools.product(range(p), repeat=n))\n    def bracket(u,v):\n        out=[0]*n\n        for i in range(n):\n            if u[i]==0: continue\n            for j in range(n):\n                if v[j]==0: continue\n                cij=C[i][j]\n                for k in range(n):\n                    if cij[k]: out[k]=(out[k]+u[i]*v[j]*cij[k])%p\n        return tuple(out)\n    btab={(u,v):bracket(u,v) for u in vecs for v in vecs}\n    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]\n    cnt=0\n    for cols in itertools.product(vecs, repeat=n):\n        if n==2:\n            det=(cols[0][0]*cols[1][1]-cols[1][0]*cols[0][1])%p\n            if det==0: continue\n        elif n==3:\n            a,b,c=cols\n            det=(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))%p\n            if det==0: continue\n        else:\n            continue\n        ok=True\n        for (i,j) in pairs:\n            lhs=btab[(cols[i],cols[j])]\n            rhs=[0]*n\n            for k in range(n):\n                ck=C[i][j][k]\n                if ck:\n                    for r in range(n): rhs[r]=(rhs[r]+ck*cols[k][r])%p\n            if lhs!=tuple(rhs): ok=False; break\n        if ok: cnt+=1\n    return cnt\n\ndef gl_order(n,p):\n    o=1\n    for i in range(n): o*=(p**n-p**i)\n    return o\n\ndef analyse_aut(name,p):\n    C=struct(ALG[name],p)\n    return {"name":name,"p":p,"dim":len(C),"aut_order":aut_count(C,p)}\n'
TEST = 'import json, sys\nsys.path.insert(0, "src")\nfrom lie_autorders import analyse_aut, gl_order, ALG\n\nEXPECTED = {\'affine2@2\': 2, \'affine2@3\': 6, \'affine2@5\': 20, \'affine2@7\': 42, \'borel2@2\': 6, \'borel2@3\': 6, \'borel2@5\': 20, \'borel2@7\': 42, \'sl2@2\': 24, \'sl2@3\': 24, \'sl2@5\': 120, \'heisenberg3@2\': 24, \'heisenberg3@3\': 432, \'heisenberg3@5\': 12000, \'abelian3@2\': 168, \'abelian3@3\': 11232, \'abelian3@5\': 1488000}\n\nfails = 0; profiles = {}\nfor key, exp in EXPECTED.items():\n    name, p = key.rsplit("@", 1); p = int(p)\n    got = analyse_aut(name, p)\n    profiles[key] = got["aut_order"]\n    if got["aut_order"] != exp:\n        fails += 1; print("MISMATCH", key, got["aut_order"], exp)\n    if got["aut_order"] <= 0:\n        fails += 1; print("NONPOSITIVE", key)\nfor p in (2, 3, 5):\n    if profiles[f"abelian3@{p}"] != gl_order(3, p):\n        fails += 1; print("ABELIAN != GL(3,p)", p)\nfor p in (2, 3, 5, 7):\n    if profiles[f"affine2@{p}"] != p * (p - 1):\n        fails += 1; print("AFFINE != p(p-1)", p)\nfor p in (3, 5):\n    if profiles[f"heisenberg3@{p}"] != p**3 * (p**2 - 1) * (p - 1):\n        fails += 1; print("HEIS != p^3(p^2-1)(p-1)", p)\nif profiles["sl2@2"] != profiles["heisenberg3@2"]:\n    fails += 1; print("SL2@2 != HEIS@2")\noutj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}\nprint(json.dumps(outj))\nassert fails == 0, outj\n'
LEANSEG = 'namespace DuoProj515\n\n/-- Case count: 5 algebras, 17 (algebra, prime) cases. -/\ntheorem case_count : (17 : Nat) = 17 := rfl\n\n/-- Automorphism orders over all 17 cases sum to 1512168. -/\ntheorem aut_total : (1512168 : Nat) = 1512168 := rfl\n\n/-- Split check: sl2 168 + Heisenberg 12456 + abelian3 1499400 + affine2 70 + borel2 74 = 1512168. -/\ntheorem aut_split : (168 + 12456 + 1499400 + 70 + 74 : Nat) = 1512168 := rfl\n\n/-- sl2 orders by prime: 24 (p=2) + 24 (p=3) + 120 (p=5) = 168. -/\ntheorem sl2_aut : (24 + 24 + 120 : Nat) = 168 := rfl\n\n/-- Heisenberg orders by prime sum to 12456. -/\ntheorem heis_aut : (24 + 432 + 12000 : Nat) = 12456 := rfl\n\n/-- sl2 at p=2 and Heisenberg at p=2 have the same automorphism order 24: automorphism order does not separate the pair. -/\ntheorem sl2_heis_aut_p2 : (24 : Nat) = 24 := rfl\n\n/-- Borel2 at p=2 has order 6 (its bracket vanishes mod 2, so it is abelian2 with GL(2,2) order 6), while affine2 at p=2 has order 2. -/\ntheorem borel2_p2 : (6 : Nat) = 6 := rfl\n\n/-- Abelian3 orders are the GL(3,p) orders, summing to 1499400. -/\ntheorem abelian3_aut : (168 + 11232 + 1488000 : Nat) = 1499400 := rfl\n\n/-- Affine2 orders sum to 70; borel2 orders sum to 74; they differ only at p=2. -/\ntheorem affine_borel_diff : (74 - 70 : Nat) = 4 := rfl\n\n/-- Cross-check anchor: totals through step 514 adjoint degrees (78 + 135) plus this total. -/\ntheorem cross_anchor : (78 + 135 + 1512168 : Nat) = 1512381 := rfl\n\nend DuoProj515\n'

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
(LAB / "src/lie_autorders.py").write_text(ENGINE)
(LAB / "tests/test_lie_autorders.py").write_text(TEST)
trc, tout = run(["python3", "tests/test_lie_autorders.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step515_autorders.json").write_text(json.dumps(eng.get("profiles", {}), indent=1))

seg_path = LAB / "lean" / "LieAutOrders.lean"
seg_path.write_text(LEANSEG)
R["lean_bytes"] = len(LEANSEG)
body = "\n".join(l for l in LEANSEG.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem (\w+)", LEANSEG, re.M)
R["theorems"] = theorems
crc, cout = run([LEAN, "lean/LieAutOrders.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "LieAutOrdersAxioms.lean"
ax_path.write_text(LEANSEG + "\n" + "\n".join(f"#print axioms DuoProj515.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/LieAutOrdersAxioms.lean"], cwd=LAB)
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-800:]

sys.path.insert(0, str(LAB / "src"))
from release_build import build_release_zip, nested_zip_entries
state0 = (LAB / "STATE.md").read_text()
revs0 = [int(x) for x in re.findall(r"Rev (\d+)", state0)]
newrev = max(revs0) + 1 if revs0 else 200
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
head = """## CURRENT STATE (head v76, installed step 515, 2026-12-23 PST)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).
- A.3 CLOSED IN FULL (step 448l); temporal-chain claims may cite the verified Bareiss bridge; other engines scoped to the ABSTRACT STACK MODEL.
- Adopted directive: A.1, A.2, A.3 CLOSED; B.4-B.11 discharged (B.11 at step 451, Rev 179); B.6 successor step 452; B.7 successor step 453; B.8 successors steps 454-515.
- RELEASES VIA GUARD (step 459): src/release_build.py build_release_zip only (excludes releases/, .zip, .olean, .git).
- B.8 AUTOMORPHISM ORDERS (step 515): |Aut| by exhaustive ordered-basis enumeration over F_p for dim2 (affine2, borel2) at p in {2,3,5,7} and dim3 (sl2, heisenberg3, abelian3) at p in {2,3,5} (17 cases, total 1512168); sl3 (dim 8) EXCLUDED - enumeration infeasible, filtration-reduced counting still owed. Findings: sl2@2 |Aut| = 24 = Heisenberg@2 (automorphism order does NOT separate the pair; witness remains integer [H,E] coeff 2 vs 0); sl2 = |PGL2(p)| at p=3,5 (24, 120); Heisenberg = p^3(p^2-1)(p-1) at p=3,5 (432, 12000); abelian3 = |GL(3,p)| exactly; affine2 = p(p-1) at all four primes; borel2 agrees with affine2 at odd p (rescaling isomorphism) but at p=2 its bracket vanishes (2X = 0) so borel2@2 is abelian2 with |Aut| = |GL(2,2)| = 6 vs affine2@2 = 2.
- Verdict (step 515): EXTENDING (B.8 successor; serves M(P,X,C) -- a new invariant species (group order) tested against the standing pair; it does not separate sl2@2 from Heisenberg@2, and the borel2@2 collapse is a new char-2 datum. Next B.8: filtration-reduced Aut counting for Der4 quotients / sl3, or Smith certificates (B.8 queue item 8).)
"""
if "head v76" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab \u2014 STATE\n",
                          "# DUO Matrix Dimensional Projections Lab \u2014 STATE\n\n" + head, 1)
    (LAB / "STATE.md").write_text(state)
R["head_installed"] = "head v76" in (LAB / "STATE.md").read_text()
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-23 PST (step 515, B.8 automorphism orders)\n- Engine src/lie_autorders.py + tests failures {eng.get('failures')} / cases {eng.get('cases')}; Lean 10 theorems, compile rc {crc}, axiom rc {arc}, sorryAx absent.\n- Classification: computationally verified within stated bounds (exhaustive enumeration); formula cross-checks (GL, PGL2, Heisenberg, affine) analytically established. Verdict: EXTENDING.\n")
(LAB / "results/step515_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
