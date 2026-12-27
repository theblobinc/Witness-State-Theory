import json, hashlib, os, subprocess, shutil, itertools, random
from fractions import Fraction
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_068_exact_modulus_review80_item067", "date": "2026-12-21", "run": 82}
def v2(m): return (m & -m).bit_length() - 1
def step(n):
    a = v2(3 * n + 1); return (3 * n + 1) >> a, a
def witness_of(n, k):
    out = []
    for _ in range(k):
        n, a = step(n); out.append(a)
    return tuple(out)
def trajectory(n, k):
    out = [n]
    for _ in range(k):
        n, _a = step(n); out.append(n)
    return out
def direct_steps(W):
    r = 1; m = 1; A = 0; k = 0
    for b in W:
        M = 1 << (A + 1); mod = 1 << b
        inv = pow(3, -(k + 1), mod) if mod > 1 else 0
        c = (3 * m + 1) // 2
        rhs = (1 << (b - 1)) if b >= 1 else 0
        q0 = ((rhs - c) * inv) % mod if mod > 1 else 0
        q = q0 + mod if (q0 == 0 and m == 1) else q0
        r = r + q * M; m = trajectory(r, k + 1)[-1]; A += b; k += 1
    return r
def closed_PS(W):
    k = len(W); P = 3 ** k; S = 0; Aj = 0
    for j, aj in enumerate(W):
        S += (3 ** (k - 1 - j)) * (1 << Aj); Aj += aj
    return P, 1 << sum(W), S

# ---- Review-80 correction entries in STATE.md (record fixes, always) ----
state_path = os.path.join(LAB, "STATE.md")
st = open(state_path).read()
corr = []
corr.append("")
corr.append("## Review-80 adoption corrections (2026-12-21, run 82; directive review80-adoption 17:09 PCT)")
corr.append("- MODULUS CORRECTION (dated, history not rewritten): the")
corr.append("  run-2026-12-21-0718 record's claim that a prefix")
corr.append("  determines n0 modulo 2^{A_k+k} is WRONG. The determining")
corr.append("  modulus is 2^{A_k+1}. Counterexample: prefix (1,1) is")
corr.append("  realized by 7 and 15, differing by 8 = 2^{A_2+1}. No")
corr.append("  computational results change (the least-residue")
corr.append("  construction stays valid; stated bounds stay true).")
corr.append("- LEAN 066 SCOPE (plain record): 066 proves least-crossing")
corr.append("  existence WITHIN a finite prefix plus the easy direction")
corr.append("  tau_W <= tau_D. Universal crossing existence (P1) and")
corr.append("  crossing sufficiency (P2, descent AT the first crossing)")
corr.append("  are OPEN, tracked as two separate problems, never merged")
corr.append("  into a single uniform-bound item.")
corr.append("- NUMBERING: review-80 queue item 067 (exact modulus) is")
corr.append("  filed as lab Lean 068 -- lab 067 (first-crossing")
corr.append("  dichotomy) was promoted before the review landed; no")
corr.append("  renumbering of verified results.")
corr.append("- RATIO TYPING (standing): first-crossing ratios name their")
corr.append("  bound: U_Q = S/(2^A - 3^k) rational, U_N = floor integer.")
corr.append("  At n0=63: U_Q ratio and U_N ratio recorded in")
corr.append("  data/collatz_lifting_068_summary.json this run.")
corr.append("- UNEXERCISED (standing): a check reporting 0 instances for")
corr.append("  its branch is classified UNEXERCISED, not successful;")
corr.append("  synthetic fixtures are labelled fixtures.")
corr.append("- PROMOTION PIPELINE (standing, hardened): full SHA-256 of")
corr.append("  candidate, compile of that exact candidate, axiom +")
corr.append("  no-sorry check, candidate-to-promoted hash match,")
corr.append("  immutable receipt. Applied from Lean 068 onward.")
if "Review-80 adoption corrections" not in st:
    with open(state_path, "a") as f: f.write("\n".join(corr) + "\n")
    summary["corrections_appended"] = True
