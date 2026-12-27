import json, hashlib, os, subprocess, shutil, sys, random
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
summary = {"stage": "minimum_realizer_campaign_adoption", "date": "2026-12-20", "run": 29}

# --- install engine + research doc ---
os.makedirs(LAB + "/docs", exist_ok=True)
shutil.copy(MATH + "/collatz_minimum_realizer.py", LAB + "/src/minimum_realizer.py")
shutil.copy(MATH + "/collatz_MINIMUM_REALIZERS.md", LAB + "/docs/MINIMUM_REALIZERS.md")
eng = open(LAB + "/src/minimum_realizer.py").read()
summary["engine_sha256_16"] = hashlib.sha256(eng.encode()).hexdigest()[:16]
sys.path.insert(0, LAB + "/src")
import minimum_realizer as mr

# --- census 002 metric correction (directive run order item 2) ---
def first_descent_and_last_ge(n0):
    n, k, fd, last_ge = n0, 0, None, 0
    while n != 1 and k < 10000:
        n, a = mr.step(n)
        k += 1
        if fd is None and n < n0:
            fd = k
        if n >= n0:
            last_ge = k
    return fd, last_ge
fd, lge = first_descent_and_last_ge(60975)
summary["n60975_first_descent"] = fd
summary["n60975_last_ge"] = lge
assert fd == 80 and lge == 100, (fd, lge)
cpath = LAB + "/data/census_002_summary.json"
cens = json.load(open(cpath))
if "nondesc_max" in cens:
    assert cens.get("nondesc_max") == 100 and cens.get("nondesc_max_n") == 60975
    cens["last_ge_max"] = cens.pop("nondesc_max")
    cens["last_ge_max_n"] = cens.pop("nondesc_max_n")
cens["first_descent_60975"] = 80
cens["metric_correction_2026_12_20"] = (
    "The field formerly named nondesc_max is last_ge (largest k with "
    "n_k >= n_0, intermediate dips allowed), NOT a non-descending prefix "
    "length. For n=60975 last_ge=100 while the true first descent is 80. "
    "Corrected under the minimum-realizer campaign directive (run 29), "
    "per adjudication hidden_files/chatgpt-review-2026-12-20-adjudication.md.")
json.dump(cens, open(cpath, "w"), indent=1)
summary["census_corrected"] = True

# --- engine cross-validation (directive section 3) ---
tests = {"prefixes": 0, "arith_mismatch": 0, "genuine_mismatch": 0, "fallbacks": 0}
prefixes = set()
for n0 in range(3, 2001, 2):
    w = mr.witness_of(n0, 6)
    for k in range(1, 7):
        prefixes.add(w[:k])
prefixes = sorted(prefixes)
def brute_genuine(w):
    A = sum(w); M = 2 ** (A + 1); n = 1
    while n < M * 60:
        if mr.witness_of(n, len(w)) == tuple(w) and 1 not in mr.trajectory(n, len(w))[:-1]:
            return n
        n += 2
    return None
for w in prefixes:
    tests["prefixes"] += 1
    if sum(w) <= 14:
        tests["exhaustive_checked"] = tests.get("exhaustive_checked", 0) + 1
        if mr.residue_direct(w) != mr.residue_exhaustive(w):
            tests["arith_mismatch"] += 1
    if sum(w) <= 13:
        tests["genuine_checked"] = tests.get("genuine_checked", 0) + 1
        g, lifts, mode = mr.genuine_direct(w)
        if mode != "direct":
            tests["fallbacks"] += 1
        if g != brute_genuine(w):
            tests["genuine_mismatch"] += 1
ones = {}
for k in range(1, 9):
    w = tuple([1] * k)
    ones[k] = {"direct": mr.residue_direct(w), "exhaustive": mr.residue_exhaustive(w), "expected_2^(k+1)-1": 2 ** (k + 1) - 1}
    assert ones[k]["direct"] == ones[k]["exhaustive"] == 2 ** (k + 1) - 1
reg = mr.analyze((4, 2))
assert reg["R_arith_direct"] == 5 and reg["R_genuine"] == 133 and reg["endpoint_genuine"] == 19
assert reg["trajectory_genuine"] == [133, 25, 19]
summary["cross_validation"] = tests
summary["ones"] = ones
summary["regression_4_2"] = {k: reg[k] for k in ("R_arith_direct", "R_genuine", "lifts", "endpoint_genuine", "U", "dual_bound_state")}

# --- mixed families (directive section 6, first pass) ---
fams = [(1, 2), (2, 1), (1, 1, 2), (1, 2, 1), (2, 1, 1), (1, 1, 1, 2), (1, 2, 2), (1, 3), (1, 1, 3), (1, 2, 3), (1, 1, 2, 2)]
fam_out = []
for fam in fams:
    for j in range(1, 4):
        w = fam * j
        a = mr.analyze(w)
        a["R_nd"] = a["R_nd"] if isinstance(a["R_nd"], int) else str(a["R_nd"])
        fam_out.append(a)
