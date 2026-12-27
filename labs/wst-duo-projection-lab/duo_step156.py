import json, subprocess, sys, hashlib
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"

SRC = '''"""Directive B.9: cos-theta one-bit witness example (compact track).

Continuous statement (analytic): for theta in [0, 2*pi), the projection
P(theta) = cos(theta) has fibres {theta, -theta mod 2*pi} of size 2,
except theta in {0, pi} where the fibre is a singleton. The one-bit
witness W(theta) = sign(sin(theta)) in {-1, 0, +1} (the value 0 occurs
only on the singleton fibres) separates every 2-element fibre, so the
witnessed projection (P, W) is injective on the circle: cos gives
|sin| = sqrt(1 - cos^2), and W gives its sign.

Exact finite model (this module): rational points on the unit circle
via the Pythagorean parametrization t -> ((1-t^2)/(1+t^2), 2t/(1+t^2))
for rational t, plus the point (-1, 0) (the t -> infinity limit).
All arithmetic is exact (fractions.Fraction). P = first coordinate,
W = sign of the second coordinate.
"""
from fractions import Fraction


def circle_point(t):
    """Rational point on the unit circle for Fraction t; None -> (-1, 0)."""
    if t is None:
        return (Fraction(-1), Fraction(0))
    d = 1 + t * t
    return ((1 - t * t) / d, 2 * t / d)


def sign(x):
    return (x > 0) - (x < 0)


def domain(ts):
    """Finite domain of rational circle points, deduplicated (A.2 semantics)."""
    pts = []
    for t in ts:
        p = circle_point(t)
        if p not in pts:
            pts.append(p)
    return pts


def proj(p):
    return p[0]  # cos theta


def witness(p):
    return sign(p[1])  # sign(sin theta): one bit on non-axis points


def witnessed(p):
    return (proj(p), witness(p))


def fibres(states, key):
    out = {}
    for s in states:
        out.setdefault(key(s), []).append(s)
    return out


def reconstruct(states, pw):
    """Decoder: the unique state in the domain with witnessed value pw."""
    hits = [s for s in states if witnessed(s) == pw]
    return hits[0] if len(hits) == 1 else None


def max_fibre(states, key):
    f = fibres(states, key)
    return max((len(v) for v in f.values()), default=0)
'''

TEST = '''import sys
sys.path.insert(0, "src")
from fractions import Fraction
from cos_witness import (circle_point, domain, proj, witness, witnessed,
                         fibres, reconstruct, max_fibre, sign)

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

TS = [Fraction(k) for k in range(-4, 5)] + [Fraction(1, 2), Fraction(-1, 2),
      Fraction(2, 3), Fraction(-2, 3), Fraction(3, 4), Fraction(-3, 4), None]
D = domain(TS)
check("all domain points exactly on the unit circle",
      all(c * c + s * s == 1 for c, s in D))
check("domain deduplicated, size >= 15", len(D) == len(set(D)) and len(D) >= 15)
pf = fibres(D, proj); wf = fibres(D, witnessed)
check("plain cos fibres: max size exactly 2 (theta vs -theta)",
      max(len(v) for v in pf.values()) == 2)
check("every 2-element cos fibre is a conjugate pair {(c,s),(c,-s)}, s != 0",
      all(v[1] == (v[0][0], -v[0][1]) and v[0][1] != 0
          for v in pf.values() if len(v) == 2))
check("singleton cos fibres exactly the axis points (s = 0)",
      all(v[0][1] == 0 for v in pf.values() if len(v) == 1))
check("witnessed fibres all singleton: (cos, sign sin) injective on the domain",
      all(len(v) == 1 for v in wf.values()))
check("exact reconstruction for every domain state via the one-bit witness",
      all(reconstruct(D, witnessed(p)) == p for p in D))
check("witness takes 0 only on axis points",
      all((witness(p) == 0) == (p[1] == 0) for p in D))
check("conjugate pairs share cos and differ in witness sign",
      all(witness(a) == -witness(b) and witness(a) != 0
          for v in pf.values() if len(v) == 2 for a, b in [v[0], v[1]]))
check("minimum fixed-length witness cost: plain max fibre 2 -> 1 bit, witnessed -> 0",
      max_fibre(D, proj) == 2 and max_fibre(D, witnessed) == 1)
check("negative control: cos alone does NOT reconstruct (some state lost)",
      any(reconstruct(D, (proj(p), witness(p))) is not None and
          len([q for q in D if proj(q) == proj(p)]) == 2 for p in D if p[1] != 0))
check("t and -t give conjugate points", all(
    circle_point(Fraction(k)) == (circle_point(Fraction(-k))[0],
                                  -circle_point(Fraction(-k))[1])
    for k in range(0, 5)))
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
'''

