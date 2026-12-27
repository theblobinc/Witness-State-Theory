import json, hashlib, os, subprocess, shutil, itertools, random
from fractions import Fraction
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_072_rg_rnd_u_objects_review80_item071", "date": "2026-12-21", "run": 86}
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
        n, _ = step(n); out.append(n)
    return out
def closed_PS(W):
    k = len(W); P = 3 ** k; S = 0; Aj = 0
    for j, aj in enumerate(W):
        S += (3 ** (k - 1 - j)) * (1 << Aj); Aj += aj
    return P, 1 << sum(W), S
def direct_least(W):
    P, D, S = closed_PS(W)
    u = pow(P, -1, 2 * D)
    r = ((D - S) * u) % (2 * D)
    return (r if r > 0 else 2 * D), P, D, S
def is_genuine_nd(W, n):
    tr = trajectory(n, len(W))
    if witness_of(n, len(W)) != W: return False
    if 1 in tr[:-1]: return False
    return all(v >= n for v in tr[1:])
def find_rnd(W, tmax=400):
    least, P, D, S = direct_least(W)
    M = 2 * D
    for t in range(tmax + 1):
        cand = least + t * M
        if is_genuine_nd(W, cand): return cand, t
    return None, None

# ---- Computational: instantiate Rg / Rnd / U on sampled prefixes ----
prefixes = []
for k in range(1, 6):
    for W in itertools.product(range(1, 5), repeat=k): prefixes.append(W)
rng = random.Random(86)
for _ in range(1500):
    k = rng.randint(1, 12); prefixes.append(tuple(rng.randint(1, 6) for _ in range(k)))
prefixes += [(4, 2), (1, 1), (1, 1, 1), (1, 5), (2,)]
rg_ok = rg_range_ok = rg_min_ok = 0
rnd_found = rnd_eq_rg = rnd_gt_rg = 0
rnd_search_unresolved = 0
u_checked = u_ok = excl_checked = excl_ok = 0
examples = {}
for W in prefixes:
    least, P, D, S = direct_least(W)
    if witness_of(least, len(W)) == W: rg_ok += 1
    if 0 < least <= 2 * D: rg_range_ok += 1
    # minimality in range: no other n in 1..2D realizes W (brute only for 2D<=512)
    if 2 * D <= 512:
        others = [n for n in range(1, 2 * D + 1) if n != least and witness_of(n, len(W)) == W]
        if not others: rg_min_ok += 1
    rnd, t = find_rnd(W, tmax=60)
    if rnd is not None:
        rnd_found += 1
        if rnd == least: rnd_eq_rg += 1
        elif rnd > least: rnd_gt_rg += 1
        if W == (1, 1, 1): examples["1_1_1"] = {"Rg": least, "Rnd": rnd, "t": t}
        if D > P:
            UN = S // (D - P)
            u_checked += 1
            if rnd <= UN: u_ok += 1
    else:
        rnd_search_unresolved += 1
    if D > P:
        UN = S // (D - P)
        if least > UN:
            excl_checked += 1
            # bounded check: no genuine ND realizer among first 60 class shifts
            if find_rnd(W, tmax=60)[0] is None: excl_ok += 1
l42, P42, D42, S42 = direct_least((4, 2))
examples["4_2"] = {"Rg": l42, "P": P42, "D": D42, "S": S42,
  "U_N": S42 // (D42 - P42) if D42 > P42 else None,
  "U_Q_typed_rational": str(Fraction(S42, D42 - P42)) if D42 > P42 else None,
  "Rnd_within_60_shifts": find_rnd((4, 2), tmax=60)[0]}
l11, P11, D11, S11 = direct_least((1, 1))
examples["1_1"] = {"Rg": l11, "Rnd": find_rnd((1, 1), tmax=60)[0], "D": D11, "P": P11}
out = {"prefixes_tested": len(prefixes),
  "Rg_realizes": rg_ok, "Rg_in_least_range": rg_range_ok,
  "Rg_unique_in_range_bruteforce_2D_le_512": rg_min_ok,
  "Rnd_found_within_60_shifts": rnd_found, "Rnd_equals_Rg": rnd_eq_rg,
  "Rnd_greater_than_Rg": rnd_gt_rg,
  "Rnd_search_unresolved_within_bound": rnd_search_unresolved,
  "crossing_prefixes_Rnd_le_U_N_checked": u_checked, "Rnd_le_U_N_ok": u_ok,
  "exclusion_Rg_gt_U_N_prefixes": excl_checked, "exclusion_no_Rnd_within_60_shifts": excl_ok,
  "examples": examples,
  "ratio_typing": "U_N is the integer floor (typed U_N); U_Q is the rational S/(D-P) (typed U_Q, given as a Fraction string in examples).",
  "classification": "computationally verified within stated bounds: Rg (direct least positive residue) realizes and is unique in its range on brute-forced small prefixes; Rnd found by bounded class-shift search (genuine, trajectory non-descending) -- prefixes with no Rnd within 60 shifts are UNRESOLVED WITHIN THE BOUND, not proved to have no Rnd; where Rnd was found at a crossing prefix it satisfied Rnd <= U_N; every sampled Rg > U_N prefix had no Rnd within the bound (bounded check of the proved exclusion). NOT a proof."}
