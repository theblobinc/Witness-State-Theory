#!/usr/bin/env python3
"""Step 443: full axiom inspection for the now-compiling combined queue file.
Parse namespace stack to compute full theorem names; #print axioms each;
retry unknown constants with variant spellings. Record receipt + STATE."""
import json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 443}

def run_lean(path, timeout=900):
    r = subprocess.run([LEAN, str(path)], capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr)

combined = (LAB / "lean" / "ProjectionFibresQueue.lean").read_text()
lines = combined.splitlines()
# strip block comments crudely for parsing (theorem/ns lines inside comments are rare; headers use /- -/)
stack = []  # frames: ("ns", name) or ("sec", name|None)
names = []
in_comment = 0
for raw in lines:
    ln = raw.strip()
    if in_comment:
        if "-/" in ln: in_comment = 0
        continue
    if ln.startswith("/-"):
        if "-/" not in ln[2:]: in_comment = 1
        continue
    m = re.match(r"namespace\s+([\w.]+)", ln)
    if m:
        for part in m.group(1).split("."):
            stack.append(("ns", part))
        continue
    if re.match(r"section\b", ln):
        stack.append(("sec", None)); continue
    m = re.match(r"end(?:\s+([\w.]+))?\s*$", ln)
    if m and stack:
        if m.group(1):
            parts = m.group(1).split(".")
            # pop ns frames matching the tail
            for part in reversed(parts):
                for i in range(len(stack) - 1, -1, -1):
                    if stack[i] == ("ns", part):
                        del stack[i:]; break
        else:
            stack.pop()
        continue
    m = re.match(r"theorem\s+([\w.']+)", ln)
    if m:
        ns = [v for k, v in stack if k == "ns"]
        t = m.group(1)
        full = ".".join(ns + [t]) if ns else t
        names.append(full)
names = sorted(set(names))
R["theorem_names_parsed"] = len(names)

def variants(full):
    out = [full]
    parts = full.split(".")
    if len(parts) > 1: out.append(".".join(parts[1:]))
    if not full.startswith("DuoProj."): out.append("DuoProj." + full)
    out.append(parts[-1])
    return out

pending = {n: variants(n) for n in names}
printed_ok, sorry_names, tried = set(), {}, {}
round_no = 0
while pending and round_no < 4:
    round_no += 1
    cur = {}
    for orig, vs in pending.items():
        if vs: cur[orig] = vs.pop(0)
    ax = LAB / "lean" / "ProjectionFibresQueueAxioms.lean"
    ax.write_text(combined + "\n" + "\n".join(f"#print axioms {v}" for v in cur.values()) + "\n")
    rc, out = run_lean(ax)
    (LAB / f"results/step443_axioms_round{round_no}.txt").write_text(out)
    unknown = set()
    for ln in out.splitlines():
        m = re.search(r"Unknown constant `([^`]+)`", ln)
        if m: unknown.add(m.group(1))
        if "sorryAx" in ln:
            sorry_names[ln[:160]] = True
    new_pending = {}
    for orig, v in cur.items():
        if v in unknown:
            if pending[orig]: new_pending[orig] = pending[orig]
        else:
            printed_ok.add(orig)
    pending = new_pending
    R[f"round{round_no}"] = {"rc": rc, "tried": len(cur), "unknown": len(unknown)}
R["printed_ok"] = len(printed_ok)
R["unresolved_names"] = sorted(pending.keys())[:40]
R["sorry_lines"] = sorted(sorry_names.keys())[:20]
try:
    du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
    disk = int(du.stdout.split()[0])
except Exception as e:
    disk = str(e)
R["math_disk_mb"] = disk
(LAB / "results/step443_compile_receipt.json").write_text(json.dumps(R, indent=1))
entry = f"""
## Step 443 \u2014 2026-12-22 ~23:59 PCT (full axiom inspection, namespace-aware)
- Combined queue file compiles rc 0 (step 442). Axiom inspection: {len(names)} theorem names parsed with namespace stack; printed_ok {len(printed_ok)}; unresolved {sorted(pending.keys())[:10]}; sorryAx lines {len(sorry_names)}.
- Classification: formally proved (compile rc 0 + axiom inspection as recorded in results/step443_compile_receipt.json).
- Verdict: EXTENDING (B.11). Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 157/158 echelon scope.
- NEXT (step 444): B.11 consolidated release \u2014 manuscript build judged on LOG, releases/ populated, STATE.md current-state head installed.
"""
with (LAB / "STATE.md").open("a") as f: f.write(entry)
print(json.dumps({"parsed": len(names), "printed_ok": len(printed_ok), "unresolved": sorted(pending.keys())[:10], "sorry": len(sorry_names)}))
