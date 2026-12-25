#!/usr/bin/env python3
"""WST Rev 40 release-gate driver (server-side, prod4).

Derived from gate_driver39.py with the TeX log-parser defect fixed
(2026-12-12, Hugh: "fix that and continue"). Root cause of the Rev 39
failure: build_inside.sh emits the chapter summary line as
  CHn_RC=<r2> P1=<r1> PAGES=<pages> ERRS=<errs> SHA=<sha16> BYTES=<n>
but pdfinfo inside the texlive container produces no "Pages:" line, so
<pages> is EMPTY ("PAGES= ERRS=0 ..."). The Rev 39 parser's single rigid
regex required PAGES=(\d+), matched nothing, produced chapters={} and
reported texbuild_failed despite a clean build (rc=0, TEX_DONE). The
parser below extracts KEY=VALUE fields tolerantly per chapter line,
treats a chapter as failed only on RC!=0, ERRS>0, or a missing PDF, and
derives the page count from the PDF (pdfinfo) when PAGES is absent.

What it does:
  1. Polls the Rev 40 suites evidence in
     /datastore2/xavi-wg/math/wst-rev13/rev40pkg/verification/
     using EXACTLY the campaign summary job's definitions:
       NEW_N       = number of verification/*.py.exit files
       NEW_NONZERO = number of .exit files with no line exactly "0"
                     (mirrors: grep -L '^0$' verification/*.py.exit | wc -l)
       TOTAL       = number of verification/*.py files
     The driver is READ-ONLY toward the suites while they run.
  2. While NEW_N < TOTAL it only waits (phase=waiting).
  3. When NEW_N == TOTAL:
       - NEW_NONZERO > 0  -> phase=error, NO TeX, exit.
       - NEW_NONZERO == 0 -> require the count stable across 2 polls and
         no verify_* processes left (mirrors the diag job's PROCS check),
         then check TeX staging:
           staged = >=1 file wst-rev13/r40tex*.bin AND wst-rev13/fm40.bin
         If not staged, keep waiting (phase=waiting,
         detail=suites_complete_awaiting_tex_staging) up to
         STAGE_WAIT_MAX_S, then phase=error (tex_staging_timeout).
  4. When staged, run the TeX leg ONCE, verbatim per the established
     pattern:
       - chapters: assemble tex40.tar.gz from r40tex*.bin, extract to
         rev40tex/, bash rev40tex/run_tex.sh; run_tex.sh ships inside
         the tarball and does the texlive podman build via
         build_inside.sh. Results parsed from
         rev40tex/tex_build_summary.txt.
       - front matter: rev40fm/, frontmatter40.tex from fm40.bin, two
         xelatex passes in texlive container, base64 chunks for
         retrieval.
       Any chapter RC!=0, TeX error count > 0, or missing chapter PDF
       -> phase=error, exit.
  5. On success phase=done. NOTE: the combined PDF is NOT built here --
     in the established pipeline it is assembled locally by
     assemble_releaseNN.py from the chapter PDFs fetched back from
     prod4. The hourly campaign run still does: PDF retrieval,
     front-matter retrieval, combined-PDF assembly, CHANGELOG, release
     assembly.

Status file (rewritten atomically after every poll):
  /datastore2/xavi-wg/math/wst-rev40/gate_driver40_status.json

Launch (after the Rev 40 suites are running and TeX inputs are staged),
from an MCP bounded job or shell on prod4:
  nohup python3 /datastore2/xavi-wg/math/wst-rev40/gate_driver40.py \
    >> /datastore2/xavi-wg/math/wst-rev40/gate_driver40.log 2>&1 &
"""
import glob
import json
import os
import re
import subprocess
import sys
import time
from datetime import datetime, timezone

MATH = "/datastore2/xavi-wg/math"
REV13 = os.path.join(MATH, "wst-rev13")
PKG = os.path.join(REV13, "rev40pkg")
VER = os.path.join(PKG, "verification")
DRIVER_DIR = os.path.join(MATH, "wst-rev40")
STATUS = os.path.join(DRIVER_DIR, "gate_driver40_status.json")
PIDFILE = os.path.join(DRIVER_DIR, "gate_driver40.pid")
TEX_ATTEMPTED = os.path.join(DRIVER_DIR, ".tex_attempted")
POLL_S = 180
STAGE_WAIT_MAX_S = 6 * 3600
MAX_RUNTIME_S = 48 * 3600
CONF_OVERRIDE = os.path.join(REV13, "containers-nokeyring.conf")
CHAPTERS = ("8", "9", "11")

