import os, re, subprocess, hashlib, time, json

LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MONO = LAB + "/lean/CollatzWitness.lean"
OUT = LAB + "/lean-modular"
STAGE = LAB + "/staging-leanmod"
os.makedirs(OUT + "/CollatzModular", exist_ok=True)
os.makedirs(STAGE, exist_ok=True)
REPORT = open(STAGE + "/split_report.txt", "w", buffering=1)

def log(*a):
    s = " ".join(str(x) for x in a)
    print(s)
    REPORT.write(s + "\n")

def sh(cmd, timeout=1800):
    t = time.time()
    r = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout)
    return r.returncode, (r.stdout + r.stderr), time.time() - t

data = open(MONO, "rb").read()
text = data.decode("utf-8")
lines = text.splitlines()
sha = hashlib.sha256(data).hexdigest()
log("MONOLITH_SHA", sha, "bytes", len(data), "lines", len(lines))

# structure: find namespace line and final end
ns_idx = next(i for i, l in enumerate(lines) if l.startswith("namespace"))
end_idx = max(i for i, l in enumerate(lines) if l.startswith("end "))
ns_name = lines[ns_idx].split()[1]
log("NAMESPACE", ns_name, "at line", ns_idx + 1, "END at line", end_idx + 1)
header = lines[:ns_idx]  # lines before namespace
body = lines[ns_idx + 1:end_idx]  # inside namespace, 0-based offset ns_idx+1
log("HEADER_LINES", len(header))
for h in header:
    log("HDR:", h)

decl_re = re.compile(r"^(private\s+|protected\s+)?(theorem|lemma|def|instance|structure|inductive|abbrev|axiom)\s+([A-Za-z0-9_'.]+)")
decls = []  # (body_index, kind, name)
for i, ln in enumerate(body):
    m = decl_re.match(ln)
    if m:
        decls.append((i, m.group(2), m.group(3)))
log("DECL_TOTAL", len(decls))

hazards = [(i + ns_idx + 2, l[:90]) for i, l in enumerate(body) if re.match(r"^(variable|open|section|attribute|set_option|universe)\b", l)]
log("HAZARDS", len(hazards))
for ln, t in hazards[:30]:
    log("HAZARD", ln, t)

MODS = ["CoreArith", "ClosedForm", "Realizability", "PeriodicBlocks", "DualBound", "BridgeCorner"]
k = len(MODS)
per = (len(decls) + k - 1) // k
groups = []
for g in range(k):
    part = decls[g * per:(g + 1) * per]
    if part:
        groups.append(part)
log("GROUPS", [(MODS[i], len(g), g[0][2], g[-1][2]) for i, g in enumerate(groups)])

# write modules: chunk = body lines from group start decl to next group start decl
starts = [g[0][0] for g in groups] + [len(body)]
segs = [body[starts[i]:starts[i + 1]] for i in range(len(groups))]

def split_trailing_comments(seg):
    # A doc/block comment belongs to the decl it documents. At a group boundary
    # the comment for the next group's first decl sits at this segment's tail;
    # leaving it there puts a dangling /-- -/ before `end`, a parse error.
    # Move the trailing blank/comment run to the next segment.
    j = len(seg)
    trailing = []
    while j > 0:
        s = seg[j - 1].strip()
        if s == "" or s.startswith("--"):
            j -= 1
            trailing.insert(0, seg[j])
            continue
        if s.endswith("-/"):
            depth = 0
            start = None
            k = j - 1
            while k >= 0:
                depth += seg[k].count("-/") - seg[k].count("/-")
                if depth <= 0:
                    if "/-" in seg[k]:
                        start = k
                    break
                k -= 1
            if start is None:
                break
            trailing = seg[start:j] + trailing
            j = start
            continue
        break
    return seg[:j], trailing

for i in range(len(segs) - 1):
    main, trail = split_trailing_comments(segs[i])
    if trail:
        log("MOVED_TRAILING_COMMENTS", MODS[i], "->", MODS[i + 1], len(trail))
        segs[i] = main
        segs[i + 1] = trail + segs[i + 1]

