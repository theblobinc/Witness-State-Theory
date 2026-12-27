import subprocess, os, shutil
d = "/tmp"
src = "\n".join([
 "#check @Nat.eq_of_mul_eq_mul_left",
 "#check @Nat.mul_left_cancel",
 "#check @Nat.mul_right_cancel",
 "#check @pow_pos",
 "#check @Nat.pos_pow_of_pos",
 "#check @Nat.dvd_refl",
 "#check @Dvd.dvd.refl",
 "example (a : Nat) : a ∣ a := dvd_rfl",
 "example (a : Nat) : a ∣ a := Nat.dvd_refl a",
 "example (k : Nat) : 0 < 3 ^ k := by exact pow_pos (by norm_num) k",
 "example (k n m : Nat) (h : 3 ^ k * n = 3 ^ k * m) : n = m := Nat.eq_of_mul_eq_mul_left (pow_pos (by norm_num) k) h",
 ""])
open(os.path.join(d, "probe13.lean"), "w").write(src)
lean = "/usr/bin/lean"
p = subprocess.run([lean, "/tmp/probe13.lean"], capture_output=True, text=True, cwd="/datastore2/xavi-wg/math/wst-collatz-lab/lean", timeout=300)
print("RC", p.returncode)
print((p.stdout + p.stderr)[:2600])