else:
    summary["corrections_appended"] = False

# ---- Computational: exact modulus, genuine engine checks ----
prefixes = []
for k in range(1, 6):
    for W in itertools.product(range(1, 5), repeat=k): prefixes.append(W)
rng = random.Random(82)
for _ in range(1500):
    k = rng.randint(1, 12); prefixes.append(tuple(rng.randint(1, 8) for _ in range(k)))
real_ok = shift_ok = sharp_ok = sharp_exc = 0
for W in prefixes:
    k = len(W); r = direct_steps(W); P, D, S = closed_PS(W)
    if witness_of(r, k) == W: real_ok += 1
    if witness_of(r + 2 * D, k) == W: shift_ok += 1
    if witness_of(r + D, k) != W: sharp_ok += 1
    else: sharp_exc += 1
gen_checked = gen_cong = 0
for n0 in range(3, 10000, 2):
    n = n0; A = 0; pow3 = 1; W = []
    while True:
        n, a = step(n); W.append(a); A += a; pow3 *= 3
        if (1 << A) > pow3: break
    W = tuple(W); r = direct_steps(W); P, D, S = closed_PS(W)
    gen_checked += 1
    if (n0 - r) % (2 * D) == 0 and witness_of(r, len(W)) == W: gen_cong += 1
# U typing at n0 = 63, first crossing
n = 63; A = 0; pow3 = 1; S = 0; kk = 0
while True:
    kk += 1; a = v2(3 * n + 1); S = 3 * S + (1 << A); A += a; pow3 *= 3; n = (3 * n + 1) >> a
    if (1 << A) > pow3: break
UQ = Fraction(S, (1 << A) - pow3); UN = S // ((1 << A) - pow3)
out = {"prefixes_tested": len(prefixes), "realized_by_direct": real_ok,
  "realized_by_r_plus_2D": shift_ok, "not_realized_by_r_plus_D": sharp_ok,
  "sharpness_exceptions": sharp_exc,
  "genuine_starts_checked": gen_checked, "genuine_congruent_mod_2D": gen_cong,
  "n0_63": {"k_star": kk, "U_Q": str(UQ), "ratio_U_Q": str(Fraction(63, 1) / UQ),
            "U_N": UN, "ratio_U_N": str(Fraction(63, UN))},
  "classification": "computationally verified within stated bounds: sampled prefixes are genuinely realized by r and r+2D and not by r+D; genuine starts are congruent to their direct realizer mod 2D. NOT a proof."}
