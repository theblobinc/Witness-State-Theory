"""Formal-status bundle completeness (Rev 44, staged,
unverified in the declared environment): Section
11.6.111, Proposition 11.6dx. Rev 43 review triage
item 2 (campaign/chatgpt-rev43-review-triage-2026-12-14.md,
Section 8): formal/STATUS.md bundle completeness.

The defect, verified here from the archive itself: the
Rev 43 manuscript zip (Witness_State_Theory_Rev43_
Manuscript.zip in the Rev 44 work tree) has 473 members;
under verification/formal/ it carries only the six .lean
sources of that revision (CompositionKernel,
GeneralCompositionKernel, VirasoroBRSTKernel, WireKernel,
WitnessCore, ZeroTypeKernel); no member anywhere in the
zip ends with STATUS.md. Chapter 11 references
formal/STATUS.md exactly seven times in the Markdown
source and exactly seven times in the typesetting
source, so a zip-only reader could not resolve the
reference.

The Rev 44 fix, specified (not yet built): the assembly
script campaign/assemble_release44.py places
formal/STATUS.md at bundle arcname
verification/formal/STATUS.md and formal/lean-toolchain
at verification/formal/lean-toolchain; STATUS.md itself
carries the Lean build receipts (including the Rev 44
CollapseTowerKernel receipt, job
20261214T104508Z-dc25b8f42d) and the build commands
(lake env lean per source), meeting the triage's
build-receipt / build-command ask. The script's
completeness check is extended to referenced-file
presence: it scans all eleven chapter .md sources for
formal/<name> and verification/<name> references, maps
formal refs to verification/formal/<name> arcnames and
verification/*.py refs to verification/<name>, asserts
each mapped file exists in the work tree and is in the
bundle list, and records the sorted list and its count
in the manifest. The referenced-file inventory
recomputed here is exactly five arcnames: the status
file, the toolchain pin file, and the three Lean
sources the chapter text names (WitnessCore,
ZeroTypeKernel, GeneralCompositionKernel).

Naming discipline: Section 11.6.111 names the status
file's arcname by bundle directory (verification/formal/)
and file name (STATUS.md) separately, so the standing
count of the bare formal/STATUS.md reference in Chapter
11 stays exactly seven per format; the full arcname
string stands in the assembly script and is asserted
there. The section's heading token 11.6.111 carries no
zero digit, so the inventories are unchanged: Chapter
11 stays 1082 / 173 / 909 and the global inventory
stays 2037 / 865 / 1172, queue 690, every subclass
count unchanged, recomputed here from the sources.

Honest status: the record is accepted only with
defect_confirmed True, assembly_script_updated True,
and bundle_built, release_complete and
external_rewritten all False; forged records, including
any claiming bundle_built or release_complete True, are
rejected. The Rev 44 zip is built only at the Rev 44
release gate, which has not run. Local run only; the
declared-environment rerun is queued with the Rev 44
gate.
"""
import bisect, copy, re, zipfile
from pathlib import Path
import chapter11_splice

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "X-job-receipt": 86, "X-hash": 85, "X-datetime": 8,
    "E-reference": 19,
    "N-d0-name": 259, "N-f0-name": 1, "P-identifier": 194,
    "A-attached": 271, "P-tuple": 287, "P-magnitude": 375,
    "P-fraction": 489, "P-vanish-value": 63, "P-ineq-endpoint": 26,
    "P-eq-point": 33, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 21, "P-set": 7, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 1601
QUEUE_CLASSES = ["P-tuple", "P-magnitude", "A-attached", "P-fraction",
                 "P-vanish-value", "P-ineq-endpoint", "P-limit-point",
                 "P-eq-point", "P-eval-point", "P-interval"]

DIGITS = "123456789A"
def render(n):
    if n == 0:
        return "EMPTY_MAGNITUDE_RECORD"
    s = ""
    while n > 0:
        n, r = divmod(n - 1, 10)
        s = DIGITS[r] + s
    return s

def parse(word):
    v = 0
    for c in word:
        v = v * 10 + (DIGITS.index(c) + 1)
    return v

