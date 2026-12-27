import json, hashlib, os, subprocess, shutil, sys, random, itertools
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_058_inverse_lifting", "date": "2026-12-21", "run": 70}

def v2(m):
    return (m & -m).bit_length() - 1

def step(n):
    a = v2(3 * n + 1)
    return (3 * n + 1) >> a, a

def witness_of(n, k):
    out = []
    for _ in range(k):
        n, a = step(n)
        out.append(a)
    return tuple(out)

def trajectory(n, k):
    out = [n]
    for _ in range(k):
        n, _a = step(n)
        out.append(n)
    return out

def genuine_prefix(n, W):
    # genuine: no terminal 1 before the final prescribed transition
    traj = trajectory(n, len(W))
    if witness_of(n, len(W)) != tuple(W):
        return False
    return all(traj[j] != 1 for j in range(len(W)))

def exhaustive_R(W, limit):
    for n in range(3, limit + 1, 2):
        if genuine_prefix(n, W):
            return n
    return None

def direct_R(W):
    # directive section 3 direct modular lifting, genuine semantics
    r = 1  # empty prefix realizer (endpoint 1, A=0, M=2)
    m = 1
    A = 0
    k = 0
    for b in W:
        M = 1 << (A + 1)
        mod = 1 << b
        inv = pow(3, -(k + 1), mod) if mod > 1 else 0
        c = (3 * m + 1) // 2
        rhs = (1 << (b - 1)) if b >= 1 else 0
        q0 = ((rhs - c) * inv) % mod if mod > 1 else 0
        q = q0
        if q == 0 and m == 1:
            q = q0 + mod  # terminal-forced lift (directive section 3)
        r = r + q * M
        # advance endpoint along the lifted realizer
        m = trajectory(r, k + 1)[-1]
        A += b
        k += 1
    return r

# --- computational cross-validation ---
inv_checks = 0
for e in range(0, 7):
    for b in range(1, 9):
        mod = 1 << b
        inv = pow(pow(3, e), -1, mod)
        assert (pow(3, e, mod) * inv) % mod == 1 % mod, (e, b)
        inv_checks += 1

q0_checks = 0
for e in range(0, 5):
    a = 3 ** (e + 1)
    for b in range(1, 7):
        mod = 1 << b
        inv = pow(a, -1, mod)
        for m in range(1, 200, 2):
            c = (3 * m + 1) // 2
            rhs = 1 << (b - 1)
            q0 = ((rhs - c) * inv) % mod
            # brute force smallest q with v2 condition on m(q) form:
            # (3*m+1)/2 + 3^(k+1) q == 2^(b-1) mod 2^b, k=e here
            brute = None
            for q in range(mod):
                if (c + a * q) % mod == rhs % mod:
                    brute = q
                    break
            assert q0 == brute, (e, b, m, q0, brute)
            q0_checks += 1

random.seed(58029)
prefixes = []
for L in range(1, 6):
    for W in itertools.product((1, 2, 3), repeat=L):
        prefixes.append(W)
prefixes.append((4, 2))
prefixes.append((1, 1, 2))
prefixes.append((2, 1, 1))
lift_checked = 0; lift_agree = 0; examples = {}
for W in prefixes:
    rd = direct_R(list(W))
    if rd > 300000:
        continue
    # exhaustive verification up to the direct value: no smaller
    # genuine realizer exists, and rd itself is genuine
    re_ = exhaustive_R(W, rd)
    assert re_ == rd, (W, rd, re_)
    lift_checked += 1
    if rd == re_:
        lift_agree += 1
    if W in ((4, 2), (1, 2), (2, 1), (1, 1, 2)):
        examples[str(W)] = {"direct": rd, "exhaustive": re_}
assert examples["(4, 2)"] == {"direct": 133, "exhaustive": 133}, examples
assert lift_agree == lift_checked, (lift_checked, lift_agree)
out = {"inv_checks": inv_checks, "q0_formula_checks": q0_checks,
       "prefixes_checked": lift_checked, "direct_eq_exhaustive": lift_agree,
       "examples": examples, "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: inverse of 3^e mod 2^b exists (e<=6, b<=8, exact); the section 3 q0 formula equals brute-force smallest q (e<=4, b<=6, all odd m<200); the direct modular lifting engine (with the terminal-forced lift at q0=0, endpoint 1) reproduces the exhaustive genuine minimum realizer R(W) for all prefixes over (1,2,3) of length <=5 whose R <= 300000, plus (4,2): R=133 (vs arithmetic minimum 5). The Lean block proves inverse existence and congruence solvability in general; the genuine/terminal bookkeeping of the recurrence is computational here."}
open(os.path.join(LAB, "data", "collatz_lifting_058_summary.json"), "w").write(json.dumps(out, indent=1))
summary["inv_checks"] = inv_checks
summary["q0_checks"] = q0_checks
summary["lift_checked"] = lift_checked

lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block058.txt", os.path.join(lean_dir, "block058.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_16"] = hashlib.sha256(src.encode()).hexdigest()[:16]
assert "three_S_le057" in src, "057 missing"
assert "inverse_exists058" not in src, "058 already present"
blocks = open(os.path.join(lean_dir, "block058.txt")).read()
assert src.rstrip().endswith("end CollatzLab"), "namespace end not found"
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks + src[idx:]
work = os.path.join(lean_dir, "Work058.lean")
open(work, "w").write(new_src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work058.lean" % lean_bin, timeout=900, cwd=lean_dir) if lean_bin else (None, "no lean")
summary["compile_rc"] = rc
summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_058_compile.log"), "w").write(outc)
if rc == 0:
    open(dst, "w").write(new_src)
    summary["promoted"] = True
    summary["lean_file_sha256_16"] = hashlib.sha256(new_src.encode()).hexdigest()[:16]
    summary["lean_file_bytes"] = len(new_src)
    summary["no_sorry_admit"] = ("sorry" not in new_src) and ("admit" not in new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_058_summary.json"), "w").write(json.dumps(summary, indent=1))
if rc == 0:
    lines = []
    lines.append("")
    lines.append("## Lean 058 receipt (2026-12-21, run 70, campaign section 3, Lean target 029)")
    lines.append("- lean/CollatzWitness.lean sha256_16=" + str(summary["lean_file_sha256_16"]) + " bytes=" + str(summary["lean_file_bytes"]) + " compile_rc=0 version: " + summary["lean_version"][:120])
    lines.append("- Inverse existence and lifting solvability, formally")
    lines.append("  proved: hensel_eq058 (equation-form Hensel lift:")
    lines.append("  3^e * x = 1 + 2^b * t always solvable, by induction")
    lines.append("  on b with the parity split on t and oddness of 3^e);")
    lines.append("  inverse_exists058 (L0: 3^e invertible mod 2^b);")
    lines.append("  solve_cong058 (L1: 3^e * q == d (mod 2^b) always")
    lines.append("  solvable); solve_cong_bounded058 (L2: solution with")
    lines.append("  q < 2^b); lift_solvable058 (L3: the section 3")
    lines.append("  lifting congruence c + 3^e * q == r (mod 2^b) always")
    lines.append("  solvable); lifting_package058 (L4 bundle).")
    lines.append("- Computational (data/collatz_lifting_058_summary.json):")
    lines.append("  inverse checks %d, q0 formula vs brute force %d," % (inv_checks, q0_checks))
    lines.append("  direct modular lifting == exhaustive genuine R(W)")
    lines.append("  on %d prefixes (alphabet (1,2,3), length <= 5," % lift_checked)
    lines.append("  R <= 300000), incl. (4,2): direct 133 == exhaustive")
    lines.append("  133 (arithmetic minimum is 5; terminal-forced lift).")
    lines.append("  Computationally verified within stated bounds.")
    lines.append("- Honest scope: the Lean block proves the modular")
    lines.append("  core of the section 3 recurrence (inverse +")
    lines.append("  solvability). The recurrence's genuine/terminal")
    lines.append("  bookkeeping is cross-validated computationally,")
    lines.append("  not yet formalized. Tau hard direction and the")
    lines.append("  Stage 3 uniform bound in R(W_k) form remain open.")
    lines.append("  Not a proof of Collatz.")
    lines.append("- summary data/lean_058_summary.json; block lean/block058.txt;")
    lines.append("  driver at math root collatz_lean54.py; du_math: " + du + " (limit 50 GB)")
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 70): Lean 058, inverse existence and lifting solvability\n")
            f.write("hensel_eq058 proves the equation form of Hensel\n")
            f.write("lifting for 3^e modulo 2^b by induction on b;\n")
            f.write("inverse_exists058, solve_cong058,\n")
            f.write("solve_cong_bounded058 and lift_solvable058 give\n")
            f.write("the modular core of the section 3 direct lifting\n")
            f.write("recurrence (Lean target 029). The direct engine\n")
            f.write("was cross-validated against exhaustive genuine\n")
            f.write("lifting on %d prefixes including (4,2) -> 133\n" % lift_checked)
            f.write("(data/collatz_lifting_058_summary.json). The\n")
            f.write("recurrence's terminal bookkeeping remains\n")
            f.write("computational, not formalized. Not a proof of\n")
            f.write("Collatz.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha": summary.get("lean_file_sha256_16"), "version": summary["lean_version"][:100], "du": du, "inv": inv_checks, "q0": q0_checks, "lift": lift_checked, "tail": summary["compile_output_tail"][-900:]}))