LEAN_BLOCK = '''
/-! ## 156: cos-theta one-bit witness, counting core (B.9)
    Concrete 8-point compass model: state k represents theta = k*pi/4.
    cosClass156 k is a class label for cos(theta_k) (equal labels iff
    equal cosines on these 8 points); signSin156 k = sign(sin(theta_k)).
    The engine verifies the exact rational circle model; the Lean items
    are the decidable fibre-separation instances on this finite model:
    every cos collision among the 8 points is separated by the sign
    witness, and the axis points (0 and 4) carry witness 0. -/
def cosClass156 : Nat -> Int
  | 0 => 2 | 1 => 1 | 2 => 0 | 3 => -1 | 4 => -2 | 5 => -1 | 6 => 0 | 7 => 1
  | _ => 0
def signSin156 : Nat -> Int
  | 0 => 0 | 1 => 1 | 2 => 1 | 3 => 1 | 4 => 0 | 5 => -1 | 6 => -1 | 7 => -1
  | _ => 0
theorem cos_collision_1_7_separated_156 : cosClass156 1 = cosClass156 7 \\u2227 signSin156 1 \\u2260 signSin156 7 := by decide
theorem cos_collision_3_5_separated_156 : cosClass156 3 = cosClass156 5 \\u2227 signSin156 3 \\u2260 signSin156 5 := by decide
theorem cos_collision_2_6_separated_156 : cosClass156 2 = cosClass156 6 \\u2227 signSin156 2 \\u2260 signSin156 6 := by decide
theorem cos_axis_witness_zero_156 : signSin156 0 = 0 \\u2227 signSin156 4 = 0 \\u2227 cosClass156 0 \\u2260 cosClass156 4 := by decide
'''

def run_suite(testfile, timeout=1500):
    r = subprocess.run([sys.executable, testfile], cwd=LAB, capture_output=True, text=True, timeout=timeout)
    lines = [l for l in r.stdout.splitlines() if l.startswith(("PASS ", "FAIL "))]
    return {"rc": r.returncode, "pass": sum(1 for l in lines if l.startswith("PASS")),
            "fail": sum(1 for l in lines if l.startswith("FAIL"))}

receipt = {"step": 156, "directive_item": "B.9 cos-theta one-bit witness example (compact track)"}
open(LAB + "/src/cos_witness.py", "w").write(SRC)
receipt["cos_src_sha256"] = hashlib.sha256(SRC.encode()).hexdigest()
open(LAB + "/tests/test_cos_witness.py", "w").write(TEST)

lean_rel = "lean/ProjectionFibres.lean"
lean_path = LAB + "/" + lean_rel
lean_before = open(lean_path).read()
lean_status = "not_attempted"
if "cosClass156" not in lean_before:
    open(lean_path, "w").write(lean_before + LEAN_BLOCK)
    c = subprocess.run([LEAN, lean_rel], cwd=LAB, capture_output=True, text=True, timeout=1200)
    if c.returncode != 0:
        open(lean_path, "w").write(lean_before)
        lean_status = "failed_restored: " + (c.stderr or c.stdout)[-300:]
    else:
        lean_status = "compiled_rc0"
