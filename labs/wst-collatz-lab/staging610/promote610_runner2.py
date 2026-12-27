import json,hashlib,os,subprocess,re
L="/datastore2/xavi-wg/math/wst-collatz-lab"; ld=L+"/lean"; D=L+"/data"
BLOCK = r'''
theorem stepA_comp21_610 : forall u, stepA609 1 (stepA609 2 (8 * u + 1)) = 9 * u + 2 := by
  intro u
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
theorem stepA_comp12_610 : forall u, stepA609 2 (stepA609 1 (8 * u + 3)) = 9 * u + 4 := by
  intro u
  unfold stepA609
  have e2 : (2:Nat)^2 = 4 := by decide
  have e1 : (2:Nat)^1 = 2 := by decide
  rw [e2, e1]
  omega
theorem stepA_comp_eq610 : forall a b n, 2^a ∣ 3 * n + 1 -> 2^b ∣ 3 * stepA609 a n + 1 -> 3 * stepA609 a n + 1 = 2^b * stepA609 b (stepA609 a n) := by
  intro a b n ha hb
  exact stepA_eq_of_exact609 b (stepA609 a n) hb
'''
dst=ld+"/CollatzWitness.lean"; src=open(dst).read(); base=hashlib.sha256(src.encode()).hexdigest()
o={"run":"step610","base":base}
print("BASE",base)
if base!="9433245c1626d82b438cc6d5d22f04cdb3cf3c173f91a64ed88b28ef4a90075d":
 o["abort"]="base moved"; open(D+"/lean_step610_abort.json","w").write(json.dumps(o))
elif "stepA_comp21_610" in src:
 o["abort"]="present"; open(D+"/lean_step610_abort.json","w").write(json.dumps(o))
else:
 i=src.rfind("\nend CollatzLab"); ns=src[:i]+"\n"+BLOCK+src[i:]; cand=hashlib.sha256(ns.encode()).hexdigest()
 o["cand"]=cand; o["bytes"]=len(ns.encode())
 w=ld+"/Workstep610.lean"; open(w,"w").write(ns)
 st=re.sub(r"/-.*?-/","",ns,flags=re.S); st="\n".join(l.split("--")[0] for l in st.split("\n"))
 o["nosorry"]=not re.search(r"\b(sorry|admit)\b",st)
 p=subprocess.run(["/usr/bin/lean","Workstep610.lean"],cwd=ld,capture_output=True,text=True,timeout=560)
 o["rc"]=p.returncode; open(D+"/lean_step610_compile.log","w").write(p.stdout+p.stderr)
 o["compile_tail"]=(p.stdout+p.stderr)[-400:]
 if p.returncode==0:
  open(ld+"/Checkstep610.lean","w").write(ns+chr(10)+"#print axioms CollatzLab.stepA_comp21_610"+chr(10)+"#print axioms CollatzLab.stepA_comp12_610"+chr(10)+"#print axioms CollatzLab.stepA_comp_eq610"+chr(10))
  q=subprocess.run(["/usr/bin/lean","Checkstep610.lean"],cwd=ld,capture_output=True,text=True,timeout=560)
  ax=q.stdout+q.stderr; o["axclean"]="sorryAx" not in ax; o["axtail"]=ax[-600:]; open(D+"/lean_step610_axioms.log","w").write(ax)
 o["compiled"]=bool(p.returncode==0 and o.get("axclean") and o["nosorry"])
 if o["compiled"]:
  bk=ld+"/CollatzWitness.lean.bak-prestep610-9433245c"
  if not os.path.exists(bk): open(bk,"wb").write(src.encode())
  open(dst,"wb").write(ns.encode()); o["promoted"]=hashlib.sha256(open(dst,"rb").read()).hexdigest()==cand
 else: o["promoted"]=False
 open(D+"/lean_step610_promotion.json","w").write(json.dumps(o))
print(json.dumps(o)); print("PROMOTE609 done")
