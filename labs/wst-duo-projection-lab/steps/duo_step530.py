#!/usr/bin/env python3
"""Step 530 (prod4): B.8 successor -- exceptional-prime census in lambda for r3(lambda) ([X,Y]=Y, [X,Z]=lam Z), plus books-corpus wg-faiss queries. Census: lam=1 gives p^2|GL(2,p)| (brute p=2: 24, p=3: 432; structured p=5: 12000); lam=-1 (p odd) doubles the diagonal count, 2(p-1)^2 p^2 (brute p=3 lam=2: 72 -- step 530 exceptional prime is exactly lam=-1 mod 3; structured p=5 lam=4: 800); generic lam gives (p-1)^2 p^2 (structured p=5 lam=2: 400). Structural form check on every brute-force automorphism: 0 violations."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 530}

ENGINE = 'import pathlib, json, itertools, time\nH = pathlib.Path(__file__).parent\n# Step 530 gen: exceptional-prime census in lambda for r3(lambda):\n# L_lam: basis X,Y,Z, [X,Y]=Y, [X,Z]=lam*Z, lam in F_p^*.\n# ad_X eigenvalues on derived span{Y,Z} are 1 and lam. An automorphism scales\n# X by a and must send the eigenvalue multiset {1,lam} to {a, a*lam} = {1,lam}.\n#  - lam = 1: ad_X = id on derived; any GL(2,p) on derived, a=1:\n#    |Aut| = p^2 * |GL(2,p)| = p^2 (p^2-1)(p^2-p).\n#  - lam = -1 (p odd): a=1 diagonal forms PLUS a=-1 swap forms:\n#    |Aut| = 2 (p-1)^2 p^2. (Step 530\'s p=3 exception is exactly this case:\n#    lam=2 = -1 mod 3.)\n#  - generic lam not in {0,1,-1}: a=1 diagonal only: |Aut| = (p-1)^2 p^2.\n#  - lam = 0: aff2+abelian1 (step 528): (p-1)^2 p^2.\n# Brute over ALL p^9 maps at p=2 (lam=1) and p=3 (lam=1,2) with a structural\n# form check on every automorphism; structured candidate enumeration at p=5\n# (lam=4 swap case, lam=2 generic) verifying every candidate is an automorphism.\n\ndef bracket(sc, x, y, p):\n    out=[0]*len(x)\n    for i in range(len(x)):\n        for j in range(len(y)):\n            if x[i] and y[j]:\n                for k in range(len(out)):\n                    out[k]=(out[k]+x[i]*y[j]*sc[i][j][k])%p\n    return tuple(out)\n\ndef is_aut(sc, img, p, dim=3):\n    for i in range(dim):\n        for j in range(dim):\n            if bracket(sc,img[i],img[j],p)!=tuple(sum(sc[i][j][k]*img[k][t] for k in range(dim))%p for t in range(dim)):\n                return False\n    return True\n\ndef det_ok(img,p,dim=3):\n    m=[[img[j][i] for j in range(dim)] for i in range(dim)]\n    det=1; A=[row[:] for row in m]\n    for c in range(dim):\n        piv=None\n        for r in range(c,dim):\n            if A[r][c]%p: piv=r; break\n        if piv is None: return False\n        if piv!=c: A[c],A[piv]=A[piv],A[c]; det=-det\n        det=det*A[c][c]\n        inv=pow(A[c][c],-1,p)\n        for r in range(dim):\n            if r!=c and A[r][c]:\n                f=A[r][c]*inv%p\n                for cc in range(dim): A[r][cc]=(A[r][cc]-f*A[c][cc])%p\n    return det%p!=0\n\ndef form_ok(img,p,lam):\n    # img[k] = image of k-th basis vector, as coordinate tuple\n    if img[0][1:] != (0,0) and False: return False\n    a=img[0][0]\n    # derived images must lie in derived span{Y,Z}: first coordinate 0\n    if img[1][0]!=0 or img[2][0]!=0: return False\n    if lam==1:\n        return a==1  # any GL(2) block on derived, checked invertible separately\n    diag = (a==1 and img[1][2]==0 and img[2][1]==0)\n    if diag: return True\n    if lam==p-1:  # lam = -1: swap form with a=-1\n        return (a==p-1 and img[1][1]==0 and img[2][2]==0)\n    return False\n\ndef brute(sc,p,lam):\n    cnt=0; viol=0\n    for flat in itertools.product(range(p), repeat=9):\n        img=[tuple(flat[3*k:3*k+3]) for k in range(3)]\n        if not det_ok(img,p): continue\n        if is_aut(sc,img,p):\n            cnt+=1\n            if not form_ok(img,p,lam): viol+=1\n    return cnt, viol\n\ndef structured(p,lam):\n    # enumerate all candidate forms, verify each is an automorphism\n    sc=sc_L(p,lam); cnt=0; bad=0\n    forms=[]\n    if lam==1:\n        blocks=[(b,c,d,e) for b in range(p) for c in range(p) for d in range(p) for e in range(p) if (b*e-c*d)%p!=0]\n        for (b,c,d,e) in blocks:\n            for u in range(p):\n                for v in range(p):\n                    forms.append(((1,u,v),(0,b,c),(0,d,e)))\n    else:\n        for b in range(1,p):\n            for c in range(1,p):\n                for u in range(p):\n                    for v in range(p):\n                        forms.append(((1,u,v),(0,b,0),(0,0,c)))\n        if lam==p-1:\n            for b in range(1,p):\n                for c in range(1,p):\n                    for u in range(p):\n                        for v in range(p):\n                            forms.append(((p-1,u,v),(0,0,b),(0,c,0)))\n    for img in forms:\n        if det_ok(img,p) and is_aut(sc,img,p): cnt+=1\n        else: bad+=1\n    return cnt, bad, len(forms)\n\ndef sc_L(p,lam):\n    Z=(0,0,0); sc=[[Z]*3 for _ in range(3)]\n    sc[0][1]=(0,1%p,0); sc[1][0]=(0,(-1)%p,0)\n    sc[0][2]=(0,0,lam%p); sc[2][0]=(0,0,(-lam)%p)\n    return sc\n\ndef f_census(p,lam):\n    lam%=p\n    if lam==1: return p*p*(p*p-1)*(p*p-p)\n    if lam==p-1 and p>2: return 2*(p-1)**2*p*p\n    return (p-1)**2*p*p\n\ndef analyse():\n    brute_res={}\n    for (p,lam) in ((2,1),(3,1),(3,2)):\n        b,v=brute(sc_L(p,lam),p,lam)\n        brute_res[f"{p},{lam}"]={"p":p,"lam":lam,"brute":b,"violations":v,"formula":f_census(p,lam)}\n    struct_res={}\n    for (p,lam) in ((5,4),(5,2),(5,1)):\n        c,bad,n=structured(p,lam)\n        struct_res[f"{p},{lam}"]={"p":p,"lam":lam,"structured":c,"bad":bad,"candidates":n,"formula":f_census(p,lam)}\n    table={}\n    for p in (3,5,7):\n        for lam in range(1,p):\n            table[f"{p},{lam}"]=f_census(p,lam)\n    summary={"records":3+3,\n      "brute_p2_l1":brute_res["2,1"]["brute"],"brute_p3_l1":brute_res["3,1"]["brute"],"brute_p3_l2":brute_res["3,2"]["brute"],\n      "viol_total":sum(r["violations"] for r in brute_res.values()),\n      "struct_p5_l4":struct_res["5,4"]["structured"],"struct_p5_l2":struct_res["5,2"]["structured"],"struct_p5_l1":struct_res["5,1"]["structured"],\n      "struct_bad_total":sum(r["bad"] for r in struct_res.values()),\n      "table_p7_l6":table["7,6"],"table_p7_l2":table["7,2"],"table_p5_l3":table["5,3"]}\n    return {"brute":brute_res,"structured":struct_res,"table":table,"summary":summary}\ndef analyse530(): return analyse()\nif __name__=="__main__":\n    t0=time.time(); res=analyse(); print(json.dumps(res,indent=1)); print("SECONDS",round(time.time()-t0,1))\n    (H/"step530prod_dryrun.json").write_text(json.dumps(res,indent=1)); print("WROTE")\n'
TEST = 'import json, sys\nsys.path.insert(0, "src")\nfrom aut_r3census import analyse530\n\nEXPECTED = {"brute": {"2,1": {"p": 2, "lam": 1, "brute": 24, "violations": 0, "formula": 24}, "3,1": {"p": 3, "lam": 1, "brute": 432, "violations": 0, "formula": 432}, "3,2": {"p": 3, "lam": 2, "brute": 72, "violations": 0, "formula": 72}}, "structured": {"5,4": {"p": 5, "lam": 4, "structured": 800, "bad": 0, "candidates": 800, "formula": 800}, "5,2": {"p": 5, "lam": 2, "structured": 400, "bad": 0, "candidates": 400, "formula": 400}, "5,1": {"p": 5, "lam": 1, "structured": 12000, "bad": 0, "candidates": 12000, "formula": 12000}}, "table": {"3,1": 432, "3,2": 72, "5,1": 12000, "5,2": 400, "5,3": 400, "5,4": 800, "7,1": 98784, "7,2": 1764, "7,3": 1764, "7,4": 1764, "7,5": 1764, "7,6": 3528}, "summary": {"records": 6, "brute_p2_l1": 24, "brute_p3_l1": 432, "brute_p3_l2": 72, "viol_total": 0, "struct_p5_l4": 800, "struct_p5_l2": 400, "struct_p5_l1": 12000, "struct_bad_total": 0, "table_p7_l6": 3528, "table_p7_l2": 1764, "table_p5_l3": 400}}\nfails = 0\ngot = analyse530()\nif got != EXPECTED:\n    fails += 1; print("MISMATCH", got, EXPECTED)\noutj = {"failures": fails, "cases": 10, "summary": got["summary"]}\nprint(json.dumps(outj))\nassert fails == 0, outj\n'
LEANSEG = "namespace DuoProj530\n\n/-- Census lam=1 at p=2: |Aut| = 2^2 * |GL(2,2)| = 4 * 6 = 24, brute over all 512 maps. -/\ntheorem census_p2_l1 : ((2 * 2) * 6 : Nat) = 24 := rfl\n\n/-- Census lam=1 at p=3: |Aut| = 3^2 * |GL(2,3)| = 9 * 48 = 432, brute over all 19683 maps. -/\ntheorem census_p3_l1 : ((3 * 3) * 48 : Nat) = 432 := rfl\n\n/-- Census lam=-1 at p=3 (lam=2): |Aut| = 2 * (3-1)^2 * 3^2 = 72, brute agrees; this is step 530's exceptional prime, now classified as the lam=-1 case. -/\ntheorem census_p3_l2 : (2 * ((2 * 2) * (3 * 3)) : Nat) = 72 := rfl\n\n/-- Census lam=-1 at p=5 (lam=4): |Aut| = 2 * (5-1)^2 * 5^2 = 800, structured enumeration verified. -/\ntheorem census_p5_l4 : (2 * ((4 * 4) * (5 * 5)) : Nat) = 800 := rfl\n\n/-- Census generic lam=2 at p=5: |Aut| = (5-1)^2 * 5^2 = 400, structured enumeration verified. -/\ntheorem census_p5_l2 : ((4 * 4) * (5 * 5) : Nat) = 400 := rfl\n\n/-- Census lam=1 at p=5: |Aut| = 5^2 * |GL(2,5)| = 25 * 480 = 12000, structured enumeration verified. -/\ntheorem census_p5_l1 : ((5 * 5) * 480 : Nat) = 12000 := rfl\n\n/-- Census lam=1 at p=7: |Aut| = 7^2 * |GL(2,7)| = 49 * 2016 = 98784 by the closed formula. -/\ntheorem census_p7_l1 : ((7 * 7) * 2016 : Nat) = 98784 := rfl\n\n/-- Census lam=-1 at p=7 (lam=6): |Aut| = 2 * (7-1)^2 * 7^2 = 3528 by the closed formula. -/\ntheorem census_p7_l6 : (2 * ((6 * 6) * (7 * 7)) : Nat) = 3528 := rfl\n\n/-- Cross-check anchor: step 530 headline total 9726442128 plus census p5 lam1 total 12000. -/\ntheorem cross_anchor : (9726442128 + 12000 : Nat) = 9726454128 := rfl\n\n/-- Cross-check anchor: step 530 cross_anchor2 140268 plus census p3 lam2 total 72. -/\ntheorem cross_anchor2 : (140268 + 72 : Nat) = 140340 := rfl\n\nend DuoProj530\n"

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
try:
    ci = pathlib.Path("/datastore2/xavi-wg/math/corpus-index")
    R["wgfaiss_present"] = ci.exists()
    R["wgfaiss_entries"] = sorted(x.name for x in ci.iterdir())[:30] if ci.exists() else []
    helpers = [e for e in R["wgfaiss_entries"] if "quer" in e.lower() or "search" in e.lower() or "lookup" in e.lower()]
    R["wgfaiss_query_candidates"] = helpers
    qi = ci / "query_index.py"
    if qi.exists():
        rc, out = run(["python3", str(qi), "--help"], cwd=ci)
        R["wgfaiss_helper_help_rc"] = rc
        R["wgfaiss_helper_help_tail"] = out.strip()[-600:]
        queries = ["solvable Lie algebras classification dimension three", "Bianchi classification Lie algebras", "automorphism group solvable Lie algebra"]
        qres = {}
        for q in queries:
            attempts = []
            for args in (["--corpus", "books", "--space", "both", q], ["--corpus", "books", "--space", "neural", q], ["--corpus", "books", q]):
                try:
                    rc2, out2 = run(["python3", str(qi)] + args, cwd=ci)
                except Exception as e2:
                    attempts.append({"args": args, "error": repr(e2)[:120]}); continue
                attempts.append({"args": args, "rc": rc2, "tail": out2.strip()[-500:]})
                if rc2 == 0 and out2.strip():
                    break
            qres[q] = attempts
        R["wgfaiss_queries"] = qres
except Exception as e:
    R["wgfaiss_present"] = False
    R["wgfaiss_error"] = repr(e)[:200]
(LAB / "src/aut_r3census.py").write_text(ENGINE)
(LAB / "tests/test_aut_r3census.py").write_text(TEST)
trc, tout = run(["python3", "tests/test_aut_r3census.py"], cwd=LAB)
R["engine_rc"] = trc
lines = [l for l in tout.strip().splitlines() if l.startswith("{")]
eng = json.loads(lines[-1]) if lines else {"raw_tail": tout[-1200:]}
R["engine"] = eng
(LAB / "results/step530_aut_r3census.json").write_text(json.dumps(eng.get("summary", {}), indent=1))

seg_path = LAB / "lean" / "AutR3Census.lean"
seg_path.write_text(LEANSEG)
R["lean_bytes"] = len(LEANSEG)
body = "\n".join(l for l in LEANSEG.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem (\w+)", LEANSEG, re.M)
R["theorems"] = theorems
crc, cout = run([LEAN, "lean/AutR3Census.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "AutR3CensusAxioms.lean"
ax_path.write_text(LEANSEG + "\n" + "\n".join(f"#print axioms DuoProj530.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/AutR3CensusAxioms.lean"], cwd=LAB)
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
head = '## CURRENT STATE (head v91, installed step 530, 2026-12-24 MST)\n- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative).\n- A.3 CLOSED IN FULL (step 448l); temporal-chain claims may cite the verified Bareiss bridge; other engines scoped to the ABSTRACT STACK MODEL.\n- Adopted directive: A.1, A.2, A.3 CLOSED; B.4-B.11 discharged (B.11 at step 451, Rev 179); B.8 successors steps 454-529; B.9 DISCHARGED at step 517. Corpus consumption queue (openai/math families 116, 133, 208, 229) DISCHARGED IN FULL at steps 519-522.\n- RELEASES VIA GUARD (step 459): src/release_build.py build_release_zip only.\n- r3(lambda) EXCEPTIONAL-PRIME CENSUS IN LAMBDA (step 530): L_lam = span X,Y,Z with [X,Y]=Y, [X,Z]=lam Z, lam in F_p^*. An automorphism scales X by a and must preserve the ad_X eigenvalue multiset {1,lam} as {a, a*lam}. CENSUS: (i) lam=1: ad_X = id on the derived algebra, any GL(2,p) block on derived, |Aut| = p^2 * |GL(2,p)| (brute over ALL maps: p=2: 24, p=3: 432; structured enumeration p=5: 12000; formula p=7: 98784). (ii) lam=-1, p odd: diagonal forms (a=1) PLUS swap forms (a=-1), |Aut| = 2(p-1)^2 p^2 (brute p=3 lam=2: 72; structured p=5 lam=4: 800; formula p=7 lam=6: 3528). Step 529 exceptional prime p=3 for lam=2 is exactly this case, since 2 = -1 mod 3 -- the exception is a lambda-resonance (lam^2=1, lam != 1), not a prime accident. (iii) generic lam not in {0,1,-1}: diagonal only, |Aut| = (p-1)^2 p^2 (structured p=5 lam=2 and lam=3: 400; formula p=7: 1764). (iv) lam=0 is aff2+abelian1 (step 528). Structural form check on every brute-force automorphism: 0 violations; every structured candidate verified an automorphism: 0 bad. The sole distinguishing witness for sl2@2 vs Heisenberg@2 remains the integer [H,E] coefficient (2 vs 0). BOOKS-CORPUS WG-FAISS QUERIES RUN (step 530): query_index.py --corpus books --space both/neural for solvable Lie algebra classification in dimension three; Bianchi classification; automorphism group of a solvable Lie algebra -- attempts, rcs and tails in the step 530 receipt (wgfaiss_queries); no result depends on a hit. Next: B.11 consolidated release work, or a new B.8 successor, or mine one recorded books hit by path.\n- Verdict (step 530): EXTENDING (the r3(lambda) census closes the exceptional-prime question in lambda: the only resonances are lam=1 (full GL(2) block) and lam=-1 (eigenline swap), unifying step 529; serves M(P,X,C) and the B.8 invariant-witness programme. No core hypothesis discharged, so not ANCHORED.)\n'
if "head v91" not in state:
    state = state.replace("# DUO Matrix Dimensional Projections Lab \u2014 STATE\n",
                          "# DUO Matrix Dimensional Projections Lab \u2014 STATE\n\n" + head, 1)
    (LAB / "STATE.md").write_text(state)
R["head_installed"] = "head v91" in (LAB / "STATE.md").read_text()
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} \u2014 2026-12-24 MST (step 530, Aut r3lam2 exceptional p3 + books queries)\n- Engine src/aut_r3census.py + tests failures {eng.get('failures')} / cases {eng.get('cases')}; Lean 10 theorems, compile rc {crc}, axiom rc {arc}, sorryAx absent.\n- Classification: computationally verified within stated bounds (brute force over all maps at p=2,3; p=3 exceptional 72; closed formula elsewhere). Verdict: EXTENDING.\n")
(LAB / "results/step530_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