state = {
    "phase": "waiting",
    "detail": "driver_starting",
    "new_n": None,
    "total": None,
    "new_nonzero": None,
    "procs": None,
    "env": None,
    "staging": {"r40tex_parts": 0, "fm40_bin": False},
    "tex": None,
    "error": None,
    "driver_pid": os.getpid(),
    "started_at": None,
    "updated_at": None,
}


def now_iso():
    return datetime.now(timezone.utc).isoformat()


def write_status():
    state["updated_at"] = now_iso()
    tmp = STATUS + ".tmp"
    with open(tmp, "w") as f:
        json.dump(state, f, indent=1, sort_keys=True)
    os.replace(tmp, STATUS)


def log(msg):
    print(f"[{now_iso()}] {msg}", flush=True)


def fail(reason, detail=None):
    state["phase"] = "error"
    state["error"] = reason
    if detail:
        state["detail"] = detail
    write_status()
    log(f"ERROR {reason} {detail or ''}")
    sys.exit(1)


def suites_counts():
    exits = glob.glob(os.path.join(VER, "*.py.exit"))
    total = len(glob.glob(os.path.join(VER, "*.py")))
    nonzero = 0
    for p in exits:
        try:
            with open(p, "r", errors="replace") as f:
                lines = f.read().splitlines()
        except OSError:
            nonzero += 1
            continue
        if "0" not in lines:
            nonzero += 1
    return len(exits), total, nonzero


def verify_procs():
    try:
        out = subprocess.run(["ps", "aux"], capture_output=True, text=True,
                             timeout=30).stdout
    except Exception:
        return None
    n = 0
    for line in out.splitlines():
        if "verify_" in line and "grep" not in line:
            n += 1
    return n


def staging():
    parts = len(glob.glob(os.path.join(REV13, "r40tex*.bin")))
    fm = os.path.isfile(os.path.join(REV13, "fm40.bin"))
    state["staging"] = {"r40tex_parts": parts, "fm40_bin": fm}
    return parts >= 1 and fm


def run_shell(cmd, timeout):
    log("RUN: " + cmd[:160])
    p = subprocess.run(["bash", "-c", cmd], capture_output=True, text=True,
                       timeout=timeout)
    return p.returncode, (p.stdout or "") + (p.stderr or "")


def pdf_pages(path):
    """Page count of a PDF via pdfinfo; None if unavailable/unparseable."""
    try:
        out = subprocess.run(["pdfinfo", path], capture_output=True,
                             text=True, timeout=60).stdout
    except Exception:
        return None
    m = re.search(r"^Pages:\s+(\d+)", out, re.M)
    return int(m.group(1)) if m else None


def _as_int(value):
    try:
        return int(value)
    except (TypeError, ValueError):
        return None


def parse_tex_summary(text, tex_dir):
    """Parse build_inside.sh's tex_build_summary.txt tolerantly.

    The emitted chapter line is
      CHn_RC=<r2> P1=<r1> PAGES=<pages> ERRS=<errs> SHA=<sha> BYTES=<n>
    but any field may be empty (PAGES is empty whenever pdfinfo inside
    the build container reports nothing) and unrelated noise lines may
    surround the chapter lines. Fields are extracted per chapter line as
    KEY=VALUE tokens, in whatever order they appear. A chapter counts as
    failed only when rc != 0, errs > 0, or its PDF is missing from
    tex_dir; a missing/unparseable PAGES falls back to the PDF's own
    page count (pdfinfo), else pages=None -- never a failure by itself.
    Returns {chapter_number_str: record}.
    """
    chapters = {}
    for line in text.splitlines():
        m = re.match(r"\s*CH(\d+)_RC\s*=\s*(\d+)", line)
        if not m:
            continue
        n = m.group(1)
        fields = {}
        for km in re.finditer(r"([A-Za-z][A-Za-z0-9_]*)=([^\s]*)", line):
            fields[km.group(1)] = km.group(2)
        pdf_path = os.path.join(
            tex_dir, f"Witness_State_Theory_Chapter_{n}.pdf")
        pdf_exists = os.path.isfile(pdf_path)
        pages = _as_int(fields.get("PAGES"))
        pages_source = "summary" if pages is not None else None
        if pages is None and pdf_exists:
            pages = pdf_pages(pdf_path)
            if pages is not None:
                pages_source = "pdfinfo"
        chapters[n] = {
            "rc": int(m.group(2)),
            "pass1_rc": _as_int(fields.get("P1")),
            "pages": pages,
            "pages_source": pages_source,
            "errs": _as_int(fields.get("ERRS")),
            "sha16": fields.get("SHA") or None,
            "bytes": _as_int(fields.get("BYTES")),
            "pdf_exists": pdf_exists,
        }
    return chapters


