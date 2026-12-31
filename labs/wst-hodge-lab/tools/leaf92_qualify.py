#!/usr/bin/env python3
"""Leaf-92 qualification driver (work_id fermat114-leaf92-assembly-20261231).

Qualifies ONE candidate submission file for LeftToSolve step
wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1 (leaf 92; hypothesis H1 of
reduction wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1) at the desk bar:

  * the candidate's `OMA.solution` type ascription is exactly the desk
    statement constant OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1;
  * the candidate compiles rc 0 in the fleet image wst-lean:v4.35.0
    (Lean 4.35.0, Mathlib 56a00585) against the desk's own ancestor
    modules, staged byte-identical from the imported mirror;
  * the axiom audit of every theorem in the candidate shows only
    [propext, Classical.choice, Quot.sound] — sorryAx absent;
  * the candidate source contains no `sorry`, no `native_decide`, and
    no `#`-commands (the desk forbids them in a submitted file).

Run it ON a compute node (prod3 or vm1) where podman and the recurrence
share are local:

  python3 leaf92_qualify.py --ancestors <dir> --candidate <file> \
      --workdir <dir> [--tar <wst-lean tar>]

<ancestors> holds the five pristine mirror files at their dotted names
(statements + the four reductions of the ancestor chain). One staging
device, disclosed: the ancestor R_wp_hodge_conjecture_R3_H2_R3 does not
compile on fleet Mathlib 56a00585 as written; the driver applies the
qualification lane's mechanical, statement-preserving patch (two
`contDiff_apply` call sites, R3-CHAIN-QUALIFICATION-20261230.md sec. 2/3.3)
and verifies the patched file's sha256 before use. No other ancestor is
modified, and the candidate is never modified.

Emits <workdir>/verdict.json and prints QUALIFIED or NOT-QUALIFIED with
reasons. A node without the Lean image is reported NOT-RUN with the
reason stated — never silently skipped.
"""
import argparse, hashlib, json, os, re, subprocess, sys, time

IMG = "docker.io/library/wst-lean:v4.35.0"
LP = ("/opt/mathlib/.lake/build/lib/lean:/opt/mathlib/.lake/packages/Cli/.lake/build/lib/lean:"
      "/opt/mathlib/.lake/packages/LeanSearchClient/.lake/build/lib/lean:/opt/mathlib/.lake/packages/Qq/.lake/build/lib/lean:"
      "/opt/mathlib/.lake/packages/aesop/.lake/build/lib/lean:/opt/mathlib/.lake/packages/batteries/.lake/build/lib/lean:"
      "/opt/mathlib/.lake/packages/importGraph/.lake/build/lib/lean:/opt/mathlib/.lake/packages/plausible/.lake/build/lib/lean:"
      "/opt/mathlib/.lake/packages/proofwidgets/.lake/build/lib/lean:/work/build")
STD = {"propext", "Classical.choice", "Quot.sound"}
STMT_CONST = "OMA.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.H1"
PARENT_IMPORT = "OMAReductions.R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1"

# (mirror file name, module path in staging, expected sha256 of pristine bytes)
ANCESTORS = [
    ("wp-hodge-conjecture.lean", "OMAStatements/S_wp_hodge_conjecture.lean",
     "6954a057e3d9887865477bcf824615de844795b7ee87f69b761aa3e11f847ced"),
    ("wp-hodge-conjecture.R3.lean", "OMAReductions/R_wp_hodge_conjecture_R3.lean",
     "eb6b93f63d3d926e77fd0a581c97a4ab6832e110b7cc7a73ebc18ecd12a8e61c"),
    ("wp-hodge-conjecture.R3.H2.R3.lean", "OMAReductions/R_wp_hodge_conjecture_R3_H2_R3.lean",
     "57abeb72b2894239b736287be5adf70420b5b3a4e285975b380934cf47405995"),
    ("wp-hodge-conjecture.R3.H2.R3.H1.R1.lean", "OMAReductions/R_wp_hodge_conjecture_R3_H2_R3_H1_R1.lean",
     "28f736eba01461a133413f1ebb745137edeee31aed3ec28235ab0010e71c069c"),
    ("wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.lean", "OMAReductions/R_wp_hodge_conjecture_R3_H2_R3_H1_R1_H1_R1.lean",
     "10645925cbe00c8bcfe0667c5627d7f208ffde6febab72e35edfe868c994f1fc"),
]
PATCHED_SHA = "d173d7f248f67d842055b64b542c2bf1e7739e61cd1158e45ba64684d5a18e7b"
PATCHES = [
    ("contDiff_apply ℂ ℂ i", "contDiff_apply ℂ (fun _ => ℂ) i"),
    ("contDiff_apply ℝ ℂ (i,t)", "contDiff_apply ℝ (fun _ => ℂ) (i,t)"),
]

def sha_bytes(b):
    return hashlib.sha256(b).hexdigest()

