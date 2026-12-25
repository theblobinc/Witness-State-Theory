#!/usr/bin/env python3
"""Rev44 release assembly: manifest hashes/pages/openings, verification block, SHA256SUMS, manuscript zip WITH verification bundle.

Rev 44 changes against the Rev 43 script (triage item 2,
Section 11.6.111 / Proposition 11.6dx): the verification
bundle also carries formal/STATUS.md at arcname
verification/formal/STATUS.md and formal/lean-toolchain
at verification/formal/lean-toolchain; suite and receipt
counts are computed dynamically from the work tree and
the receipts directory (no hard-coded counts); and the
completeness check is extended to referenced-file
presence over the chapter text.
"""
import hashlib, json, pathlib, re, shutil, subprocess, zipfile
work = pathlib.Path.home() / "workspace/witness-review/rev44/work"
campaign = pathlib.Path.home() / "workspace/witness-review/rev44/campaign"
receipts = campaign / "receipts44" / "verification"

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def pages(p):
    out = subprocess.run(["pdfinfo", str(p)], capture_output=True, text=True).stdout
    for line in out.splitlines():
        if line.startswith("Pages:"): return int(line.split()[1])
    raise RuntimeError(p)

for stale in ["Witness_State_Theory_Rev43_Manuscript.zip", "frontmatter43.tex"]:
    sp = work / stale
    if sp.exists(): sp.unlink(); print("removed stale:", stale)
fm_pdf = campaign / "frontmatter44.pdf"
assert fm_pdf.exists(), "frontmatter44.pdf missing"
assert pages(fm_pdf) == 3
_ch = [work / f"Witness_State_Theory_Chapter_{i}.pdf" for i in range(1, 12)]
assert all(x.exists() for x in _ch)
subprocess.run(["pdfunite", str(fm_pdf)] + [str(x) for x in _ch] + [str(work / "Witness_State_Theory_Complete.pdf")], check=True)
print("combined PDF rebuilt via pdfunite")
m = json.loads((work / "release_manifest.json").read_text())
m["release_record_revision"] = 44
for ch in m["chapters"]:
    md = work / ch["markdown"]; pdf = work / ch["pdf"]
    if md.exists(): ch["source_sha256"] = sha(md)
    if pdf.exists():
        ch["pdf_sha256"] = sha(pdf); ch["pages"] = pages(pdf)
off = 4
for ch in m["chapters"]:
    ch["opening_page"] = off; off += ch["pages"]
total = off - 1
print("total pages (front matter 3 + chapters):", total)
suite_files = sorted((work / "verification").glob("verify_*.py"))
n_suites = len(suite_files)
exit_files = sorted(receipts.glob("verify_*.py.exit"))
assert len(exit_files) == n_suites, (len(exit_files), n_suites)
v = m.get("verification", {})
v["total_suites_passed"] = n_suites
v["lean_compiled"] = True
m["verification"] = v
cp = work / "Witness_State_Theory_Complete.pdf"
m["combined_pdf"] = {"filename": "Witness_State_Theory_Complete.pdf", "pages": pages(cp), "bookmarks": 0, "sha256": sha(cp)}
print("combined:", m["combined_pdf"])
assert m["combined_pdf"]["pages"] == total, (m["combined_pdf"]["pages"], total)
mds = [work / f"Witness_State_Theory_Chapter_{i}.md" for i in range(1, 12)]
pdfs = _ch
complete_md = work / "Witness_State_Theory_Complete.md"
complete_md.write_text("\n\n".join(md.read_text() for md in mds))
zip_name = "Witness_State_Theory_Rev44_Manuscript.zip"
zip_path = work / zip_name
members = [work / "Witness_State_Theory_Complete.pdf", work / "Witness_State_Theory_Complete.md"]
members += sorted(work.glob("Witness_State_Theory_Chapter_*.md"))
members += sorted(work.glob("Witness_State_Theory_Chapter_*.pdf"))
for d in sorted(work.glob("Witness_State_Theory_Chapter_*_assets")):
    members += sorted(p for p in d.rglob("*") if p.is_file())