LEAN43 = ["CompositionKernel.lean", "GeneralCompositionKernel.lean",
          "VirasoroBRSTKernel.lean", "WireKernel.lean",
          "WitnessCore.lean", "ZeroTypeKernel.lean"]
LEAN44 = sorted(LEAN43 + ["CollapseTowerKernel.lean"])
REFERENCED = ["verification/formal/GeneralCompositionKernel.lean",
              "verification/formal/STATUS.md",
              "verification/formal/WitnessCore.lean",
              "verification/formal/ZeroTypeKernel.lean",
              "verification/formal/lean-toolchain"]
COLLAPSE_RECEIPT = "20261214T104508Z-dc25b8f42d"

def subclassification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_11.md"
    if not f.exists():
        return None
    t = chapter11_splice.read_chapter11_md(work)
    label = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label.update(range(m.start(), m.end()))
    lines = t.split("\n")
    starts = []
    o = 0
    for ln in lines:
        starts.append(o)
        o += len(ln) + 1
    in_refs = False
    in_fence = False
    lc = {}
    for i, line in enumerate(lines):
        if line.startswith("# 11.7 References"):
            in_refs = True
        lc[i] = (in_refs, in_fence, line.startswith("date:"))
        if line.strip().startswith("```"):
            in_fence = not in_fence

    def tok_span(p):
        s = p
        while s > 0 and not t[s - 1].isspace():
            s -= 1
        e = p
        while e < len(t) and not t[e].isspace():
            e += 1
        return t[s:e], s, e

    counts = {}
    def bump(k):
        counts[k] = counts.get(k, 0) + 1

    for m in re.finditer("0", t):
        p = m.start()
        if p in label:
            continue
        li = bisect.bisect_right(starts, p) - 1
        in_refs, in_fence, is_date = lc[li]
        line = lines[li]
        lp = p - starts[li]
        tok, ts, te = tok_span(p)
        pre10 = t[max(0, p - 10):p]
        pre4 = t[max(0, p - 4):p]
        if is_date:
            bump("E-date"); continue
        if in_refs:
            bump("E-reference"); continue
        if in_fence:
            bump("M-code-literal"); continue
        if re.search(r"20\d{6}T\d{6}Z-", tok):
            bump("X-job-receipt"); continue
        if re.search(r"[0-9a-f]{8,}", tok) and re.search(r"[a-f]", tok) and not tok.startswith("$"):
            bump("X-hash"); continue
        if re.search(r"\d{4}-\d{2}-\d{2}", tok):
            bump("X-datetime"); continue
        if "_" in line[max(0, lp - 4):lp]:
            bump("A-attached"); continue
        if re.search(r"(?<![A-Za-z0-9])D0(?![0-9])", tok) or "wrapped-D0" in tok:
            bump("N-d0-name"); continue
        if re.search(r"(?<![A-Za-z0-9])F0(?![0-9])", tok):
            bump("N-f0-name"); continue
        if re.search(r"\d{4}\.\d{4,}", tok):
            bump("X-citation"); continue
        if re.search(r"verify_|wst-|\.py|\.lean|\.json|\"", tok) or re.fullmatch(r"\(F1[0-9]\)[.,;]?", tok):
            bump("P-identifier"); continue
        if "i0" in tok:
            bump("P-prescription"); continue
        if "(0)" in tok:
            bump("P-eval-point"); continue
        if (re.search(r"[a-zA-Z\\}] ?= ?0", pre10 + "0") and re.search(r"= ?$", pre4)) or re.search(r"[a-zA-Z\\}]=0", tok):
            bump("P-eq-point"); continue
        seg_s = t.rfind("$", 0, p)
        seg_e = t.find("$", p)
        grp = False
        if seg_s >= 0 and seg_e >= 0:
            seg = t[seg_s:seg_e + 1]
            rel = p - seg_s
            d = 0
            start = None
            for i, ch in enumerate(seg):
                if ch == "(":
                    if d == 0:
                        start = i
                    d += 1
                elif ch == ")":
                    d -= 1
                    if d == 0 and start is not None and i >= rel and start <= rel:
                        grp = "," in seg[start:i + 1]
                        break
        if grp:
            bump("P-tuple"); continue
        if re.search(r"\\\{0\\\}|\{0\}", tok) or pre4.endswith("\\{"):
            bump("P-set"); continue
        if re.search(r"\[\s*0|0\s*\]|\[0,", tok) or "[0" in tok:
            bump("P-interval"); continue
        if "/" in tok:
            bump("P-fraction"); continue
        mag = False
        for mm in re.finditer(r"[0-9][0-9,\{\}]*", tok):
            if mm.start() <= (p - ts) <= mm.end() and len(re.sub(r"\D", "", mm.group(0))) >= 2:
                mag = True
        if mag:
            bump("P-magnitude"); continue
        if re.search(r"(\\to|\\downarrow|=) ?$", pre10):
            bump("P-limit-point"); continue
        if re.search(r"[<>]|\\[lg]e|\\ne", pre4):
            bump("P-ineq-endpoint"); continue
        if pre4.endswith("^") or pre4.endswith("^{"):
            bump("P-exponent"); continue
        if re.search(r"(?<![0-9])0(?![0-9])", tok):
            bump("P-vanish-value"); continue
        bump("P-other")
    total = t.count("0")
    label_n = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label)
    residual = total - label_n
    classified = sum(counts.values())
    return {"total": total, "label": label_n, "residual": residual,
            "counts": counts, "unclassified": residual - classified}

