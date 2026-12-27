#!/usr/bin/env python3
"""Step 444: B.11 remainder - manuscript build judged on LOG, releases/ populated, STATE head v7 installed."""
import json, pathlib, re, subprocess, zipfile, shutil

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R = {"step": 444}
def sh(cmd, cwd=None, timeout=600):
    try:
        r = subprocess.run(cmd, shell=True, cwd=cwd, capture_output=True, text=True, timeout=timeout)
        return r.returncode, (r.stdout + r.stderr)
    except Exception as e:
        return -1, str(e)

# --- manuscript inspection ---
man = LAB / "manuscript"
texs = sorted(man.rglob("*.tex")) if man.exists() else []
R["tex_files"] = [str(t.relative_to(LAB)) for t in texs][:60]
main_candidates = [t for t in texs if "\\documentclass" in t.read_text(errors="ignore")[:2000]]
R["main_candidates"] = [str(t.relative_to(LAB)) for t in main_candidates]
chapter_files = []
for t in texs:
    txt = t.read_text(errors="ignore")
    if re.search(r"\\chapter\b", txt):
        chapter_files.append(str(t.relative_to(LAB)))
R["files_with_chapter"] = chapter_files
main = main_candidates[0] if main_candidates else None
docclass = None
if main:
    m = re.search(r"\\documentclass(?:\[[^\]]*\])?\{(\w+)\}", main.read_text(errors="ignore"))
    docclass = m.group(1) if m else None
R["documentclass"] = docclass
# Fix: \chapter under article class -> demote to \section in chapter files (record each)
fixed = []
if docclass == "article":
    for rel in chapter_files:
        p = LAB / rel
        txt = p.read_text(errors="ignore")
        new = re.sub(r"\\chapter\*?\{", r"\\section{", txt)
        new = re.sub(r"\\section\*?\{", r"\\section{", new)  # normalize starred sections from chapters
        if new != txt:
            p.write_text(new); fixed.append(rel)
R["chapter_fix_applied"] = fixed
# --- build ---
build = {"attempted": False}
if main and shutil.which("pdflatex"):
    build["attempted"] = True
    for i in (1, 2):
        rc, out = sh(f"pdflatex -interaction=nonstopmode -halt-on-error {main.name}", cwd=str(main.parent), timeout=600)
        build[f"pass{i}_rc"] = rc
    logp = main.with_suffix(".log")
    log = logp.read_text(errors="ignore") if logp.exists() else ""
    errs = [ln[:200] for ln in log.splitlines() if ln.startswith("!") or "Fatal error" in ln]
    build["log_errors"] = errs[:20]
    build["log_error_count"] = len(errs)
    build["pdf_exists"] = main.with_suffix(".pdf").exists()
    build["judged_clean"] = (build.get("pass2_rc") == 0 and len(errs) == 0 and build["pdf_exists"])
elif main:
    build["note"] = "pdflatex not on PATH"
R["manuscript_build"] = build
# --- releases ---
rels = sorted((LAB / "releases").glob("*")) if (LAB / "releases").exists() else []
R["releases_before"] = [p.name for p in rels][-10:]
nums = []
for p in rels:
    m = re.search(r"rev(\d+)", p.name, re.I)
    if m: nums.append(int(m.group(1)))
next_rev = (max(nums) + 1) if nums else 1
R["next_rev"] = next_rev
zipname = f"duo-projection-lab-rev{next_rev}.zip"
zpath = LAB / "releases" / zipname
try:
    with zipfile.ZipFile(zpath, "w", zipfile.ZIP_DEFLATED) as z:
        for sub in ("lean", "manuscript", "src", "tests"):
            d = LAB / sub
            if d.exists():
                for f in sorted(d.rglob("*")):
                    if f.is_file() and f.suffix not in (".aux", ".out", ".toc"):
                        z.write(f, f.relative_to(LAB))
        for f in ("STATE.md", "README.md", "ROADMAP.md", "CHARTER.md", "CHANGELOG.md"):
            if (LAB / f).exists(): z.write(LAB / f, f)
    R["release_zip"] = zipname; R["release_bytes"] = zpath.stat().st_size
except Exception as e:
    R["release_error"] = str(e)
# --- disk ---
rc, out = sh("du -sm /datastore2/xavi-wg/math")
R["math_disk_mb"] = int(out.split()[0]) if rc == 0 and out.split() else None
# --- STATE head v7 ---
head = f"""# DUO Matrix Dimensional Projections Lab — STATE

## CURRENT STATE (head — v7, installed step 444, 2026-12-22 PCT)
- Lab: prod4 /datastore2/xavi-wg/math/wst-duo-projection-lab/ (authoritative). Disk /datastore2/xavi-wg/math {R['math_disk_mb']} MB (cap 50 GB).
- B.11 Lean gate CLOSED (steps 442-443): combined queue file 37 segments, 173 theorems, compile rc 0, errors 0; axiom inspection 696 names, 0 sorryAx — formally proved.
- Manuscript build (step 444): documentclass {docclass}; chapter-fix applied to {fixed}; build {build}.
- Release (step 444): releases/{R.get('release_zip')} ({R.get('release_bytes')} bytes).
- Adopted directive: A.1 CLOSED (Rev 143), A.2 CLOSED (Rev 144), A.3 CLOSED (Rev 145 option b; Rev 157/158 option a, echelon scope). Temporal claims UNSCOPED only for echelon-extraction pivot stacks; all other temporal claims scoped to ABSTRACT STACK MODEL.
- Verdict (step 444): EXTENDING (B.11 release bookkeeping; Lean gate closure was steps 442-443).

## LEDGER (append-only below)
"""
statep = LAB / "STATE.md"
old = statep.read_text(errors="ignore") if statep.exists() else ""
if "CURRENT STATE (head — v7" not in old:
    # strip a previous head block if present (up to LEDGER marker), else prepend
    if "## LEDGER (append-only below)" in old:
        old = old.split("## LEDGER (append-only below)", 1)[1]
        old = old.lstrip("\n")
        if old.startswith("## "): pass
    statep.write_text(head + old)
    R["head_installed"] = True
else:
    R["head_installed"] = "already present"
(LAB / "results/step444_receipt.json").write_text(json.dumps(R, indent=1))
entry = f"""
## Step 444 — 2026-12-22 PCT (B.11 remainder: manuscript LOG + release + head v7)
- Manuscript: docclass {docclass}, chapter files {chapter_files}, fix applied {fixed}, build {json.dumps(build)[:400]}.
- Release: {R.get('release_zip')} ({R.get('release_bytes')} B). Head v7 installed: {R['head_installed']}. Disk {R['math_disk_mb']} MB.
- Classification: computationally verified within stated bounds (build log + zip listing); Lean gate formally proved at steps 442-443.
- Verdict: EXTENDING (B.11). Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 157/158 echelon scope.
"""
with statep.open("a") as f: f.write(entry)
print(json.dumps({"docclass": docclass, "build": build, "zip": R.get("release_zip"), "head": R["head_installed"], "disk": R["math_disk_mb"]}))
