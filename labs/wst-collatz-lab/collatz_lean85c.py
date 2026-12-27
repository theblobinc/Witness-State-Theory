import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_085_amortized_crossing", "date": "2026-12-21", "run": 99, "driver": "v3_block085b_rwfix"}
def v2(m): return (m & -m).bit_length() - 1
def residue_realizer(D, P, S):
    M = 2 * D
    r = ((D - S) * pow(P, -1, M)) % M
    return M if r == 0 else r

# ---- A: genuine starts < 100000: amortized density on non-crossing prefixes ----
BOUND = 100000
pref_checks=0; ones_viol=0; two_checks=0; two_viol=0; crossings_seen=0; min_ones_ratio_num=1; min_ones_ratio_den=1
for n0 in range(3, BOUND, 2):
    n=n0; A=0; k=0; h=0
    while n>1:
        a=v2(3*n+1); A+=a; k+=1
        if a>=2: h+=1
        D=1<<A; P=3**k
        if D>P:
            crossings_seen+=1; break
        pref_checks+=1
        if k%5==0:
            m=k//5
            if not (2*m+h < k): ones_viol+=1
        if k%10==0:
            m=k//10
            two_checks+=1
            if not (h < 6*m): two_viol+=1
        n=(3*n+1)>>a
# ---- B: abstract non-crossing words, exact DP over (A,h) counts, a in 1..8 len<=20 ----
from collections import defaultdict
abs_nodes=0; abs_ones_viol=0; abs_two_viol=0; abs_cross_children=0; max_len=0
cur={(0,0):1}
for k in range(1,21):
    nxt=defaultdict(int)
    for (A,h),c in cur.items():
        for a in range(1,9):
            A2=A+a; h2=h+(1 if a>=2 else 0)
            if (1<<A2) > 3**k: abs_cross_children+=c
            else: nxt[(A2,h2)]+=c
    cur=nxt
    tot=sum(cur.values()); abs_nodes+=tot
    if tot: max_len=k
    if k%5==0:
        m=k//5
        abs_ones_viol+=sum(c for (A,h),c in cur.items() if not (2*m+h < k))
    if k%10==0:
        m=k//10
        abs_two_viol+=sum(c for (A,h),c in cur.items() if not (h < 6*m))
# ---- C: high-density crossing checks, exact DP over A counts for ALL words ----
hd_checks=0; hd_viol=0
cur={0:1}
for k in range(1,16):
    nxt=defaultdict(int)
    for A,c in cur.items():
        for a in range(1,9): nxt[A+a]+=c
    cur=nxt
    if k%5==0:
        m=k//5
        for A,c in cur.items():
            if A>=8*m:
                hd_checks+=c
                if not (3**k < (1<<A)): hd_viol+=c
out={"genuine_odd_starts_lt":BOUND,"genuine_noncrossing_prefix_checks":pref_checks,"genuine_ones_density_violations":ones_viol,"genuine_two_block_checks":two_checks,"genuine_two_block_violations":two_viol,"genuine_first_crossings_seen":crossings_seen,"abstract_noncrossing_words_len_le_20":abs_nodes,"abstract_max_noncrossing_len":max_len,"abstract_ones_violations":abs_ones_viol,"abstract_two_block_violations":abs_two_viol,"abstract_crossing_children":abs_cross_children,"high_density_crossing_checks":hd_checks,"high_density_crossing_violations":hd_viol,"classification":"computationally verified within stated bounds: genuine odd starts < 100000 and abstract non-crossing words (a in 1..8, length <= 20) satisfy ones density > 2/5 per 5-block and two-block amortization h < 6m at length 10m; abstract words with A >= 8m at length 5m have crossed. NOT a proof; P1/P2 open."}
assert ones_viol==0 and two_viol==0 and abs_ones_viol==0 and abs_two_viol==0 and hd_viol==0
assert pref_checks>50000 and abs_nodes>100 and hd_checks>0
open(os.path.join(LAB,"data","collatz_amortized_085_summary.json"),"w").write(json.dumps(out,indent=1))
summary["comp"]=out

