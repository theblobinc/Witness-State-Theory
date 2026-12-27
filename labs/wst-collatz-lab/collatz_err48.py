LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
log=open(LAB+"/data/lean_052_compile.log").read()
errs=[l for l in log.splitlines() if "error" in l.lower()]
out=["NERR %d" % len(errs)] + ["E: "+l[:200] for l in errs[:6]]
open("/datastore2/xavi-wg/math/collatz_err48_digest.txt","w").write("\n".join(out))
print("WROTE", len(out))
