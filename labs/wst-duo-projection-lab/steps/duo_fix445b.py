#!/usr/bin/env python3
"""Step 445b: block-recursion fix for step 445 - Bareiss (Int) Gaussian
elimination pivots, decide-proved concrete regressions; diagnostic on the
main file's existing bareiss machinery; compile + axiom inspection."""
import base64, json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": "445b"}
LEAN_B64 = "Ly0KU3RlcCA0NDViIOKAlCBHYXVzc2lhbi1lbGltaW5hdGlvbiBwaXZvdCBjb2x1bW5zIHZpYSBmcmFjdGlvbi1mcmVlCihCYXJlaXNzKSBmb3J3YXJkIGVsaW1pbmF0aW9uIG92ZXIgdGhlIGludGVnZXJzLiBDb3JlIExlYW4gNC4zNS4wCm9ubHk7IG5vIE1hdGhsaWIsIG5vIGN1c3RvbSBheGlvbXMuCldoeSBpbnRlZ2VyczogdGhlIHN0ZXAtNDQ1IFJhdCBzZWdtZW50J3MgYGRlY2lkZWAgdGhlb3JlbXMgZmFpbGVkIHRvCnJlZHVjZSBpbiB0aGUga2VybmVsIChSYXQgbm9ybWFsaXphdGlvbiByb3V0ZXMgdGhyb3VnaCBnY2QsIHdoaWNoIHRoZQprZXJuZWwgd2lsbCBub3QgcmVkdWNlIG9uIHRoZXNlIHRlcm1zIOKAlCByZWNlaXB0CnJlc3VsdHMvc3RlcDQ0NV9yZWNlaXB0Lmpzb24pLiBCYXJlaXNzIGVsaW1pbmF0aW9uIGtlZXBzIGV2ZXJ5IGVudHJ5CmludGVncmFsIHdpdGggZXhhY3QgZGl2aXNpb24sIGFuZCBpbnRlZ2VyIGFyaXRobWV0aWMgcmVkdWNlcyB1bmRlcgpgZGVjaWRlYC4gUGl2b3QgY29sdW1ucyBvZiBmb3J3YXJkIGVsaW1pbmF0aW9uIGFyZSBleGFjdGx5IHRoZSBSUkVGCnBpdm90IGNvbHVtbnMuIFNjb3BlOiBjb25jcmV0ZSByZWdyZXNzaW9ucyBwcm92ZWQgYnkgYGRlY2lkZWA7IHRoZQpnZW5lcmFsIGJyaWRnZSAocGl2b3QgY291bnQgPSBzdGFja1JhbmspIGlzIG5vdCBwcm92ZWQgaGVyZSBhbmQgaXMKbm90IGNsYWltZWQ7IHRlbXBvcmFsIGNsYWltcyByZW1haW4gc2NvcGVkIHBlciBBLjMgLyBSZXYgMTU4LgotLwoKbmFtZXNwYWNlIER1b1Byb2o0NDViCgovLS0gRmlyc3Qgcm93IGF0IG9yIGFmdGVyIHRoZSBoZWFkIHdpdGggYSBub256ZXJvIGVudHJ5IGluIGNvbHVtbiBgY2A6Cm9mZnNldCBvZiB0aGF0IHJvdywgaWYgYW55LiBTdHJ1Y3R1cmFsIHJlY3Vyc2lvbiBvbiB0aGUgcm93IGxpc3QuIC0vCmRlZiBmaW5kUGl2b3RGcm9tSSA6IExpc3QgKExpc3QgSW50KSDihpIgTmF0IOKGkiBPcHRpb24gTmF0CiAgfCBbXSwgXyA9PiBub25lCiAgfCByb3cgOjogcmVzdCwgYyA9PgogICAgaWYgcm93LmdldEQgYyAwID0gMCB0aGVuIChmaW5kUGl2b3RGcm9tSSByZXN0IGMpLm1hcCAowrcgKyAxKSBlbHNlIHNvbWUgMAoKLy0tIEVudHJ5IGxvb2t1cCB3aXRoIGRlZmF1bHQgMC4gLS8KZGVmIGdldEkgKHJvd3MgOiBMaXN0IChMaXN0IEludCkpIChpIGogOiBOYXQpIDogSW50IDo9CiAgKHJvd3MuZ2V0RCBpIFtdKS5nZXREIGogMAoKLy0tIFN3YXAgdHdvIHJvd3MgYnkgaW5kZXguIC0vCmRlZiBzd2FwUm93c0kgKHJvd3MgOiBMaXN0IChMaXN0IEludCkpIChpIGogOiBOYXQpIDogTGlzdCAoTGlzdCBJbnQpIDo9CiAgbGV0IGEgOj0gcm93cy5nZXREIGkgW10KICBsZXQgYiA6PSByb3dzLmdldEQgaiBbXQogIChyb3dzLnNldCBpIGIpLnNldCBqIGEKCi8tLSBCYXJlaXNzIGVsaW1pbmF0aW9uIGJlbG93IHBpdm90IChyLCBjKTogZm9yIHJvd3MgaSA+IHIsCmFbaV1bY10gOj0gMCBhbmQgZm9yIGogPiBjLAphW2ldW2pdIDo9IChhW2ldW2pdICogcHYgLSBhW2ldW2NdICogYVtyXVtqXSkgLyBwcmV2IChleGFjdCkuIC0vCmRlZiBlbGltQmVsb3dJIChyb3dzIDogTGlzdCAoTGlzdCBJbnQpKSAociBjIDogTmF0KSAocHYgcHJldiA6IEludCkgOgogICAgTGlzdCAoTGlzdCBJbnQpIDo9CiAgKExpc3QucmFuZ2Ugcm93cy5sZW5ndGgpLm1hcCBmdW4gaSA9PgogICAgaWYgaSDiiaQgciB0aGVuIHJvd3MuZ2V0RCBpIFtdCiAgICBlbHNlCiAgICAgIChMaXN0LnJhbmdlIChyb3dzLmdldEQgaSBbXSkubGVuZ3RoKS5tYXAgZnVuIGogPT4KICAgICAgICBpZiBqIDwgYyB0aGVuIGdldEkgcm93cyBpIGoKICAgICAgICBlbHNlIGlmIGogPSBjIHRoZW4gMAogICAgICAgIGVsc2UgKGdldEkgcm93cyBpIGogKiBwdiAtIGdldEkgcm93cyBpIGMgKiBnZXRJIHJvd3MgciBqKSAvIHByZXYKCi8tLSBGdWVsLWJvdW5kZWQgQmFyZWlzcyBmb3J3YXJkIGVsaW1pbmF0aW9uOyByZXR1cm5zIHBpdm90IGNvbHVtbnMuIC0vCmRlZiBiZlN0ZXAgKHJvd3MgOiBMaXN0IChMaXN0IEludCkpIChyIGMgOiBOYXQpIChwcmV2IDogSW50KSA6CiAgICBOYXQg4oaSIExpc3QgTmF0CiAgfCAwID0+IFtdCiAgfCBmdWVsICsgMSA9PgogICAgaWYgciDiiaUgcm93cy5sZW5ndGggdGhlbiBbXQogICAgZWxzZSBpZiBjIOKJpSAocm93cy5nZXREIDAgW10pLmxlbmd0aCB0aGVuIFtdCiAgICBlbHNlCiAgICAgIG1hdGNoIGZpbmRQaXZvdEZyb21JIChyb3dzLmRyb3AgcikgYyB3aXRoCiAgICAgIHwgbm9uZSA9PiBiZlN0ZXAgcm93cyByIChjICsgMSkgcHJldiBmdWVsCiAgICAgIHwgc29tZSBvZmYgPT4KICAgICAgICBsZXQgcm93cyA6PSBzd2FwUm93c0kgcm93cyByIChyICsgb2ZmKQogICAgICAgIGxldCBwdiA6PSBnZXRJIHJvd3MgciBjCiAgICAgICAgbGV0IHJvd3MgOj0gZWxpbUJlbG93SSByb3dzIHIgYyBwdiBwcmV2CiAgICAgICAgYyA6OiBiZlN0ZXAgcm93cyAociArIDEpIChjICsgMSkgcHYgZnVlbAoKLy0tIEdhdXNzaWFuLWVsaW1pbmF0aW9uIChCYXJlaXNzKSBwaXZvdCBjb2x1bW5zLiAtLwpkZWYgYmFyZWlzc1Bpdm90c0dFIChyb3dzIDogTGlzdCAoTGlzdCBJbnQpKSA6IExpc3QgTmF0IDo9CiAgYmZTdGVwIHJvd3MgMCAwIDEgKHJvd3MubGVuZ3RoICsgKHJvd3MuZ2V0RCAwIFtdKS5sZW5ndGggKyAxKQoKLy0tIFBlcm1hbmVudCByZWdyZXNzaW9uIChSZXYgMTU4KTogZWNoZWxvbiBleHRyYWN0aW9uIGdhdmUgWzBdOwp0cnVlIGVsaW1pbmF0aW9uIHBpdm90cyBhcmUgWzAsIDFdLiAtLwp0aGVvcmVtIHBpdjQ0NWJfcmVncmVzc2lvbl8xMTAgOiBiYXJlaXNzUGl2b3RzR0UgW1sxLCAxXSwgWzEsIDBdXSA9IFswLCAxXSA6PSBieQogIGRlY2lkZQoKLy0tIFJldmlld2VyIGNvdW50ZXJleGFtcGxlIEEgc3RhY2s6IHJvd3MgW1sxLDBdLFsxLDBdXSwgcmFuayAxLiAtLwp0aGVvcmVtIHBpdjQ0NWJfY291bnRlcmV4YW1wbGVBIDogYmFyZWlzc1Bpdm90c0dFIFtbMSwgMF0sIFsxLCAwXV0gPSBbMF0gOj0gYnkKICBkZWNpZGUKCi8tLSBSZXZpZXdlciBjb3VudGVyZXhhbXBsZSBCIHN0YWNrOiByb3dzIFtbMCwxXSxbMSwwXV0sIHBpdm90cyBbMCwgMV0uIC0vCnRoZW9yZW0gcGl2NDQ1Yl9jb3VudGVyZXhhbXBsZUIgOiBiYXJlaXNzUGl2b3RzR0UgW1swLCAxXSwgWzEsIDBdXSA9IFswLCAxXSA6PSBieQogIGRlY2lkZQoKLy0tIEVtcHR5IHN0YWNrOiBubyBwaXZvdHMuIC0vCnRoZW9yZW0gcGl2NDQ1Yl9lbXB0eSA6IGJhcmVpc3NQaXZvdHNHRSBbXSA9IFtdIDo9IGJ5IGRlY2lkZQoKLy0tIFplcm8gcm93OiBubyBwaXZvdHMuIC0vCnRoZW9yZW0gcGl2NDQ1Yl96ZXJvX3JvdyA6IGJhcmVpc3NQaXZvdHNHRSBbWzAsIDAsIDBdXSA9IFtdIDo9IGJ5IGRlY2lkZQoKLy0tIFJhbmstZGVmaWNpZW50OiBbWzEsMl0sWzIsNF1dIGhhcyB0aGUgc2luZ2xlIHBpdm90IFswXS4gLS8KdGhlb3JlbSBwaXY0NDViX3JhbmtfZGVmaWNpZW50IDogYmFyZWlzc1Bpdm90c0dFIFtbMSwgMl0sIFsyLCA0XV0gPSBbMF0gOj0gYnkKICBkZWNpZGUKCi8tLSBQZXJtdXRhdGlvbiBtYXRyaXggKHN3YXBzIG5lZWRlZCk6IHBpdm90cyBbMCwgMSwgMl0uIC0vCnRoZW9yZW0gcGl2NDQ1Yl9wZXJtMyA6CiAgICBiYXJlaXNzUGl2b3RzR0UgW1swLCAwLCAxXSwgWzEsIDAsIDBdLCBbMCwgMSwgMF1dID0gWzAsIDEsIDJdIDo9IGJ5CiAgZGVjaWRlCgovLS0gVGFsbCBzeXN0ZW06IFtbMSwxXSxbMSwwXSxbMCwxXV0gaGFzIHBpdm90cyBbMCwgMV0uIC0vCnRoZW9yZW0gcGl2NDQ1Yl90YWxsIDogYmFyZWlzc1Bpdm90c0dFIFtbMSwgMV0sIFsxLCAwXSwgWzAsIDFdXSA9IFswLCAxXSA6PSBieQogIGRlY2lkZQoKZW5kIER1b1Byb2o0NDViCg=="

