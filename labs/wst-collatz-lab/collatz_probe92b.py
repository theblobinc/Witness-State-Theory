import subprocess, json
LEAN = "/usr/bin/lean"
CWD = "/datastore2/xavi-wg/math/wst-collatz-lab/lean"
tests = {
 "pow_add2": "example (p : Nat) : (9 : Nat) ^ (p + 2) = 9 ^ p * 81 := by rw [Nat.pow_add]\n",
 "ident_simp": "example (a b : Nat) : (a + 2) * (b * 81) = 81 * (a * b) + 162 * b := by simp [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]\n",
 "ident_omega_after": "example (a b : Nat) : (a + 2) * (81 * b) = 81 * (a * b) + 162 * b := by rw [Nat.add_mul]; rw [Nat.mul_assoc a 81 b, Nat.mul_comm a 81, <- Nat.mul_assoc]; omega\n",
 "mul_lt_right1": "example (a b c : Nat) (h : a < b) (hc : 0 < c) : a * c < b * c := by exact Nat.mul_lt_mul_right hc h\n",
 "mul_lt_right2": "example (a b c : Nat) (h : a < b) : a * c < b * c := by exact Nat.mul_lt_mul_right (by omega : 0 < c) h\n",
 "mul_le": "example (a b c d : Nat) (h1 : a <= b) (h2 : c <= d) : a * c <= b * d := by exact Nat.mul_le_mul h1 h2\n",
 "pow_succ_form": "example (p : Nat) : (9 : Nat) ^ (p + 2) = 81 * 9 ^ p := by rw [show p + 2 = (p + 1) + 1 from rfl, Nat.pow_succ, Nat.pow_succ]; simp [Nat.mul_assoc]\n",
}
out = {}
for name, src in tests.items():
    pth = "/tmp/probe92b_%s.lean" % name
    open(pth, "w").write(src)
    p = subprocess.run([LEAN, pth], capture_output=True, text=True, timeout=300, cwd=CWD)
    out[name] = {"rc": p.returncode, "err": (p.stdout + p.stderr)[:400]}
p = subprocess.run([LEAN, "--version"], capture_output=True, text=True, cwd=CWD)
out["lean_version"] = (p.stdout + p.stderr).strip()[:200]
print(json.dumps(out, indent=1))
