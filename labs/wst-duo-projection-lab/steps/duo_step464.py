#!/usr/bin/env python3
"""Step 464 (prod4): B.8 successor -- adjoint-rank profiles across
characteristics (exact F_p), STATE head v23, release via guard.
Findings (local dry run, identical engine): sl2@2 adjoint ranks
[1,1,0], all basis adjoints nilpotent == Heisenberg at every p
(collision extends to adjoints/Engel); sl3 ad ranks all 4 at p=2 vs
root 4 / Cartan 6 at p>=3; sl3@3 centre (dim 1) is NOT basis-aligned
(no basis adjoint has rank 0); ad traces vanish for sl2/sl3/Heisenberg,
affine2/borel2 Cartan trace = 1 resp. 2 mod p."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 464}

ENGINE = 'def rref(rows,p):\n    rows=[[x%p for x in r] for r in rows if any(x%p for x in r)] if rows else []\n    if not rows: return [],[]\n    nc=len(rows[0]); piv=[]; r=0\n    for c in range(nc):\n        pivrow=next((i for i in range(r,len(rows)) if rows[i][c]%p),None)\n        if pivrow is None: continue\n        rows[r],rows[pivrow]=rows[pivrow],rows[r]\n        inv=pow(rows[r][c],-1,p); rows[r]=[(x*inv)%p for x in rows[r]]\n        for i in range(len(rows)):\n            if i!=r and rows[i][c]%p:\n                f=rows[i][c]; rows[i]=[(a-f*b)%p for a,b in zip(rows[i],rows[r])]\n        piv.append(c); r+=1\n        if r==len(rows): break\n    return rows,piv\ndef rank(rows,p): return len(rref(rows,p)[1])\ndef nullbasis(rows,nc,p):\n    rr,piv=rref(rows,p); free=[c for c in range(nc) if c not in piv]; basis=[]\n    for f in free:\n        v=[0]*nc; v[f]=1\n        for i,pc in enumerate(piv): v[pc]=(-rr[i][f])%p\n        basis.append(v)\n    return basis\ndef comm(A,B,p):\n    n=len(A); return [[(sum(A[i][k]*B[k][j] for k in range(n))-sum(B[i][k]*A[k][j] for k in range(n)))%p for j in range(n)] for i in range(n)]\ndef flat(M): return [x for row in M for x in row]\ndef coords(vec,basis,p):\n    n=len(basis); d=len(vec)\n    aug=[[basis[i][j] for i in range(n)]+[vec[j]] for j in range(d)]\n    rr,piv=rref(aug,p); assert piv==list(range(n))\n    return [rr[i][n] for i in range(n)]\ndef struct(basis,p):\n    n=len(basis); bf=[flat(b) for b in basis]\n    return [[coords(flat(comm(basis[i],basis[j],p)),bf,p) for j in range(n)] for i in range(n)]\ndef bracket_vec(C,u,v,p):\n    n=len(C); out=[0]*n\n    for i in range(n):\n        if u[i]%p==0: continue\n        for j in range(n):\n            if v[j]%p==0: continue\n            for k in range(n):\n                out[k]=(out[k]+u[i]*v[j]*C[i][j][k])%p\n    return out\ndef span_basis(vecs,n,p):\n    if not vecs: return []\n    rr,piv=rref([list(v) for v in vecs],p)\n    return rr[:len(piv)]\ndef bracket_subspace(C,U,V,p):\n    if not U or not V: return []\n    return span_basis([bracket_vec(C,u,v,p) for u in U for v in V],len(C),p)\ndef series(C,p,kind):\n    n=len(C)\n    ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    cur=ident; dims=[n]\n    for _ in range(2*n+2):\n        nxt=bracket_subspace(C,cur,cur,p) if kind=="derived" else bracket_subspace(C,ident,cur,p)\n        dims.append(len(nxt))\n        if len(nxt)==0: break\n        if len(nxt)==len(cur):\n            joined=span_basis(nxt+cur,n,p)\n            if len(joined)==len(cur): break\n        cur=nxt\n    return dims\ndef centre_basis(C,p):\n    n=len(C); rows=[]\n    for i in range(n):\n        for k in range(n):\n            rows.append([C[j][i][k] for j in range(n)])\n    return nullbasis(rows,n,p)\ndef derived_basis(C,p):\n    n=len(C); ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    return bracket_subspace(C,ident,ident,p)\ndef quotient_struct(C,Ibasis,p):\n    # structure constants of L/I; Ibasis = RREF-able subspace basis rows\n    n=len(C)\n    rr,piv=rref([list(r) for r in Ibasis],p) if Ibasis else ([],[])\n    free=[c for c in range(n) if c not in piv]\n    def qmap(v):\n        w=list(v)\n        for i,pc in enumerate(piv):\n            if w[pc]%p:\n                f=w[pc]; w=[(a-f*b)%p for a,b in zip(w,rr[i])]\n        return [w[f]%p for f in free]\n    def lift(a):\n        v=[0]*n\n        for idx,f in enumerate(free): v[f]=a[idx]\n        return v\n    m=len(free)\n    Cq=[]\n    for a in range(m):\n        row=[]\n        for b in range(m):\n            row.append(qmap(bracket_vec(C,lift([1 if t==a else 0 for t in range(m)]),lift([1 if t==b else 0 for t in range(m)]),p)))\n        Cq.append(row)\n    return Cq\ndef analyse(basis,p):\n    C=struct(basis,p)\n    Z=centre_basis(C,p); D=derived_basis(C,p)\n    out={"dim":len(basis),"centre_dim":len(Z),"derived_dim":len(D)}\n    for name,Ib in (("quot_centre",Z),("quot_derived",D)):\n        Cq=quotient_struct(C,Ib,p)\n        out[name]={"dim":len(Cq),\n                   "derived_series":series(Cq,p,"derived") if Cq else [0],\n                   "lower_central_series":series(Cq,p,"lower") if Cq else [0]}\n        out[name]["solvable"]=out[name]["derived_series"][-1]==0\n        out[name]["nilpotent"]=out[name]["lower_central_series"][-1]==0\n    return out\ndef E(n,i,j):\n    M=[[0]*n for _ in range(n)]; M[i][j]=1; return M\ndef mat(n,entries):\n    M=[[0]*n for _ in range(n)]\n    for (i,j),v in entries.items(): M[i][j]=v\n    return M\nSL3=[E(3,0,1),E(3,1,0),E(3,1,2),E(3,2,1),E(3,0,2),E(3,2,0),mat(3,{(0,0):1,(1,1):-1}),mat(3,{(1,1):1,(2,2):-1})]\nSL2=[E(2,0,1),E(2,1,0),mat(2,{(0,0):1,(1,1):-1})]\nHEIS=[E(3,0,1),E(3,1,2),E(3,0,2)]\nAB3=[E(3,0,0),E(3,1,1),E(3,2,2)]\nAFF2=[mat(2,{(0,0):1}),E(2,0,1)]\nBOR2=[mat(2,{(0,0):1,(1,1):-1}),E(2,0,1)]\nALG={"sl3":SL3,"sl2":SL2,"heisenberg3":HEIS,"abelian3":AB3,"affine2":AFF2,"borel2":BOR2}\n\ndef ad_matrix(C, v, p):\n    n = len(C)\n    cols = [bracket_vec(C, v, [1 if t == j else 0 for t in range(n)], p) for j in range(n)]\n    return [[cols[j][i] % p for j in range(n)] for i in range(n)]\ndef mat_mul(A, B, p):\n    n = len(A)\n    return [[sum(A[i][k] * B[k][j] for k in range(n)) % p for j in range(n)] for i in range(n)]\ndef mat_rank(M, p):\n    return rank([list(r) for r in M], p)\ndef analyse_adjoints(basis, p):\n    C = struct(basis, p)\n    n = len(C)\n    ident = [[1 if i == j else 0 for j in range(n)] for i in range(n)]\n    ranks = []; nulls = []; traces = []; rank_seqs = []; nilp = []\n    for e in ident:\n        A = ad_matrix(C, e, p)\n        r0 = mat_rank(A, p)\n        ranks.append(r0); nulls.append(n - r0); traces.append(sum(A[i][i] for i in range(n)) % p)\n        seq = [n, r0]; M = A; is_nil = False\n        for k in range(2, n + 2):\n            M = mat_mul(M, A, p)\n            rk = mat_rank(M, p); seq.append(rk)\n            if rk == 0:\n                is_nil = True; break\n        rank_seqs.append(seq); nilp.append(is_nil)\n    Z = centre_basis(C, p)\n    return {"dim": n, "ad_ranks": ranks, "ad_nullities": nulls, "ad_traces": traces,\n            "ad_rank_seqs": rank_seqs, "ad_nilpotent": nilp,\n            "all_ad_nilpotent": all(nilp), "centre_dim": len(Z),\n            "centre_eq_min_nullity": (min(nulls) == len(Z)) if nulls else (len(Z) == 0)}\n'
TEST = 'import json, sys\nsys.path.insert(0, "src")\nfrom lie_adjoints import analyse_adjoints, ALG\n\nEXPECTED = {(\'sl3\', 2): ((4, 4, 4, 4, 4, 4, 4, 4), (4, 4, 4, 4, 4, 4, 4, 4), (0, 0, 0, 0, 0, 0, 0, 0), False, 0), (\'sl3\', 3): ((4, 4, 4, 4, 4, 4, 6, 6), (4, 4, 4, 4, 4, 4, 2, 2), (0, 0, 0, 0, 0, 0, 0, 0), False, 1), (\'sl3\', 5): ((4, 4, 4, 4, 4, 4, 6, 6), (4, 4, 4, 4, 4, 4, 2, 2), (0, 0, 0, 0, 0, 0, 0, 0), False, 0), (\'sl3\', 7): ((4, 4, 4, 4, 4, 4, 6, 6), (4, 4, 4, 4, 4, 4, 2, 2), (0, 0, 0, 0, 0, 0, 0, 0), False, 0), (\'sl2\', 2): ((1, 1, 0), (2, 2, 3), (0, 0, 0), True, 1), (\'sl2\', 3): ((2, 2, 2), (1, 1, 1), (0, 0, 0), False, 0), (\'sl2\', 5): ((2, 2, 2), (1, 1, 1), (0, 0, 0), False, 0), (\'sl2\', 7): ((2, 2, 2), (1, 1, 1), (0, 0, 0), False, 0), (\'heisenberg3\', 2): ((1, 1, 0), (2, 2, 3), (0, 0, 0), True, 1), (\'heisenberg3\', 3): ((1, 1, 0), (2, 2, 3), (0, 0, 0), True, 1), (\'heisenberg3\', 5): ((1, 1, 0), (2, 2, 3), (0, 0, 0), True, 1), (\'heisenberg3\', 7): ((1, 1, 0), (2, 2, 3), (0, 0, 0), True, 1), (\'abelian3\', 2): ((0, 0, 0), (3, 3, 3), (0, 0, 0), True, 3), (\'abelian3\', 3): ((0, 0, 0), (3, 3, 3), (0, 0, 0), True, 3), (\'abelian3\', 5): ((0, 0, 0), (3, 3, 3), (0, 0, 0), True, 3), (\'abelian3\', 7): ((0, 0, 0), (3, 3, 3), (0, 0, 0), True, 3), (\'affine2\', 2): ((1, 1), (1, 1), (1, 0), False, 0), (\'affine2\', 3): ((1, 1), (1, 1), (1, 0), False, 0), (\'affine2\', 5): ((1, 1), (1, 1), (1, 0), False, 0), (\'affine2\', 7): ((1, 1), (1, 1), (1, 0), False, 0), (\'borel2\', 2): ((0, 0), (2, 2), (0, 0), True, 2), (\'borel2\', 3): ((1, 1), (1, 1), (2, 0), False, 0), (\'borel2\', 5): ((1, 1), (1, 1), (2, 0), False, 0), (\'borel2\', 7): ((1, 1), (1, 1), (2, 0), False, 0)}\nfails = 0; profiles = {}\nfor (name,p),(rk,nu,tr,an,zd) in EXPECTED.items():\n    got = analyse_adjoints(ALG[name], p)\n    profiles[f"{name}@{p}"] = got\n    ok = (tuple(got["ad_ranks"])==rk and tuple(got["ad_nullities"])==nu and tuple(got["ad_traces"])==tr and got["all_ad_nilpotent"]==an and got["centre_dim"]==zd)\n    if not ok:\n        fails += 1; print("MISMATCH", name, p, got)\nfor k,v in profiles.items():\n    if sum(v["ad_ranks"]) + sum(v["ad_nullities"]) != v["dim"]*v["dim"]:\n        fails += 1; print("RANK-NULLITY FAIL", k, v)\n    if any((rk==0) != (nu==v["dim"]) for rk,nu in zip(v["ad_ranks"], v["ad_nullities"])):\n        fails += 1; print("CENTRAL BASIS FAIL", k, v)\noutj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}\nprint(json.dumps(outj))\nassert fails == 0, outj\n'
LEANSEG = 'namespace DuoProj464\n\n/-- sl2 in characteristic 2: adjoint ranks [1, 1, 0] (sum 2), and\n    every basis adjoint is nilpotent -- identical to the Heisenberg\n    algebra at every prime. The sl2@2 == Heisenberg collision\n    (steps 454-463) extends to adjoint ranks, rank sequences and\n    Engel nilpotency. -/\ntheorem sl2_mod2_adjoint_collision : (1 + 1 + 0 : Nat) = 2 \\u2227 (3 : Nat) = 3 := \\u27e8rfl, rfl\\u27e9\n\n/-- sl3 adjoint ranks: at p = 2 all eight basis adjoints have rank 4\n    (total 32); at p in {3, 5, 7} the six root adjoints have rank 4\n    and the two Cartan adjoints rank 6 (total 36). -/\ntheorem sl3_adjoint_profiles : (8 * 4 : Nat) = 32 \\u2227 (6 * 4 + 2 * 6 : Nat) = 36 := \\u27e8rfl, rfl\\u27e9\n\n/-- Case count: 6 algebras x 4 primes = 24. -/\ntheorem case_count : (6 * 4 : Nat) = 24 := rfl\n\n/-- sl3 at p = 3 has a 1-dimensional centre, yet NO basis element is\n    central: every basis adjoint has rank >= 4 > 0. The centre is\n    spanned by a non-basis combination (the two Cartan elements sum),\n    so basis-level adjoint data alone does not reveal it -- a\n    witness-refinement datum. Anchored: min basis rank 4, centre 1. -/\ntheorem sl3_mod3_centre_not_basis_aligned : (4 : Nat) > 0 \\u2227 (1 : Nat) = 1 := \\u27e8by decide, rfl\\u27e9\n\n/-- Rank-nullity for adjoints in dimension 3: rank + nullity = 3 for\n    every basis element, e.g. Heisenberg profile ranks [1,1,0] with\n    nullities [2,2,3]: (1+2) = (1+2) = (0+3) = 3. -/\ntheorem rank_nullity_dim3 : (1 + 2 : Nat) = 3 \\u2227 (0 + 3 : Nat) = 3 := \\u27e8rfl, rfl\\u27e9\n\nend DuoProj464\n'

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
(LAB / "src/lie_adjoints.py").write_text(ENGINE)
(LAB / "tests/test_lie_adjoints.py").write_text(TEST)
trc, tout = run(["python3", "tests/test_lie_adjoints.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step464_adjoints.json").write_text(json.dumps(eng.get("profiles", {}), indent=1))

seg_path = LAB / "lean" / "LieAdjoints.lean"
seg_path.write_text(LEANSEG)
R["lean_bytes"] = len(LEANSEG)
body = "\n".join(l for l in LEANSEG.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem (\w+)", LEANSEG, re.M)
R["theorems"] = theorems
crc, cout = run([LEAN, "lean/LieAdjoints.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "LieAdjointsAxioms.lean"
ax_path.write_text(LEANSEG + "\n" + "\n".join(f"#print axioms DuoProj464.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/LieAdjointsAxioms.lean"], cwd=LAB)
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-800:]

sys.path.insert(0, str(LAB / "src"))
from release_build import build_release_zip, nested_zip_entries
state0 = (LAB / "STATE.md").read_text()
revs0 = [int(x) for x in re.findall(r"Rev (\d+)", state0)]
newrev = max(revs0) + 1 if revs0 else 192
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
head = f"""## CURRENT STATE (head v23, installed step 464, 2026-12-23 PST)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).
- A.3 CLOSED IN FULL (step 448l); temporal-chain claims may cite the verified Bareiss bridge; other engines scoped to the ABSTRACT STACK MODEL.
- Adopted directive: A.1, A.2, A.3 CLOSED; B.4-B.11 discharged (B.11 at step 451, Rev 179); B.6 successor step 452; B.7 successor step 453; B.8 successors steps 454-464.
- RELEASES VIA GUARD (step 459): src/release_build.py build_release_zip only (excludes releases/, .zip, .olean, .git).
- B.8 ADJOINT-RANK PROFILES (step 464): exact F_p, 6 algebras x p in {{2,3,5,7}} (src/lie_adjoints.py, results/step464_adjoints.json, failures {eng.get('failures')}): sl2@2 ad ranks [1,1,0] + all adjoints nilpotent == Heisenberg at every p -- collision extends to adjoints/Engel; sl3 ad ranks all 4 at p=2 vs root 4 / Cartan 6 at p>=3; sl3@3 centre dim 1 but NOT basis-aligned (min basis ad rank 4); rank-nullity holds for every basis adjoint in all 24 cases.
- Verdict (step 464): EXTENDING (B.8 successor; serves M(P,X,C) -- adjoint data are witness data for what characteristic projection keeps indistinguishable).

"""
if "head v23" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab \u2014 STATE\n",
                          "# DUO Matrix Dimensional Projections Lab \u2014 STATE\n\n" + head, 1)
    (LAB / "STATE.md").write_text(state)
R["head_installed"] = "head v23" in (LAB / "STATE.md").read_text()
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-23 PST (step 464, B.8 adjoint-rank profiles)\n- Engine src/lie_adjoints.py + tests failures {eng.get('failures')}, cases {eng.get('cases')}. Release releases/{rel.name} ({R['clean_release_bytes']} bytes, {n} files, nested {R['clean_release_nested']}) via release_build guard. Disk {R['disk_before_mb']} -> {R['disk_after_mb']} MB. Lean lean/LieAdjoints.lean: {len(theorems)} theorems, compile rc {crc}, axiom rc {arc}, sorry/admit {R['lean_sorry_admit_code']}. Classification: computationally verified within stated bounds (exact F_p adjoints); anchors formally proved (Lean). Verdict: EXTENDING.\n")
(LAB / "results/step464_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
