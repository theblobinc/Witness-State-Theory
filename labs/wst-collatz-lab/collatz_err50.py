log=open("/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_054_compile.log").read()
lines=log.split("\n")
errs=[l for l in lines if "error" in l]
print("NERR", len(errs))
for l in errs[:20]: print(l[:300])