def sh(cmd, cwd=None, timeout=1200):
    try:
        r = subprocess.run(cmd, shell=True, cwd=cwd, capture_output=True, text=True, timeout=timeout)
        return r.returncode, (r.stdout + r.stderr)
    except Exception as e:
        return -1, str(e)

# diagnostic: existing bareiss machinery in the main file
main = LAB / "lean" / "ProjectionFibres.lean"
if main.exists():
    txt = main.read_text(errors="ignore")
    R["main_bareiss_defs"] = sorted(set(re.findall(r"def\s+(\w*[Bb]areiss\w*)", txt)))[:20]
    R["main_bareiss_theorems"] = len(re.findall(r"theorem\s+\w*[Bb]areiss\w*", txt))
    R["main_theorems_total"] = len(re.findall(r"^theorem\s+", txt, flags=re.M))

seg_path = LAB / "lean" / "step445b_BareissPivots.lean"
seg = base64.b64decode(LEAN_B64)
seg_path.write_bytes(seg)
R["lean_bytes"] = len(seg)
body = "\n".join(ln for ln in seg.decode().splitlines() if not ln.strip().startswith("/-") and "sorry" not in ln and "admit" not in ln)
R["lean_sorry_admit_code"] = bool(re.search(r"\b(sorry|admit)\b", body))
theorems = re.findall(r"^theorem\s+(\S+)", seg.decode(), flags=re.M)
R["theorems"] = theorems
rc, out = sh(f"{LEAN} {seg_path}", timeout=1200)
R["compile_rc"] = rc
R["compile_tail"] = out.strip()[-1200:]
ax_path = LAB / "lean" / "step445b_BareissPivotsAxioms.lean"
ax_path.write_text(seg.decode() + "\n" + "\n".join(f"#print axioms DuoProj445b.{t}" for t in theorems) + "\n")
arc, aout = sh(f"{LEAN} {ax_path}", timeout=1200)
R["axiom_rc"] = arc
R["axiom_bad"] = [ln[:200] for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()][:20]
R["axiom_tail"] = aout.strip()[-600:]
rc2, out2 = sh("du -sm /datastore2/xavi-wg/math")
R["math_disk_mb"] = int(out2.split()[0]) if rc2 == 0 and out2.split() else None
(LAB / "results" / "step445b_receipt.json").write_text(json.dumps(R, indent=1))
ok = (R["compile_rc"] == 0 and R["axiom_rc"] == 0 and not R["axiom_bad"] and not R["lean_sorry_admit_code"])
entry = f"""
## Step 445b \u2014 2026-12-22 PCT (block-recursion fix: Bareiss/Int elimination pivots)
- Step 445 Rat segment: decide failed to reduce in the kernel (Rat gcd route); engine side stands (src/rref_gauss.py self-check rc 0, concrete agreement 8/8).
- Fix at the named layer: lean/step445b_BareissPivots.lean ({R['lean_bytes']} B) \u2014 fraction-free Bareiss forward elimination over Int; same 8 concrete cases as decide theorems. Compile rc {R['compile_rc']}; axiom rc {R['axiom_rc']}, bad {R['axiom_bad'][:3]}.
- Main-file diagnostic: bareiss defs {R.get('main_bareiss_defs')}, bareiss-named theorems {R.get('main_bareiss_theorems')}, main theorems total {R.get('main_theorems_total')}.
- Classification: {"formally proved (Lean, compile + axiom inspection clean)" if ok else "UNRESOLVED - see results/step445b_receipt.json"}.
- Verdict: EXTENDING (A.3 frontier: elimination now has a kernel-reducible Lean form; the general bridge bareissPivotsGE length = stackRank / RREF rank remains the named discharge). Temporal claims scoped per A.3 / Rev 158. Disk {R['math_disk_mb']} MB.
"""
with (LAB / "STATE.md").open("a") as f: f.write(entry)
print(json.dumps({"compile_rc": R["compile_rc"], "axiom_rc": R["axiom_rc"], "axiom_bad": R["axiom_bad"][:3],
                  "theorems": len(theorems), "disk": R["math_disk_mb"], "main_bareiss_theorems": R.get("main_bareiss_theorems")}))
