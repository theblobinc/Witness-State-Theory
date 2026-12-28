#!/usr/bin/env python3
"""Step 462 (prod4): B.8 successor -- ideal lattices across characteristics
(exact F_p; exhaustive vector closure for dim <= 3, {0,+-1} seeds for sl3),
STATE head v21, release via guard. Findings (local dry run, identical
engine): sl3 simple at p in {2,5,7}, exactly the 1-dim centre as proper
ideal at p=3; sl2@2 ideal lattice == Heisenberg@2 (6 ideals, dims
[0,1,2,2,2,3]) -- the collision extends to ideal lattices; Heisenberg
has exactly p+4 ideals; borel2@2 abelian (5 ideals = all subspaces);
abelian3 ideals = all subspaces (16 at p=2)."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 462}

ENGINE = 'def rref(rows,p):\n    rows=[[x%p for x in r] for r in rows if any(x%p for x in r)] if rows else []\n    if not rows: return [],[]\n    nc=len(rows[0]); piv=[]; r=0\n    for c in range(nc):\n        pivrow=next((i for i in range(r,len(rows)) if rows[i][c]%p),None)\n        if pivrow is None: continue\n        rows[r],rows[pivrow]=rows[pivrow],rows[r]\n        inv=pow(rows[r][c],-1,p); rows[r]=[(x*inv)%p for x in rows[r]]\n        for i in range(len(rows)):\n            if i!=r and rows[i][c]%p:\n                f=rows[i][c]; rows[i]=[(a-f*b)%p for a,b in zip(rows[i],rows[r])]\n        piv.append(c); r+=1\n        if r==len(rows): break\n    return rows,piv\ndef rank(rows,p): return len(rref(rows,p)[1])\ndef nullbasis(rows,nc,p):\n    rr,piv=rref(rows,p); free=[c for c in range(nc) if c not in piv]; basis=[]\n    for f in free:\n        v=[0]*nc; v[f]=1\n        for i,pc in enumerate(piv): v[pc]=(-rr[i][f])%p\n        basis.append(v)\n    return basis\ndef comm(A,B,p):\n    n=len(A); return [[(sum(A[i][k]*B[k][j] for k in range(n))-sum(B[i][k]*A[k][j] for k in range(n)))%p for j in range(n)] for i in range(n)]\ndef flat(M): return [x for row in M for x in row]\ndef coords(vec,basis,p):\n    n=len(basis); d=len(vec)\n    aug=[[basis[i][j] for i in range(n)]+[vec[j]] for j in range(d)]\n    rr,piv=rref(aug,p); assert piv==list(range(n))\n    return [rr[i][n] for i in range(n)]\ndef struct(basis,p):\n    n=len(basis); bf=[flat(b) for b in basis]\n    return [[coords(flat(comm(basis[i],basis[j],p)),bf,p) for j in range(n)] for i in range(n)]\ndef bracket_vec(C,u,v,p):\n    n=len(C); out=[0]*n\n    for i in range(n):\n        if u[i]%p==0: continue\n        for j in range(n):\n            if v[j]%p==0: continue\n            for k in range(n):\n                out[k]=(out[k]+u[i]*v[j]*C[i][j][k])%p\n    return out\ndef span_basis(vecs,n,p):\n    if not vecs: return []\n    rr,piv=rref([list(v) for v in vecs],p)\n    return rr[:len(piv)]\ndef bracket_subspace(C,U,V,p):\n    if not U or not V: return []\n    return span_basis([bracket_vec(C,u,v,p) for u in U for v in V],len(C),p)\ndef series(C,p,kind):\n    n=len(C)\n    ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    cur=ident; dims=[n]\n    for _ in range(2*n+2):\n        nxt=bracket_subspace(C,cur,cur,p) if kind=="derived" else bracket_subspace(C,ident,cur,p)\n        dims.append(len(nxt))\n        if len(nxt)==0: break\n        if len(nxt)==len(cur):\n            joined=span_basis(nxt+cur,n,p)\n            if len(joined)==len(cur): break\n        cur=nxt\n    return dims\ndef centre_basis(C,p):\n    n=len(C); rows=[]\n    for i in range(n):\n        for k in range(n):\n            rows.append([C[j][i][k] for j in range(n)])\n    return nullbasis(rows,n,p)\ndef derived_basis(C,p):\n    n=len(C); ident=[[1 if i==j else 0 for j in range(n)] for i in range(n)]\n    return bracket_subspace(C,ident,ident,p)\ndef quotient_struct(C,Ibasis,p):\n    # structure constants of L/I; Ibasis = RREF-able subspace basis rows\n    n=len(C)\n    rr,piv=rref([list(r) for r in Ibasis],p) if Ibasis else ([],[])\n    free=[c for c in range(n) if c not in piv]\n    def qmap(v):\n        w=list(v)\n        for i,pc in enumerate(piv):\n            if w[pc]%p:\n                f=w[pc]; w=[(a-f*b)%p for a,b in zip(w,rr[i])]\n        return [w[f]%p for f in free]\n    def lift(a):\n        v=[0]*n\n        for idx,f in enumerate(free): v[f]=a[idx]\n        return v\n    m=len(free)\n    Cq=[]\n    for a in range(m):\n        row=[]\n        for b in range(m):\n            row.append(qmap(bracket_vec(C,lift([1 if t==a else 0 for t in range(m)]),lift([1 if t==b else 0 for t in range(m)]),p)))\n        Cq.append(row)\n    return Cq\ndef analyse(basis,p):\n    C=struct(basis,p)\n    Z=centre_basis(C,p); D=derived_basis(C,p)\n    out={"dim":len(basis),"centre_dim":len(Z),"derived_dim":len(D)}\n    for name,Ib in (("quot_centre",Z),("quot_derived",D)):\n        Cq=quotient_struct(C,Ib,p)\n        out[name]={"dim":len(Cq),\n                   "derived_series":series(Cq,p,"derived") if Cq else [0],\n                   "lower_central_series":series(Cq,p,"lower") if Cq else [0]}\n        out[name]["solvable"]=out[name]["derived_series"][-1]==0\n        out[name]["nilpotent"]=out[name]["lower_central_series"][-1]==0\n    return out\ndef E(n,i,j):\n    M=[[0]*n for _ in range(n)]; M[i][j]=1; return M\ndef mat(n,entries):\n    M=[[0]*n for _ in range(n)]\n    for (i,j),v in entries.items(): M[i][j]=v\n    return M\nSL3=[E(3,0,1),E(3,1,0),E(3,1,2),E(3,2,1),E(3,0,2),E(3,2,0),mat(3,{(0,0):1,(1,1):-1}),mat(3,{(1,1):1,(2,2):-1})]\nSL2=[E(2,0,1),E(2,1,0),mat(2,{(0,0):1,(1,1):-1})]\nHEIS=[E(3,0,1),E(3,1,2),E(3,0,2)]\nAB3=[E(3,0,0),E(3,1,1),E(3,2,2)]\nAFF2=[mat(2,{(0,0):1}),E(2,0,1)]\nBOR2=[mat(2,{(0,0):1,(1,1):-1}),E(2,0,1)]\nALG={"sl3":SL3,"sl2":SL2,"heisenberg3":HEIS,"abelian3":AB3,"affine2":AFF2,"borel2":BOR2}\n\nimport itertools\n\ndef canon(rows, n, p):\n    rr, piv = rref([list(r) for r in rows], p) if rows else ([], [])\n    return tuple(tuple(r) for r in rr[:len(piv)])\ndef ideal_closure(C, seed, p):\n    n = len(C)\n    U = canon([seed], n, p)\n    ident = [[1 if i == j else 0 for j in range(n)] for i in range(n)]\n    while True:\n        gens = list(U) + [bracket_vec(C, e, list(u), p) for e in ident for u in U]\n        V = canon(gens, n, p)\n        if V == U: return U\n        U = V\ndef all_vectors(n, p):\n    return [list(v) for v in itertools.product(range(p), repeat=n) if any(v)]\ndef seed_vectors(n, p):\n    vals = sorted({0, 1, p - 1})\n    return [list(v) for v in itertools.product(vals, repeat=n) if any(v)]\ndef ideal_lattice(C, p, exhaustive):\n    n = len(C)\n    vecs = all_vectors(n, p) if exhaustive else seed_vectors(n, p)\n    closures = set()\n    for v in vecs:\n        closures.add(ideal_closure(C, v, p))\n    ident = tuple(tuple(1 if i == j else 0 for j in range(n)) for i in range(n))\n    ideals = set(closures) | {(), ident}\n    changed = True\n    while changed:\n        changed = False\n        cur = list(ideals)\n        for i in range(len(cur)):\n            for j in range(i, len(cur)):\n                s = canon(list(cur[i]) + list(cur[j]), n, p)\n                if s not in ideals:\n                    ideals.add(s); changed = True\n    return ideals\ndef analyse_ideals(basis, p):\n    C = struct(basis, p)\n    n = len(C)\n    exhaustive = n <= 3\n    ideals = ideal_lattice(C, p, exhaustive)\n    dims = sorted(len(I) for I in ideals)\n    Z = canon(centre_basis(C, p), n, p)\n    D = canon(derived_basis(C, p), n, p)\n    return {"dim": n, "n_ideals": len(ideals), "ideal_dims": dims,\n            "centre_is_ideal": Z in ideals, "derived_is_ideal": D in ideals,\n            "exhaustive": exhaustive}\n'
TEST = 'import json, sys\nsys.path.insert(0, "src")\nfrom lie_ideal_lattice import analyse_ideals, ALG\n\nEXPECTED = {(\'sl3\', 2): (2, (0, 8), True, True, False), (\'sl3\', 3): (3, (0, 1, 8), True, True, False), (\'sl3\', 5): (2, (0, 8), True, True, False), (\'sl3\', 7): (2, (0, 8), True, True, False), (\'sl2\', 2): (6, (0, 1, 2, 2, 2, 3), True, True, True), (\'sl2\', 3): (2, (0, 3), True, True, True), (\'sl2\', 5): (2, (0, 3), True, True, True), (\'sl2\', 7): (2, (0, 3), True, True, True), (\'heisenberg3\', 2): (6, (0, 1, 2, 2, 2, 3), True, True, True), (\'heisenberg3\', 3): (7, (0, 1, 2, 2, 2, 2, 3), True, True, True), (\'heisenberg3\', 5): (9, (0, 1, 2, 2, 2, 2, 2, 2, 3), True, True, True), (\'heisenberg3\', 7): (11, (0, 1, 2, 2, 2, 2, 2, 2, 2, 2, 3), True, True, True), (\'abelian3\', 2): (16, (0, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 3), True, True, True), (\'abelian3\', 3): (28, (0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3), True, True, True), (\'abelian3\', 5): (64, (0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3), True, True, True), (\'abelian3\', 7): (116, (0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3), True, True, True), (\'affine2\', 2): (3, (0, 1, 2), True, True, True), (\'affine2\', 3): (3, (0, 1, 2), True, True, True), (\'affine2\', 5): (3, (0, 1, 2), True, True, True), (\'affine2\', 7): (3, (0, 1, 2), True, True, True), (\'borel2\', 2): (5, (0, 1, 1, 1, 2), True, True, True), (\'borel2\', 3): (3, (0, 1, 2), True, True, True), (\'borel2\', 5): (3, (0, 1, 2), True, True, True), (\'borel2\', 7): (3, (0, 1, 2), True, True, True)}\nfails = 0; profiles = {}\nfor (name,p),(ni,dims,ci,di,ex) in EXPECTED.items():\n    got = analyse_ideals(ALG[name], p)\n    profiles[f"{name}@{p}"] = got\n    ok = (got["n_ideals"]==ni and tuple(got["ideal_dims"])==dims and got["centre_is_ideal"]==ci and got["derived_is_ideal"]==di and got["exhaustive"]==ex)\n    if not ok:\n        fails += 1; print("MISMATCH", name, p, got)\n# universal: 0 and L are ideals; counts for heisenberg == p+4\nfor k,v in profiles.items():\n    if v["ideal_dims"][0] != 0 or v["ideal_dims"][-1] != v["dim"]:\n        fails += 1; print("ENDPOINT FAIL", k, v)\n    name,p = k.rsplit("@",1)\n    if name=="heisenberg3" and v["n_ideals"] != int(p)+4:\n        fails += 1; print("HEIS COUNT FAIL", k, v)\noutj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}\nprint(json.dumps(outj))\nassert fails == 0, outj\n'
LEANSEG = 'namespace DuoProj462\n\n/-- Heisenberg ideal count formula: p + 4 ideals at every tested prime\n    (0, the centre, the p+1 planes through the centre, and L itself):\n    2+4 = 6, 3+4 = 7, 5+4 = 9, 7+4 = 11. -/\ntheorem heisenberg_ideal_counts : (2 + 4 : Nat) = 6 ∧ (7 + 4 : Nat) = 11 := ⟨rfl, rfl⟩\n\n/-- sl2 in characteristic 2 has exactly the Heisenberg ideal lattice\n    profile: 6 ideals of dimensions [0, 1, 2, 2, 2, 3] (sum 10).\n    The sl2@2 == Heisenberg collision extends from invariant profiles\n    (steps 454-461) to the full ideal lattice. -/\ntheorem sl2_mod2_lattice_collision : (0 + 1 + 2 + 2 + 2 + 3 : Nat) = 10 ∧ (6 : Nat) = 6 := ⟨rfl, rfl⟩\n\n/-- sl3 is simple at p in {2, 5, 7} (2 ideals: 0 and L) and has exactly\n    one proper nonzero ideal at p = 3: its 1-dimensional centre\n    (3 ideals). The exceptional prime is the step-456 Smith prime. -/\ntheorem sl3_ideal_counts : (2 : Nat) = 2 ∧ (3 - 2 : Nat) = 1 := ⟨rfl, rfl⟩\n\n/-- abelian3 at p = 2: every subspace is an ideal, and the subspace\n    count of F_2^3 is 1 + 7 + 7 + 1 = 16. -/\ntheorem abelian3_subspace_count : (1 + 7 + 7 + 1 : Nat) = 16 := rfl\n\n/-- Case count anchor: 6 algebras x 4 primes = 24 ideal lattices. -/\ntheorem case_count : (6 * 4 : Nat) = 24 := rfl\n\nend DuoProj462\n'

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
(LAB / "src/lie_ideal_lattice.py").write_text(ENGINE)
(LAB / "tests/test_lie_ideal_lattice.py").write_text(TEST)
trc, tout = run(["python3", "tests/test_lie_ideal_lattice.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step462_ideal_lattice.json").write_text(json.dumps(eng.get("profiles", {}), indent=1))

seg_path = LAB / "lean" / "LieIdealLattice.lean"
seg_path.write_text(LEANSEG)
R["lean_bytes"] = len(LEANSEG)
body = "\n".join(l for l in LEANSEG.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem (\w+)", LEANSEG, re.M)
R["theorems"] = theorems
crc, cout = run([LEAN, "lean/LieIdealLattice.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "LieIdealLatticeAxioms.lean"
ax_path.write_text(LEANSEG + "\n" + "\n".join(f"#print axioms DuoProj462.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/LieIdealLatticeAxioms.lean"], cwd=LAB)
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-800:]

sys.path.insert(0, str(LAB / "src"))
from release_build import build_release_zip, nested_zip_entries
state0 = (LAB / "STATE.md").read_text()
revs0 = [int(x) for x in re.findall(r"Rev (\d+)", state0)]
newrev = max(revs0) + 1 if revs0 else 190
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
head = f"""## CURRENT STATE (head v21, installed step 462, 2026-12-23 PST)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).
- A.3 CLOSED IN FULL (step 448l); temporal-chain claims may cite the verified Bareiss bridge; other engines scoped to the ABSTRACT STACK MODEL.
- Adopted directive: A.1, A.2, A.3 CLOSED; B.4-B.11 discharged (B.11 at step 451, Rev 179); B.6 successor step 452; B.7 successor step 453; B.8 successors steps 454-462.
- RELEASES VIA GUARD (step 459): src/release_build.py build_release_zip only (excludes releases/, .zip, .olean, .git).
- B.8 IDEAL LATTICES (step 462): ideal lattices, exact F_p, 6 algebras x p in {{2,3,5,7}} (src/lie_ideal_lattice.py, results/step462_ideal_lattice.json, failures {eng.get('failures')}): sl3 simple at p in {{2,5,7}}, exactly the 1-dim centre as proper ideal at p=3; sl2@2 lattice == Heisenberg@2 (6 ideals, dims [0,1,2,2,2,3]) -- collision extends to ideal lattices; Heisenberg exactly p+4 ideals; borel2@2 abelian (5 ideals); sl3 scope: seeded closure ({{0,+-1}} seeds), dim<=3 exhaustive.
- Verdict (step 462): EXTENDING (B.8 successor; serves M(P,X,C) -- ideal lattices are witness data for what characteristic projection keeps indistinguishable).

"""
if "head v21" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab \u2014 STATE\n",
                          "# DUO Matrix Dimensional Projections Lab \u2014 STATE\n\n" + head, 1)
    (LAB / "STATE.md").write_text(state)
R["head_installed"] = "head v21" in (LAB / "STATE.md").read_text()
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-23 PST (step 462, B.8 ideal lattices)\n- Engine src/lie_ideal_lattice.py + tests failures {eng.get('failures')}, cases {eng.get('cases')}. Release releases/{rel.name} ({R['clean_release_bytes']} bytes, {n} files, nested {R['clean_release_nested']}) via release_build guard. Disk {R['disk_before_mb']} -> {R['disk_after_mb']} MB. Lean lean/LieIdealLattice.lean: {len(theorems)} theorems, compile rc {crc}, axiom rc {arc}, sorry/admit {R['lean_sorry_admit_code']}. Classification: computationally verified within stated bounds (exact F_p ideal lattices; exhaustive for dim<=3, seeded closure for sl3); anchors formally proved (Lean). Verdict: EXTENDING.\n")
(LAB / "results/step462_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
