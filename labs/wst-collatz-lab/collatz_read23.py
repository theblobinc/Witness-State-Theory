import json, os
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
p = LAB + "/data/descent_002_summary.json"
if os.path.exists(p):
    print(json.dumps(json.load(open(p))))
else:
    print(json.dumps({"summary": "ABSENT"}))
st = open(LAB + "/STATE.md").read()
print("STATE_HAS_RECEIPT:", "Descent 002 receipt" in st)
import subprocess
print(subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip())
