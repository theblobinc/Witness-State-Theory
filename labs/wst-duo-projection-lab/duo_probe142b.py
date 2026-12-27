import subprocess
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
DEF = """
def strictInc : List Nat -> Prop
  | [] => True
  | a :: l => (forall x, x ∈ l -> a < x) ∧ strictInc l
"""
variants = {
 "v1_nodup_cons_omega": DEF + """
theorem t : forall l : List Nat, strictInc l -> l.Nodup := by
  intro l
  induction l with
  | nil => intro _; exact List.nodup_nil
  | cons a l ih =>
    intro h
    rw [List.nodup_cons]
    constructor
    · intro ha; have hlt := h.1 a ha; omega
    · exact ih h.2
""",
 "v2_simp": DEF + """
theorem t : forall l : List Nat, strictInc l -> l.Nodup := by
  intro l
  induction l with
  | nil => intro _; simp
  | cons a l ih =>
    intro h
    rw [List.nodup_cons]
    exact ⟨fun ha => by have hlt := h.1 a ha; omega, ih h.2⟩
""",
 "v3_pairwise_exists": "theorem t (l : List Nat) (h : List.Pairwise (· < ·) l) : True := trivial\n",
 "v4_nodup_cons_iff": "theorem t (a : Nat) (l : List Nat) : (a :: l).Nodup ↔ a ∉ l ∧ l.Nodup := List.nodup_cons\n",
}
for name, code in variants.items():
    p = f"/tmp/probe142b_{name}.lean"
    open(p, "w").write(code)
    r = subprocess.run([LEAN, p], capture_output=True, text=True)
    print(name, "rc", r.returncode, (r.stdout + r.stderr)[:500].replace("\n", " | "), flush=True)
print("PROBE142B_DONE")
