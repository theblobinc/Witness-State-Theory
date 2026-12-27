#!/usr/bin/env python3
"""Step 442: fix remaining segments 378/375/369/372.
378: binder (r aug : Nat->Nat->Nat) gave r two-arg arity; split binders.
375: first-branch htop/hnext/hperm repairs.
369: succ-case constructor directions after rw [hSeq] at h1.
372: funext/propext equality instead of rw on iff.
Standalone/prefix rc-0 installs only. Combined recompile + axioms + STATE."""
import json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 442}

def run_lean(path, timeout=600):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)

def seg_path(n):
    h = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    return h[0] if h else None

def seg_body(n):
    txt = seg_path(n).read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: txt = txt[e + 2:]
    return txt

def seg_header(n):
    txt = seg_path(n).read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: return txt[:e + 2]
    return ""

def standalone(n, body, tag, prefix=""):
    probe = LAB / f"lean/probe442_{n}_{tag}.lean"
    probe.write_text("namespace DuoProj\n" + prefix + body + "\nend DuoProj\n")
    rc, out = run_lean(probe)
    errs = [ln for ln in out.splitlines() if "error" in ln]
    probe.unlink()
    return rc, errs, out

def try_variants(n, variants, prefix=""):
    log, last = [], ""
    for tag, body in variants:
        if body is None: continue
        rc, errs, out = standalone(n, body, tag, prefix)
        last = out
        log.append({"tag": tag, "rc": rc, "errs": len(errs), "lines": errs[:4]})
        if rc == 0:
            seg_path(n).write_text(seg_header(n) + body)
            return log, True
    (LAB / f"results/step442_{n}_fail.txt").write_text(last)
    return log, False

# ---------- 378 ----------
b378 = seg_body(378)
v378 = b378.replace("(r aug : Nat -> Nat -> Nat)", "(r : Nat -> Nat) (aug : Nat -> Nat -> Nat)")
R["378_changed"] = (v378 != b378)
R["378"], R["378_installed"] = try_variants(378, [("splitbinder", v378 if v378 != b378 else None)])

# ---------- 369 ----------
b369 = seg_body(369)
old369 = """    constructor
    \u00b7 intro h
      rcases (h1.mp h) with h2 | h2
      \u00b7 exact (ih x).mp h2
      \u00b7 exact hinv x h2
    \u00b7 intro h
      exact h1.mpr (Or.inl ((ih x).mpr h))"""
new369 = """    constructor
    \u00b7 intro h
      rcases (h1.mp h) with h2 | h2
      \u00b7 exact h2
      \u00b7 exact hinv x h2
    \u00b7 intro h
      exact h1.mpr (Or.inl h)"""
v369 = b369.replace(old369, new369) if old369 in b369 else None
R["369"], R["369_installed"] = try_variants(369, [("swapdir", v369)])

# ---------- 375 ----------
b375 = seg_body(375)
def fix375(b):
    b = b.replace("    have htop : r (k + (n - r k)) = n := by omega",
                  "    have hb : r (k + (n - r k)) <= n := hbound _\n    have htop : r (k + (n - r k)) = n := by omega")
    old_hn = """    have hnext : r (k + (n - r k) + 1) = n := by
      apply Nat.le_antisymm (hbound _)
      rw [\u2190 htop]; exact hmono _"""
    new_hn = """    have hnext : r (k + (n - r k) + 1) = n := by
      apply Nat.le_antisymm (hbound _)
      have hm := hmono (k + (n - r k))
      omega"""
    b = b.replace(old_hn, new_hn)
    b = b.replace("have := hperm (k + (n - r k)) (by rw [Nat.add_assoc] at hnext \u22a2; exact hnext) j",
                  "have := hperm (k + (n - r k)) (hnext.trans htop.symm) j")
    return b
v375 = fix375(b375)
R["375_changed"] = (v375 != b375)
R["375"], R["375_installed"] = try_variants(375, [("firstbranch", v375 if v375 != b375 else None)])

# ---------- 372 (prefix: 348 + fixed 369 + 370) ----------
b372 = seg_body(372)
old372 = "  rw [step369_stabilization S F hstep k hinv m]"
new372 = """  have hSeq : S (k + m) = S k :=
    funext (fun x => propext ((step369_stabilization S F hstep k hinv m) x))
  rw [hSeq]"""
