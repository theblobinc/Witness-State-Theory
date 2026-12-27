import json, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
lean_dir = os.path.join(LAB, "lean")
names = ["Nat.cast_mul","Nat.cast_add","Nat.cast_pow","Int.ofNat_mul","Int.ofNat_add",
"Int.ofNat_pow","Int.ofNat_lt","Int.ofNat_le","Int.ofNat_inj","Int.sub_mul","sub_mul",
"Int.mul_le_mul_of_nonneg_left","mul_le_mul_of_nonneg_left","lt_of_not_ge","add_mul",
"Int.add_mul","left_distrib","mul_sub","Int.mul_sub","Int.mul_add","mul_add",
"Int.ofNat_dvd","Nat.cast_dvd","pow_pos","Int.ofNat_succ","Int.ofNat_zero","Int.ofNat_one",
"Int.ofNat_ofNat","Int.natCast_mul","Nat.cast_ofNat","Int.ofNat_eq_coe","Int.coe_nat_mul",
"Int.coe_nat_add","Int.coe_nat_pow","Int.coe_nat_lt","Nat.cast_lt","Int.ofNat_ne_zero",
"Int.mul_le_mul_of_nonneg_right","Int.ediv_add_emod","Nat.mod_eq_zero_of_dvd","Nat.dvd_iff_mod_eq_zero"]
src = "\n".join("#check @%s" % n for n in names) + "\n"
open(os.path.join(lean_dir, "Probe.lean"), "w").write(src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
p = subprocess.run([lean_bin, "Probe.lean"], capture_output=True, text=True, timeout=300, cwd=lean_dir)
out = p.stdout + p.stderr
unknown = [n for n in names if ("unknown" in out.lower() and n in out)]
# parse per-line: collect lines mentioning each name with error
lines = out.splitlines()
bad = []
for n in names:
    for ln in lines:
        if n in ln and ("unknown" in ln.lower() or "error" in ln.lower()):
            bad.append(n); break
print(json.dumps({"rc": p.returncode, "unknown_or_error": bad,
                  "known": [n for n in names if n not in bad], "raw_tail": out[-1200:]}))
