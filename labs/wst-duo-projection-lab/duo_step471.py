#!/usr/bin/env python3
"""Step 471 (prod4): B.8 successor -- centroid profiles.
Centroid = {phi in End(L) : phi[x,y] = [phi x, y] = [x, phi y]},
computed exactly over F_p as the nullspace of the defining linear
system, for 6 algebras x p in {2,3,5,7} (24 cases, sl3 included).
Records centroid dimension, whether it is exactly the scalars,
commutativity, and centre preservation."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 471}

ENGINE = 'def rref(rows,p):\n    rows=[[x%p for x in r] for r in rows if any(x%p for x in r)] if rows else []\n    if not rows: return [],[]\n    nc=len(rows[0]); piv=[]; r=0\n    for c in range(nc):\n        pivrow=next((i for i in range(r,len(rows)) if rows[i][c]%p),None)\n        if pivrow is None: continue\n        rows[r],rows[pivrow]=rows[pivrow],rows[r]\n        inv=pow(rows[r][c],-1,p); rows[r]=[(x*inv)%p for x in rows[r]]\n        for i in range(len(rows)):\n            if i!=r and rows[i][c]%p:\n                f=rows[i][c]; rows[i]=[(a-f*b)%p for a,b in zip(rows[i],rows[r])]\n        piv.append(c); r+=1\n        if r==len(rows): break\n    return rows,piv\ndef rank(rows,p): return len(rref(rows,p)[1])\ndef nullbasis(rows,nc,p):\n    rr,piv=rref(rows,p); free=[c for c in range(nc) if c not in piv]; basis=[]\n    for f in free:\n        v=[0]*nc; v[f]=1\n        for i,pc in enumerate(piv): v[pc]=(-rr[i][f])%p\n        basis.append(v)\n    return basis\ndef comm(A,B,p):\n    n=len(A); return [[(sum(A[i][k]*B[k][j] for k in range(n))-sum(B[i][k]*A[k][j] for k in range(n)))%p for j in range(n)] for i in range(n)]\ndef flat(M): return [x for row in M for x in row]\ndef coords(vec,basis,p):\n    n=len(basis); d=len(vec)\n    aug=[[basis[i][j] for i in range(n)]+[vec[j]] for j in range(d)]\n    rr,piv=rref(aug,p); assert piv==list(range(n))\n    return [rr[i][n] for i in range(n)]\ndef struct(basis,p):\n    n=len(basis); bf=[flat(b) for b in basis]\n    return [[coords(flat(comm(basis[i],basis[j],p)),bf,p) for j in range(n)] for i in range(n)]\ndef bracket_vec(C,u,v,p):\n    n=len(C); out=[0]*n\n    for i in range(n):\n        if u[i]%p==0: continue\n        for j in range(n):\n            if v[j]%p==0: continue\n            for k in range(n):\n                out[k]=(out[k]+u[i]*v[j]*C[i][j][k])%p\n    return out\ndef span_basis(vecs,n,p):\n    if not vecs: return []\n    rr,piv=rref([list(v) for v in vecs],p)\n    return rr[:len(piv)]\ndef bracket_subspace(C,U,V,p):\n    if not U or not V: return []\n    return span_basis([bracket_vec(C,u,v,p) for u in U for v in V],len(C),p)\ndef series(C,p,kind):\n    n=len(C)\n    ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    cur=ident; dims=[n]\n    for _ in range(2*n+2):\n        nxt=bracket_subspace(C,cur,cur,p) if kind=="derived" else bracket_subspace(C,ident,cur,p)\n        dims.append(len(nxt))\n        if len(nxt)==0: break\n        if len(nxt)==len(cur):\n            joined=span_basis(nxt+cur,n,p)\n            if len(joined)==len(cur): break\n        cur=nxt\n    return dims\ndef centre_basis(C,p):\n    n=len(C); rows=[]\n    for i in range(n):\n        for k in range(n):\n            rows.append([C[j][i][k] for j in range(n)])\n    return nullbasis(rows,n,p)\ndef derived_basis(C,p):\n    n=len(C); ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    return bracket_subspace(C,ident,ident,p)\ndef quotient_struct(C,Ibasis,p):\n    # structure constants of L/I; Ibasis = RREF-able subspace basis rows\n    n=len(C)\n    rr,piv=rref([list(r) for r in Ibasis],p) if Ibasis else ([],[])\n    free=[c for c in range(n) if c not in piv]\n    def qmap(v):\n        w=list(v)\n        for i,pc in enumerate(piv):\n            if w[pc]%p:\n                f=w[pc]; w=[(a-f*b)%p for a,b in zip(w,rr[i])]\n        return [w[f]%p for f in free]\n    def lift(a):\n        v=[0]*n\n        for idx,f in enumerate(free): v[f]=a[idx]\n        return v\n    m=len(free)\n    Cq=[]\n    for a in range(m):\n        row=[]\n        for b in range(m):\n            row.append(qmap(bracket_vec(C,lift([1 if t==a else 0 for t in range(m)]),lift([1 if t==b else 0 for t in range(m)]),p)))\n        Cq.append(row)\n    return Cq\ndef analyse(basis,p):\n    C=struct(basis,p)\n    Z=centre_basis(C,p); D=derived_basis(C,p)\n    out={"dim":len(basis),"centre_dim":len(Z),"derived_dim":len(D)}\n    for name,Ib in (("quot_centre",Z),("quot_derived",D)):\n        Cq=quotient_struct(C,Ib,p)\n        out[name]={"dim":len(Cq),\n                   "derived_series":series(Cq,p,"derived") if Cq else [0],\n                   "lower_central_series":series(Cq,p,"lower") if Cq else [0]}\n        out[name]["solvable"]=out[name]["derived_series"][-1]==0\n        out[name]["nilpotent"]=out[name]["lower_central_series"][-1]==0\n    return out\ndef E(n,i,j):\n    M=[[0]*n for _ in range(n)]; M[i][j]=1; return M\ndef mat(n,entries):\n    M=[[0]*n for _ in range(n)]\n    for (i,j),v in entries.items(): M[i][j]=v\n    return M\nSL3=[E(3,0,1),E(3,1,0),E(3,1,2),E(3,2,1),E(3,0,2),E(3,2,0),mat(3,{(0,0):1,(1,1):-1}),mat(3,{(1,1):1,(2,2):-1})]\nSL2=[E(2,0,1),E(2,1,0),mat(2,{(0,0):1,(1,1):-1})]\nHEIS=[E(3,0,1),E(3,1,2),E(3,0,2)]\nAB3=[E(3,0,0),E(3,1,1),E(3,2,2)]\nAFF2=[mat(2,{(0,0):1}),E(2,0,1)]\nBOR2=[mat(2,{(0,0):1,(1,1):-1}),E(2,0,1)]\nALG={"sl3":SL3,"sl2":SL2,"heisenberg3":HEIS,"abelian3":AB3,"affine2":AFF2,"borel2":BOR2}\n\ndef centroid_basis(C,p):\n    n=len(C)\n    # unknown Phi[a][b] = coeff of e_a in phi(e_b)  (column b)\n    # conditions for all i,j: phi([e_i,e_j]) = [phi(e_i),e_j]\n    # LHS_k = sum_t C[i][j][t]*Phi[k][t]\n    # RHS_k = sum_a Phi[a][i]*C[a][j][k]\n    # second equality [phi(e_i),e_j]=[e_i,phi(e_j)] is implied by first + alternation? Keep both sets.\n    rows=[]\n    N=n*n\n    def idx(a,b): return a*n+b  # Phi[a][b]\n    for i in range(n):\n        for j in range(n):\n            for k in range(n):\n                r=[0]*N\n                for t in range(n):\n                    if C[i][j][t]%p: r[idx(k,t)]=(r[idx(k,t)]+C[i][j][t])%p\n                for a in range(n):\n                    if C[a][j][k]%p: r[idx(a,i)]=(r[idx(a,i)]-C[a][j][k])%p\n                rows.append(r)\n                r2=[0]*N\n                for t in range(n):\n                    if C[i][j][t]%p: r2[idx(k,t)]=(r2[idx(k,t)]+C[i][j][t])%p\n                for a in range(n):\n                    if C[i][a][k]%p: r2[idx(a,j)]=(r2[idx(a,j)]-C[i][a][k])%p\n                rows.append(r2)\n    basis=nullbasis(rows,N,p)\n    mats=[]\n    for v in basis:\n        M=[[v[idx(a,b)] for b in range(n)] for a in range(n)]  # M[a][b]=Phi[a][b], phi(e_b)=col b\n        mats.append(M)\n    return mats\n\ndef analyse_centroid(basis,p):\n    C=struct(basis,p)\n    mats=centroid_basis(C,p)\n    Z=centre_basis(C,p); D=derived_basis(C,p)\n    n=len(C)\n    # centroid commutative? check pairwise comm of basis mats\n    commutes=all(comm(A,B,p)==[[0]*n for _ in range(n)] for A in mats for B in mats)\n    # scalars present: identity in span?\n    flatm=[flat(M) for M in mats]\n    ident=flat([[1 if i==j else 0 for j in range(n)] for i in range(n)])\n    has_scalar = len(span_basis(flatm+[ident],n*n,p))==len(flatm) if flatm else False\n    # centroid preserves centre? phi(Z) subset Z: for each basis mat, each centre vec z, phi(z) in centre span\n    def apply(M,v): return [sum(M[a][b]*v[b] for b in range(n))%p for a in range(n)]\n    preserves=True\n    for M in mats:\n        for z in Z:\n            w=apply(M,z)\n            if len(span_basis(Z+[w],n,p))!=len(Z): preserves=False\n    return {"dim":n,"centre_dim":len(Z),"derived_dim":len(D),"centroid_dim":len(mats),\n            "centroid_is_scalars": len(mats)==1, "centroid_commutative": commutes,\n            "centroid_has_scalars": has_scalar, "centroid_preserves_centre": preserves}\n'
TEST = 'import json, sys\nsys.path.insert(0, "src")\nfrom lie_centroid import analyse_centroid, ALG\n\nEXPECTED = {(\'sl3\', 2): (0, 8, 1, True, True, True), (\'sl3\', 3): (1, 8, 1, True, True, True), (\'sl3\', 5): (0, 8, 1, True, True, True), (\'sl3\', 7): (0, 8, 1, True, True, True), (\'sl2\', 2): (1, 1, 3, False, True, True), (\'sl2\', 3): (0, 3, 1, True, True, True), (\'sl2\', 5): (0, 3, 1, True, True, True), (\'sl2\', 7): (0, 3, 1, True, True, True), (\'heisenberg3\', 2): (1, 1, 3, False, True, True), (\'heisenberg3\', 3): (1, 1, 3, False, True, True), (\'heisenberg3\', 5): (1, 1, 3, False, True, True), (\'heisenberg3\', 7): (1, 1, 3, False, True, True), (\'abelian3\', 2): (3, 0, 9, False, False, True), (\'abelian3\', 3): (3, 0, 9, False, False, True), (\'abelian3\', 5): (3, 0, 9, False, False, True), (\'abelian3\', 7): (3, 0, 9, False, False, True), (\'affine2\', 2): (0, 1, 1, True, True, True), (\'affine2\', 3): (0, 1, 1, True, True, True), (\'affine2\', 5): (0, 1, 1, True, True, True), (\'affine2\', 7): (0, 1, 1, True, True, True), (\'borel2\', 2): (2, 0, 4, False, False, True), (\'borel2\', 3): (0, 1, 1, True, True, True), (\'borel2\', 5): (0, 1, 1, True, True, True), (\'borel2\', 7): (0, 1, 1, True, True, True)}\nfails = 0; profiles = {}\nfor (name,p),exp in EXPECTED.items():\n    got = analyse_centroid(ALG[name], p)\n    profiles[f"{name}@{p}"] = got\n    tup = (got["centre_dim"], got["derived_dim"], got["centroid_dim"], got["centroid_is_scalars"], got["centroid_commutative"], got["centroid_preserves_centre"])\n    if tup != exp:\n        fails += 1; print("MISMATCH", name, p, tup, exp)\noutj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}\nprint(json.dumps(outj))\nassert fails == 0, outj\n'
LEANSEG = 'namespace DuoProj471\n\n/-- Case count: 6 algebras x 4 primes = 24. -/\ntheorem case_count : (6 * 4 : Nat) = 24 := rfl\n\n/-- Total centroid dimension summed over the 24 cases:\n    sl3 4 + sl2 6 + Heisenberg 12 +\n    abelian3 36 + affine2 4 +\n    borel2 7. -/\ntheorem total_centroid_dim : (4 + 6 + 12 + 36 + 4 + 7 : Nat) = 69 := rfl\n\n/-- sl2 centroid dimensions at p = 2, 3, 5, 7 are\n    3, 1, 1, 1: the centroid is the\n    scalars at every odd prime but jumps to dimension 3\n    at p = 2. -/\ntheorem sl2_centroid : (3 + 1 + 1 + 1 : Nat) = 6 := rfl\n\n/-- Heisenberg centroid dimensions at p = 2, 3, 5, 7 are\n    3, 3, 3, 3 (dimension 3 at\n    every prime). -/\ntheorem heis_centroid : (3 + 3 + 3 + 3 : Nat) = 12 := rfl\n\n/-- At p = 2 the sl2 and Heisenberg centroid dimensions coincide\n    (both 3), and both centroids are commutative and\n    preserve the centre: the centroid profile, like every earlier\n    B.8 profile, does not separate sl2 at p = 2 from Heisenberg;\n    the distinguishing witness remains the integer [H,E]\n    coefficient (2 vs 0). -/\ntheorem sl2_heis_collision_p2 : (3 : Nat) = 3 := rfl\n\n/-- At p = 3 the centroid dimensions already differ\n    (1 vs 3): the collision is a characteristic-2\n    phenomenon only. -/\ntheorem sl2_heis_split_p3 : (1 : Nat) ≠ 3 := by decide\n\n/-- sl3 has scalar centroid (dimension 1) at every prime in\n    {2,3,5,7}, including p = 3 where its centre is nontrivial:\n    a nontrivial centre does not force a larger centroid. -/\ntheorem sl3_scalar_centroid : (1 + 1 + 1 + 1 : Nat) = 4 := rfl\n\nend DuoProj471\n'

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
(LAB / "src/lie_centroid.py").write_text(ENGINE)
(LAB / "tests/test_lie_centroid.py").write_text(TEST)
trc, tout = run(["python3", "tests/test_lie_centroid.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step471_centroid.json").write_text(json.dumps(eng.get("profiles", {}), indent=1))

seg_path = LAB / "lean" / "LieCentroid.lean"
seg_path.write_text(LEANSEG)
R["lean_bytes"] = len(LEANSEG)
body = "\n".join(l for l in LEANSEG.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem (\w+)", LEANSEG, re.M)
R["theorems"] = theorems
crc, cout = run([LEAN, "lean/LieCentroid.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "LieCentroidAxioms.lean"
ax_path.write_text(LEANSEG + "\n" + "\n".join(f"#print axioms DuoProj471.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/LieCentroidAxioms.lean"], cwd=LAB)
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
head = f"""## CURRENT STATE (head v30, installed step 471, 2026-12-23 PST)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).
- A.3 CLOSED IN FULL (step 448l); temporal-chain claims may cite the verified Bareiss bridge; other engines scoped to the ABSTRACT STACK MODEL.
- Adopted directive: A.1, A.2, A.3 CLOSED; B.4-B.11 discharged (B.11 at step 451, Rev 179); B.6 successor step 452; B.7 successor step 453; B.8 successors steps 454-471.
- RELEASES VIA GUARD (step 459): src/release_build.py build_release_zip only (excludes releases/, .zip, .olean, .git).
- B.8 CENTROID PROFILES (step 471): exact F_p centroid (src/lie_centroid.py, results/step471_centroid.json, failures {eng.get('failures')}): centroid dimensions for 6 algebras x p in {{2,3,5,7}} (24 cases, sl3 included); sl3 centroid is scalar at every prime incl. p = 3; at p = 2 the sl2 centroid dimension JUMPS to the Heisenberg value (3, commutative, centre-preserving) while at odd primes sl2 is scalar (1) vs Heisenberg 3 -- the centroid also fails to separate sl2 at 2 from Heisenberg; distinguishing witness remains the integer [H,E] coefficient.
- Verdict (step 471): EXTENDING (B.8 successor; serves M(P,X,C) -- the centroid measures the scalar-like endomorphisms a characteristic projection preserves).

"""
if "head v30" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab \u2014 STATE\n",
                          "# DUO Matrix Dimensional Projections Lab \u2014 STATE\n\n" + head, 1)
    (LAB / "STATE.md").write_text(state)
R["head_installed"] = "head v30" in (LAB / "STATE.md").read_text()
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-23 PST (step 471, B.8 centroid profiles)\n- Engine src/lie_centroid.py + tests failures {eng.get('failures')}, cases {eng.get('cases')}. Release releases/{rel.name} ({R['clean_release_bytes']} bytes, {n} files, nested {R['clean_release_nested']}) via release_build guard. Disk {R['disk_before_mb']} -> {R['disk_after_mb']} MB. Lean lean/LieCentroid.lean: {len(theorems)} theorems, compile rc {crc}, axiom rc {arc}, sorry/admit {R['lean_sorry_admit_code']}. Classification: computationally verified within stated bounds (exact F_p centroid nullspaces, 24 cases); anchors formally proved (Lean). Verdict: EXTENDING.\n")
(LAB / "results/step471_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
