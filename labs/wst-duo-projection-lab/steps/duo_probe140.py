import subprocess
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
variants = {
    "nodup_length_le_of_subset": "theorem t (l : List Nat) (hnd : l.Nodup) (h : forall x, x ∈ l -> x < 5) : l.length <= 5 := by\n  have h2 : l ⊆ List.range 5 := by intro x hx; exact List.mem_range.mpr (h x hx)\n  exact List.Nodup.length_le_of_subset hnd h2 (by simp)\n",
    "sublist_range_of_nodup_subset": "theorem t (l : List Nat) (hnd : l.Nodup) (h : l ⊆ List.range 5) : List.Sublist l (List.range 5) := by\n  exact List.Sublist.of_nodup_subset hnd h\n",
    "length_range": "theorem t (n : Nat) : (List.range n).length = n := List.length_range\n",
    "nodup_length_le": "theorem t (l : List Nat) (hnd : l.Nodup) (h : forall x, x ∈ l -> x < 5) : l.length <= 5 := by\n  have h2 : l ⊆ List.range 5 := by intro x hx; exact List.mem_range.mpr (h x hx)\n  have h3 := List.Sublist.length_le (List.Sublist.of_nodup_subset hnd h2)\n  simpa using h3\n",
}
for name, code in variants.items():
    p = f"/tmp/probe140_{name}.lean"
    open(p, "w").write(code)
    r = subprocess.run([LEAN, p], capture_output=True, text=True)
    print(name, "rc", r.returncode, (r.stdout + r.stderr)[:300].replace("\n", " | "))
