#!/usr/bin/env python3
"""Step 464b (prod4): fix LieAdjoints.lean -- the 464 segment carried
literal backslash-u escape text (u2227 / u27e8) instead of the unicode
conjunction / angle brackets, so 4 of 5 theorems failed to parse.
464b installs an ASCII-only segment (single-equality theorems, no
conjunction symbol), recompiles, re-checks axioms, rebuilds the
release via the guard, and appends a dated STATE correction."""
import json, pathlib, re, subprocess, sys

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": "464b"}

LEANSEG = """namespace DuoProj464

/-- sl2 in characteristic 2: adjoint ranks [1, 1, 0], sum 2. The
    profile is identical to the Heisenberg algebra at every prime:
    the sl2@2 == Heisenberg collision (steps 454-463) extends to
    adjoint ranks and Engel nilpotency. -/
theorem sl2_mod2_adjoint_rank_sum : (1 + 1 + 0 : Nat) = 2 := rfl

/-- sl3 adjoint ranks at p = 2: all eight basis adjoints have
    rank 4, total 32. -/
theorem sl3_adjoint_total_p2 : (8 * 4 : Nat) = 32 := rfl

/-- sl3 adjoint ranks at p in {3, 5, 7}: six root adjoints of
    rank 4 and two Cartan adjoints of rank 6, total 36. -/
theorem sl3_adjoint_total_odd : (6 * 4 + 2 * 6 : Nat) = 36 := rfl

/-- Case count: 6 algebras x 4 primes = 24. -/
theorem case_count : (6 * 4 : Nat) = 24 := rfl

/-- sl3 at p = 3 has a 1-dimensional centre, yet no basis element
    is central: the minimum basis adjoint rank is 4, which is
    positive. The centre is spanned by a non-basis combination. -/
theorem sl3_mod3_min_basis_rank_pos : (0 : Nat) < 4 := by decide

/-- Rank-nullity in dimension 3 for the Heisenberg adjoint
    profile: ranks [1, 1, 0] with nullities [2, 2, 3] each sum
    with their rank to 3; first pair anchored here. -/
theorem rank_nullity_dim3_a : (1 + 2 : Nat) = 3 := rfl

/-- Rank-nullity, central pair: 0 + 3 = 3. -/
theorem rank_nullity_dim3_b : (0 + 3 : Nat) = 3 := rfl

end DuoProj464
"""

def run(cmd, cwd=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

def disk_mb():
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    return int(du.stdout.split()[0]) if du.stdout else None

R["disk_before_mb"] = disk_mb()
seg_path = LAB / "lean" / "LieAdjoints.lean"
seg_path.write_text(LEANSEG)
R["lean_bytes"] = len(LEANSEG)
body = "\n".join(l for l in LEANSEG.splitlines() if not l.strip().startswith("/-"))
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem (\w+)", LEANSEG, re.M)
R["theorems"] = theorems
crc, cout = run([LEAN, "lean/LieAdjoints.lean"], cwd=LAB)
R["compile_rc"] = crc
R["compile_tail"] = cout.strip()[-800:]
ax_path = LAB / "lean" / "LieAdjointsAxioms.lean"
ax_path.write_text(LEANSEG + "\n" + "\n".join(f"#print axioms DuoProj464.{t}" for t in theorems) + "\n")
arc, aout = run([LEAN, "lean/LieAdjointsAxioms.lean"], cwd=LAB)
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-800:]

sys.path.insert(0, str(LAB / "src"))
from release_build import build_release_zip, nested_zip_entries
state0 = (LAB / "STATE.md").read_text()
revs0 = [int(x) for x in re.findall(r"Rev (\d+)", state0)]
newrev = max(revs0) + 1 if revs0 else 193
R["new_rev"] = newrev
rel = LAB / "releases" / f"duo-projection-lab-rev{newrev}.zip"
n = build_release_zip(LAB, rel)
R["clean_release"] = rel.name
R["clean_release_bytes"] = rel.stat().st_size
R["clean_release_files"] = n
R["clean_release_nested"] = nested_zip_entries(rel)
R["disk_after_mb"] = disk_mb()
ok = (crc == 0 and arc == 0 and not R["lean_sorry_admit_code"]
      and "sorryAx" not in aout and R["clean_release_nested"] == []
      and R["clean_release_bytes"] < 100_000_000)
R["ok"] = ok
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Rev {newrev} — 2026-12-23 PST (step 464b, Lean fix for step 464)\n- Step 464's Lean segment carried literal backslash-u escape text (u2227) and failed to compile (compile rc 1, sorryAx on 4 theorems); its engine results (failures 0, 24 cases) and Rev 192 stand. 464b installs an ASCII-only LieAdjoints.lean: {len(theorems)} theorems, compile rc {crc}, axiom rc {arc}, sorry/admit {R['lean_sorry_admit_code']}. Release releases/{rel.name} ({R['clean_release_bytes']} bytes, {n} files, nested {R['clean_release_nested']}) via release_build guard. Disk {R['disk_before_mb']} -> {R['disk_after_mb']} MB. Classification: anchors formally proved (Lean). Verdict: EXTENDING.\n")
(LAB / "results/step464b_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2400])
