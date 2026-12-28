
import pathlib, subprocess
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEANBIN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
orig = (LAB/"lean/BareissPivots.lean").read_text()
seg = (LAB/"results/step179_segment.lean").read_text()
tmp = LAB/"lean/BareissPivotsProbe179.lean"
tmp.write_text(orig.replace("end DuoProj", seg + "\nend DuoProj"))
rc = subprocess.run([LEANBIN, str(tmp)], capture_output=True, text=True)
out = (rc.stderr + rc.stdout)
errs = [l for l in out.splitlines() if "error" in l.lower()]
body = "RC %d NERR %d\n" % (rc.returncode, len(errs)) + "\n".join(errs[:15])
(LAB/"results/probe179_errors.txt").write_text(body)
tmp.unlink()