def strip_comments(text):
    """Remove Lean line comments, (nested) block comments and doc
    comments, preserving newlines. String literals are passed through.
    Source greps must run on stripped text: a header that *discusses*
    `sorry` or `native_decide` is not a use of them."""
    out = []
    i, n, depth = 0, len(text), 0
    while i < n:
        if depth > 0:
            if text.startswith("/-", i):
                depth += 1; i += 2
            elif text.startswith("-/", i):
                depth -= 1; i += 2
            else:
                if text[i] == "\n":
                    out.append("\n")
                i += 1
            continue
        if text.startswith("--", i):
            j = text.find("\n", i)
            if j < 0:
                break
            i = j
            continue
        if text.startswith("/-", i):
            depth = 1; i += 2
            continue
        if text[i] == '"':
            j = i + 1
            while j < n:
                if text[j] == "\\":
                    j += 2; continue
                if text[j] == '"':
                    j += 1; break
                j += 1
            out.append(text[i:j]); i = j
            continue
        out.append(text[i]); i += 1
    return "".join(out)

def run(argv, timeout=2400):
    try:
        p = subprocess.run(argv, capture_output=True, text=True, timeout=timeout)
        return p.returncode, p.stdout, p.stderr
    except subprocess.TimeoutExpired:
        return 124, "", "timeout"

def podman_lean(workdir, modpath, logname, name):
    script = "cd /work && lean src/%s -o build/%s.olean > logs/%s 2>&1" % (
        modpath, modpath[:-5], logname)
    rc, _, _ = run(["podman", "run", "--rm", "--name", name, "-v", workdir + ":/work",
                    "-e", "LEAN_PATH=" + LP, IMG, "/bin/sh", "-c", script])
    return rc

