import subprocess, os, json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"; lean_dir=os.path.join(LAB,"lean")
dst=os.path.join(lean_dir,"CollatzWitness.lean")
src=open(dst).read()
summary={"stage":"lean_014_iter1","date":"2026-12-20","base_sha256_16":hashlib.sha256(src.encode()).hexdigest()[:16]}
assert "prefix_dvd" in src and "odd_inv_pow_two" not in src
M="2 ^ (cumAOf a k)"; S="SsumOf a k"; X=f"({M} - {S} % {M})"
section = r'''
/-- Lean 014: existence half of congruence realizability (Hensel lift).
    odd_inv_pow_two: every odd m has an inverse modulo 2^A, built by
    induction on A (bit-by-bit Hensel lifting, parity case split via
    Nat.mod_two_eq_zero_or_one). prefix_exists: every abstract prefix
    has a positive n satisfying the prefix_dvd congruence -- the
    existence counterpart of Lean 013 prefix_dvd (necessity). -/
theorem pow_two_pos014 : forall j, 0 < 2 ^ j := by
  intro j
  induction j with
  | zero => omega
  | succ j ih =>
    have h2 : 2 ^ (j + 1) = 2 ^ j * 2 := rfl
    rw [h2]; omega

theorem pow_three_odd014 : forall k, (3 ^ k) % 2 = 1 := by
  intro k
  induction k with
  | zero => rfl
  | succ k ih =>
    have h3 : 3 ^ (k + 1) = 3 ^ k * 3 := rfl
    rw [h3, Nat.mul_mod, ih]

theorem odd_inv_pow_two (m : Nat) (hm : m % 2 = 1) :
    forall A, exists u q, 0 < u /\ m * u = 1 + q * 2 ^ A := by
  intro A
  induction A with
  | zero => exact ⟨1, m - 1, by omega, by omega⟩
  | succ A ih =>
    obtain ⟨u, q, hu, h⟩ := ih
    have hM : 2 ^ (A + 1) = 2 ^ A * 2 := rfl
    rcases Nat.mod_two_eq_zero_or_one q with hq | hq
    · have hqd : 2 * (q / 2) + q % 2 = q := Nat.div_add_mod q 2
      have hqeq : q = (q / 2) * 2 := by omega
      refine ⟨u, q / 2, hu, ?_⟩
      have e1 : (q / 2) * (2 ^ A * 2) = q * 2 ^ A := by
        rw [← Nat.mul_assoc, Nat.mul_right_comm, ← hqeq]
      rw [hM, e1]; exact h
    · have hqd : 2 * ((q + m) / 2) + (q + m) % 2 = q + m :=
        Nat.div_add_mod (q + m) 2
      have hpar : (q + m) % 2 = 0 := by omega
      have hqeq : q + m = ((q + m) / 2) * 2 := by omega
      refine ⟨u + 2 ^ A, (q + m) / 2, by have hp := pow_two_pos014 A; omega, ?_⟩
      have e1 : ((q + m) / 2) * (2 ^ A * 2) = (q + m) * 2 ^ A := by
        rw [← Nat.mul_assoc, Nat.mul_right_comm, ← hqeq]
      have e2 : m * (u + 2 ^ A) = (1 + q * 2 ^ A) + m * 2 ^ A := by
        rw [Nat.mul_add, h]
      have e3 : (q + m) * 2 ^ A = q * 2 ^ A + m * 2 ^ A := Nat.add_mul q m (2 ^ A)
      rw [hM, e1, e2, e3]; omega

theorem prefix_exists (a : Nat -> Nat) (k : Nat) :
    exists n, 0 < n /\ 2 ^ (cumAOf a k) ∣ 3 ^ k * n + SsumOf a k := by
  obtain ⟨u, q, hu, hinv⟩ := odd_inv_pow_two (3 ^ k) (pow_three_odd014 k) (cumAOf a k)
  have hMpos : 0 < __M__ := pow_two_pos014 _
  have hS : __S__ = __M__ * (__S__ / __M__) + __S__ % __M__ := (Nat.div_add_mod _ _).symm
  have hR : __S__ % __M__ < __M__ := Nat.mod_lt _ hMpos
  refine ⟨u * __X__, Nat.mul_pos hu (by omega), ⟨(__S__ / __M__ + 1) + q * __X__, ?_⟩⟩
  have e1 : 3 ^ k * (u * __X__) = __X__ + (q * __X__) * __M__ := by
    have e1a : 3 ^ k * (u * __X__) = (3 ^ k * u) * __X__ := (Nat.mul_assoc _ _ _).symm
    have e1b : (q * __M__) * __X__ = (q * __X__) * __M__ := by
      rw [Nat.mul_assoc, Nat.mul_comm __M__ __X__, ← Nat.mul_assoc]
    rw [e1a, hinv, Nat.add_mul, e1b, Nat.one_mul]
  have e2 : __M__ * ((__S__ / __M__ + 1) + q * __X__)
      = (__M__ * (__S__ / __M__) + __M__) + (q * __X__) * __M__ := by
    have e2a : __M__ * (q * __X__) = (q * __X__) * __M__ := Nat.mul_comm _ _
    rw [Nat.mul_add, Nat.mul_add, e2a, Nat.mul_one]
  rw [e1, e2]; omega

theorem ones_prefix_exists (k : Nat) :
    exists n, 0 < n /\ 2 ^ k ∣ 3 ^ k * n + SsumOf (fun _ => 1) k := by
  obtain ⟨n, hn, hd⟩ := prefix_exists (fun _ => 1) k
  rw [cumAOf_ones k] at hd
  exact ⟨n, hn, hd⟩

'''
section = section.replace("__M__", M).replace("__S__", S).replace("__X__", X)
assert src.rstrip().endswith("end CollatzLab")
new_src = src.rstrip()[: -len("end CollatzLab")] + section + "\nend CollatzLab\n"
open(dst,"w").write(new_src)
summary["lean_file_sha256_16"]=hashlib.sha256(new_src.encode()).hexdigest()[:16]
summary["lean_file_bytes"]=len(new_src)
p=subprocess.run(["/usr/bin/lean","--version"],capture_output=True,text=True,cwd=lean_dir,timeout=60)
summary["lean_version"]=(p.stdout+p.stderr).strip()[:160]
p=subprocess.run(["/usr/bin/lean","CollatzWitness.lean"],capture_output=True,text=True,cwd=lean_dir,timeout=900)
out=p.stdout+p.stderr
summary["compile_rc"]=p.returncode
summary["compile_output_tail"]=out[-1800:]
open(os.path.join(LAB,"data","lean_014_compile.log"),"w").write(out)
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.strip()
summary["du_math"]=du
open(os.path.join(LAB,"data","lean_014_summary.json"),"w").write(json.dumps(summary,indent=1))
tail=out[-350:].replace("\n"," | ")
state_add=("\n\n## Lean 014 receipt, iteration 1 (2026-12-20, run 13, Stage 4)\n"
 f"- lean/CollatzWitness.lean sha256_16={summary['lean_file_sha256_16']} bytes={len(new_src)} compile_rc={p.returncode} version: {summary['lean_version'][:110]}\n"
 f"- compile output tail: {tail}\n"
 "- Theorems attempted in 014: pow_two_pos014, pow_three_odd014, odd_inv_pow_two (Hensel-lift inverse of an odd m modulo 2^A, induction on A, parity split on q), prefix_exists (existence half of the prefix congruence: a positive n with 2^(cumAOf a k) | 3^k*n + SsumOf a k for every abstract prefix a, k), ones_prefix_exists (corollary via cumAOf_ones).\n"
 "- Probe jobs 20261220T111430Z-86c41fbae6 (failed: lean path ~/.elan/bin/lean absent on prod4; /usr/bin/lean is the binary, per lean_013 summary) and 20261220T111636Z-fe497d224e / 20261220T111846Z-66a4187d82 established core names: Nat.pow_succ, Nat.mul_pos, Nat.one_mul, Nat.mul_mod, Nat.mul_left_comm, Nat.mul_right_comm exist; pow_succ, pow_succ', Nat.even_or_odd absent; 2^(A+1) = 2^A*2 and 3^(k+1) = 3^k*3 hold by rfl.\n"
 f"- summary data/lean_014_summary.json; compile log data/lean_014_compile.log; du_math: {du} (limit 50 GB)\n"
 "- Scope honesty: prefix_exists is congruence-level existence (the exact counterpart of 013 prefix_dvd). Trajectory-level existence (the constructed n actually realizing the prefix step-by-step with exact v2 at each step) remains open in Lean; the Python realizability.py already constructs trajectory realizers computationally. Not a proof of Collatz.\n")
with open(os.path.join(LAB,"STATE.md"),"a") as f: f.write(state_add)
print(json.dumps({"compile_rc":p.returncode,"sha":summary["lean_file_sha256_16"],"du":du,"tail":out[-600:]}))