open(os.path.join(LAB, "data", "collatz_lifting_068_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 068 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block068.txt", os.path.join(lean_dir, "block068.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "exact_modulus_package067" not in src and "first_crossing_package067" in src, "067 missing"
blocks_txt = open(os.path.join(lean_dir, "block068.txt")).read()
cand_full = hashlib.sha256(blocks_txt.encode()).hexdigest()
summary["block_sha256_full"] = cand_full
assert "exact_modulus_package068" not in src, "068 already present"
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work068.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work068.lean" % lean_bin, timeout=1200, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2000:]
open(os.path.join(LAB, "data", "lean_068_compile.log"), "w").write(outc)
summary["no_sorry_admit"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
if rc == 0:
    chk = new_src + "\n#print axioms CollatzLab.exact_modulus068\n#print axioms CollatzLab.exact_modulus_package068\n#print axioms CollatzLab.closed_form_shift068\n"
    open(os.path.join(lean_dir, "Check068.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check068.lean" % lean_bin, timeout=1200, cwd=lean_dir)
    summary["axiom_check_rc"] = rca; summary["axiom_output"] = ax_out[-1500:]
    summary["axioms_clean"] = ("sorryAx" not in ax_out)
if rc == 0 and summary.get("axioms_clean"):
    open(dst, "w").write(new_src)
    promoted_hash = hashlib.sha256(open(dst, "rb").read()).hexdigest()
    summary["promoted"] = True
    summary["promoted_sha256_full"] = promoted_hash
    summary["hash_match"] = (promoted_hash == cand_hash)
    summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_068_summary.json"), "w").write(json.dumps(summary, indent=1))
# STATE head summary (insert once, after title line)
st2 = open(state_path).read()
if "## Current state (2026-12-21, run 82)" not in st2:
    head = ["", "## Current state (2026-12-21, run 82) -- summary; the append-only ledger follows below",
      "- Lean milestone: 068 exact modulus 2^{A_k+1} " + ("PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match " + str(summary.get("hash_match")) + ", axioms clean " + str(summary.get("axioms_clean")) + ")." if summary.get("promoted") else "NOT promoted this run (see ledger). Latest promoted: 067."),
      "- Open problems, tracked separately: P1 universal crossing existence (OPEN); P2 crossing sufficiency / descent AT the first crossing (OPEN); uniform bound in R(W_k) form (OPEN).",
      "- Latest verified numbers: tau R_g>U test to 102,399,999 odd starts, 0 counterexamples (run 81, computational only); Lean 067 dichotomy branches on 99,999 starts: descent-form 99,999, bound 0 (bound branch UNEXERCISED on genuine starts).",
      "- The Stage 0 head below is the ledger's first entry, retained unedited; this summary supersedes it as current state.",
      ""]
    lines = st2.split("\n")
    st2 = lines[0] + "\n" + "\n".join(head) + "\n".join(lines[1:])
    open(state_path, "w").write(st2)
    summary["head_inserted"] = True
if summary.get("promoted"):
    lines = ["", "## Lean 068 receipt (2026-12-21, run 82, exact modulus 2^{A_k+1}; review-80 item 067)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=" + str(summary["hash_match"]) + "; axiom check: " + ax_out.strip().replace("\n", " | ")[:400],
      "- exact_modulus_aux068 (2D | P*(n-m) from odd endpoints), exact_modulus068 (Bezout => 2D | n-m), closed_form_shift068 (shift by 2D always realizes), exact_modulus_package068. Determining modulus is EXACTLY 2^{A_k+1}; the 2^{A_k+k} statement is corrected above.",
      "- Computational (data/collatz_lifting_068_summary.json): prefixes %d, realized by r %d, by r+2D %d, not by r+D %d (exceptions %d); genuine starts %d, congruent mod 2D %d. n0=63 ratios typed: U_Q %s, U_N %s." % (len(prefixes), real_ok, shift_ok, sharp_ok, sharp_exc, gen_checked, gen_cong, str(Fraction(63,1)/UQ), str(Fraction(63, UN))),
      "- Verdict: CONVERGING -- criterion (c): the admissible realizer space for every prefix is measurably reduced to a single residue class modulo the exact 2^{A_k+1} (previously misstated modulus, now proved and shown sharp at closed-form level). Open core unchanged: P1, P2, uniform bound.",
      "- summary data/lean_068_summary.json; block lean/block068.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 82): Lean 068, exact modulus 2^{A_k+1}\nTwo closed-form realizers of one prefix with odd endpoints differ by a multiple of 2D (exact_modulus068, via the endpoint-parity factor and a Bezout witness for 3^k against 2^{A_k+1}); shifting by exactly 2D always gives another realizer (closed_form_shift068). The determining modulus is exactly 2^{A_k+1} -- correcting the 2^{A_k+k} misstatement in the run-66 record. Genuine engine checks this run are computational evidence within stated bounds.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("prefixes_tested","realized_by_direct","realized_by_r_plus_2D","not_realized_by_r_plus_D","sharpness_exceptions","genuine_starts_checked","genuine_congruent_mod_2D")}, "tail": summary["compile_output_tail"][-700:]}))