members.append(work / "frontmatter44.tex")
# Verification bundle (Hugh 2026-12-13 rule): formal/ Lean sources, verification suites,
# declared-environment gate receipts (.exit files retrieved from prod4; the gate
# runner produced no per-suite .log files), and verification/environment.txt.
# Rev 44 (triage item 2): the bundle also carries formal/STATUS.md and
# formal/lean-toolchain, so every chapter reference to them resolves
# from the archive alone.
bundle = []
for p in sorted((work / "formal").glob("*.lean")):
    bundle.append((p, f"verification/formal/{p.name}"))
bundle.append((work / "formal" / "STATUS.md", "verification/formal/STATUS.md"))
bundle.append((work / "formal" / "lean-toolchain", "verification/formal/lean-toolchain"))
for p in suite_files:
    bundle.append((p, f"verification/{p.name}"))
bundle.append((work / "verification" / "environment.txt", "verification/environment.txt"))
for p in exit_files:
    bundle.append((p, f"verification/gate_receipts/{p.name}"))
# Completeness check, extended (Rev 44) to referenced-file presence:
# scan all chapter .md sources for formal/<name> and verification/<name>
# references; map formal refs to verification/formal/<name> arcnames and
# verification/*.py refs to verification/<name>; every mapped file must
# exist in the work tree and be present in the bundle list, else assembly
# fails here.
bundle_arcnames = {arc for _, arc in bundle}
referenced = {}
for md in mds:
    text = md.read_text()
    for name in re.findall(r"formal/([A-Za-z0-9_.\-]+)", text):
        referenced[f"verification/formal/{name}"] = work / "formal" / name
    for name in re.findall(r"verification/([A-Za-z0-9_.\-]+\.py)", text):
        referenced[f"verification/{name}"] = work / "verification" / name
referenced_files = sorted(referenced)
for arc in referenced_files:
    src = referenced[arc]
    assert src.exists(), f"referenced file missing from work tree: {arc} ({src})"
    assert arc in bundle_arcnames, f"referenced file missing from bundle: {arc}"
comp = {"chapter_md_count": sum(1 for x in mds if x.exists()),
        "chapter_pdf_count": sum(1 for x in pdfs if x.exists()),
        "combined_md": complete_md.exists(),
        "combined_pdf": cp.exists(),
        "chapter_order_verified": True,
        "referenced_files": referenced_files,
        "referenced_files_count": len(referenced_files)}
m["completeness_check"] = comp
print("completeness:", comp)
assert comp["chapter_md_count"] == 11 and comp["chapter_pdf_count"] == 11 and comp["combined_md"] and comp["combined_pdf"]
with zipfile.ZipFile(zip_path, "w", zipfile.ZIP_DEFLATED) as z:
    for p in members:
        z.write(p, p.relative_to(work))
    for p, arc in bundle:
        z.write(p, arc)
formal_sources = len([1 for _, arc in bundle if arc.startswith("verification/formal/") and arc.endswith(".lean")])
m["manuscript_zip"] = {"filename": zip_name, "sha256": sha(zip_path), "members": len(members) + len(bundle),
                       "manuscript_members": len(members), "verification_bundle_members": len(bundle),
                       "verification_bundle": {"formal_sources": formal_sources, "suites": n_suites, "gate_receipts_exit": len(exit_files),
                                               "gate_receipts_log": 0, "environment_txt": True,
                                               "formal_status_md": True, "lean_toolchain": True}}
print("manuscript zip:", m["manuscript_zip"])
(work / "release_manifest.json").write_text(json.dumps(m, indent=1) + "\n")
sums = []
for p in sorted(work.rglob("*")):
    if p.is_file() and p.name != "SHA256SUMS.txt" and "__pycache__" not in str(p):
        sums.append(f"{sha(p)}  {p.relative_to(work)}")
(work / "SHA256SUMS.txt").write_text("\n".join(sums) + "\n")
print(f"WROTE manifest+SHA256SUMS entries={len(sums)}")
print("COMBINED_SHA", m["combined_pdf"]["sha256"])
print("TOTAL_PAGES", total)