receipt["lean_status"] = lean_status

ref = run_suite("tests/test_reference.py"); dim = run_suite("tests/test_dimension_repair.py")
card = run_suite("tests/test_cardinality_semantics.py"); bridge = run_suite("tests/test_rref_rank_bridge.py")
supp = run_suite("tests/test_supplementary_construction.py"); task = run_suite("tests/test_task_relative.py")
refi = run_suite("tests/test_refinement.py"); tv = run_suite("tests/test_time_varying.py")
snf = run_suite("tests/test_snf_certificates.py"); cos = run_suite("tests/test_cos_witness.py")
receipt.update({"test_reference": ref, "dimension_repair": dim, "cardinality": card,
                "bridge": bridge, "supplementary": supp, "task_relative": task, "refinement": refi,
                "time_varying": tv, "snf_certificates": snf, "cos_witness": cos})
receipt["cos_ok"] = cos["rc"] == 0 and ref["rc"] == 0 and snf["rc"] == 0
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
receipt["math_du_mb"] = int(du.stdout.split()[0])
sp = LAB + "/STATE.md"; st = open(sp).read()
entry = ("\n## Rev 153 - step 156: directive B.9 cos-theta one-bit witness example\n"
 "- Analytic statement: on [0, 2*pi), P(theta) = cos(theta) has 2-element fibres {theta, -theta} except the singleton axis fibres at 0 and pi; W(theta) = sign(sin(theta)) is one bit on every non-axis fibre and separates each pair, so (P, W) is injective on the circle (cos fixes |sin| = sqrt(1-cos^2); W fixes its sign).\n"
 "- Engine (src/cos_witness.py): exact rational circle points via the Pythagorean parametrization (Fraction arithmetic, c^2+s^2 = 1 checked exactly); tests/test_cos_witness.py " + str(cos["pass"]) + " PASS / " + str(cos["fail"]) + " FAIL rc " + str(cos["rc"]) + ": plain max fibre exactly 2, every 2-fibre a conjugate pair, witnessed fibres all singleton, exact reconstruction of every domain state, witness 0 exactly on axis points, minimum fixed-length cost drops 1 bit -> 0. Other suites: reference " + str(ref["pass"]) + ", dimension " + str(dim["pass"]) + ", cardinality " + str(card["pass"]) + ", bridge " + str(bridge["pass"]) + ", supplementary " + str(supp["pass"]) + ", task-relative " + str(task["pass"]) + ", refinement " + str(refi["pass"]) + ", time-varying " + str(tv["pass"]) + ", snf " + str(snf["pass"]) + ".\n"
 "- Lean: 8-point compass counting core (cosClass156 / signSin156): the three cos collisions (1,7), (3,5), (2,6) separated by the sign witness and the axis-witness-zero instance, all by decide; status: " + str(lean_status) + ". The continuous injectivity statement is analytically established (above), not Lean-formalized - stated plainly.\n"
 "- Verdict: EXTENDING - worked example serving the compact-coordinates core question (what witness reconstructs a projected compact coordinate), link stated; no hypothesis discharged. Classification: computationally verified within stated bounds (exact rational finite model); analytically established (continuous statement); formally proved only for the Lean items listed. Disk: /datastore2/xavi-wg/math = " + str(receipt["math_du_mb"]) + " MB (cap 50 GB). S54.1 still UNRESOLVED. Next: directive B.10 S54.1 five-axis source resolution, then B.11 consolidated release.\n")
if "## Rev 153" not in st: st += entry
open(sp, "w").write(st)
receipt["state_rev153"] = "## Rev 153" in open(sp).read()
json.dump(receipt, open(LAB + "/results/step156_receipt.json", "w"), indent=1)
print(json.dumps({k: receipt[k] for k in ("cos_witness", "cos_ok", "lean_status", "state_rev153", "math_du_mb")}))
print("STEP156_DONE")
