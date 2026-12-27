import subprocess, os, json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"; lean_dir=os.path.join(LAB,"lean")
dst=os.path.join(lean_dir,"CollatzWitness.lean")
src=open(dst).read()
oldlog=open(os.path.join(LAB,"data","lean_014_compile.log")).read()
errs=[l for l in oldlog.splitlines() if "error" in l]
summary={"stage":"lean_014_iter2","date":"2026-12-20","base_sha256_16":hashlib.sha256(src.encode()).hexdigest()[:16],"iter1_errors":errs}
old="Nat.mul_comm 2 ^ (cumAOf a k) (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k))"
new="Nat.mul_comm (2 ^ (cumAOf a k)) (2 ^ (cumAOf a k) - SsumOf a k % 2 ^ (cumAOf a k))"
assert old in src, "patch site not found"
src=src.replace(old,new)
open(dst,"w").write(src)
summary["lean_file_sha256_16"]=hashlib.sha256(src.encode()).hexdigest()[:16]
summary["lean_file_bytes"]=len(src)
p=subprocess.run(["/usr/bin/lean","CollatzWitness.lean"],capture_output=True,text=True,cwd=lean_dir,timeout=900)
out=p.stdout+p.stderr
summary["compile_rc"]=p.returncode
summary["compile_output_tail"]=out[-1800:]
summary["errors"]=[l for l in out.splitlines() if "error" in l]
open(os.path.join(LAB,"data","lean_014_compile.log"),"w").write(out)
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.strip()
summary["du_math"]=du
open(os.path.join(LAB,"data","lean_014_summary.json"),"w").write(json.dumps(summary,indent=1))
tail=out[-350:].replace("\n"," | ")
state_add=("\n\n## Lean 014 receipt, iteration 2 (2026-12-20, run 13, Stage 4)\n"
 f"- lean/CollatzWitness.lean sha256_16={summary['lean_file_sha256_16']} bytes={len(src)} compile_rc={p.returncode}\n"
 f"- compile output tail: {tail}\n"
 f"- Iteration 1 errors were: {'; '.join(errs)[:400]} -- a parse failure in prefix_exists e1b: Nat.mul_comm applied to the unparenthesized power term 2 ^ (cumAOf a k). Iteration 2 parenthesizes it. Theorems in 014: pow_two_pos014, pow_three_odd014, odd_inv_pow_two, prefix_exists, ones_prefix_exists.\n"
 f"- summary data/lean_014_summary.json; du_math: {du} (limit 50 GB). Status: {'COMPILED rc 0' if p.returncode==0 else 'NOT COMPILED (see errors in summary)'}. Not a proof of Collatz.\n")
with open(os.path.join(LAB,"STATE.md"),"a") as f: f.write(state_add)
print(json.dumps({"compile_rc":p.returncode,"sha":summary["lean_file_sha256_16"],"errors":summary["errors"][:6],"tail":out[-500:]}))
