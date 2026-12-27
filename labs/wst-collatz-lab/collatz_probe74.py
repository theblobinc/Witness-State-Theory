import subprocess, json, os
LEAN = "/datastore2/xavi-wg/math/wst-collatz-lab/lean"
checks = ["Int.natAbs_mul", "Int.natAbs_pow", "Int.natAbs_dvd_natAbs", "Nat.le_of_dvd", "Int.natAbs_pos", "Int.natAbs_of_nonneg", "Int.ofNat_lt", "Int.natAbs_eq_zero", "Nat.pow_le_pow_left", "Int.dvd_natAbs", "Int.natAbs_dvd"]
src = "\n".join("#check @%s" % c for c in checks) + "\n"
src += "example (P D n : Int) : (P - D) * n = P * n - D * n := by ring\n"
src += "example (P D n S : Int) : (P - D) * n + S = 0 -> (D - P) * n = S := by intro h; have h2 : (D - P) * n = -((P - D) * n) := by ring; omega\n"
p = os.path.join(LEAN, "Probe74.lean")
open(p, "w").write(src)
r = subprocess.run(["/usr/bin/lean", "Probe74.lean"], cwd=LEAN, capture_output=True, text=True, timeout=600)
print(json.dumps({"rc": r.returncode, "out": (r.stdout + r.stderr)[:5500]}))
os.remove(p)