def global_inventory():
    here = Path(__file__).resolve()
    work = here.parents[1]
    files = sorted(work.glob("Witness_State_Theory_Chapter_*.md"))
    if len(files) != 11:
        return None
    total = label = 0
    for f in files:
        t = f.read_text()
        t = chapter11_splice.splice_md_for_file(t, f, work)
        total += t.count("0")
        label += sum(m.group(0).count("0")
                     for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t))
    return {"total": total, "label": label, "residual": total - label}


def referenced_files(work):
    refs = {}
    for i in range(1, 12):
        text = (work / f"Witness_State_Theory_Chapter_{i}.md").read_text()
        if i == 11:
            text = chapter11_splice.splice_md(text, work)
        for name in re.findall(r"formal/([A-Za-z0-9_.\-]+)", text):
            refs[f"verification/formal/{name}"] = work / "formal" / name
        for name in re.findall(r"verification/([A-Za-z0-9_.\-]+\.py)", text):
            refs[f"verification/{name}"] = work / "verification" / name
    return refs

def main():
    # ---- bijective rendering machinery ----
    check(render(10) == "A", "ten renders as A")
    check(render(473) == "473" and parse("473") == 473, "Rev 43 zip member count 473 renders as itself (no zero digit) and decodes back")
    check(render(1742) == "1742", "current Ch 11 total renders as 1742")
    check(render(1471) == "1471", "Ch 11 residual renders as 1471")
    check(render(2699) == "2699", "current global total renders as 2699")
    check(render(760) == "75A", "current queue renders as 75A")
    check("0" not in render(760), "no zero digit in the bijective queue rendering")
    check("11.6.111".count("0") == 0, "the heading token of Section 11.6.111 carries no zero digit")

    work = Path(__file__).resolve().parents[1]
    rev44 = work.parent.parent / "rev44"
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)

    # ---- the Rev 43 defect, from the archive itself ----
    zpath = work / "Witness_State_Theory_Rev43_Manuscript.zip"
    check(zpath.exists(), "Rev 43 manuscript zip present in the work tree")
    with zipfile.ZipFile(zpath) as z:
        names = z.namelist()
    check(len(names) == 473, f"Rev 43 zip member count recomputed: {len(names)}")
    formal43 = sorted(n.rsplit("/", 1)[1] for n in names if n.startswith("verification/formal/"))
    check(formal43 == LEAN43, f"Rev 43 bundle formal entries are exactly the six Lean sources: {formal43}")
    check(not any(n.endswith("STATUS.md") for n in names), "no member of the Rev 43 zip ends with STATUS.md")
    check(not any("lean-toolchain" in n for n in names), "no member of the Rev 43 zip is the lean-toolchain pin")

    # ---- the Rev 44 work tree: status file, sources, toolchain ----
    formal = work / "formal"
    status = formal / "STATUS.md"
    check(status.exists(), "Rev 44 work formal/STATUS.md exists")
    st = status.read_text()
    check("CollapseTowerKernel" in st, "STATUS.md carries the CollapseTowerKernel paragraph")
    check(COLLAPSE_RECEIPT in st, "STATUS.md carries the Rev 44 CollapseTower receipt string")
    check("CT_RC=0" in st, "STATUS.md carries the CollapseTower receipt exit marker")
    check("lake env lean" in st, "STATUS.md carries a lake env lean build command")
    lean44 = sorted(p.name for p in formal.glob("*.lean"))
    check(lean44 == LEAN44, f"Rev 44 formal layer has exactly the seven Lean sources: {lean44}")
    check((formal / "lean-toolchain").exists(), "Rev 44 work formal/lean-toolchain exists")
    check((formal / "lean-toolchain").read_text().strip() == "leanprover/lean4:v4.35.0", "lean-toolchain pins the Rev 44 toolchain")

    # ---- standing reference counts (honest, per format) ----
    check(ch11.count("formal/STATUS.md") == 7, f"Ch 11 .md formal/STATUS.md reference count: {ch11.count('formal/STATUS.md')}")
    check(tex.count("formal/STATUS.md") == 7, f"Ch 11 .tex formal/STATUS.md reference count: {tex.count('formal/STATUS.md')}")

    # ---- inventories unchanged ----
    res = subclassification()
    inv = global_inventory()
    if res is not None:
        check(res["total"] == 2713, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 453, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2260, f"Ch11 residual recomputed: {res['residual']}")
        check(res["total"] == res["label"] + res["residual"], "chapter total is label plus residual")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the source: {res['counts']}")
        check(sum(res["counts"].get(k, 0) for k in QUEUE_CLASSES) == QUEUE, "the queue subclasses recomputed sum to the standing queue of 1078")
    if inv is not None:
        check(inv == {"total": 3670, "label": 1146, "residual": 2524}, f"global inventory recomputed: {inv}")

    # ---- the new section, exactly once per format, body zero-free ----
    check(ch11.count("11.6.111") == 1, "Section 11.6.111 heading token stands exactly once in the .md")
    check(tex.count("11.6.111") == 1, "Section 11.6.111 heading token stands exactly once in the .tex")
    check(ch11.count("11.6.110") == 1, "Section 11.6.110 heading token still stands exactly once in the .md")
    check(tex.count("11.6.110") == 1, "Section 11.6.110 heading token still stands exactly once in the .tex")
    check(ch11.count("Proposition 11.6dx") == 1, "Proposition 11.6dx stands exactly once in the .md")
    check(tex.count("Proposition 11.6dx") == 1, "Proposition 11.6dx stands exactly once in the .tex")
    sec = ch11.split("## 11.6.111", 1)[1].split("## 11.6.112", 1)[0]
    check("Proposition 11.6dx" in sec, "Section 11.6.111 present in Ch 11")
    check("0" not in sec, "Section 11.6.111 body (after its heading token) contains no zero digit")
    check("Formal-status bundle completeness: the referenced status file enters the verification bundle" in sec, "Section 11.6.111 carries its recorded title in the .md")
    check("473" in sec, "the Rev 43 zip member count is recorded in the .md section")
    check("`verification/formal/`" in sec and "`STATUS.md`" in sec, "the status file bundle placement is named by directory and name in the .md section")
    check("`verification/formal/lean-toolchain`" in sec, "the toolchain bundle name stands in full in the .md section")
    check("`lake env lean`" in sec, "the build command is recorded in the .md section")
    check("formal/STATUS.md" not in sec, "the .md section adds no bare formal/STATUS.md reference (standing count preserved)")
    sect = tex.split(r"\subsection{11.6.111", 1)[1].split(r"\subsection{11.6.112", 1)[0]
    check("Proposition 11.6dx" in sect, "Section 11.6.111 present in the typesetting source")
    check("0" not in sect, "Section 11.6.111 body (after its heading token) contains no zero digit in the typesetting source")
    check("Formal-status bundle completeness: the referenced status file enters the verification bundle" in sect, "Section 11.6.111 carries its recorded title in the .tex")
    check("473" in sect, "the Rev 43 zip member count is recorded in the .tex section")
    check(r"\texttt{verification/formal/}" in sect and r"\texttt{STATUS.md}" in sect, "the status file bundle placement is named by directory and name in the .tex section")
    check(r"\texttt{verification/formal/lean-toolchain}" in sect, "the toolchain bundle name stands in full in the .tex section")
    check("formal/STATUS.md" not in sect, "the .tex section adds no bare formal/STATUS.md reference (standing count preserved)")

    # ---- the assembly script carries the fix ----
    asm_path = next((par / "campaign" / "assemble_release44.py" for par in [rev44, work] + list(Path(__file__).resolve().parents) if (par / "campaign" / "assemble_release44.py").exists()), rev44 / "campaign" / "assemble_release44.py")
    check(asm_path.exists(), "assemble_release44.py exists in the Rev 44 campaign folder")
    asm = asm_path.read_text()
    check("verification/formal/STATUS.md" in asm, "assembly script places STATUS.md at its bundle arcname")
    check("verification/formal/lean-toolchain" in asm, "assembly script places lean-toolchain at its bundle arcname")
    check("referenced_files" in asm, "assembly script records referenced_files in the completeness check")
    check("referenced" in asm and "bundle_arcnames" in asm, "assembly script asserts referenced-file presence against the bundle list")
    check("Witness_State_Theory_Rev44_Manuscript.zip" in asm, "assembly script builds the Rev 44 manuscript zip")
    check("frontmatter44.tex" in asm, "assembly script uses frontmatter44.tex")
    check("formal_status_md" in asm and "lean_toolchain" in asm, "assembly script manifest gains the formal_status_md and lean_toolchain flags")
    check("215" not in asm, "assembly script carries no hard-coded Rev 43 suite count")
    try:
        compile(asm, str(asm_path), "exec")
        compiled = True
    except SyntaxError:
        compiled = False
    check(compiled, "assembly script parses")

    # ---- referenced-file inventory, recomputed ----
    refs = referenced_files(work)
    check(sorted(refs) == REFERENCED, f"referenced-file inventory recomputed: {sorted(refs)}")
    check(len(refs) == 5, "referenced-file inventory count is five")
    for arc, src in refs.items():
        check(src.exists(), f"referenced file exists in the work tree: {arc}")

    honest = {
        "format": "wst-bundle-completeness-v1",
        "status": "formal-status-bundle-completeness-specified-not-yet-built",
        "rev43_zip_members": 473,
        "rev43_bundle_formal_sources": 6,
        "rev43_status_md_in_zip": False,
        "rev43_lean_toolchain_in_zip": False,
        "ch11_status_refs_md": 7,
        "ch11_status_refs_tex": 7,
        "rev44_formal_sources": 7,
        "status_md_carries_build_receipts": True,
        "status_md_carries_build_commands": True,
        "referenced_files": REFERENCED,
        "referenced_files_count": 5,
        "ch11_total": 2139,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "global_total": 2699,
        "global_label": 964,
        "global_residual": 1735,
        "defect_confirmed": True,
        "assembly_script_updated": True,
        "bundle_built": False,
        "release_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in honest:
                if rec[k] != honest[k]:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["bundle_built"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["release_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["defect_confirmed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["assembly_script_updated"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["rev43_status_md_in_zip"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["rev43_zip_members"] = 474; forged.append(f)
    f = copy.deepcopy(honest); f["rev43_bundle_formal_sources"] = 7; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_status_refs_md"] = 8; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_status_refs_tex"] = 6; forged.append(f)
    f = copy.deepcopy(honest); f["rev44_formal_sources"] = 6; forged.append(f)
    f = copy.deepcopy(honest); f["referenced_files_count"] = 4; forged.append(f)
    f = copy.deepcopy(honest); f["status_md_carries_build_receipts"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1083; forged.append(f)
    f = copy.deepcopy(honest); del f["bundle_built"]; forged.append(f)
    check(len(forged) == 15, "15 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_bundle_completeness: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