inv_all = []
for gi, g in enumerate(groups):
    seg = segs[gi]
    mod = MODS[gi]
    out = []
    if gi == 0:
        out.extend(header)
    else:
        out.append("import CollatzModular." + MODS[gi - 1])
    out.append("namespace " + ns_name)
    out.extend(seg)
    out.append("end " + ns_name)
    path = OUT + "/CollatzModular/" + mod + ".lean"
    open(path, "w").write("\n".join(out) + "\n")
    inv_all.extend([(mod, kind, name) for (_, kind, name) in g])
    log("WROTE", mod, "decls", len(g), "lines", len(out))

with open(STAGE + "/inventory_modular.txt", "w") as f:
    for mod, kind, name in inv_all:
        f.write("%s\t%s\t%s\n" % (mod, kind, name))
with open(STAGE + "/inventory_monolith.txt", "w") as f:
    for (_, kind, name) in decls:
        f.write("%s\t%s\n" % (kind, name))
same = [(k2, n2) for (_, k2, n2) in decls] == [(k2, n2) for (_, k2, n2) in inv_all]
log("INVENTORY_IDENTICAL", same, "count", len(inv_all))

# lakefile + root module for the future switch (build below uses direct lean -o chaining)
open(OUT + "/lakefile.lean", "w").write(
    "import Lake\nopen Lake DSL\n\npackage collatzModular where\n\n@[default_target]\nlean_lib CollatzModular\n")
open(OUT + "/CollatzModular.lean", "w").write(
    "".join("import CollatzModular.%s\n" % m for m in MODS[:len(groups)]))
for cand in (LAB + "/lean-toolchain", LAB + "/lean/lean-toolchain"):
    if os.path.exists(cand):
        open(OUT + "/lean-toolchain", "w").write(open(cand).read())
        log("TOOLCHAIN_COPIED_FROM", cand)
        break
else:
    log("TOOLCHAIN_NONE_FOUND (system lean is the pin)")
log("LAKEFILE_WRITTEN")

# build: direct lean -o chaining in dependency order
BUILD = OUT + "/build"
os.makedirs(BUILD, exist_ok=True)
env = dict(os.environ)
env["LEAN_PATH"] = BUILD
total_t = 0.0
build_ok = True
for gi in range(len(groups)):
    mod = MODS[gi]
    src = OUT + "/CollatzModular/" + mod + ".lean"
    rc, outp, dt = sh("LEAN_PATH=%s lean -o %s/%s.olean %s" % (BUILD, BUILD, "CollatzModular/" + mod, src), timeout=1800) if False else (None, None, None)
    # lean -o needs the output dir to exist
    os.makedirs(BUILD + "/CollatzModular", exist_ok=True)
    t = time.time()
    r = subprocess.run(["lean", "-o", BUILD + "/CollatzModular/" + mod + ".olean", src],
                       capture_output=True, text=True, env=env, timeout=1800, cwd=OUT)
    dt = time.time() - t
    total_t += dt
    log("BUILD", mod, "rc", r.returncode, "secs", round(dt, 2))
    if r.returncode != 0:
        log("BUILD_ERR", mod, (r.stdout + r.stderr)[:1500])
        build_ok = False
        break
log("BUILD_ALL_OK", build_ok, "total_secs", round(total_t, 2))

theorems = [name for (_, kind, name) in decls if kind in ("theorem", "lemma")]
log("THEOREM_COUNT", len(theorems))

def axiom_audit(tag, prefix_cmds, workfile, extra_env=None):
    prints = "\n".join("#print axioms %s.%s" % (ns_name, n) for n in theorems)
    open(workfile, "w").write(prefix_cmds + prints + "\n")
    e = dict(os.environ)
    if extra_env:
        e.update(extra_env)
    t = time.time()
    r = subprocess.run(["lean", workfile], capture_output=True, text=True, env=e, timeout=1800)
    dt = time.time() - t
    res = {}
    cur = None
    for ln in (r.stdout + r.stderr).splitlines():
        m = re.match(r"^'([^']+)' depends on axioms: \[(.*)\]$", ln.strip())
        if m:
            res[m.group(1)] = m.group(2)
        elif "does not depend on any axioms" in ln:
            m2 = re.search(r"'([^']+)'", ln)
            if m2:
                res[m2.group(1)] = ""
    log("AUDIT", tag, "rc", r.returncode, "secs", round(dt, 2), "theorems_reported", len(res))
    return res