def chapter_failed(rec):
    return (rec["rc"] != 0
            or (rec["errs"] is not None and rec["errs"] > 0)
            or not rec["pdf_exists"])


def parse_fm_output(out, fm_dir):
    """Extract the front-matter build fields tolerantly from the shell
    output (individual KEY=VALUE searches over the whole text, so field
    order/spacing cannot break the parse the way a single rigid regex
    can)."""
    def grab(pat):
        m = re.search(pat, out)
        return m.group(1) if m else None
    pdf_path = os.path.join(fm_dir, "frontmatter40.pdf")
    return {
        "fm_rc": _as_int(grab(r"FM_RC=(\d+)")),
        "fm_rc2": _as_int(grab(r"FM_RC2=(\d+)")),
        "errs": _as_int(grab(r"ERRS=(\d+)")),
        "sha16": grab(r"SHA=([0-9a-f]+)"),
        "bytes": _as_int(grab(r"BYTES=(\d+)")),
        "nchunks": _as_int(grab(r"FM_NCHUNKS=(\d+)")),
        "pdf_exists": os.path.isfile(pdf_path),
    }


def run_tex():
    if os.path.exists(TEX_ATTEMPTED):
        fail("tex_attempted_previously",
             "marker .tex_attempted exists; refusing a second TeX run")
    open(TEX_ATTEMPTED, "w").write(now_iso() + "\n")
    state["phase"] = "tex"
    state["detail"] = "texbuild_chapters"
    write_status()

    tex_cmd = (
        f"cd {REV13} && cat r40tex*.bin > tex40.tar.gz && "
        "echo SHA=$(sha256sum tex40.tar.gz | cut -c1-16) && "
        "rm -rf rev40tex && mkdir rev40tex && "
        "tar xzf tex40.tar.gz -C rev40tex && bash rev40tex/run_tex.sh"
    )
    rc, out = run_shell(tex_cmd, timeout=3600)
    tex = {"texbuild_rc": rc, "texbuild_out_tail": out[-1500:]}
    tex_dir = os.path.join(REV13, "rev40tex")
    summary_path = os.path.join(tex_dir, "tex_build_summary.txt")
    chapters = {}
    if os.path.isfile(summary_path):
        with open(summary_path, errors="replace") as f:
            chapters = parse_tex_summary(f.read(), tex_dir)
    tex["chapters"] = chapters
    state["tex"] = tex
    write_status()
    bad = [n for n, c in chapters.items() if chapter_failed(c)]
    missing = [n for n in CHAPTERS if n not in chapters]
    if rc != 0 or missing or bad:
        fail("texbuild_failed",
             f"texbuild rc={rc} chapters={sorted(chapters)} "
             f"missing={missing} bad={bad}")

    state["detail"] = "texbuild_front_matter"
    write_status()
    fm_inner = (
        "cd /work && xelatex -interaction=nonstopmode -halt-on-error "
        "frontmatter40.tex > p1.log 2>&1; echo FM_RC=$?; "
        "xelatex -interaction=nonstopmode -halt-on-error "
        "frontmatter40.tex > p2.log 2>&1; "
        "echo FM_RC2=$? ERRS=$(grep -c \"^!\" p2.log) "
        "SHA=$(sha256sum frontmatter40.pdf | cut -c1-16) "
        "BYTES=$(stat -c%s frontmatter40.pdf)"
    )
    fm_cmd = (
        f"cd {REV13} && rm -rf rev40fm && mkdir rev40fm && "
        "cp fm40.bin rev40fm/frontmatter40.tex && cd rev40fm && "
        f"CONTAINERS_CONF_OVERRIDE={CONF_OVERRIDE} podman run --rm "
        f"-v {REV13}/rev40fm:/work:Z texlive/texlive:latest "
        f"bash -c '{fm_inner}' && "
        "base64 -w 1260 frontmatter40.pdf > fm.b64 && "
        "split -b 1260 -d -a 3 fm.b64 fm_ && "
        "echo FM_NCHUNKS=$(ls fm_* | grep -v b64 | wc -l)"
    )
    rc2, out2 = run_shell(fm_cmd, timeout=1800)
    fm_dir = os.path.join(REV13, "rev40fm")
    fmres = {"rc": rc2, "out_tail": out2[-1000:]}
    fmres.update(parse_fm_output(out2, fm_dir))
    tex["front_matter"] = fmres
    tex["combined_pdf"] = None
    tex["combined_pdf_note"] = (
        "Combined PDF is assembled locally by assemble_release40.py from "
        "chapter PDFs fetched from prod4 (established pattern); not a "
        "server-side step.")
    state["tex"] = tex
    write_status()
    fm_bad = (rc2 != 0
              or (fmres["fm_rc"] is not None and fmres["fm_rc"] != 0)
              or (fmres["fm_rc2"] is not None and fmres["fm_rc2"] != 0)
              or (fmres["errs"] is not None and fmres["errs"] > 0)
              or not fmres["pdf_exists"])
    if fm_bad:
        fail("frontmatter_failed", f"fm result: {fmres}")

    state["phase"] = "done"
    state["detail"] = "suites_clean_and_tex_built"
    state["error"] = None
    write_status()
    log("DONE: suites clean, TeX leg built (chapters 8/9/11 + front matter)")
    sys.exit(0)


