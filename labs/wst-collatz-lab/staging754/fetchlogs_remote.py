import json
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
R = "/home/tbi/.local/state/wst-fleet/receipts/"
out = {}
for name, jf in (("prefix45", "wst-python-8a9c9a41663b2c1ea079.log"),
                 ("step23", "wst-python-1f7ed04ddf0f75cec3dc.log")):
    try:
        out[name] = open(R + jf).read()[-1500:]
    except Exception as e:
        out[name] = "ERR " + str(e)
open(LAB + "/staging754/payloads2.json", "w").write(json.dumps(out))
print("WROTE")