if build_ok:
    # monolith audit: copy of monolith + prints appended (lab's own method)
    mono_audit = STAGE + "/audit_monolith.lean"
    open(mono_audit, "w").write(text.rstrip() + "\n" + "\n".join("#print axioms %s.%s" % (ns_name, n) for n in theorems) + "\n")
    t = time.time()
    r = subprocess.run(["lean", mono_audit], capture_output=True, text=True, timeout=1800, cwd=LAB + "/lean")
    dt = time.time() - t
    res_m = {}
    for ln in (r.stdout + r.stderr).splitlines():
        m = re.match(r"^'([^']+)' depends on axioms: \[(.*)\]$", ln.strip())
        if m:
            res_m[m.group(1)] = m.group(2)
        elif "does not depend on any axioms" in ln:
            m2 = re.search(r"'([^']+)'", ln)
            if m2:
                res_m[m2.group(1)] = ""
    log("AUDIT monolith rc", r.returncode, "secs", round(dt, 2), "theorems_reported", len(res_m))
    # modular audit: checker importing the last module
    chk = STAGE + "/audit_modular.lean"
    open(chk, "w").write("import CollatzModular.%s\n" % MODS[len(groups) - 1] +
                         "\n".join("#print axioms %s.%s" % (ns_name, n) for n in theorems) + "\n")
    e = dict(os.environ); e["LEAN_PATH"] = BUILD
    t = time.time()
    r2 = subprocess.run(["lean", chk], capture_output=True, text=True, env=e, timeout=1800, cwd=OUT)
    dt2 = time.time() - t
    res_x = {}
    for ln in (r2.stdout + r2.stderr).splitlines():
        m = re.match(r"^'([^']+)' depends on axioms: \[(.*)\]$", ln.strip())
        if m:
            res_x[m.group(1)] = m.group(2)
        elif "does not depend on any axioms" in ln:
            m2 = re.search(r"'([^']+)'", ln)
            if m2:
                res_x[m2.group(1)] = ""
    log("AUDIT modular rc", r2.returncode, "secs", round(dt2, 2), "theorems_reported", len(res_x))
    keys = set(res_m) | set(res_x)
    diffs = [(k2, res_m.get(k2), res_x.get(k2)) for k2 in sorted(keys) if res_m.get(k2) != res_x.get(k2)]
    log("AUDIT_DIFFS", len(diffs))
    for d in diffs[:20]:
        log("ADIFF", d)
    sorry_m = [k2 for k2, v in res_m.items() if "sorryAx" in v]
    sorry_x = [k2 for k2, v in res_x.items() if "sorryAx" in v]
    log("SORRYAX monolith", len(sorry_m), "modular", len(sorry_x))

    # iteration timing: same new block, monolith-append vs new module on warm oleans
    probe = "\ntheorem timing_probe_modcheck : 1 + 1 = 2 := rfl\n"
    mono_t = STAGE + "/timing_monolith.lean"
    open(mono_t, "w").write(text.rstrip() + "\n" + probe)
    t = time.time()
    r3 = subprocess.run(["lean", mono_t], capture_output=True, text=True, timeout=1800, cwd=LAB + "/lean")
    log("TIMING monolith+probe rc", r3.returncode, "secs", round(time.time() - t, 2))
    mod_t = OUT + "/CollatzModular/TimingProbe.lean"
    open(mod_t, "w").write("import CollatzModular.%s\nnamespace %s\ntheorem timing_probe_modcheck : 1 + 1 = 2 := rfl\nend %s\n" % (MODS[len(groups) - 1], ns_name, ns_name))
    t = time.time()
    r4 = subprocess.run(["lean", "-o", BUILD + "/CollatzModular/TimingProbe.olean", mod_t], capture_output=True, text=True, env=e, timeout=1800, cwd=OUT)
    log("TIMING modular+probe rc", r4.returncode, "secs", round(time.time() - t, 2))

log("SPLIT_DONE")
REPORT.close()
