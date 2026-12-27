import subprocess, json, os
LEAN = "/datastore2/xavi-wg/math/wst-collatz-lab/lean"
checks = ["Int.mul_pos", "neg_mul", "Int.neg_mul", "Nat.eq_zero_or_pos", "Int.mul_nonneg", "mul_pos", "Int.neg_sub", "neg_sub_eq", "sub_eq_neg_add"]
src = "\n".join("#check @%s" % c for c in checks) + "\n"
src += "example (P D n : Int) : (D - P) * n = -((P - D) * n) := by have h : D - P = -(P - D) := by omega; rw [h, neg_mul]\n"
src += "example (a b : Int) : 0 < a -> 0 < b -> 0 < a * b := by intro h1 h2; exact Int.mul_pos h1 h2\n"
p = os.path.join(LEAN, "Probe74b.lean")
open(p, "w").write(src)
r = subprocess.run(["/usr/bin/lean", "Probe74b.lean"], cwd=LEAN, capture_output=True, text=True, timeout=600)
print(json.dumps({"rc": r.returncode, "out": (r.stdout + r.stderr)[:4500]}))
os.remove(p)
