import json, subprocess, sys, hashlib, os, re, zipfile
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
receipt = {"step": 158, "directive_item": "B.11 consolidated reproducible release"}

def sha(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for c in iter(lambda: f.read(65536), b""):
            h.update(c)
    return h.hexdigest()

# 1. Manuscript build judged on its LOG.
man = LAB + "/manuscript"
main_tex = os.path.join(man, "main.tex")
src = open(main_tex).read() if os.path.exists(main_tex) else ""
docclass = re.search(r"\\documentclass(?:\[[^\]]*\])?\{([^}]+)\}", src)
receipt["documentclass"] = docclass.group(1) if docclass else None
lie = os.path.join(man, "chapters/witnessed_lie_algebras.tex")
lie_src = open(lie).read() if os.path.exists(lie) else ""
receipt["lie_uses_chapter"] = "\\chapter" in lie_src
fix = "none"
if receipt["lie_uses_chapter"] and receipt["documentclass"] == "article":
    # article class has no \chapter: demote Lie chapter headings one level.
    lie_src2 = (lie_src.replace("\\chapter{", "\\section{")
                       .replace("\\section{", "\\subsection{")
                       .replace("\\subsection{", "\\subsubsection{", 0))
    # The triple replace above would cascade; do it in one pass instead:
    def demote(m):
        return {"chapter": "section", "section": "subsection",
                "subsection": "subsubsection"}[m.group(1)] + "{"
    lie_src2 = re.sub(r"\\(chapter|section|subsection)\{", demote, lie_src)
    open(lie, "w").write(lie_src2)
    fix = "demoted Lie chapter headings to article-class levels"
receipt["manuscript_fix"] = fix

build_log = ""
pdf_ok = False
if os.path.exists(main_tex):
    for i in range(2):
        r = subprocess.run(["pdflatex", "-interaction=nonstopmode", "-halt-on-error", "main.tex"],
                           cwd=man, capture_output=True, text=True, timeout=900)
        build_log = r.stdout + r.stderr
        if r.returncode != 0:
            break
    pdf_ok = os.path.exists(os.path.join(man, "main.pdf"))
    log_path = os.path.join(man, "main.log")
    log_txt = open(log_path, errors="ignore").read() if os.path.exists(log_path) else build_log
    receipt["build_errors"] = [l[:200] for l in log_txt.splitlines() if l.startswith("!")][:10]
    receipt["build_rc_ok"] = (r.returncode == 0)
else:
    receipt["build_errors"] = ["main.tex missing"]
    receipt["build_rc_ok"] = False
receipt["pdf_exists"] = pdf_ok
receipt["build_judged_on_log"] = True
receipt["manuscript_ok"] = bool(receipt["build_rc_ok"] and pdf_ok and not receipt["build_errors"])

# 2. TODO placeholder burn-down count (recorded, not hidden).
todos = []
for root, dirs, files in os.walk(LAB):
    dirs[:] = [d for d in dirs if d not in (".git", "__pycache__", "releases")]
    for fn in files:
        if fn.endswith((".tex", ".md", ".py")):
            p = os.path.join(root, fn)
            try:
                for i, line in enumerate(open(p, errors="ignore"), 1):
                    if "TODO" in line or "PLACEHOLDER" in line:
                        todos.append(p.replace(LAB + "/", "") + ":" + str(i))
            except OSError:
                pass
receipt["todo_count"] = len(todos)
receipt["todo_locations"] = todos[:40]

# 3. Populated release bundle: sources + receipts + STATE, zipped with manifest.
rel_dir = os.path.join(LAB, "releases")
os.makedirs(rel_dir, exist_ok=True)
st = open(LAB + "/STATE.md").read()
m = re.findall(r"## Rev (\d+)", st)
cur_rev = max(int(x) for x in m) if m else 0
receipt["current_rev"] = cur_rev
bundle = os.path.join(rel_dir, "duo-projection-lab-rev%03d.zip" % cur_rev)
manifest = []
with zipfile.ZipFile(bundle, "w", zipfile.ZIP_DEFLATED) as z:
    for sub in ["src", "lean", "tests", "results", "references", "manuscript"]:
        d = os.path.join(LAB, sub)
        for root, dirs, files in os.walk(d):
            dirs[:] = [x for x in dirs if x != "__pycache__"]
            for fn in files:
                if fn.endswith((".pyc", ".aux", ".out")):
                    continue
                p = os.path.join(root, fn)
                arc = os.path.relpath(p, LAB)
                z.write(p, arc)
                manifest.append({"path": arc, "sha256": sha(p), "size": os.path.getsize(p)})
    for fn in ["STATE.md", "README.md", "CHARTER.md", "ROADMAP.md", "CHANGELOG.md", "LICENSE"]:
        p = os.path.join(LAB, fn)
        if os.path.exists(p):
            z.write(p, fn)
            manifest.append({"path": fn, "sha256": sha(p), "size": os.path.getsize(p)})
    z.writestr("MANIFEST.json", json.dumps({"rev": cur_rev, "files": manifest}, indent=1))
receipt["bundle"] = os.path.basename(bundle)
receipt["bundle_sha256"] = sha(bundle)
receipt["bundle_files"] = len(manifest)

# 4. STATE.md current-state head refresh: keep the head block, update Rev line.
head_marker = "## CURRENT STATE"
if head_marker in st:
    head, rest = st.split(head_marker, 1)
    head_body, sep, tail = rest.partition("\n## Rev ")
    lines = head_body.splitlines()
    lines = [("Current release: Rev %d (consolidated bundle releases/%s, sha256 %s...; manuscript build judged on log: %s; TODO placeholders open: %d)"
              % (cur_rev, receipt["bundle"], receipt["bundle_sha256"][:16],
                 "OK" if receipt["manuscript_ok"] else "SEE step158 receipt", receipt["todo_count"]))
             if l.startswith("Current release:") else l for l in lines]
    if not any(l.startswith("Current release:") for l in lines):
        lines.insert(1, "Current release: Rev %d (bundle releases/%s; manuscript log-judged %s; TODOs %d)"
                     % (cur_rev, receipt["bundle"], receipt["manuscript_ok"], receipt["todo_count"]))
    st = head + head_marker + "\n".join(lines) + "\n## Rev " + tail
    open(LAB + "/STATE.md", "w").write(st)
receipt["state_head_updated"] = head_marker in open(LAB + "/STATE.md").read()

du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
receipt["math_du_mb"] = int(du.stdout.split()[0])
entry = ("\n## Rev %d - step 158: directive B.11 consolidated reproducible release\n"
 "- Manuscript: documentclass %s; Lie chapter used \\chapter: %s; fix: %s. Build judged on LOG: rc_ok %s, pdf %s, errors %s => manuscript_ok %s.\n"
 "- TODO/PLACEHOLDER placeholders open: %d (locations in results/step158_receipt.json, recorded not hidden).\n"
 "- Release bundle: releases/%s (sha256 %s...), %d files with per-file sha256 MANIFEST.json. STATE.md current-state head refreshed to Rev %d.\n"
 "- Verdict: EXTENDING - release/consolidation groundwork serving M(P,X,C) reproducibility; no hypothesis discharged. Classification: computationally verified within stated bounds (build log + bundle manifest on prod4). Disk: /datastore2/xavi-wg/math = %d MB (cap 50 GB). Directive B queue complete pending this landing; S54.1 remains NOT-FOUND/provisional per Rev 154 (step 157) once landed.\n"
 % (cur_rev + 1, receipt["documentclass"], receipt["lie_uses_chapter"], fix,
    receipt["build_rc_ok"], pdf_ok, receipt["build_errors"][:3], receipt["manuscript_ok"],
    receipt["todo_count"], receipt["bundle"], receipt["bundle_sha256"][:16],
    receipt["bundle_files"], cur_rev, receipt["math_du_mb"]))
st2 = open(LAB + "/STATE.md").read()
if "step 158: directive B.11" not in st2:
    open(LAB + "/STATE.md", "a").write(entry)
receipt["state_entry_appended"] = "step 158: directive B.11" in open(LAB + "/STATE.md").read()
json.dump(receipt, open(LAB + "/results/step158_receipt.json", "w"), indent=1)
print(json.dumps({k: receipt[k] for k in ("manuscript_ok", "todo_count", "bundle_files", "current_rev", "state_head_updated", "math_du_mb")}))
print("STEP158_DONE")