v372 = b372.replace(old372, new372) if old372 in b372 else None
prefix372 = seg_body(348) + "\n" + seg_body(369) + "\n" + seg_body(370) + "\n"
R["372"], R["372_installed"] = try_variants(372, [("funext", v372)], prefix=prefix372)

# ---------- combined ----------
QUEUE = list(range(348, 354)) + list(range(358, 390))
segs, missing = [], []
for n in QUEUE:
    h = sorted((LAB / "lean").glob(f"step{n}_*.lean"))
    if h: segs.append((n, h[0]))
    else: missing.append(n)
base = (LAB / "lean" / "ProjectionFibres.lean").read_text()
idx = base.rfind("end DuoProj")
body, theorems, seg_ranges = "", [], []
for n, p in segs:
    txt = p.read_text()
    if txt.lstrip().startswith("/*"):
        e = txt.find("*/")
        if e >= 0: txt = txt[e + 2:]
    start_line = base[:idx].count("\n") + body.count("\n") + 2
    body += "\n" + txt + "\n"
    seg_ranges.append((start_line, start_line + txt.count("\n"), n))
    theorems += re.findall(r"^theorem\s+(\S+)", txt, flags=re.M)
combined = base[:idx] + body + "\n" + base[idx:]
cp = LAB / "lean" / "ProjectionFibresQueue.lean"
cp.write_text(combined)
rc2, out2 = run_lean(cp, timeout=900)
(LAB / "results/step442_errors.txt").write_text(out2)
errlines = [ln for ln in out2.splitlines() if "error" in ln]
def seg_of(line):
    m = re.search(r":(\d+):\d+:", line)
    if not m: return None
    ln = int(m.group(1))
    for a, bb, n in seg_ranges:
        if a <= ln <= bb: return n
    return "base"
by_seg = {}
for e in errlines: by_seg.setdefault(str(seg_of(e)), []).append(e[:180])
ax = LAB / "lean" / "ProjectionFibresQueueAxioms.lean"
ax.write_text(combined + "\n" + "\n".join(f"#print axioms {t}" for t in theorems) + "\n")
arc, aout = run_lean(ax, timeout=900)
bad = [ln for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()]
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    disk = int(du.stdout.split()[0])
except Exception as e:
    disk = str(e)
R.update({"segments_found": len(segs), "missing_steps": missing, "theorems": len(theorems),
          "compile_rc": rc2, "error_count": len(errlines),
          "errors_by_segment": {k: len(v) for k, v in by_seg.items()},
          "axiom_rc": arc, "axiom_bad_count": len(bad), "math_disk_mb": disk})
(LAB / "results/step442_compile_receipt.json").write_text(json.dumps(R, indent=1))
entry = f"""
## Step 442 \u2014 2026-12-22 ~23:55 PCT (378 binder arity, 375 first branch, 369 directions, 372 funext)
- Installed: 378={R.get('378_installed')}, 375={R.get('375_installed')}, 369={R.get('369_installed')}, 372={R.get('372_installed')}. Variant logs in results/step442_compile_receipt.json; failures in results/step442_<n>_fail.txt.
- Combined: segments {len(segs)}, theorems {len(theorems)}, compile rc {rc2}, errors {len(errlines)} by segment {json.dumps(R['errors_by_segment'])}; axiom rc {arc}, axiom_bad {len(bad)}; disk {disk} MB.
- Classification: computationally verified within stated bounds (receipts) / theorems in still-failing segments UNPROVED.
- Verdict: EXTENDING (B.11). Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 157/158 echelon scope.
- NEXT (step 443): remaining failing segments from step442 receipt \u2014 per-segment standalone verification, full recompile + axioms.
"""
with (LAB / "STATE.md").open("a") as f: f.write(entry)
print(json.dumps({"compile_rc": rc2, "errors_by_segment": R["errors_by_segment"], "theorems": len(theorems),
                  "installed": {"378": R.get("378_installed"), "375": R.get("375_installed"), "369": R.get("369_installed"), "372": R.get("372_installed")}}))