def decls_of(text):
    ns, decls = [], []
    for ln in text.split("\n"):
        s = ln.strip()
        m1 = re.match(r"namespace\s+([A-Za-z0-9_.']+)", s)
        if m1:
            ns.append(m1.group(1)); continue
        m2 = re.match(r"end\s+([A-Za-z0-9_.']+)\s*$", s)
        if m2:
            if ns and (ns[-1] == m2.group(1) or ns[-1].endswith("." + m2.group(1))):
                ns.pop()
            continue
        if re.match(r"end\s*$", s):
            continue
        m3 = re.match(r"(?:private\s+|protected\s+|noncomputable\s+)*(?:theorem|lemma)\s+([A-Za-z0-9_'.]+)", s)
        if m3:
            nm = m3.group(1)
            decls.append(".".join(ns + [nm]) if ns and "." not in nm else nm)
    return decls

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ancestors", required=True)
    ap.add_argument("--candidate", required=True)
    ap.add_argument("--workdir", required=True)
    ap.add_argument("--tar", default=None)
    a = ap.parse_args()
    W = os.path.abspath(a.workdir)
    for d in ("src", "build", "logs"):
        os.makedirs(os.path.join(W, d), exist_ok=True)
    verdict = {"candidate": a.candidate, "node": os.uname().nodename,
               "started_unix": int(time.time()), "reasons": [], "checks": {}}
    def fail(reason):
        verdict["reasons"].append(reason)

    # --- image availability (never silently skipped) ---
    rc, _, _ = run(["podman", "image", "exists", IMG], timeout=120)
    image_ok = (rc == 0)
    if not image_ok and a.tar and os.path.exists(a.tar):
        lrc, lout, lerr = run(["podman", "load", "-i", a.tar], timeout=1800)
        verdict["checks"]["image_load"] = {"tar": a.tar, "rc": lrc}
        rc, _, _ = run(["podman", "image", "exists", IMG], timeout=120)
        image_ok = (rc == 0)
    verdict["checks"]["image_present"] = image_ok
    if not image_ok:
        fail("node %s: Lean image %s absent and load unavailable/failed — node NOT-RUN"
             % (verdict["node"], IMG))

    # --- stage ancestors, byte-verified ---
    staged = []
    if image_ok:
        for dotted, modpath, want in ANCESTORS:
            srcp = os.path.join(a.ancestors, dotted)
            data = open(srcp, "rb").read()
            got = sha_bytes(data)
            if got != want:
                fail("ancestor %s sha mismatch: got %s, expected %s (mirror moved?)"
                     % (dotted, got, want))
                continue
            if dotted == "wp-hodge-conjecture.R3.H2.R3.lean":
                text = data.decode("utf-8")
                for old, new in PATCHES:
                    if text.count(old) != 1:
                        fail("patch site not unique in R3_H2_R3: %r" % old)
                    text = text.replace(old, new)
                data = text.encode("utf-8")
                if sha_bytes(data) != PATCHED_SHA:
                    fail("patched R3_H2_R3 sha mismatch: got %s" % sha_bytes(data))
            dst = os.path.join(W, "src", modpath)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            open(dst, "wb").write(data)
            staged.append(modpath)
        verdict["checks"]["ancestors_staged"] = staged

    # --- candidate: source checks ---
    cand_text = open(a.candidate, encoding="utf-8").read()
    code_text = strip_comments(cand_text)
    cand_name = os.path.basename(a.candidate)
    verdict["checks"]["candidate_sha256"] = sha_bytes(cand_text.encode("utf-8"))
    if re.search(r"\bsorry\b", code_text):
        fail("candidate source contains `sorry`")
    if "native_decide" in code_text:
        fail("candidate source contains `native_decide`")
    if re.search(r"(?m)^\s*#", code_text):
        fail("candidate source contains a `#`-command (forbidden in a submitted file)")
    if ("import " + PARENT_IMPORT) not in code_text:
        fail("candidate does not import the parent reduction module " + PARENT_IMPORT)
    m = re.search(r"theorem\s+OMA\.solution\s*:\s*(\S+)", code_text)
    if not m:
        fail("candidate has no `theorem OMA.solution :` line")
    elif m.group(1) != STMT_CONST:
        fail("OMA.solution ascription is %s, expected %s" % (m.group(1), STMT_CONST))
    verdict["checks"]["statement_ascription"] = m.group(1) if m else None

    # --- compile chain + candidate ---
    if image_ok and not any("sha mismatch" in r or "patch" in r for r in verdict["reasons"]):
        order = [mp for _, mp, _ in ANCESTORS] + [cand_name]
        srcdst = os.path.join(W, "src", cand_name)
        open(srcdst, "wb").write(cand_text.encode("utf-8"))
        compile_rc = {}
        for i, mp in enumerate(order):
            os.makedirs(os.path.join(W, "build", os.path.dirname(mp)), exist_ok=True)
            tag = hashlib.md5((verdict["node"] + "|" + mp).encode()).hexdigest()[:12]
            rc = podman_lean(W, mp, mp.replace("/", "_") + ".log", "l92q-" + tag)
            compile_rc[mp] = rc
            if rc != 0:
                fail("compile rc %d for %s (see logs/%s)" % (rc, mp, mp.replace("/", "_") + ".log"))
                break
        verdict["checks"]["compile_rc"] = compile_rc
        cand_log_p = os.path.join(W, "logs", cand_name.replace("/", "_") + ".log")
        cand_log = open(cand_log_p, errors="replace").read() if os.path.exists(cand_log_p) else ""
        verdict["checks"]["candidate_log_has_error"] = (": error" in cand_log)
        if ": error" in cand_log:
            fail("candidate compile log contains errors")
        verdict["checks"]["candidate_log_sorry_warning"] = ("declaration uses" in cand_log and "sorry" in cand_log)

        # --- axiom audit of the candidate's theorems ---
        if compile_rc.get(cand_name) == 0:
            decls = decls_of(code_text)
            audit_name = "audit_" + cand_name
            audit_text = cand_text + "\n" + "\n".join("#print axioms " + d for d in decls) + "\n"
            open(os.path.join(W, "src", audit_name), "w", encoding="utf-8").write(audit_text)
            rc = podman_lean(W, audit_name, audit_name + ".log", "l92q-audit-" + tag)
            alog_p = os.path.join(W, "logs", audit_name + ".log")
            alog = open(alog_p, errors="replace").read() if os.path.exists(alog_p) else ""
            axioms = {}
            for dm in re.finditer(r"'([^']+)' depends on axioms: \[([^\]]*)\]", alog):
                axioms[dm.group(1)] = [x.strip() for x in dm.group(2).split(",") if x.strip()]
            verdict["checks"]["audit_rc"] = rc
            verdict["checks"]["axioms"] = axioms
            if rc != 0:
                fail("audit compile rc %d" % rc)
            for d in decls:
                ax = axioms.get(d)
                if ax is None:
                    fail("audit: no axiom line for " + d)
                elif "sorryAx" in ax:
                    fail("audit: %s depends on sorryAx" % d)
                elif not set(ax) <= STD:
                    fail("audit: %s has non-standard axioms %s" % (d, ax))
            # elaboration-level statement identity: OMA.solution inhabits the desk constant
            chk_name = "stmtcheck_" + cand_name
            chk_text = ("import " + PARENT_IMPORT + "\nimport " +
                        cand_name[:-5] + "\n" +
                        "example : " + STMT_CONST + " := OMA.solution\n")
            open(os.path.join(W, "src", chk_name), "w", encoding="utf-8").write(chk_text)
            rc = podman_lean(W, chk_name, chk_name + ".log", "l92q-chk-" + tag)
            verdict["checks"]["statement_identity_check_rc"] = rc
            if rc != 0:
                fail("statement-identity check failed rc %d (OMA.solution does not inhabit %s)"
                     % (rc, STMT_CONST))

    verdict["verdict"] = "QUALIFIED" if not verdict["reasons"] else "NOT-QUALIFIED"
    verdict["finished_unix"] = int(time.time())
    json.dump(verdict, open(os.path.join(W, "verdict.json"), "w"), indent=1)
    print(verdict["verdict"])
    for r in verdict["reasons"]:
        print(" - " + r)
    return 0 if verdict["verdict"] == "QUALIFIED" else 1

if __name__ == "__main__":
    sys.exit(main())
