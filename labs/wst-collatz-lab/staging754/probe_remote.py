import hashlib, json, subprocess, os, glob
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
st = open(LAB + "/STATE.md", "rb").read()
def rd(p, n=600):
    return open(p).read()[:n] if os.path.exists(p) else "ABSENT"
d = {
    "size": len(st), "sha": hashlib.sha256(st).hexdigest(),
    "r749": st.count(b"Run 749"), "r750": st.count(b"Run 750"),
    "r751": st.count(b"Run 751"), "r752": st.count(b"Run 752"),
    "r753": st.count(b"Run 753"), "r754": st.count(b"Run 754"),
    "tail": st[-1200:].decode("utf-8", "replace"),
    "du": subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip(),
    "s752b": rd(LAB + "/staging752/staging752b_results.json"),
    "s752c": rd(LAB + "/staging752/staging752c_results.json"),
    "s753dir": os.path.isdir(LAB + "/staging753"),
    "s753files": sorted(os.listdir(LAB + "/staging753")) if os.path.isdir(LAB + "/staging753") else [],
    "s741extract": os.path.exists(LAB + "/staging741/extract741b.json"),
    "resfiles": sorted(os.path.basename(p) for p in glob.glob(LAB + "/staging752/result*")),
}
open(LAB + "/staging754/probe.json", "w").write(json.dumps(d))
print("WROTE", len(st))
