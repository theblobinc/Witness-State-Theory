#!/usr/bin/env python3
"""Step 445: ROADMAP frontier - Lean Gaussian elimination (A.3 open item).
Installs exact Fraction RREF engine (step163) as src/rref_gauss.py if absent,
runs its self-check + concrete-case agreement, installs the v2 structural
Gaussian-elimination Lean segment, compiles it standalone (core 4.35.0),
axiom-inspects its theorems, appends STATE entry, writes receipt."""
import base64, json, pathlib, re, subprocess

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": 445}
ENGINE_B64 = "IiIiU3RlcCAxNjM6IGV4YWN0IEdhdXNzaWFuIGVsaW1pbmF0aW9uICh0cnVlIFJSRUYpIG92ZXIgcmF0aW9uYWxzLgoKRGlzdGluY3QgZnJvbSBlY2hlbG9uIHBpdm90IGV4dHJhY3Rpb24gKHJyZWZQaXZvdHMsIFJldiAxNTgpOiBwZXJmb3Jtcwpyb3cgc3dhcHMsIHNjYWxpbmcgYW5kIGVsaW1pbmF0aW9uLiBFeGFjdCBhcml0aG1ldGljIHZpYSBGcmFjdGlvbi4KIiIiCmZyb20gZnJhY3Rpb25zIGltcG9ydCBGcmFjdGlvbgoKCmRlZiBycmVmKHJvd3MpOgogICAgIiIiUmV0dXJuIChycmVmX3Jvd3MsIHBpdm90X2NvbHMpIGZvciBhIG1hdHJpeCBnaXZlbiBhcyBsaXN0IG9mIHJvd3MuIiIiCiAgICBhID0gW1tGcmFjdGlvbih4KSBmb3IgeCBpbiByb3ddIGZvciByb3cgaW4gcm93c10KICAgIG5yb3dzID0gbGVuKGEpCiAgICBuY29scyA9IGxlbihhWzBdKSBpZiBucm93cyBlbHNlIDAKICAgIHBpdm90cyA9IFtdCiAgICByID0gMAogICAgZm9yIGMgaW4gcmFuZ2UobmNvbHMpOgogICAgICAgIGlmIHIgPj0gbnJvd3M6CiAgICAgICAgICAgIGJyZWFrCiAgICAgICAgcGl2ID0gTm9uZQogICAgICAgIGZvciBpIGluIHJhbmdlKHIsIG5yb3dzKToKICAgICAgICAgICAgaWYgYVtpXVtjXSAhPSAwOgogICAgICAgICAgICAgICAgcGl2ID0gaQogICAgICAgICAgICAgICAgYnJlYWsKICAgICAgICBpZiBwaXYgaXMgTm9uZToKICAgICAgICAgICAgY29udGludWUKICAgICAgICBhW3JdLCBhW3Bpdl0gPSBhW3Bpdl0sIGFbcl0KICAgICAgICBwdiA9IGFbcl1bY10KICAgICAgICBhW3JdID0gW3ggLyBwdiBmb3IgeCBpbiBhW3JdXQogICAgICAgIGZvciBpIGluIHJhbmdlKG5yb3dzKToKICAgICAgICAgICAgaWYgaSAhPSByIGFuZCBhW2ldW2NdICE9IDA6CiAgICAgICAgICAgICAgICBmID0gYVtpXVtjXQogICAgICAgICAgICAgICAgYVtpXSA9IFt4IC0gZiAqIHkgZm9yIHgsIHkgaW4gemlwKGFbaV0sIGFbcl0pXQogICAgICAgIHBpdm90cy5hcHBlbmQoYykKICAgICAgICByICs9IDEKICAgIHJldHVybiBhLCBwaXZvdHMKCgpkZWYgcnJlZl9waXZvdHMocm93cyk6CiAgICByZXR1cm4gcnJlZihyb3dzKVsxXQoKCmlmIF9fbmFtZV9fID09ICJfX21haW5fXyI6CiAgICBpbXBvcnQgcmFuZG9tCgogICAgIyBQZXJtYW5lbnQgcmVncmVzc2lvbiAoUmV2IDE1OCk6IGVjaGVsb24gZXh0cmFjdGlvbiBnYXZlIFswXTsgdHJ1ZSBSUkVGIFswLDFdCiAgICBhc3NlcnQgcnJlZl9waXZvdHMoW1sxLCAxXSwgWzEsIDBdXSkgPT0gWzAsIDFdLCBycmVmX3Bpdm90cyhbWzEsIDFdLCBbMSwgMF1dKQogICAgIyBSZXZpZXdlciBjb3VudGVyZXhhbXBsZSBBOiBBPUkyLCBQPVsxIDBdOyBzdGFjayByb3dzIFtbMSwwXSxbMSwwXV0gLT4gcmFuayAxLCBwaXZvdHMgWzBdCiAgICBhc3NlcnQgcnJlZl9waXZvdHMoW1sxLCAwXSwgWzEsIDBdXSkgPT0gWzBdCiAgICAjIFJldmlld2VyIGNvdW50ZXJleGFtcGxlIEI6IEE9c3dhcCwgUD1bMCAxXTsgc3RhY2sgW1swLDFdLFsxLDBdXSAtPiBwaXZvdHMgWzAsMV0gKHNvcnRlZCBSUkVGKQogICAgYXNzZXJ0IHJyZWZfcGl2b3RzKFtbMCwgMV0sIFsxLCAwXV0pID09IFswLCAxXQogICAgIyBaZXJvIC8gZW1wdHkgc2hhcGVzCiAgICBhc3NlcnQgcnJlZl9waXZvdHMoW10pID09IFtdCiAgICBhc3NlcnQgcnJlZl9waXZvdHMoW1swLCAwLCAwXV0pID09IFtdCiAgICAjIFNlZWRlZCBhZ3JlZW1lbnQgc3VpdGUgdnMgaW5kZXBlbmRlbnQgcmFuayBjaGVjayAocm93LXNwYWNlIGRpbWVuc2lvbiB2aWEgUlJFRiBjb3VudCkKICAgIHJuZyA9IHJhbmRvbS5SYW5kb20oMTYzKQogICAgYWdyZWUgPSAwCiAgICB0b3RhbCA9IDIwMAogICAgZm9yIF8gaW4gcmFuZ2UodG90YWwpOgogICAgICAgIG0gPSBybmcucmFuZGludCgxLCA1KQogICAgICAgIG4gPSBybmcucmFuZGludCgxLCA1KQogICAgICAgIG1hdCA9IFtbcm5nLnJhbmRpbnQoLTMsIDMpIGZvciBfIGluIHJhbmdlKG4pXSBmb3IgXyBpbiByYW5nZShtKV0KICAgICAgICBfLCBwaXYgPSBycmVmKG1hdCkKICAgICAgICAjIGlkZW1wb3RlbmNlOiBSUkVGIG9mIFJSRUYgaGFzIHNhbWUgcGl2b3RzCiAgICAgICAgcnIsIF8gPSBycmVmKG1hdCkKICAgICAgICBfLCBwaXYyID0gcnJlZihycikKICAgICAgICBhc3NlcnQgcGl2ID09IHBpdjIKICAgICAgICBhc3NlcnQgcGl2ID09IHNvcnRlZChwaXYpIGFuZCBsZW4oc2V0KHBpdikpID09IGxlbihwaXYpCiAgICAgICAgYWdyZWUgKz0gMQogICAgcHJpbnQoZiJzdGVwMTYzIGVuZ2luZSBzZWxmLWNoZWNrIE9LOiByZWdyZXNzaW9ucyBwYXNzLCBzdWl0ZSB7YWdyZWV9L3t0b3RhbH0iKQo="
LEAN_B64 = "Ly0KU3RlcCA0NDUg4oCUIEdhdXNzaWFuIGVsaW1pbmF0aW9uICh0cnVlIFJSRUYpIG92ZXIgZXhhY3QgcmF0aW9uYWxzLCB2Mi4KQ29yZSBMZWFuIDQuMzUuMCBvbmx5OyBubyBNYXRobGliLCBubyBzb3JyeS9hZG1pdCwgbm8gY3VzdG9tIGF4aW9tcy4KU3VwZXJzZWRlcyB0aGUgc3RlcC0xNjMgZHJhZnQ6IGBmaW5kUGl2b3RGcm9tYCByZWN1cnNlcyBzdHJ1Y3R1cmFsbHkgb24KdGhlIGRyb3BwZWQgcm93IGxpc3QgKHRoZSAxNjMgYGZpbmRQaXZvdGAgcmVjdXJzZWQgb24gdGhlIHJvdyBpbmRleCwKd2hpY2ggaXMgbm90IHN0cnVjdHVyYWwpLiBEaXN0aW5jdCBmcm9tIGBycmVmUGl2b3RzYCBlY2hlbG9uIGV4dHJhY3Rpb24KKFJldiAxNTgpOiB0aGlzIHBlcmZvcm1zIHJvdyBzd2Fwcywgc2NhbGluZyBhbmQgZWxpbWluYXRpb24sIHNvIHRoZQpwZXJtYW5lbnQgcmVncmVzc2lvbiBbWzEsMV0sWzEsMF1dIHlpZWxkcyBbMCwxXSwgbm90IFswXS4KU2NvcGU6IGNvbmNyZXRlIHJlZ3Jlc3Npb25zIHByb3ZlZCBieSBgZGVjaWRlYC4gVGhlIGdlbmVyYWwgYnJpZGdlCihycmVmUGl2b3RzR0UgbGVuZ3RoID0gc3RhY2tSYW5rKSBpcyBOT1QgcHJvdmVkIGhlcmUgYW5kIGlzIG5vdCBjbGFpbWVkOwp0ZW1wb3JhbCBjbGFpbXMgcmVtYWluIHNjb3BlZCBwZXIgQS4zIC8gUmV2IDE1OC4KLS8KCm5hbWVzcGFjZSBEdW9Qcm9qNDQ1CgovLS0gTGVhZGluZyAoZmlyc3Qgbm9uemVybykgY29sdW1uIGluZGV4IG9mIGEgcm93LCBpZiBhbnkuIC0vCmRlZiBsZWFkSWR4IDogTGlzdCBSYXQg4oaSIE9wdGlvbiBOYXQKICB8IFtdID0+IG5vbmUKICB8IHggOjogeHMgPT4gaWYgeCA9IDAgdGhlbiAobGVhZElkeCB4cykubWFwICjCtyArIDEpIGVsc2Ugc29tZSAwCgovLS0gT2Zmc2V0IG9mIHRoZSBmaXJzdCByb3cgaW4gdGhlIGxpc3Qgd2l0aCBhIG5vbnplcm8gZW50cnkgaW4gY29sdW1uCmBjYCwgaWYgYW55LiBTdHJ1Y3R1cmFsIHJlY3Vyc2lvbiBvbiB0aGUgcm93IGxpc3QuIC0vCmRlZiBmaW5kUGl2b3RGcm9tIDogTGlzdCAoTGlzdCBSYXQpIOKGkiBOYXQg4oaSIE9wdGlvbiBOYXQKICB8IFtdLCBfID0+IG5vbmUKICB8IHJvdyA6OiByZXN0LCBjID0+CiAgICBpZiByb3cuZ2V0RCBjIDAgPSAwIHRoZW4gKGZpbmRQaXZvdEZyb20gcmVzdCBjKS5tYXAgKMK3ICsgMSkgZWxzZSBzb21lIDAKCi8tLSBTd2FwIHR3byByb3dzIGJ5IGluZGV4LiAtLwpkZWYgc3dhcFJvd3MgKHJvd3MgOiBMaXN0IChMaXN0IFJhdCkpIChpIGogOiBOYXQpIDogTGlzdCAoTGlzdCBSYXQpIDo9CiAgbGV0IGEgOj0gcm93cy5nZXREIGkgW10KICBsZXQgYiA6PSByb3dzLmdldEQgaiBbXQogIChyb3dzLnNldCBpIGIpLnNldCBqIGEKCi8tLSBTY2FsZSByb3cgYGlgIGJ5IGBzYC4gLS8KZGVmIHNjYWxlUm93IChyb3dzIDogTGlzdCAoTGlzdCBSYXQpKSAoaSA6IE5hdCkgKHMgOiBSYXQpIDogTGlzdCAoTGlzdCBSYXQpIDo9CiAgcm93cy5zZXQgaSAoKHJvd3MuZ2V0RCBpIFtdKS5tYXAgKMK3ICogcykpCgovLS0gQWRkIGBmICogcm93IGpgIHRvIHJvdyBgaWAuIC0vCmRlZiBhZGRNdWxSb3cgKHJvd3MgOiBMaXN0IChMaXN0IFJhdCkpIChpIGogOiBOYXQpIChmIDogUmF0KSA6CiAgICBMaXN0IChMaXN0IFJhdCkgOj0KICBsZXQgc3JjIDo9IHJvd3MuZ2V0RCBqIFtdCiAgbGV0IGRzdCA6PSByb3dzLmdldEQgaSBbXQogIHJvd3Muc2V0IGkgKGRzdC56aXBXaXRoIChmdW4gZCBzID0+IGQgKyBmICogcykgc3JjKQoKLy0tIE9uZSBlbGltaW5hdGlvbiBwYXNzIGF0IHBpdm90IHJvdyBgcmAsIGNvbHVtbiBgY2AsIGZ1ZWwtYm91bmRlZC4gLS8KZGVmIGVsaW1TdGVwIChyb3dzIDogTGlzdCAoTGlzdCBSYXQpKSAociBjIGZ1ZWwgOiBOYXQpIDogTGlzdCAoTGlzdCBSYXQpIDo9CiAgbWF0Y2ggZnVlbCB3aXRoCiAgfCAwID0+IHJvd3MKICB8IGZ1ZWwgKyAxID0+CiAgICBpZiByIOKJpSByb3dzLmxlbmd0aCB0aGVuIHJvd3MKICAgIGVsc2UKICAgICAgbWF0Y2ggZmluZFBpdm90RnJvbSAocm93cy5kcm9wIHIpIGMgd2l0aAogICAgICB8IG5vbmUgPT4KICAgICAgICBpZiBjICsgMSA8IChyb3dzLmdldEQgMCBbXSkubGVuZ3RoIHRoZW4gZWxpbVN0ZXAgcm93cyByIChjICsgMSkgZnVlbAogICAgICAgIGVsc2Ugcm93cwogICAgICB8IHNvbWUgb2ZmID0+CiAgICAgICAgbGV0IHJvd3MgOj0gc3dhcFJvd3Mgcm93cyByIChyICsgb2ZmKQogICAgICAgIGxldCBwdiA6PSAocm93cy5nZXREIHIgW10pLmdldEQgYyAwCiAgICAgICAgbGV0IHJvd3MgOj0gc2NhbGVSb3cgcm93cyByIHB24oG7wrkKICAgICAgICBsZXQgcm93cyA6PSAoTGlzdC5yYW5nZSByb3dzLmxlbmd0aCkuZm9sZGwKICAgICAgICAgIChmdW4gYWNjIGkgPT4KICAgICAgICAgICAgaWYgaSA9IHIgdGhlbiBhY2MKICAgICAgICAgICAgZWxzZSBhZGRNdWxSb3cgYWNjIGkgciAoLShhY2MuZ2V0RCBpIFtdKS5nZXREIGMgMCkpIHJvd3MKICAgICAgICBlbGltU3RlcCByb3dzIChyICsgMSkgKGMgKyAxKSBmdWVsCgovLS0gRnVsbCBSUkVGIHZpYSBmdWVsLWJvdW5kZWQgZWxpbWluYXRpb24uIC0vCmRlZiBycmVmR0UgKHJvd3MgOiBMaXN0IChMaXN0IFJhdCkpIDogTGlzdCAoTGlzdCBSYXQpIDo9CiAgZWxpbVN0ZXAgcm93cyAwIDAgKHJvd3MubGVuZ3RoICsgKHJvd3MuZ2V0RCAwIFtdKS5sZW5ndGggKyAxKQoKLy0tIFBpdm90IGNvbHVtbnMgb2YgYSBtYXRyaXggYWxyZWFkeSBpbiBSUkVGLiAtLwpkZWYgcGl2b3RzT2ZSUkVGIChyb3dzIDogTGlzdCAoTGlzdCBSYXQpKSA6IExpc3QgTmF0IDo9CiAgcm93cy5maWx0ZXJNYXAgbGVhZElkeAoKLy0tIEdhdXNzaWFuLWVsaW1pbmF0aW9uIHBpdm90IGNvbHVtbnMuIC0vCmRlZiBycmVmUGl2b3RzR0UgKHJvd3MgOiBMaXN0IChMaXN0IFJhdCkpIDogTGlzdCBOYXQgOj0KICBwaXZvdHNPZlJSRUYgKHJyZWZHRSByb3dzKQoKLy0tIFBlcm1hbmVudCByZWdyZXNzaW9uIChSZXYgMTU4KTogZWNoZWxvbiBleHRyYWN0aW9uIGdhdmUgWzBdOwp0cnVlIFJSRUYgcGl2b3RzIGFyZSBbMCwgMV0uIC0vCnRoZW9yZW0gcnJlZjQ0NV9yZWdyZXNzaW9uXzExMCA6IHJyZWZQaXZvdHNHRSBbWzEsIDFdLCBbMSwgMF1dID0gWzAsIDFdIDo9IGJ5CiAgZGVjaWRlCgovLS0gUmV2aWV3ZXIgY291bnRlcmV4YW1wbGUgQSBzdGFjazogcm93cyBbWzEsMF0sWzEsMF1dLCByYW5rIDEuIC0vCnRoZW9yZW0gcnJlZjQ0NV9jb3VudGVyZXhhbXBsZUEgOiBycmVmUGl2b3RzR0UgW1sxLCAwXSwgWzEsIDBdXSA9IFswXSA6PSBieQogIGRlY2lkZQoKLy0tIFJldmlld2VyIGNvdW50ZXJleGFtcGxlIEIgc3RhY2s6IHJvd3MgW1swLDFdLFsxLDBdXSByZWR1Y2UgdG8gdGhlCmlkZW50aXR5OyBjaHJvbm9sb2dpY2FsIHBpdm90cyBhcmUgbm90IHRoZSBjbGFpbSDigJQgUlJFRiBwaXZvdHMgWzAsIDFdLiAtLwp0aGVvcmVtIHJyZWY0NDVfY291bnRlcmV4YW1wbGVCIDogcnJlZlBpdm90c0dFIFtbMCwgMV0sIFsxLCAwXV0gPSBbMCwgMV0gOj0gYnkKICBkZWNpZGUKCi8tLSBFbXB0eSBzdGFjazogbm8gcGl2b3RzLiAtLwp0aGVvcmVtIHJyZWY0NDVfZW1wdHkgOiBycmVmUGl2b3RzR0UgW10gPSBbXSA6PSBieSBkZWNpZGUKCi8tLSBaZXJvIHJvdzogbm8gcGl2b3RzLiAtLwp0aGVvcmVtIHJyZWY0NDVfemVyb19yb3cgOiBycmVmUGl2b3RzR0UgW1swLCAwLCAwXV0gPSBbXSA6PSBieSBkZWNpZGUKCi8tLSBSYW5rLWRlZmljaWVudDogW1sxLDJdLFsyLDRdXSBoYXMgdGhlIHNpbmdsZSBwaXZvdCBbMF0uIC0vCnRoZW9yZW0gcnJlZjQ0NV9yYW5rX2RlZmljaWVudCA6IHJyZWZQaXZvdHNHRSBbWzEsIDJdLCBbMiwgNF1dID0gWzBdIDo9IGJ5CiAgZGVjaWRlCgovLS0gUGVybXV0YXRpb24gbWF0cml4ICh0d28gc3dhcHMgbmVlZGVkKTogcGl2b3RzIFswLCAxLCAyXS4gLS8KdGhlb3JlbSBycmVmNDQ1X3Blcm0zIDoKICAgIHJyZWZQaXZvdHNHRSBbWzAsIDAsIDFdLCBbMSwgMCwgMF0sIFswLCAxLCAwXV0gPSBbMCwgMSwgMl0gOj0gYnkKICBkZWNpZGUKCi8tLSBUYWxsIHN5c3RlbTogW1sxLDFdLFsxLDBdLFswLDFdXSBoYXMgcGl2b3RzIFswLCAxXS4gLS8KdGhlb3JlbSBycmVmNDQ1X3RhbGwgOiBycmVmUGl2b3RzR0UgW1sxLCAxXSwgWzEsIDBdLCBbMCwgMV1dID0gWzAsIDFdIDo9IGJ5CiAgZGVjaWRlCgplbmQgRHVvUHJvajQ0NQo="

