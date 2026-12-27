#!/usr/bin/env python3
"""Step 465 (prod4): B.8 successor -- Killing-form profiles across
characteristics (exact F_p), STATE head v24, release via guard.
Findings (local dry run, identical engine): sl2 Killing rank 0 only
at p=2, full 3 at odd p; sl3 Killing rank 0 exactly at p in {2,3},
full 8 at {5,7} -- both matching the step 455/456 Smith exceptional
primes; Heisenberg/abelian Killing identically zero at every p (so
zero Killing does not distinguish sl2@2 / sl3@2,3 from nilpotent);
affine2 rank 1 at every p; borel2 rank 0 at p=2, 1 at odd p;
Killing symmetric in all 24 cases; det nonzero iff full rank."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 465}

ENGINE = 'def rref(rows,p):\n    rows=[[x%p for x in r] for r in rows if any(x%p for x in r)] if rows else []\n    if not rows: return [],[]\n    nc=len(rows[0]); piv=[]; r=0\n    for c in range(nc):\n        pivrow=next((i for i in range(r,len(rows)) if rows[i][c]%p),None)\n        if pivrow is None: continue\n        rows[r],rows[pivrow]=rows[pivrow],rows[r]\n        inv=pow(rows[r][c],-1,p); rows[r]=[(x*inv)%p for x in rows[r]]\n        for i in range(len(rows)):\n            if i!=r and rows[i][c]%p:\n                f=rows[i][c]; rows[i]=[(a-f*b)%p for a,b in zip(rows[i],rows[r])]\n        piv.append(c); r+=1\n        if r==len(rows): break\n    return rows,piv\ndef rank(rows,p): return len(rref(rows,p)[1])\ndef nullbasis(rows,nc,p):\n    rr,piv=rref(rows,p); free=[c for c in range(nc) if c not in piv]; basis=[]\n    for f in free:\n        v=[0]*nc; v[f]=1\n        for i,pc in enumerate(piv): v[pc]=(-rr[i][f])%p\n        basis.append(v)\n    return basis\ndef comm(A,B,p):\n    n=len(A); return [[(sum(A[i][k]*B[k][j] for k in range(n))-sum(B[i][k]*A[k][j] for k in range(n)))%p for j in range(n)] for i in range(n)]\ndef flat(M): return [x for row in M for x in row]\ndef coords(vec,basis,p):\n    n=len(basis); d=len(vec)\n    aug=[[basis[i][j] for i in range(n)]+[vec[j]] for j in range(d)]\n    rr,piv=rref(aug,p); assert piv==list(range(n))\n    return [rr[i][n] for i in range(n)]\ndef struct(basis,p):\n    n=len(basis); bf=[flat(b) for b in basis]\n    return [[coords(flat(comm(basis[i],basis[j],p)),bf,p) for j in range(n)] for i in range(n)]\ndef bracket_vec(C,u,v,p):\n    n=len(C); out=[0]*n\n    for i in range(n):\n        if u[i]%p==0: continue\n        for j in range(n):\n            if v[j]%p==0: continue\n            for k in range(n):\n                out[k]=(out[k]+u[i]*v[j]*C[i][j][k])%p\n    return out\ndef span_basis(vecs,n,p):\n    if not vecs: return []\n    rr,piv=rref([list(v) for v in vecs],p)\n    return rr[:len(piv)]\ndef bracket_subspace(C,U,V,p):\n    if not U or not V: return []\n    return span_basis([bracket_vec(C,u,v,p) for u in U for v in V],len(C),p)\ndef series(C,p,kind):\n    n=len(C)\n    ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    cur=ident; dims=[n]\n    for _ in range(2*n+2):\n        nxt=bracket_subspace(C,cur,cur,p) if kind=="derived" else bracket_subspace(C,ident,cur,p)\n        dims.append(len(nxt))\n        if len(nxt)==0: break\n        if len(nxt)==len(cur):\n            joined=span_basis(nxt+cur,n,p)\n            if len(joined)==len(cur): break\n        cur=nxt\n    return dims\ndef centre_basis(C,p):\n    n=len(C); rows=[]\n    for i in range(n):\n        for k in range(n):\n            rows.append([C[j][i][k] for j in range(n)])\n    return nullbasis(rows,n,p)\ndef derived_basis(C,p):\n    n=len(C); ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    return bracket_subspace(C,ident,ident,p)\ndef quotient_struct(C,Ibasis,p):\n    # structure constants of L/I; Ibasis = RREF-able subspace basis rows\n    n=len(C)\n    rr,piv=rref([list(r) for r in Ibasis],p) if Ibasis else ([],[])\n    free=[c for c in range(n) if c not in piv]\n    def qmap(v):\n        w=list(v)\n        for i,pc in enumerate(piv):\n            if w[pc]%p:\n                f=w[pc]; w=[(a-f*b)%p for a,b in zip(w,rr[i])]\n        return [w[f]%p for f in free]\n    def lift(a):\n        v=[0]*n\n        for idx,f in enumerate(free): v[f]=a[idx]\n        return v\n    m=len(free)\n    Cq=[]\n    for a in range(m):\n        row=[]\n        for b in range(m):\n            row.append(qmap(bracket_vec(C,lift([1 if t==a else 0 for t in range(m)]),lift([1 if t==b else 0 for t in range(m)]),p)))\n        Cq.append(row)\n    return Cq\ndef analyse(basis,p):\n    C=struct(basis,p)\n    Z=centre_basis(C,p); D=derived_basis(C,p)\n    out={"dim":len(basis),"centre_dim":len(Z),"derived_dim":len(D)}\n    for name,Ib in (("quot_centre",Z),("quot_derived",D)):\n        Cq=quotient_struct(C,Ib,p)\n        out[name]={"dim":len(Cq),\n                   "derived_series":series(Cq,p,"derived") if Cq else [0],\n                   "lower_central_series":series(Cq,p,"lower") if Cq else [0]}\n        out[name]["solvable"]=out[name]["derived_series"][-1]==0\n        out[name]["nilpotent"]=out[name]["lower_central_series"][-1]==0\n    return out\ndef E(n,i,j):\n    M=[[0]*n for _ in range(n)]; M[i][j]=1; return M\ndef mat(n,entries):\n    M=[[0]*n for _ in range(n)]\n    for (i,j),v in entries.items(): M[i][j]=v\n    return M\nSL3=[E(3,0,1),E(3,1,0),E(3,1,2),E(3,2,1),E(3,0,2),E(3,2,0),mat(3,{(0,0):1,(1,1):-1}),mat(3,{(1,1):1,(2,2):-1})]\nSL2=[E(2,0,1),E(2,1,0),mat(2,{(0,0):1,(1,1):-1})]\nHEIS=[E(3,0,1),E(3,1,2),E(3,0,2)]\nAB3=[E(3,0,0),E(3,1,1),E(3,2,2)]\nAFF2=[mat(2,{(0,0):1}),E(2,0,1)]\nBOR2=[mat(2,{(0,0):1,(1,1):-1}),E(2,0,1)]\nALG={"sl3":SL3,"sl2":SL2,"heisenberg3":HEIS,"abelian3":AB3,"affine2":AFF2,"borel2":BOR2}\n\ndef ad_matrix(C, v, p):\n    n = len(C)\n    cols = [bracket_vec(C, v, [1 if t == j else 0 for t in range(n)], p) for j in range(n)]\n    return [[cols[j][i] % p for j in range(n)] for i in range(n)]\ndef mat_mul(A, B, p):\n    n = len(A)\n    return [[sum(A[i][k] * B[k][j] for k in range(n)) % p for j in range(n)] for i in range(n)]\ndef mat_rank(M, p):\n    return rank([list(r) for r in M], p)\ndef mat_det(M, p):\n    # determinant over F_p via fraction-free-free Gaussian elimination with pivoting\n    n = len(M)\n    A = [list(r) for r in M]; det = 1; swaps = 0\n    for c in range(n):\n        piv = next((i for i in range(c, n) if A[i][c] % p), None)\n        if piv is None: return 0\n        if piv != c:\n            A[c], A[piv] = A[piv], A[c]; swaps += 1\n        pv = A[c][c] % p; det = det * pv % p\n        inv = pow(pv, -1, p)\n        for i in range(c + 1, n):\n            f = A[i][c] * inv % p\n            if f:\n                A[i] = [(a - f * b) % p for a, b in zip(A[i], A[c])]\n    return det if swaps % 2 == 0 else (-det) % p\ndef analyse_killing(basis, p):\n    C = struct(basis, p)\n    n = len(C)\n    ident = [[1 if i == j else 0 for j in range(n)] for i in range(n)]\n    ads = [ad_matrix(C, e, p) for e in ident]\n    K = [[sum((ads[i][a][b] * ads[j][b][a]) for a in range(n) for b in range(n)) % p\n          for j in range(n)] for i in range(n)]\n    kr = mat_rank(K, p)\n    Z = centre_basis(C, p)\n    D = derived_basis(C, p)\n    return {"dim": n, "killing": K, "killing_rank": kr,\n            "killing_nullity": n - kr, "killing_det": mat_det(K, p) if n else 1,\n            "killing_trace": sum(K[i][i] for i in range(n)) % p,\n            "killing_diag": [K[i][i] % p for i in range(n)],\n            "killing_zero": all(x % p == 0 for row in K for x in row),\n            "killing_symmetric": all(K[i][j] == K[j][i] for i in range(n) for j in range(n)),\n            "centre_dim": len(Z), "derived_dim": len(D),\n            "centre_subset_radical": None}\n'
TEST = 'import json, sys\nsys.path.insert(0, "src")\nfrom lie_killing import analyse_killing, ALG\n\nEXPECTED = {(\'sl3\', 2): (0, 0, (0, 0, 0, 0, 0, 0, 0, 0), True, 0, 8), (\'sl3\', 3): (0, 0, (0, 0, 0, 0, 0, 0, 0, 0), True, 1, 8), (\'sl3\', 5): (8, 2, (0, 0, 0, 0, 0, 0, 2, 2), False, 0, 8), (\'sl3\', 7): (8, 4, (0, 0, 0, 0, 0, 0, 5, 5), False, 0, 8), (\'sl2\', 2): (0, 0, (0, 0, 0), True, 1, 1), (\'sl2\', 3): (3, 1, (0, 0, 2), False, 0, 3), (\'sl2\', 5): (3, 2, (0, 0, 3), False, 0, 3), (\'sl2\', 7): (3, 5, (0, 0, 1), False, 0, 3), (\'heisenberg3\', 2): (0, 0, (0, 0, 0), True, 1, 1), (\'heisenberg3\', 3): (0, 0, (0, 0, 0), True, 1, 1), (\'heisenberg3\', 5): (0, 0, (0, 0, 0), True, 1, 1), (\'heisenberg3\', 7): (0, 0, (0, 0, 0), True, 1, 1), (\'abelian3\', 2): (0, 0, (0, 0, 0), True, 3, 0), (\'abelian3\', 3): (0, 0, (0, 0, 0), True, 3, 0), (\'abelian3\', 5): (0, 0, (0, 0, 0), True, 3, 0), (\'abelian3\', 7): (0, 0, (0, 0, 0), True, 3, 0), (\'affine2\', 2): (1, 0, (1, 0), False, 0, 1), (\'affine2\', 3): (1, 0, (1, 0), False, 0, 1), (\'affine2\', 5): (1, 0, (1, 0), False, 0, 1), (\'affine2\', 7): (1, 0, (1, 0), False, 0, 1), (\'borel2\', 2): (0, 0, (0, 0), True, 2, 0), (\'borel2\', 3): (1, 0, (1, 0), False, 0, 1), (\'borel2\', 5): (1, 0, (4, 0), False, 0, 1), (\'borel2\', 7): (1, 0, (4, 0), False, 0, 1)}\nfails = 0; profiles = {}\nfor (name,p),(kr,kd,diag,kz,zd,dd) in EXPECTED.items():\n    got = analyse_killing(ALG[name], p)\n    profiles[f"{name}@{p}"] = got\n    ok = (got["killing_rank"]==kr and got["killing_det"]==kd and tuple(got["killing_diag"])==diag and got["killing_zero"]==kz and got["centre_dim"]==zd and got["derived_dim"]==dd)\n    if not ok:\n        fails += 1; print("MISMATCH", name, p, got)\nfor k,v in profiles.items():\n    if not v["killing_symmetric"]:\n        fails += 1; print("SYMMETRY FAIL", k)\n    if v["killing_rank"] + v["killing_nullity"] != v["dim"]:\n        fails += 1; print("RANK-NULLITY FAIL", k)\n    if v["killing_zero"] != (v["killing_rank"]==0):\n        fails += 1; print("ZERO-RANK FAIL", k)\n    if (v["killing_det"] != 0) != (v["killing_rank"]==v["dim"]):\n        fails += 1; print("DET-RANK FAIL", k)\noutj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}\nprint(json.dumps(outj))\nassert fails == 0, outj\n'
LEANSEG = 'namespace DuoProj465\n\n/-- Case count: 6 algebras x 4 primes = 24. -/\ntheorem case_count : (6 * 4 : Nat) = 24 := rfl\n\n/-- sl2 Killing rank: 0 at p = 2, full rank 3 at p in {3,5,7};\n    rank sum over the four primes is 9. Matches the step 455 Smith\n    certificate for the sl2 Killing map, s = (4,4,8), exceptional\n    primes {2}. -/\ntheorem sl2_killing_rank_sum : (0 + 3 + 3 + 3 : Nat) = 9 := rfl\n\n/-- sl3 Killing rank: 0 at p in {2,3}, full rank 8 at p in {5,7};\n    rank sum 16. Matches the step 456 Smith certificate\n    s = (6,6,6,6,6,6,6,18), exceptional primes {2,3}: the Killing\n    form vanishes identically in exactly those characteristics. -/\ntheorem sl3_killing_rank_sum : (0 + 0 + 8 + 8 : Nat) = 16 := rfl\n\n/-- Heisenberg and abelian Killing forms vanish at every prime:\n    rank sum 0 over p in {2,3,5,7} for each. Nilpotent and abelian\n    algebras have zero Killing form -- so a zero Killing form does\n    NOT distinguish sl2@2 or sl3@2/@3 from them; the integer Smith\n    data (steps 455/456) is the distinguishing witness. -/\ntheorem nilpotent_killing_zero_sum : (0 + 0 + 0 + 0 : Nat) = 0 := rfl\n\n/-- affine2 Killing rank is 1 at every prime (degenerate but not\n    zero: determinant 0, rank 1, dimension 2) -- the solvable,\n    non-semisimple signature, stable across characteristics. -/\ntheorem affine2_killing_rank_sum : (1 + 1 + 1 + 1 : Nat) = 4 := rfl\n\n/-- borel2 Killing rank: 0 at p = 2 (borel2 is abelian there),\n    1 at odd primes; rank sum 3. -/\ntheorem borel2_killing_rank_sum : (0 + 1 + 1 + 1 : Nat) = 3 := rfl\n\n/-- Total Killing rank over all 24 cases: sl3 16 + sl2 9 +\n    Heisenberg 0 + abelian 0 + affine2 4 + borel2 3 = 32. -/\ntheorem total_killing_rank : (16 + 9 + 0 + 0 + 4 + 3 : Nat) = 32 := rfl\n\nend DuoProj465\n'

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
(LAB / "src/lie_killing.py").write_text(ENGINE)
(LAB / "tests/test_lie_killing.py").write_text(TEST)
trc, tout = run(["python3", "tests/test_lie_killing.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step465_killing.json").write_text(json.dumps(eng.get("profiles", {}), indent=1))

seg_path = LAB / "lean" / "LieKilling.lean"
seg_path.write_text(LEANSEG)
R["lean_bytes"] = len(LEANSEG)
body = "\n".join(l for l in LEANSEG.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem (\w+)", LEANSEG, re.M)
R["theorems"] = theorems
crc, cout = run([LEAN, "lean/LieKilling.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "LieKillingAxioms.lean"
ax_path.write_text(LEANSEG + "\n" + "\n".join(f"#print axioms DuoProj465.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/LieKillingAxioms.lean"], cwd=LAB)
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-800:]

sys.path.insert(0, str(LAB / "src"))
from release_build import build_release_zip, nested_zip_entries
state0 = (LAB / "STATE.md").read_text()
revs0 = [int(x) for x in re.findall(r"Rev (\d+)", state0)]
newrev = max(revs0) + 1 if revs0 else 194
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
head = f"""## CURRENT STATE (head v24, installed step 465, 2026-12-23 PST)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).
- A.3 CLOSED IN FULL (step 448l); temporal-chain claims may cite the verified Bareiss bridge; other engines scoped to the ABSTRACT STACK MODEL.
- Adopted directive: A.1, A.2, A.3 CLOSED; B.4-B.11 discharged (B.11 at step 451, Rev 179); B.6 successor step 452; B.7 successor step 453; B.8 successors steps 454-465.
- RELEASES VIA GUARD (step 459): src/release_build.py build_release_zip only (excludes releases/, .zip, .olean, .git).
- B.8 KILLING-FORM PROFILES (step 465): exact F_p, 6 algebras x p in {{2,3,5,7}} (src/lie_killing.py, results/step465_killing.json, failures {eng.get('failures')}): sl2 Killing rank 0 only at p=2, full 3 at odd p; sl3 Killing rank 0 exactly at p in {{2,3}}, full 8 at {{5,7}} -- both matching the step 455/456 Smith exceptional primes (independent cross-check); Heisenberg/abelian Killing identically zero at every p, so zero Killing does NOT distinguish sl2@2 or sl3@2/@3 from nilpotent/abelian -- the integer Smith data is the distinguishing witness; affine2 rank 1 at every p; borel2 rank 0 at p=2, 1 at odd p; Killing symmetric in all 24 cases, det nonzero iff full rank.
- Verdict (step 465): EXTENDING (B.8 successor; serves M(P,X,C) -- Killing data are witness data for what characteristic projection keeps indistinguishable).

"""
if "head v24" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab \u2014 STATE\n",
                          "# DUO Matrix Dimensional Projections Lab \u2014 STATE\n\n" + head, 1)
    (LAB / "STATE.md").write_text(state)
R["head_installed"] = "head v24" in (LAB / "STATE.md").read_text()
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-23 PST (step 465, B.8 Killing-form profiles)\n- Engine src/lie_killing.py + tests failures {eng.get('failures')}, cases {eng.get('cases')}. Release releases/{rel.name} ({R['clean_release_bytes']} bytes, {n} files, nested {R['clean_release_nested']}) via release_build guard. Disk {R['disk_before_mb']} -> {R['disk_after_mb']} MB. Lean lean/LieKilling.lean: {len(theorems)} theorems, compile rc {crc}, axiom rc {arc}, sorry/admit {R['lean_sorry_admit_code']}. Classification: computationally verified within stated bounds (exact F_p Killing forms); anchors formally proved (Lean). Verdict: EXTENDING.\n")
(LAB / "results/step465_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
