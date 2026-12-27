import subprocess, os, json
LEAN = "/usr/bin/lean"
tests = {
 "ring": "example (a b : Nat) : (a + 2) * (b * 81) = 81 * (a * b) + 162 * b := by ring\n",
 "nlinarith": "example (p A B : Nat) (h : p * A < B) (hA : A <= p * A) : 81 * (p * A) + 162 * A < 256 * B := by nlinarith\n",
 "pow_add": "example (p : Nat) : (9 : Nat) ^ (p + 2) = 9 ^ p * 81 := by rw [Nat.pow_add]; norm_num\n",
 "pow_add2": "example (p : Nat) : (9 : Nat) ^ (p + 2) = 9 ^ p * 81 := by rw [Nat.pow_add]\n",
 "mul_lt": "example (a b c : Nat) (h : a < b) (hc : 0 < c) : a * c < b * c := by exact Nat.mul_lt_mul_right hc h\n",
 "head": None,
}
out = {}
for name, src in tests.items():
    if src is None: continue
    pth = "/tmp/probe92_%s.lean" % name
    open(pth, "w").write(src)
    p = subprocess.run([LEAN, pth], capture_output=True, text=True, timeout=300)
    out[name] = {"rc": p.returncode, "err": (p.stdout + p.stderr)[:300]}
# lean file head + version
p = subprocess.run([LEAN, "--version"], capture_output=True, text=True)
out["lean_version"] = (p.stdout + p.stderr).strip()[:200]
head = open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean").read(1200)
out["file_head"] = head
st = open("/datastore2/xavi-wg/math/wst-collatz-lab/STATE.md").read()
out["state_head"] = st[:1800]
out["state_len"] = len(st)
print(json.dumps(out, indent=1))
