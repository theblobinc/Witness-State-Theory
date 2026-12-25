#!/usr/bin/env python3
"""Regression test for gate_driver40.py's TeX summary parser.

Runs on prod4. Parses Rev 39's REAL tex_build_summary.txt (the file
whose empty PAGES= fields made the Rev 39 driver report texbuild_failed
on a clean build) with tex_dir pointing at the real rev39tex/ PDFs, and
checks RC/ERRS/SHA/BYTES plus pdfinfo-derived page counts (21/10/60, as
measured at Rev 39 assembly). Then two synthetic cases: CH9_RC=1 must
be flagged failed, and a missing-PDF directory must flag every chapter.
Prints one compact line; full detail goes to the report file.
"""
import importlib.util
import os
import sys

DRIVER = "/datastore2/xavi-wg/math/wst-rev40/gate_driver40.py"
SUMMARY = "/datastore2/xavi-wg/math/wst-rev13/rev39tex/tex_build_summary.txt"
TEXDIR = "/datastore2/xavi-wg/math/wst-rev13/rev39tex"
REPORT = "/datastore2/xavi-wg/math/wst-rev40/parser_regression_report.txt"
EXP = {"8": ("52a208053358ca38", 162438, 21),
       "9": ("a923c54d04a3e0e2", 86035, 10),
       "11": ("4ffa155c6ae5411e", 362974, 60)}

spec = importlib.util.spec_from_file_location("gd40", DRIVER)
gd = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gd)

lines = []
with open(SUMMARY, errors="replace") as f:
    text = f.read()
ch = gd.parse_tex_summary(text, TEXDIR)
ok = True
for n, (sha, by, pg) in EXP.items():
    c = ch.get(n)
    good = bool(c) and c["rc"] == 0 and c["errs"] == 0 \
        and c["sha16"] == sha and c["bytes"] == by \
        and c["pages"] == pg and c["pages_source"] == "pdfinfo" \
        and c["pdf_exists"] and not gd.chapter_failed(c)
    ok = ok and good
    lines.append(f"CH{n}: {c} -> {'OK' if good else 'MISMATCH'}")

bad = gd.parse_tex_summary(text.replace("CH9_RC=0", "CH9_RC=1"), TEXDIR)
syn1 = gd.chapter_failed(bad["9"]) and not gd.chapter_failed(bad["8"]) \
    and not gd.chapter_failed(bad["11"])
lines.append(f"SYNTH_RC1: ch9_failed={gd.chapter_failed(bad['9'])} "
             f"ch8_failed={gd.chapter_failed(bad['8'])} -> "
             f"{'OK' if syn1 else 'MISMATCH'}")

gone = gd.parse_tex_summary(text, "/nonexistent-dir-xyz")
syn2 = len(gone) == 3 and all(gd.chapter_failed(c) for c in gone.values())
lines.append(f"SYNTH_NOPDF: parsed={len(gone)} all_failed={syn2} -> "
             f"{'OK' if syn2 else 'MISMATCH'}")

# Front-matter parser against the Rev 39 manual-leg output shape.
fm = gd.parse_fm_output(
    "FM_RC=0; FM_RC2=0 ERRS=0 SHA=41dd127dd92d7aee BYTES=28210\n"
    "FM_NCHUNKS=30", TEXDIR)
lines.append(f"FM_PARSE (pdf absent in texdir, fields only): {fm}")

verdict = "PASS" if (ok and syn1 and syn2) else "FAIL"
os.makedirs(os.path.dirname(REPORT), exist_ok=True)
with open(REPORT, "w") as f:
    f.write("\n".join(lines) + f"\nREGRESSION: {verdict}\n")
print(f"REAL: ch={sorted(ch)} pages="
      f"{[ch[n]['pages'] for n in ('8', '9', '11')]} "
      f"sha_ok={ok} SYN1={syn1} SYN2={syn2} REGRESSION={verdict}")
sys.exit(0 if verdict == "PASS" else 1)