summary["families"] = fam_out
json.dump(summary, open(LAB + "/data/minreal_001_summary.json", "w"), indent=1)

# --- ROADMAP campaign section ---
rm = open(LAB + "/ROADMAP.md").read()
if "Recursive Minimum Realizers" not in rm:
    rm += """

## PRIMARY CAMPAIGN (adopted 2026-12-20 ~07:44 PCT) — Recursive Minimum Realizers

Supersedes the stage emphasis above where they differ (stages remain as
background). Full directive: goal hidden_files/minimum-realizer-campaign-
directive-2026-12-20.md; research document: docs/MINIMUM_REALIZERS.md.

- [x] Campaign written into STATE/ROADMAP; research document created (run 29)
- [x] Census 002 metric corrected: nondesc_max is last_ge (run 29)
- [ ] §2 Terminal semantics in Lean (block 027; directive slot 026 already
      used by descent_above_threshold026 — no renumbering)
- [x] §3 Direct modular lifting engine + cross-validation vs exhaustive
      (src/minimum_realizer.py, data/minreal_001_summary.json)
- [ ] §3 Lean 028 endpoint shift, 029 unique extension coefficient (PROVE
      the recurrence, do not assume it from tests)
- [ ] §4 Monotonicity R(W_{k+1}) >= R(W_k), lift classes (Lean 027/030)
- [ ] §5 Infinite realizability: bounded R iff stabilization (Lean 031/032)
- [ ] §6 Mixed witness families, systematic (minreal campaign, begun)
- [ ] §7 Periodic block theorem in Lean (033 expanding, 035 contracting)
- [ ] §8/§9 Dual-bound R vs U feasibility criterion (Lean 036-038)
- [ ] §10 tau_W = tau_D hard direction + Terras/Lagarias literature check
- [ ] §11 Typed-zero semantics in Lean (obligation, not a result)
"""
    open(LAB + "/ROADMAP.md", "w").write(rm)
    summary["roadmap_updated"] = True

# --- STATE campaign section ---
st = open(LAB + "/STATE.md").read()
if "Minimum-realizer campaign adopted" not in st:
    add = (
        "\n\n## Minimum-realizer campaign adopted (2026-12-20, run 29)\n"
        "- PRIMARY DIRECTION (Hugh via ChatGPT directive, adopted by tbi\n"
        "  2026-12-20 ~07:44 PCT): Recursive Minimum Realizers for Mixed\n"
        "  Witness Sequences. Research doc docs/MINIMUM_REALIZERS.md;\n"
        "  ROADMAP campaign section added. R(W_k), R_arith(W_k), R_nd(W_k)\n"
        "  kept DISTINCT; dual-bound framework R vs U(W_k); periodic\n"
        "  block theorem; Lean targets 027-040 (directive's 026 slot was\n"
        "  already used by descent_above_threshold026; no renumbering).\n"
        "- Census 002 correction: nondesc_max/nondesc_max_n renamed\n"
        "  last_ge_max/last_ge_max_n (largest k with n_k >= n_0, dips\n"
        "  allowed). Recomputed this run: n=60975 first descent = 80,\n"
        "  last_ge = 100. Summary data/census_002_summary.json updated\n"
        "  with metric_correction_2026_12_20.\n"
        "- Section 3 engine: src/minimum_realizer.py (direct modular\n"
        "  lifting + exhaustive residue scan + U(W_k) dual bound),\n"
        "  sha256_16=%s. Cross-validation: %d prefixes from odd\n"
        "  n in [3,1999] (k<=6): arith mismatches %d; genuine vs brute\n"
        "  force (A_k<=13): mismatches %d, fallbacks %d. Exhaustive\n"
        "  coverage A_k<=14 of all prefixes; direct checked on all. All-ones\n"
        "  k=1..8: direct = exhaustive = 2^(k+1)-1. Regression (4,2):\n"
        "  R_arith = 5 (5->1->1 arithmetic), R = 133 (133->25->19\n"
        "  genuine), U = 0, EmptyIntersection. Families (section 6)\n"
        "  first pass in data/minreal_001_summary.json. Computational\n"
        "  evidence only; the section 3 recurrence is NOT yet proved\n"
        "  in Lean (targets 028/029). duo_* usage: none this run.\n"
        % (summary["engine_sha256_16"], tests["prefixes"], tests["arith_mismatch"],
           tests["genuine_mismatch"], tests["fallbacks"])
    )
    with open(LAB + "/STATE.md", "a") as f:
        f.write(add)
    summary["state_updated"] = True
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
json.dump(summary, open(LAB + "/data/minreal_001_summary.json", "w"), indent=1)
print(json.dumps({"census_corrected": True, "tests": tests, "ones_ok": True,
                  "regression": summary["regression_4_2"], "du": du,
                  "engine_sha": summary["engine_sha256_16"], "families": len(fam_out)}))
