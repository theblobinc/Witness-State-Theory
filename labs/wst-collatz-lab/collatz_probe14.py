import subprocess, os, json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"; lean_dir=os.path.join(LAB,"lean")
src=open(os.path.join(lean_dir,"CollatzWitness.lean")).read()
checks="""
#check @pow_succ
#check @pow_succ'
#check @Nat.even_or_odd
#check @Nat.mod_two_eq_zero_or_one
#check @Nat.mod_lt
#check @Nat.div_add_mod
#check @Nat.mul_add
#check @Nat.add_mul
#check @Nat.dvd_add
#check @Nat.mul_dvd_mul
"""
open(os.path.join(lean_dir,"Probe14.lean"),"w").write(src+checks)
p=subprocess.run(["/usr/bin/lean","Probe14.lean"],capture_output=True,text=True,cwd=lean_dir,timeout=900)
out=p.stdout+p.stderr
open(os.path.join(LAB,"data","lean_014_probe.log"),"w").write(out)
print(json.dumps({"rc":p.returncode,"out":out[:3000]}))