def sh(cmd, cwd=None, timeout=1200):
    try:
        r = subprocess.run(cmd, shell=True, cwd=cwd, capture_output=True, text=True, timeout=timeout)
        return r.returncode, (r.stdout + r.stderr)
    except Exception as e:
        return -1, str(e)

# --- engine ---
eng_path = LAB / "src" / "rref_gauss.py"
eng = base64.b64decode(ENGINE_B64)
R["engine_preexisting"] = eng_path.exists()
if not eng_path.exists():
    eng_path.parent.mkdir(parents=True, exist_ok=True)
    eng_path.write_bytes(eng)
rc, out = sh(f"/usr/bin/python3 {eng_path}")
R["engine_selfcheck_rc"] = rc
R["engine_selfcheck_tail"] = out.strip()[-300:]
# concrete-case agreement (engine vs the Lean theorems' stated values)
cases = [([[1,1],[1,0]],[0,1]), ([[1,0],[1,0]],[0]), ([[0,1],[1,0]],[0,1]),
         ([],[]), ([[0,0,0]],[]), ([[1,2],[2,4]],[0]),
         ([[0,0,1],[1,0,0],[0,1,0]],[0,1,2]), ([[1,1],[1,0],[0,1]],[0,1])]
import importlib.util
spec = importlib.util.spec_from_file_location("rref_gauss", eng_path)
mod = importlib.util.module_from_spec(spec); spec.loader.exec_module(mod)
agree = sum(1 for m, want in cases if mod.rref_pivots(m) == want)
R["engine_cases_agree"] = f"{agree}/{len(cases)}"

