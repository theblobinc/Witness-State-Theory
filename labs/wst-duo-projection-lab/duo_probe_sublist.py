import subprocess
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
variants = {
    "slnil": "theorem t : List.Sublist ([] : List Nat) [] := List.Sublist.slnil\n",
    "dotnil": "theorem t : List.Sublist ([] : List Nat) [] := .nil\n",
    "refl": "theorem t : List.Sublist ([] : List Nat) [] := List.Sublist.refl []\n",
    "append": "theorem t (a b c d : List Nat) (h1 : List.Sublist a b) (h2 : List.Sublist c d) : List.Sublist (a ++ c) (b ++ d) := List.Sublist.append h1 h2\n",
    "append_slnil": "theorem t (a b : List Nat) (h : List.Sublist a b) : List.Sublist ([] ++ a) ([] ++ b) := List.Sublist.append List.Sublist.slnil h\n",
}
for name, code in variants.items():
    p = f"/tmp/sub_{name}.lean"
    open(p, "w").write(code)
    r = subprocess.run([LEAN, p], capture_output=True, text=True)
    print(name, "rc", r.returncode, (r.stdout + r.stderr)[:200].replace("\n", " | "))