def main():
    os.makedirs(DRIVER_DIR, exist_ok=True)
    if os.path.isfile(PIDFILE):
        try:
            old = int(open(PIDFILE).read().strip())
            os.kill(old, 0)
            log(f"another driver instance alive (pid {old}); exiting")
            return
        except Exception:
            pass
    with open(PIDFILE, "w") as f:
        f.write(str(os.getpid()))
    state["started_at"] = now_iso()
    try:
        with open(os.path.join(PKG, "ENV.txt")) as f:
            state["env"] = f.read().strip()
    except OSError:
        pass
    write_status()
    t0 = time.time()
    stable = 0
    stage_wait_since = None
    while True:
        if time.time() - t0 > MAX_RUNTIME_S:
            fail("max_runtime_exceeded", f">{MAX_RUNTIME_S}s")
        new_n, total, nonzero = suites_counts()
        procs = verify_procs()
        state["new_n"], state["total"] = new_n, total
        state["new_nonzero"], state["procs"] = nonzero, procs
        if new_n < total:
            state["detail"] = "suites_running"
            stable = 0
            stage_wait_since = None
            write_status()
            log(f"waiting: NEW_N={new_n}/{total} NONZERO={nonzero} "
                f"PROCS={procs}")
        elif nonzero > 0:
            write_status()
            fail("suites_completed_with_nonzero",
                 f"NEW_N={new_n}/{total} NEW_NONZERO={nonzero}; TeX NOT run")
        else:
            if procs not in (0, None):
                state["detail"] = "suites_complete_winding_down"
                stable = 0
                write_status()
                log(f"complete but PROCS={procs}; waiting for wind-down")
            else:
                stable += 1
                if stable < 2:
                    state["detail"] = "suites_complete_confirming"
                    write_status()
                    log("complete; confirming stability one more poll")
                elif staging():
                    log("suites clean and TeX inputs staged; running TeX leg")
                    run_tex()
                else:
                    if stage_wait_since is None:
                        stage_wait_since = time.time()
                    waited = time.time() - stage_wait_since
                    state["detail"] = "suites_complete_awaiting_tex_staging"
                    write_status()
                    log(f"suites clean; TeX inputs not staged "
                        f"(parts={state['staging']['r40tex_parts']}, "
                        f"fm40={state['staging']['fm40_bin']}); "
                        f"waited {int(waited)}s")
                    if waited > STAGE_WAIT_MAX_S:
                        fail("tex_staging_timeout",
                             "r40tex*.bin / fm40.bin not staged in time")
        time.sleep(POLL_S)


if __name__ == "__main__":
    main()
