import json, hashlib, os, subprocess, re
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"; lean_dir=os.path.join(LAB,"lean"); data=os.path.join(LAB,"data")
BASE="e3533acd1441b27924fee0fad3d3288111d9017ceacc393efb474929f17ea426"
BLOCK='''theorem dcmp_asymm (s B t A : Nat) (h : Dcmp s B t A) : ¬ Dcmp t A s B :=
  fun h2 => Nat.lt_irrefl _ (Nat.lt_trans h2 h)
theorem dcmp_trichotomy (s B t A : Nat) :
    Dcmp s B t A ∨ 3 ^ s * 2 ^ B = 3 ^ t * 2 ^ A ∨ Dcmp t A s B := by
  unfold Dcmp
  omega
theorem dcmp_le_iff_not_rev (s B t A : Nat) :
    3 ^ t * 2 ^ A ≤ 3 ^ s * 2 ^ B ↔ ¬ Dcmp s B t A := by
  unfold Dcmp
  omega
theorem exists_window_argmax (f : Nat → Nat) (t : Nat) (ht : 0 < t) :
    ∃ p, p < t ∧ ∀ i, i < t → f i ≤ f p := by
  induction t with
  | zero => exact False.elim (Nat.lt_irrefl 0 ht)
  | succ n ih =>
    cases n with
    | zero =>
      refine ⟨0, by omega, ?_⟩
      intro i hi
      have hi0 : i = 0 := by omega
      rw [hi0]
      exact Nat.le_refl _
    | succ m =>
      obtain ⟨p, hp, hm⟩ := ih (by omega)
      cases Nat.le_total (f (Nat.succ m)) (f p) with
      | inl hle =>
        refine ⟨p, by omega, ?_⟩
        intro i hi
        cases Nat.lt_or_ge i (Nat.succ m) with
        | inl hlt => exact hm i hlt
        | inr hge =>
          have hi2 : i = Nat.succ m := by omega
          rw [hi2]
          exact hle
      | inr hge =>
        refine ⟨Nat.succ m, by omega, ?_⟩
        intro i hi
        cases Nat.lt_or_ge i (Nat.succ m) with
        | inl hlt => exact Nat.le_trans (hm i hlt) hge
        | inr hge2 =>
          have hi2 : i = Nat.succ m := by omega
          rw [hi2]
          exact Nat.le_refl _
'''
out={"run":"dcmp594-promotion-20261224","block_sha256":hashlib.sha256(BLOCK.encode()).hexdigest()}
def sh(cmd, timeout=560, cwd=None):
    p=subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout+p.stderr)
dst=os.path.join(lean_dir,"CollatzWitness.lean")
src=open(dst).read(); out["base_sha256"]=hashlib.sha256(src.encode()).hexdigest()
if out["base_sha256"]!=BASE:
    out["abort"]="base moved"; print(json.dumps(out)); raise SystemExit
if re.search(r"(?m)^theorem\s+exists_window_argmax\b", src):
    out["abort"]="already present"; print(json.dumps(out)); raise SystemExit
assert src.rstrip().endswith("end CollatzLab")
idx=src.rfind("\nend CollatzLab")
new_src=src[:idx]+"\n"+BLOCK+src[idx:]
cand=hashlib.sha256(new_src.encode()).hexdigest(); out["candidate_sha256"]=cand; out["candidate_bytes"]=len(new_src.encode())
work=os.path.join(lean_dir,"Workdcmp594.lean"); open(work,"w").write(new_src)
stripped=re.sub(r"/-.*?-/","",new_src,flags=re.S); stripped="\n".join(l.split("--")[0] for l in stripped.split("\n"))
out["no_sorry_admit"]=(len(re.findall(r"\b(sorry|admit)\b", stripped))==0)
rc,outc=sh("/usr/bin/lean "+os.path.basename(work), timeout=560, cwd=lean_dir)
out["compile_rc"]=rc; out["compile_errors"]=[l[:300] for l in outc.splitlines() if "error" in l.lower()][:20]
open(os.path.join(data,"lean_dcmp594_compile.log"),"w").write(outc)
if rc==0:
    chk=new_src+"\n#print axioms CollatzLab.exists_window_argmax\n"
    chkf=os.path.join(lean_dir,"Checkdcmp594.lean"); open(chkf,"w").write(chk)
    rca,ax=sh("/usr/bin/lean "+os.path.basename(chkf), timeout=560, cwd=lean_dir)
    out["axiom_rc"]=rca; out["axiom_tail"]=ax[-500:]; out["axioms_clean"]=("sorryAx" not in ax)
    open(os.path.join(data,"lean_dcmp594_axioms.log"),"w").write(ax)
out["compiled"]=bool(rc==0 and out.get("axioms_clean") and out["no_sorry_admit"])
if out["compiled"]:
    bak=os.path.join(lean_dir,"CollatzWitness.lean.bak-preargmax594-e3533acd")
    if not os.path.exists(bak): open(bak,"wb").write(src.encode())
    open(dst,"wb").write(new_src.encode())
    back=open(dst,"rb").read(); out["promoted_sha256"]=hashlib.sha256(back).hexdigest()
    out["hash_match"]=(out["promoted_sha256"]==cand); out["promoted"]=bool(out["hash_match"])
else:
    out["promoted"]=False
out["du_math"]=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.strip()
open(os.path.join(data,"lean_dcmp594_promotion.json"),"w").write(json.dumps(out,indent=1))
print(json.dumps(out)[:2500])
print("PROMOTE594 done")