open(os.path.join(LAB, "data", "collatz_objects_072_summary.json"), "w").write(json.dumps(out, indent=1))
summary["comp"] = out

# ---- Lean 072 promotion (hardened pipeline) ----
lean_dir = os.path.join(LAB, "lean")
shutil.copy(MATH + "/collatz_block072.txt", os.path.join(lean_dir, "block072.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
assert "equiv_package071" in src, "071 missing"
assert "objects_package072" not in src, "072 already present"
blocks_txt = open(os.path.join(lean_dir, "block072.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work072.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work072.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2500:]
open(os.path.join(LAB, "data", "lean_072_compile.log"), "w").write(outc)
summary["no_sorry_admit"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
if rc == 0:
    chk = new_src + "\n#print axioms CollatzLab.rg_unique072\n#print axioms CollatzLab.rg_range072\n#print axioms CollatzLab.rg_of_range072\n#print axioms CollatzLab.rnd_unique072\n#print axioms CollatzLab.rg_le_rnd072\n#print axioms CollatzLab.rnd_under_uq072\n#print axioms CollatzLab.rnd_le_un072\n#print axioms CollatzLab.exclusion072\n#print axioms CollatzLab.objects_package072\n"
    open(os.path.join(lean_dir, "Check072.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check072.lean" % lean_bin, timeout=1200, cwd=lean_dir)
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
open(os.path.join(LAB, "data", "lean_072_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
if summary.get("promoted"):
    st = open(state_path).read()
    old = "- Lean milestone: 071 direct/recursive equivalence PROMOTED"
    if old in st:
        i = st.find(old); j = st.find("\n", i)
        st = st[:i] + "- Lean milestone: 072 Rg/Rnd/U objects PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True); 071 direct/recursive equivalence beneath it." + st[j:]
        open(state_path, "w").write(st)
    lines = ["", "## Lean 072 receipt (2026-12-21, run 86, R_g/R_nd/U as prefix-dependent objects; review-80 item 071)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:500],
      "- DEFINITIONS: Realizes072, Rg072 (least positive realizer), EndND072 (endpoint non-descent), Rnd072 (least positive EndND realizer), U072 = S/(D-P) (U_N ediv), IsUN072 (certified floor spec), UQBound072 ((D-P)n <= S, U_Q multiplied form). THEOREMS: rg_unique072, rg_range072 (Rg in least range, via Lean 070 shift-down), rg_of_range072 (range realizer IS Rg, via Lean 069 uniqueness), rnd_unique072, rg_le_rnd072, rnd_under_uq072, rnd_le_un072 (Rnd <= U_N), exclusion072 (Rg > U_Q => no Rnd), objects_package072.",
      "- Computational (data/collatz_objects_072_summary.json): prefixes %d; Rg realizes %d, in range %d; Rnd found within 60 shifts %d (equals Rg %d, greater %d), unresolved-within-bound %d (NOT non-existence); crossing Rnd <= U_N %d/%d; exclusion prefixes (Rg > U_N) %d, no Rnd within bound %d; (4,2): Rg=%d, U_N=%s, U_Q=%s, Rnd within bound %s." % (len(prefixes), rg_ok, rg_range_ok, rnd_found, rnd_eq_rg, rnd_gt_rg, rnd_search_unresolved, u_ok, u_checked, excl_checked, excl_ok, l42, examples["4_2"]["U_N"], examples["4_2"]["U_Q_typed_rational"], examples["4_2"]["Rnd_within_60_shifts"]),
      "- Verdict: CONDITIONAL -- real progress (the dual-bound framework's objects are now actual Lean definitions with proved uniqueness/order/U-bound/exclusion, criterion (d) partially: the exclusion now applies to the defined objects for arbitrary prefixes at closed-form level), but no CONVERGING criterion is fully met: no hypothesis discharged (existence of Rg for arbitrary prefixes is NOT proved here -- that is Lean 073's stabilization item), and the open core (P1, P2, uniform bound in R(W_k) form) is unchanged. Per the verdict rule, the next run goes to the open core item named here: Lean 073 stabilization / Rg existence.",
      "- NUMBERING: review-80 queue offset +1 in lab numbering (review 071 = lab 072).",
      "- summary data/lean_072_summary.json; block lean/block072.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 86): Lean 072, R_g / R_nd / U as objects\nThe dual-bound objects are now Lean definitions of a prefix (D, P, S): Realizes072, Rg072 (least positive realizer), EndND072, Rnd072 (least positive endpoint-non-descending realizer), U072 = S/(D-P) (U_N), IsUN072 (certified floor), UQBound072 (U_Q in multiplied form). Proved: R_g and R_nd unique when they exist; R_g in the least range and every range realizer is R_g; R_g <= R_nd; R_nd under U_Q and under U_N; and R_g > U_Q excludes R_nd entirely (exclusion072). Existence of R_g for arbitrary prefixes is explicitly NOT proved yet -- it is Lean 073's stabilization item. (4,2): R_g = 5 > U_N = 0, so no R_nd -- consistent with the bounded search.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-500:], "du": du, "comp": {k: out[k] for k in ("prefixes_tested","Rg_realizes","Rnd_found_within_60_shifts","Rnd_equals_Rg","exclusion_Rg_gt_U_N_prefixes","exclusion_no_Rnd_within_60_shifts")}, "examples": examples, "tail": summary["compile_output_tail"][-700:]}))
