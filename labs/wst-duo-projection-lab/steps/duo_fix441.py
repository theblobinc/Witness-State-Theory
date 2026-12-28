#!/usr/bin/env python3
"""Step 441: 381 joint_bounds Nat.max case-split (+hcost fix from 440);
359 filter decide-condition if_pos/if_neg + term cex/example;
351 rankFromSNF cons-case simp variants. Standalone rc-0 installs only.
Combined recompile + axioms + STATE."""
import json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 441}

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

def standalone(n, body, tag):
    probe = LAB / f"lean/probe441_{n}_{tag}.lean"
    probe.write_text("namespace DuoProj\n" + body + "\nend DuoProj\n")
    rc, out = run_lean(probe)
    errs = [ln for ln in out.splitlines() if "error" in ln]
    probe.unlink()
    return rc, errs, out

def try_variants(n, variants):
    log, last = [], ""
    for tag, body in variants:
        if body is None: continue
        rc, errs, out = standalone(n, body, tag)
        last = out
        log.append({"tag": tag, "rc": rc, "errs": len(errs), "lines": errs[:4]})
        if rc == 0:
            seg_path(n).write_text(seg_header(n) + body)
            return log, True
    (LAB / f"results/step441_{n}_fail.txt").write_text(last)
    return log, False

# ---------- 381 ----------
b = seg_body(381)
b = b.replace("have h2 := hcost k", "have h2 := hcost")
old_joint = """  have h1 := hle1 k
  have h2 := hle2 k
  have h3 := hloj k
  have h4 := hhij k
  constructor <;> omega"""
new_joint = """  have h1 := hle1 k
  have h2 := hle2 k
  have h3 := hloj k
  have h4 := hhij k
  rcases Nat.le_total (rt1 k) (rt2 k) with hc | hc
  · have e1 : Nat.max (rt1 k) (rt2 k) = rt2 k := Nat.max_eq_right hc
    have e2 : Nat.max (rt1 k - r k) (rt2 k - r k) = rt2 k - r k :=
      Nat.max_eq_right (by omega)
    rw [e2]; constructor <;> omega
  · have e1 : Nat.max (rt1 k) (rt2 k) = rt1 k := Nat.max_eq_left hc
    have e2 : Nat.max (rt1 k - r k) (rt2 k - r k) = rt1 k - r k :=
      Nat.max_eq_left (by omega)
    rw [e2]; constructor <;> omega"""
v381 = b.replace(old_joint, new_joint) if old_joint in b else None
R["381"], R["381_installed"] = try_variants(381, [("maxsplit", v381)])

# ---------- 359 ----------
b359 = seg_body(359)
MEM = "fun y hy => (List.not_mem_nil hy).elim"
inner0 = "\u27e8" + MEM + ", trivial\u27e9"
def base359(b):
    b = re.sub(r"theorem step359_cexA_scan_pivots_ok[^\n]*",
               "theorem step359_cexA_scan_pivots_ok : strictInc359 [0] := " + inner0, b)
    b = re.sub(r"theorem step359_cexB_scan_pivots_ok[^\n]*",
               "theorem step359_cexB_scan_pivots_ok : strictInc359 [0, 1] := \u27e8fun y hy => by rw [List.mem_singleton] at hy; omega, " + inner0 + "\u27e9", b)
    ex = ("theorem step359_filter_example : strictInc359 (([0, 1, 2, 3] : List Nat).filter (fun x => (x != 1) = true)) := by\n"
          "  apply strictInc359_filter\n"
          "  refine \u27e8fun y hy => by simp at hy; omega, \u27e8fun y hy => by simp at hy; omega, \u27e8fun y hy => by simp at hy; omega, " + inner0 + "\u27e9\u27e9\u27e9")
    b = re.sub(r"theorem step359_filter_example.*?(?=\ntheorem |\Z)", ex + "\n", b, flags=re.S)
    return b