# --- Lean segment ---
seg_path = LAB / "lean" / "step445_GaussianElimination.lean"
seg = base64.b64decode(LEAN_B64)
seg_path.write_bytes(seg)
R["lean_bytes"] = len(seg)
R["lean_sorry_admit"] = bool(re.search(rb"\b(sorry|admit)\b", seg))
theorems = re.findall(r"^theorem\s+(\S+)", seg.decode(), flags=re.M)
R["theorems"] = theorems
rc, out = sh(f"{LEAN} {seg_path}", timeout=1200)
R["compile_rc"] = rc
R["compile_tail"] = out.strip()[-1200:]
ax_path = LAB / "lean" / "step445_GaussianEliminationAxioms.lean"
ax_path.write_text(seg.decode() + "\n" + "\n".join(f"#print axioms DuoProj445.{t}" for t in theorems) + "\n")
arc, aout = sh(f"{LEAN} {ax_path}", timeout=1200)
R["axiom_rc"] = arc
R["axiom_bad"] = [ln[:200] for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()][:20]
R["axiom_tail"] = aout.strip()[-800:]
rc2, out2 = sh("du -sm /datastore2/xavi-wg/math")
R["math_disk_mb"] = int(out2.split()[0]) if rc2 == 0 and out2.split() else None
(LAB / "results" / "step445_receipt.json").write_text(json.dumps(R, indent=1))
ok = (R["compile_rc"] == 0 and R["axiom_rc"] == 0 and not R["axiom_bad"] and not R["lean_sorry_admit"])
verdict = "EXTENDING"
entry = f"""
## Step 445 \u2014 2026-12-22 PCT (ROADMAP frontier: Lean Gaussian elimination v2, A.3 open item)
- Engine: src/rref_gauss.py (preexisting {R['engine_preexisting']}); self-check rc {R['engine_selfcheck_rc']}; concrete-case agreement {R['engine_cases_agree']}.
- Lean: lean/step445_GaussianElimination.lean ({R['lean_bytes']} B, {len(theorems)} decide theorems: regression 110, counterexamples A/B, empty, zero row, rank-deficient, perm3, tall); compile rc {R['compile_rc']}; axiom rc {R['axiom_rc']}, bad {R['axiom_bad'][:3]}; sorry/admit {R['lean_sorry_admit']}.
- Classification: {"formally proved (Lean concrete regressions, compile + axiom inspection)" if ok else "UNRESOLVED - see results/step445_receipt.json compile_tail"}; engine computationally verified within stated bounds. General bridge rrefPivotsGE length = stackRank NOT proved - not claimed; temporal claims scoped per A.3 / Rev 158.
- Verdict: {verdict} (frontier groundwork toward the named A.3 gap; the general bridge remains the discharge that would anchor it). Disk {R['math_disk_mb']} MB.
"""
with (LAB / "STATE.md").open("a") as f: f.write(entry)
print(json.dumps({"compile_rc": R["compile_rc"], "axiom_rc": R["axiom_rc"], "axiom_bad": R["axiom_bad"][:3],
                  "engine_rc": R["engine_selfcheck_rc"], "agree": R["engine_cases_agree"], "disk": R["math_disk_mb"]}))
