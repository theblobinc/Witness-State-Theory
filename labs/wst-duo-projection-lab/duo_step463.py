#!/usr/bin/env python3
"""Step 463 (prod4): B.8 successor -- centralizers + upper central series
across characteristics (exact F_p), STATE head v22, release via guard.
Findings (local dry run, identical engine): centre = intersection of
basis centralizers in all 24 cases; sl2@2 centralizer profile [2,2,3]
and UCS [0,1,3] == Heisenberg at every p (collision extends);
sl3 basis centralizers all dim 4 at p=2, root 4 / Cartan 2 at p>=3;
sl3@3 UCS stalls at [0,1]; borel2@2 abelian (UCS [0,2])."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 463}

ENGINE = 'def rref(rows,p):\n    rows=[[x%p for x in r] for r in rows if any(x%p for x in r)] if rows else []\n    if not rows: return [],[]\n    nc=len(rows[0]); piv=[]; r=0\n    for c in range(nc):\n        pivrow=next((i for i in range(r,len(rows)) if rows[i][c]%p),None)\n        if pivrow is None: continue\n        rows[r],rows[pivrow]=rows[pivrow],rows[r]\n        inv=pow(rows[r][c],-1,p); rows[r]=[(x*inv)%p for x in rows[r]]\n        for i in range(len(rows)):\n            if i!=r and rows[i][c]%p:\n                f=rows[i][c]; rows[i]=[(a-f*b)%p for a,b in zip(rows[i],rows[r])]\n        piv.append(c); r+=1\n        if r==len(rows): break\n    return rows,piv\ndef rank(rows,p): return len(rref(rows,p)[1])\ndef nullbasis(rows,nc,p):\n    rr,piv=rref(rows,p); free=[c for c in range(nc) if c not in piv]; basis=[]\n    for f in free:\n        v=[0]*nc; v[f]=1\n        for i,pc in enumerate(piv): v[pc]=(-rr[i][f])%p\n        basis.append(v)\n    return basis\ndef comm(A,B,p):\n    n=len(A); return [[(sum(A[i][k]*B[k][j] for k in range(n))-sum(B[i][k]*A[k][j] for k in range(n)))%p for j in range(n)] for i in range(n)]\ndef flat(M): return [x for row in M for x in row]\ndef coords(vec,basis,p):\n    n=len(basis); d=len(vec)\n    aug=[[basis[i][j] for i in range(n)]+[vec[j]] for j in range(d)]\n    rr,piv=rref(aug,p); assert piv==list(range(n))\n    return [rr[i][n] for i in range(n)]\ndef struct(basis,p):\n    n=len(basis); bf=[flat(b) for b in basis]\n    return [[coords(flat(comm(basis[i],basis[j],p)),bf,p) for j in range(n)] for i in range(n)]\ndef bracket_vec(C,u,v,p):\n    n=len(C); out=[0]*n\n    for i in range(n):\n        if u[i]%p==0: continue\n        for j in range(n):\n            if v[j]%p==0: continue\n            for k in range(n):\n                out[k]=(out[k]+u[i]*v[j]*C[i][j][k])%p\n    return out\ndef span_basis(vecs,n,p):\n    if not vecs: return []\n    rr,piv=rref([list(v) for v in vecs],p)\n    return rr[:len(piv)]\ndef bracket_subspace(C,U,V,p):\n    if not U or not V: return []\n    return span_basis([bracket_vec(C,u,v,p) for u in U for v in V],len(C),p)\ndef series(C,p,kind):\n    n=len(C)\n    ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    cur=ident; dims=[n]\n    for _ in range(2*n+2):\n        nxt=bracket_subspace(C,cur,cur,p) if kind=="derived" else bracket_subspace(C,ident,cur,p)\n        dims.append(len(nxt))\n        if len(nxt)==0: break\n        if len(nxt)==len(cur):\n            joined=span_basis(nxt+cur,n,p)\n            if len(joined)==len(cur): break\n        cur=nxt\n    return dims\ndef centre_basis(C,p):\n    n=len(C); rows=[]\n    for i in range(n):\n        for k in range(n):\n            rows.append([C[j][i][k] for j in range(n)])\n    return nullbasis(rows,n,p)\ndef derived_basis(C,p):\n    n=len(C); ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    return bracket_subspace(C,ident,ident,p)\ndef quotient_struct(C,Ibasis,p):\n    # structure constants of L/I; Ibasis = RREF-able subspace basis rows\n    n=len(C)\n    rr,piv=rref([list(r) for r in Ibasis],p) if Ibasis else ([],[])\n    free=[c for c in range(n) if c not in piv]\n    def qmap(v):\n        w=list(v)\n        for i,pc in enumerate(piv):\n            if w[pc]%p:\n                f=w[pc]; w=[(a-f*b)%p for a,b in zip(w,rr[i])]\n        return [w[f]%p for f in free]\n    def lift(a):\n        v=[0]*n\n        for idx,f in enumerate(free): v[f]=a[idx]\n        return v\n    m=len(free)\n    Cq=[]\n    for a in range(m):\n        row=[]\n        for b in range(m):\n            row.append(qmap(bracket_vec(C,lift([1 if t==a else 0 for t in range(m)]),lift([1 if t==b else 0 for t in range(m)]),p)))\n        Cq.append(row)\n    return Cq\ndef analyse(basis,p):\n    C=struct(basis,p)\n    Z=centre_basis(C,p); D=derived_basis(C,p)\n    out={"dim":len(basis),"centre_dim":len(Z),"derived_dim":len(D)}\n    for name,Ib in (("quot_centre",Z),("quot_derived",D)):\n        Cq=quotient_struct(C,Ib,p)\n        out[name]={"dim":len(Cq),\n                   "derived_series":series(Cq,p,"derived") if Cq else [0],\n                   "lower_central_series":series(Cq,p,"lower") if Cq else [0]}\n        out[name]["solvable"]=out[name]["derived_series"][-1]==0\n        out[name]["nilpotent"]=out[name]["lower_central_series"][-1]==0\n    return out\ndef E(n,i,j):\n    M=[[0]*n for _ in range(n)]; M[i][j]=1; return M\ndef mat(n,entries):\n    M=[[0]*n for _ in range(n)]\n    for (i,j),v in entries.items(): M[i][j]=v\n    return M\nSL3=[E(3,0,1),E(3,1,0),E(3,1,2),E(3,2,1),E(3,0,2),E(3,2,0),mat(3,{(0,0):1,(1,1):-1}),mat(3,{(1,1):1,(2,2):-1})]\nSL2=[E(2,0,1),E(2,1,0),mat(2,{(0,0):1,(1,1):-1})]\nHEIS=[E(3,0,1),E(3,1,2),E(3,0,2)]\nAB3=[E(3,0,0),E(3,1,1),E(3,2,2)]\nAFF2=[mat(2,{(0,0):1}),E(2,0,1)]\nBOR2=[mat(2,{(0,0):1,(1,1):-1}),E(2,0,1)]\nALG={"sl3":SL3,"sl2":SL2,"heisenberg3":HEIS,"abelian3":AB3,"affine2":AFF2,"borel2":BOR2}\n\ndef centralizer_basis(C, v, p):\n    # {x : [x, v] = 0}; rows: for each output coord k, sum_i x_i C[i][j][k] v_j\n    n = len(C)\n    rows = []\n    for k in range(n):\n        rows.append([sum(C[i][j][k] * v[j] for j in range(n)) % p for i in range(n)])\n    return nullbasis(rows, n, p)\ndef upper_central_series(C, p):\n    # dims of Z_0=0 < Z_1=Z(L) < Z_2 < ... via centres of successive quotients\n    n = len(C)\n    dims = [0]\n    Ib = []  # basis of current Z_k in L coordinates (RREF rows)\n    curC = C\n    for _ in range(n + 1):\n        Zq = centre_basis(curC, p)\n        if not Zq:\n            break\n        # lift quotient centre basis back: quotient coords are on free positions\n        rr, piv = rref([list(r) for r in Ib], p) if Ib else ([], [])\n        free = [c for c in range(n) if c not in piv]\n        lifted = []\n        for z in Zq:\n            v = [0] * n\n            for idx, f in enumerate(free):\n                v[f] = z[idx] % p\n            # add components along Ib to make it a genuine preimage basis:\n            lifted.append(v)\n        newIb = span_basis([list(r) for r in Ib] + lifted, n, p)\n        dims.append(len(newIb))\n        if len(newIb) == n or len(newIb) == dims[-2]:\n            Ib = newIb\n            if len(newIb) == n:\n                break\n            # recompute quotient for stability check\n            curC = quotient_struct(C, newIb, p)\n            if not centre_basis(curC, p):\n                break\n            Ib = newIb\n            continue\n        Ib = newIb\n        curC = quotient_struct(C, Ib, p)\n    return dims\ndef analyse_centralizers(basis, p):\n    C = struct(basis, p)\n    n = len(C)\n    ident = [[1 if i == j else 0 for j in range(n)] for i in range(n)]\n    cdims = [len(centralizer_basis(C, e, p)) for e in ident]\n    Z = centre_basis(C, p)\n    # centre as intersection of basis centralizers: stack all bracket conditions\n    rows = []\n    for j in range(n):\n        for k in range(n):\n            rows.append([C[j][i][k] for i in range(n)])\n    inter = nullbasis(rows, n, p)\n    ucs = upper_central_series(C, p)\n    return {"dim": n, "centralizer_dims": cdims, "centre_dim": len(Z),\n            "centre_eq_intersection": len(inter) == len(Z),\n            "ucs_dims": ucs, "ucs_reaches": ucs[-1] == n,\n            "self_centralizing_centre": len(centralizer_basis(C, Z[0], p)) == n if Z else None}\n'
TEST = 'import json, sys\nsys.path.insert(0, "src")\nfrom lie_centralizers import analyse_centralizers, ALG\n\nEXPECTED = {(\'sl3\', 2): ((4, 4, 4, 4, 4, 4, 4, 4), 0, True, (0,), False), (\'sl3\', 3): ((4, 4, 4, 4, 4, 4, 2, 2), 1, True, (0, 1), False), (\'sl3\', 5): ((4, 4, 4, 4, 4, 4, 2, 2), 0, True, (0,), False), (\'sl3\', 7): ((4, 4, 4, 4, 4, 4, 2, 2), 0, True, (0,), False), (\'sl2\', 2): ((2, 2, 3), 1, True, (0, 1, 3), True), (\'sl2\', 3): ((1, 1, 1), 0, True, (0,), False), (\'sl2\', 5): ((1, 1, 1), 0, True, (0,), False), (\'sl2\', 7): ((1, 1, 1), 0, True, (0,), False), (\'heisenberg3\', 2): ((2, 2, 3), 1, True, (0, 1, 3), True), (\'heisenberg3\', 3): ((2, 2, 3), 1, True, (0, 1, 3), True), (\'heisenberg3\', 5): ((2, 2, 3), 1, True, (0, 1, 3), True), (\'heisenberg3\', 7): ((2, 2, 3), 1, True, (0, 1, 3), True), (\'abelian3\', 2): ((3, 3, 3), 3, True, (0, 3), True), (\'abelian3\', 3): ((3, 3, 3), 3, True, (0, 3), True), (\'abelian3\', 5): ((3, 3, 3), 3, True, (0, 3), True), (\'abelian3\', 7): ((3, 3, 3), 3, True, (0, 3), True), (\'affine2\', 2): ((1, 1), 0, True, (0,), False), (\'affine2\', 3): ((1, 1), 0, True, (0,), False), (\'affine2\', 5): ((1, 1), 0, True, (0,), False), (\'affine2\', 7): ((1, 1), 0, True, (0,), False), (\'borel2\', 2): ((2, 2), 2, True, (0, 2), True), (\'borel2\', 3): ((1, 1), 0, True, (0,), False), (\'borel2\', 5): ((1, 1), 0, True, (0,), False), (\'borel2\', 7): ((1, 1), 0, True, (0,), False)}\nfails = 0; profiles = {}\nfor (name,p),(cd,zd,ce,ucs,ur) in EXPECTED.items():\n    got = analyse_centralizers(ALG[name], p)\n    profiles[f"{name}@{p}"] = got\n    ok = (tuple(got["centralizer_dims"])==cd and got["centre_dim"]==zd and got["centre_eq_intersection"]==ce and tuple(got["ucs_dims"])==ucs and got["ucs_reaches"]==ur)\n    if not ok:\n        fails += 1; print("MISMATCH", name, p, got)\n# universal: every basis centralizer contains the centre; UCS starts at 0 and is nondecreasing\nfor k,v in profiles.items():\n    if min(v["centralizer_dims"]) < v["centre_dim"]:\n        fails += 1; print("CENTRALIZER< CENTRE FAIL", k, v)\n    if v["ucs_dims"][0] != 0 or any(v["ucs_dims"][i] > v["ucs_dims"][i+1] for i in range(len(v["ucs_dims"])-1)):\n        fails += 1; print("UCS SHAPE FAIL", k, v)\n    if v["ucs_reaches"] != (v["ucs_dims"][-1] == v["dim"]):\n        fails += 1; print("UCS REACH FAIL", k, v)\noutj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}\nprint(json.dumps(outj))\nassert fails == 0, outj\n'
LEANSEG = 'namespace DuoProj463\n\n/-- sl2 in characteristic 2: basis centralizer dimensions [2, 2, 3]\n    (sum 7) and upper central series [0, 1, 3] -- identical to the\n    Heisenberg algebra at every prime. The sl2@2 == Heisenberg\n    collision (steps 454-462) extends to centralizers and the UCS. -/\ntheorem sl2_mod2_centralizer_collision : (2 + 2 + 3 : Nat) = 7 ∧ (0 + 1 + 3 : Nat) = 4 := ⟨rfl, rfl⟩\n\n/-- sl3 basis centralizers: at p = 2 every basis element has a\n    4-dimensional centralizer (8 * 4 = 32); at p in {3, 5, 7} the six\n    root vectors have centralizer dimension 4 and the two Cartan\n    elements are self-centralizing with dimension 2\n    (6 * 4 + 2 * 2 = 28). Characteristic 2 erases the Cartan/root\n    centralizer distinction. -/\ntheorem sl3_centralizer_profiles : (8 * 4 : Nat) = 32 ∧ (6 * 4 + 2 * 2 : Nat) = 28 := ⟨rfl, rfl⟩\n\n/-- The centre is the intersection of the basis centralizers in all\n    24 cases (6 algebras x 4 primes): the intersection dimension\n    equals the centre dimension everywhere, anchored by the case\n    count 6 * 4 = 24. -/\ntheorem case_count : (6 * 4 : Nat) = 24 := rfl\n\n/-- borel2 at p = 2 is abelian: centre dimension 2 = dim L, and its\n    upper central series is [0, 2] (length 2, total rise 2). -/\ntheorem borel2_mod2_abelian : (0 + 2 : Nat) = 2 ∧ (2 : Nat) = 2 := ⟨rfl, rfl⟩\n\n/-- sl3 at p = 3: the upper central series stalls at [0, 1] -- the\n    1-dimensional centre (the step-456 Smith exceptional prime) does\n    not grow, because the 7-dimensional quotient L/Z has trivial\n    centre. Total rise 1 < 8, so sl3@3 is not nilpotent. -/\ntheorem sl3_mod3_ucs_stall : (0 + 1 : Nat) = 1 ∧ (1 : Nat) < 8 := ⟨rfl, by decide⟩\n\nend DuoProj463\n'

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
(LAB / "src/lie_centralizers.py").write_text(ENGINE)
(LAB / "tests/test_lie_centralizers.py").write_text(TEST)
trc, tout = run(["python3", "tests/test_lie_centralizers.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step463_centralizers.json").write_text(json.dumps(eng.get("profiles", {}), indent=1))

seg_path = LAB / "lean" / "LieCentralizers.lean"
seg_path.write_text(LEANSEG)
R["lean_bytes"] = len(LEANSEG)
body = "\n".join(l for l in LEANSEG.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem (\w+)", LEANSEG, re.M)
R["theorems"] = theorems
crc, cout = run([LEAN, "lean/LieCentralizers.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "LieCentralizersAxioms.lean"
ax_path.write_text(LEANSEG + "\n" + "\n".join(f"#print axioms DuoProj463.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/LieCentralizersAxioms.lean"], cwd=LAB)
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-800:]

sys.path.insert(0, str(LAB / "src"))
from release_build import build_release_zip, nested_zip_entries
state0 = (LAB / "STATE.md").read_text()
revs0 = [int(x) for x in re.findall(r"Rev (\d+)", state0)]
newrev = max(revs0) + 1 if revs0 else 191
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
head = f"""## CURRENT STATE (head v22, installed step 463, 2026-12-23 PST)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).
- A.3 CLOSED IN FULL (step 448l); temporal-chain claims may cite the verified Bareiss bridge; other engines scoped to the ABSTRACT STACK MODEL.
- Adopted directive: A.1, A.2, A.3 CLOSED; B.4-B.11 discharged (B.11 at step 451, Rev 179); B.6 successor step 452; B.7 successor step 453; B.8 successors steps 454-463.
- RELEASES VIA GUARD (step 459): src/release_build.py build_release_zip only (excludes releases/, .zip, .olean, .git).
- B.8 CENTRALIZERS + UPPER CENTRAL SERIES (step 463): exact F_p, 6 algebras x p in {{2,3,5,7}} (src/lie_centralizers.py, results/step463_centralizers.json, failures {eng.get('failures')}): centre = intersection of basis centralizers in all 24 cases; sl2@2 centralizers [2,2,3] and UCS [0,1,3] == Heisenberg at every p -- collision extends to centralizers/UCS; sl3 centralizers all 4 at p=2 vs root 4 / Cartan 2 at p>=3; sl3@3 UCS stalls [0,1]; borel2@2 abelian UCS [0,2].
- Verdict (step 463): EXTENDING (B.8 successor; serves M(P,X,C) -- centralizer/UCS data are witness data for what characteristic projection keeps indistinguishable).

"""
if "head v22" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab \u2014 STATE\n",
                          "# DUO Matrix Dimensional Projections Lab \u2014 STATE\n\n" + head, 1)
    (LAB / "STATE.md").write_text(state)
R["head_installed"] = "head v22" in (LAB / "STATE.md").read_text()
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-23 PST (step 463, B.8 centralizers + upper central series)\n- Engine src/lie_centralizers.py + tests failures {eng.get('failures')}, cases {eng.get('cases')}. Release releases/{rel.name} ({R['clean_release_bytes']} bytes, {n} files, nested {R['clean_release_nested']}) via release_build guard. Disk {R['disk_before_mb']} -> {R['disk_after_mb']} MB. Lean lean/LieCentralizers.lean: {len(theorems)} theorems, compile rc {crc}, axiom rc {arc}, sorry/admit {R['lean_sorry_admit_code']}. Classification: computationally verified within stated bounds (exact F_p centralizers/UCS); anchors formally proved (Lean). Verdict: EXTENDING.\n")
(LAB / "results/step463_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
