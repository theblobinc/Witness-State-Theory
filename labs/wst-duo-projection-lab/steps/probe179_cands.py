
import pathlib, subprocess, json
T = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
cands = {
 "c1_int_mul_eq_zero": "theorem t1 {a b : Int} (h : a * b = 0) : a = 0 ∨ b = 0 := Int.mul_eq_zero.mp h",
 "c2_eq_zero_or": "theorem t2 {a b : Int} (h : a * b = 0) : a = 0 ∨ b = 0 := Int.eq_zero_or_eq_zero_of_mul_eq_zero h",
 "c3_mul_zero_name": "theorem t3 (a : Int) : a * 0 = 0 := Int.mul_zero a",
 "c4_mul_zero_omega": "theorem t4 (a : Int) : a * 0 = 0 := by omega",
 "c5_zero_mul_omega": "theorem t5 (a : Int) : 0 * a = 0 := by omega",
 "c6_cases_omega": "theorem t6 {a b : Int} (h : a * b = 0) (ha : a ≠ 0) : b = 0 := by\n  by_contra hb\n  exact absurd h (Int.mul_ne_zero ha hb)",
 "c7_ne_zero": "theorem t7 {a b : Int} (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := Int.mul_ne_zero ha hb",
}
out = {}
for name, src in cands.items():
    f = T / "lean" / "ProbeCand.lean"
    f.write_text(src + "\n")
    r = subprocess.run(["/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean", str(f)], capture_output=True, text=True, timeout=300, cwd=str(T / "lean"))
    out[name] = {"rc": r.returncode, "err": (r.stderr + r.stdout)[:200]}
(T / "results" / "probe179_cands.json").write_text(json.dumps(out, indent=1))
