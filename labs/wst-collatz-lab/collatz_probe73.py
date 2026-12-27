import subprocess, json, os
LEAN = "/datastore2/xavi-wg/math/wst-collatz-lab/lean"
checks = [
 "Int.natAbs_of_nonneg", "Int.ofNat_natAbs_of_nonneg", "Int.natAbs_cast",
 "Nat.find", "Nat.find_spec", "Nat.find_min'", "Nat.find_min",
 "Int.ediv_add_emod", "Int.div_add_mod", "Int.emod_add_ediv",
 "Int.ofNat_le", "Int.ofNat_lt", "Int.ofNat_pos",
 "Int.natAbs_lt_iff_mul_self_lt", "Int.ofNat_natAbs_eq_iff",
 "Int.emod_nonneg", "Int.emod_lt_of_pos", "Int.ediv_nonneg",
 "Int.natAbs_mul_self", "Int.coe_natAbs", "Int.ofNat_natAbs_of_nonneg",
 "Nat.exists_infinite_principle", "Int.eq_natAbs_of_zero_le",
]
src = "\n".join("#check @%s" % c for c in checks) + "\n"
p = os.path.join(LEAN, "Probe73.lean")
open(p, "w").write(src)
r = subprocess.run(["/usr/bin/lean", "Probe73.lean"], cwd=LEAN, capture_output=True, text=True, timeout=600)
print(json.dumps({"rc": r.returncode, "out": (r.stdout + r.stderr)[:5500]}))
os.remove(p)