# ---- Lean 085 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block085b.txt", os.path.join(lean_dir, "block085b.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "continuation_package084" in src, "084 missing"
assert "amortized_package085" not in src, "085 already present"
blocks_txt = open(os.path.join(lean_dir, "block085b.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work085.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work085.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_085_compile.log"), "w").write(outc)
summary["no_sorry_admit_substring"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
names = ["ones_density085", "amortized_two_block085", "high_density_crosses085", "high_count_crosses085", "amortized_package085"]
if rc == 0:
    chk = new_src + "\n" + "".join("#print axioms CollatzLab.%s\n" % nm for nm in names)
    open(os.path.join(lean_dir, "Check085.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check085.lean" % lean_bin, timeout=1200, cwd=lean_dir)
    summary["axiom_check_rc"] = rca; summary["axiom_output"] = ax_out[-1800:]
    summary["axioms_clean"] = ("sorryAx" not in ax_out)
if rc == 0 and summary.get("axioms_clean"):
    open(dst, "w").write(new_src)
    promoted_hash = hashlib.sha256(open(dst, "rb").read()).hexdigest()
    summary["promoted"] = True; summary["promoted_sha256_full"] = promoted_hash
    summary["hash_match"] = (promoted_hash == cand_hash); summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_085_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    lines_st = st.split("\n")
    for i, ln in enumerate(lines_st):
        if ln.startswith("- Lean milestone:"):
            lines_st[i] = "- Lean milestone: 085 amortized crossing (ones density > 2/5 per 5-block in count form; two-block amortization h < 6(m+1) at length 10(m+1); high-density crossing A >= 8(m+1) forces 3^(5(m+1)) < 2^A; package with 078 high-run crossing) PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 084 density/modulus beneath it."
            break
    st = "\n".join(lines_st)
    open(state_path, "w").write(st)
    lines = ["", "## Lean 085 receipt (2026-12-21, run 99, amortized crossing: density + high-run, P1/P2 core)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- THEOREMS: ones_density085 (non-crossing length 5(m+1): 2(m+1)+h < 5(m+1), a_j=1 count > 2(m+1)), amortized_two_block085 (length 10(m+1): h < 6(m+1) and 4(m+1)+h < 10(m+1)), high_density_crosses085 (A >= 8(m+1) forces 3^(5(m+1)) < 2^A), high_count_crosses085 (h >= 3(m+1) with A >= k+h crosses), amortized_package085 (all + 078 high_run_crossing078).",
      "- Computational (data/collatz_amortized_085_summary.json): genuine odd starts < %d: non-crossing prefix checks %d (ones violations %d), two-block checks %d (violations %d), first crossings %d; abstract non-crossing words (a in 1..8, length <= 20): %d nodes, max length %d, ones violations %d, two-block violations %d, crossing children %d; high-density crossing checks %d (violations %d)." % (BOUND, pref_checks, ones_viol, two_checks, two_viol, crossings_seen, abs_nodes, max_len, abs_ones_viol, abs_two_viol, abs_cross_children, hd_checks, hd_viol),
      "- Verdict: CONDITIONAL -- amortized constraint package on arbitrary irregular witness sequences (criterion (d) shape: ones density > 2/5 in every block window, amortized over two blocks, plus high-run bound from 078, in one package); no hypothesis discharged, P1/P2 unchanged -- open-hypothesis stack level. Two consecutive CONDITIONAL verdicts on the density line (084, 085): next run REDIRECTS to the cap-bounded P2 prefix search for R_g <= U_Q instances, per the self-improvement loop.",
      "- summary data/lean_085_summary.json; block lean/block085b.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 99): Lean 085, amortized crossing\nLean 085 combines the 084 density bounds with the 078 high-run crossing bound into one amortized package: a_j=1 density > 2/5 in every 5-block and amortized over two blocks, high-density prefixes (A >= 8(m+1) at length 5(m+1)) have already crossed, and high runs remain bounded by 2*3^k0. Computational distributions are in data/collatz_amortized_085_summary.json. P1/P2 remain open.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("genuine_noncrossing_prefix_checks", "abstract_noncrossing_words_len_le_20", "high_density_crossing_checks", "genuine_two_block_checks")}, "tail": summary["compile_output_tail"][-700:]}))