def fix359(style):
    bb = base359(b359)
    if style == "decideif":
        bb = bb.replace("rw [List.filter_cons, if_pos hp]",
                        "rw [List.filter_cons, if_pos (show decide (p x = true) = true by simp [hp])]")
        bb = bb.replace("rw [List.filter_cons, if_neg hp]",
                        "rw [List.filter_cons, if_neg (show \u00ac (decide (p x = true) = true) by simp [hp])]")
    elif style == "ofpos":
        bb = bb.replace("rw [List.filter_cons, if_pos hp]",
                        "rw [List.filter_cons_of_pos (show decide (p x = true) = true by simp [hp])]")
        bb = bb.replace("rw [List.filter_cons, if_neg hp]",
                        "rw [List.filter_cons_of_neg (show \u00ac (decide (p x = true) = true) by simp [hp])]")
    elif style == "simp":
        bb = bb.replace("rw [List.filter_cons, if_pos hp]", "simp only [List.filter_cons, hp, if_true]")
        bb = bb.replace("rw [List.filter_cons, if_neg hp]", "simp only [List.filter_cons, hp, if_false]")
    elif style == "simpall":
        bb = bb.replace("rw [List.filter_cons, if_pos hp]", "simp [hp]")
        bb = bb.replace("rw [List.filter_cons, if_neg hp]", "simp [hp]")
    return bb
R["359"], R["359_installed"] = try_variants(359, [(s, fix359(s)) for s in ("decideif", "ofpos", "simp", "simpall")])

# ---------- 351 ----------
b351 = seg_body(351)
cons_old = "    simp [rankFromSNF, hd, ih ht]"
def fix351(style):
    bb = b351
    if style == "filtercons":
        bb = bb.replace(cons_old, "    simp [rankFromSNF, List.filter_cons, hd, ih ht]")
    elif style == "hfil":
        rep = """    have hfil : List.filter (fun d => !(p \u2223 d)) (d :: t) = List.filter (fun d => !(p \u2223 d)) t := by
      simp [List.filter_cons, hd]
    have hlen : rankFromSNF (d :: t) p = rankFromSNF t p := by
      unfold rankFromSNF; rw [hfil]
    rw [hlen]; exact ih ht"""
        bb = bb.replace(cons_old, rep)
    elif style == "filternil":
        rep = """    unfold rankFromSNF
    rw [List.length_eq_zero]
    apply List.filter_eq_nil_iff.mpr
    intro x hx
    have hxd : p \u2223 x := h x (by simp [hx])
    simp [hxd]"""
        bb = bb.replace(cons_old, rep)
    elif style == "decide":
        bb = bb.replace(cons_old, "    simp only [rankFromSNF, List.filter_cons]\n    rw [if_neg (by simp [hd])]\n    exact ih ht")
    return bb
R["351_lines"] = [f"{i+1}: {ln}" for i, ln in enumerate(b351.splitlines())]
R["351"], R["351_installed"] = try_variants(351, [(s, fix351(s)) for s in ("filtercons", "hfil", "filternil", "decide")])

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
(LAB / "results/step441_errors.txt").write_text(out2)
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
(LAB / "results/step441_compile_receipt.json").write_text(json.dumps(R, indent=1))
entry = f"""
## Step 441 \u2014 2026-12-22 ~23:40 PCT (381 max-split, 359 decide-condition, 351 cons variants)
- Installed: 381={R.get('381_installed')}, 359={R['359_installed']}, 351={R['351_installed']}. Variant logs in results/step441_compile_receipt.json; failures in results/step441_<n>_fail.txt.
- Combined: segments {len(segs)}, theorems {len(theorems)}, compile rc {rc2}, errors {len(errlines)} by segment {json.dumps(R['errors_by_segment'])}; axiom rc {arc}, axiom_bad {len(bad)}; disk {disk} MB.
- Classification: computationally verified within stated bounds (receipts) / theorems in still-failing segments UNPROVED.
- Verdict: EXTENDING (B.11). Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 157/158 echelon scope.
- NEXT (step 442): remaining failing segments from step441 receipt \u2014 per-segment standalone verification, full recompile + axioms.
"""
with (LAB / "STATE.md").open("a") as f: f.write(entry)
print(json.dumps({"compile_rc": rc2, "errors_by_segment": R["errors_by_segment"], "theorems": len(theorems),
                  "installed": {"381": R.get("381_installed"), "359": R["359_installed"], "351": R["351_installed"]}}))
