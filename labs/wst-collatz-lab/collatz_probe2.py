import json, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
lean_dir = os.path.join(LAB, "lean")
base = open(os.path.join(lean_dir, "CollatzWitness.lean")).read()
checks = ["closed_form","descent_of","L2_desc","nodesc_of_le","cumA","Ssum","oddIt",
"Int.natCast_mul","Int.natCast_add","Int.natCast_pow","not_le","Int.not_le","Int.lt_of_not_ge",
"Int.mul_lt_mul_left","Int.mul_lt_mul_of_nonneg_left","Int.lt_of_mul_lt_mul_left",
"Int.mul_le_mul_left","Int.ofNat_dvd","Nat.dvd_iff_mod_eq_zero","Nat.mod_eq_zero_of_dvd",
"Int.ofNat_zero","Int.ofNat_one","Int.ofNat_ne_zero","Int.mul_le_mul_of_nonneg_right",
"Int.natCast_lt","Int.ofNat_eq_coe","Int.ofNat_mul","Int.mul_lt_mul_right"]
src = base + "\n" + "\n".join("#check @%s" % n for n in checks) + "\n"
open(os.path.join(lean_dir, "Probe2.lean"), "w").write(src)
elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
p = subprocess.run([lean_bin, "Probe2.lean"], capture_output=True, text=True, timeout=600, cwd=lean_dir)
out = p.stdout + p.stderr
open(os.path.join(LAB, "data", "lean_012_probe2.log"), "w").write(out)
bad = []
for n in checks:
    for ln in out.splitlines():
        if n in ln and ("unknown" in ln.lower()):
            bad.append(n); break
print(json.dumps({"rc": p.returncode, "unknown": bad, "out_len": len(out)}))
# print signatures for the lab's own lemmas (first 7 checks) in slices
for n in checks[:7]:
    for ln in out.splitlines():
        if ln.strip().startswith(n) or (": " in ln and n in ln.split(":")[0]):
            print("SIG", n, "::", ln.strip()[:300]); break
