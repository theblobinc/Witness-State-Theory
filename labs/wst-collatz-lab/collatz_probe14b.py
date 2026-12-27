import subprocess, os, json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"; lean_dir=os.path.join(LAB,"lean")
checks=r"""
theorem pr_rfl_pow (A : Nat) : 2 ^ (A + 1) = 2 ^ A * 2 := rfl
theorem pr_rfl_three (k : Nat) : 3 ^ (k + 1) = 3 ^ k * 3 := rfl
#check @Nat.mul_pos
#check @Nat.one_mul
#check @Nat.mul_mod
#check @Nat.mul_left_comm
#check @Nat.mul_right_comm
#check @Nat.pow_succ
"""
open(os.path.join(lean_dir,"Probe14b.lean"),"w").write(checks)
p=subprocess.run(["/usr/bin/lean","Probe14b.lean"],capture_output=True,text=True,cwd=lean_dir,timeout=300)
out=p.stdout+p.stderr
open(os.path.join(LAB,"data","lean_014_probe2.log"),"w").write(out)
print(json.dumps({"rc":p.returncode,"out":out[:2500]}))
