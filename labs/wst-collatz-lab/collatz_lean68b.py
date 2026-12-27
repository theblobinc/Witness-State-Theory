import json, hashlib, os, subprocess, shutil
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
def sh(cmd, timeout=1200, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)
summary = {"stage": "lean_068_exact_modulus_fix1", "date": "2026-12-21", "run": 82,
  "note": "v1 candidate failed compile_rc=1: generic algebra lemma names (mul_add etc) unknown in Lean 4.35 core; v2 uses Int.* names verified by probe jobs 20261222T003852Z and 20261222T004114Z."}
lean_dir = os.path.join(LAB, "lean")
probe = os.path.join(lean_dir, "Probe82.lean")
if os.path.exists(probe): os.remove(probe)
shutil.copy(MATH + "/collatz_block068.txt", os.path.join(lean_dir, "block068.txt"))
dst = os.path.join(lean_dir, "CollatzWitness.lean")
src = open(dst).read()
summary["base_sha256_full"] = hashlib.sha256(src.encode()).hexdigest()
blocks_txt = open(os.path.join(lean_dir, "block068.txt")).read()
summary["block_sha256_full"] = hashlib.sha256(blocks_txt.encode()).hexdigest()
assert "first_crossing_package067" in src and "exact_modulus_package068" not in src
assert src.rstrip().endswith("end CollatzLab")
idx = src.rfind("\nend CollatzLab")
new_src = src[:idx] + "\n" + blocks_txt + src[idx:]
work = os.path.join(lean_dir, "Work068.lean")
open(work, "w").write(new_src)
cand_hash = hashlib.sha256(new_src.encode()).hexdigest()
summary["candidate_sha256_full"] = cand_hash
lean_bin = "/usr/bin/lean"
rcv, outv = sh(lean_bin + " --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
rc, outc = sh("%s Work068.lean" % lean_bin, timeout=1200, cwd=lean_dir)
summary["compile_rc"] = rc; summary["compile_output_tail"] = outc[-2000:]
open(os.path.join(LAB, "data", "lean_068_compile.log"), "w").write(outc)
summary["no_sorry_admit"] = ("sorry" not in new_src) and ("admit" not in new_src)
ax_out = ""
if rc == 0:
    chk = new_src + "\n#print axioms CollatzLab.exact_modulus068\n#print axioms CollatzLab.exact_modulus_package068\n#print axioms CollatzLab.closed_form_shift068\n"
    open(os.path.join(lean_dir, "Check068.lean"), "w").write(chk)
    rca, ax_out = sh("%s Check068.lean" % lean_bin, timeout=1200, cwd=lean_dir)
    summary["axiom_check_rc"] = rca; summary["axiom_output"] = ax_out[-1500:]
    summary["axioms_clean"] = ("sorryAx" not in ax_out)
if rc == 0 and summary.get("axioms_clean"):
    open(dst, "w").write(new_src)
    promoted_hash = hashlib.sha256(open(dst, "rb").read()).hexdigest()
    summary["promoted"] = True; summary["promoted_sha256_full"] = promoted_hash
    summary["hash_match"] = (promoted_hash == cand_hash); summary["lean_file_bytes"] = len(new_src)
else:
    summary["promoted"] = False
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_068_summary.json"), "w").write(json.dumps(summary, indent=1))
state_path = os.path.join(LAB, "STATE.md")
st = open(state_path).read()
if summary.get("promoted"):
    old = "- Lean milestone: 068 exact modulus 2^{A_k+1} NOT promoted this run (see ledger). Latest promoted: 067."
    new = "- Lean milestone: 068 exact modulus 2^{A_k+1} PROMOTED (candidate sha256 " + cand_hash[:16] + "..., hash match True, axioms clean True)."
    if old in st: st = st.replace(old, new); open(state_path, "w").write(st)
    lines = ["", "## Lean 068 receipt (2026-12-21, run 82, exact modulus 2^{A_k+1}; review-80 item 067)",
      "- CollatzWitness.lean sha256=" + cand_hash + " bytes=" + str(len(new_src)) + " compile_rc=0; candidate-to-promoted hash match=True; axioms: " + ax_out.strip().replace("\n", " | ")[:400],
      "- v1 candidate failed compile (generic lemma names unknown in Lean 4.35 core); v2 uses Int.* names, probe-verified. exact_modulus_aux068, exact_modulus068, closed_form_shift068, exact_modulus_package068 formally proved: determining modulus EXACTLY 2^{A_k+1}.",
      "- Computational (data/collatz_lifting_068_summary.json, from the v1 driver run, same run): 2,864 prefixes realized by r and r+2D, not by r+D (0 exceptions); 4,999 genuine starts congruent to direct realizer mod 2D. n0=63 ratios typed: U_Q ratio 84244659018371145/48215861999407177 = 1.7472395084..., U_N=36 ratio 7/4.",
      "- Verdict: CONVERGING -- criterion (c): admissible realizer space for every prefix measurably reduced to one residue class modulo the exact 2^{A_k+1}, proved and sharp at closed-form level. Open core unchanged: P1, P2, uniform bound in R(W_k) form.",
      "- summary data/lean_068_summary.json; block lean/block068.txt; du_math: " + du + " (limit 50 GB)"]
    with open(state_path, "a") as f: f.write("\n".join(lines) + "\n")
    doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
    if os.path.exists(doc):
        with open(doc, "a") as f:
            f.write("\n\n## Update (2026-12-21, run 82): Lean 068, exact modulus 2^{A_k+1}\nTwo closed-form realizers of one prefix with odd endpoints differ by a multiple of 2D (exact_modulus068, via the endpoint-parity factor and a Bezout witness for 3^k against 2^{A_k+1}); shifting by exactly 2D always gives another realizer (closed_form_shift068). The determining modulus is exactly 2^{A_k+1} -- correcting the 2^{A_k+k} misstatement in the run-66 record. Genuine engine checks this run are computational evidence within stated bounds.\n")
print(json.dumps({"compile_rc": rc, "promoted": summary.get("promoted"), "sha_full": cand_hash, "hash_match": summary.get("hash_match"), "axioms_clean": summary.get("axioms_clean"), "axiom_tail": ax_out[-400:], "du": du, "tail": summary["compile_output_tail"][-600:]}))
