import json
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
src = open(LAB + "/staging749/sgr749.py").read()
rep = json.load(open(LAB + "/staging741/extract741b.json"))
rows = rep["decision_rows"]
old_load = 'rep = json.load(open(LAB + "/staging741/extract741b.json"))\nrows = rep["decision_rows"]'
assert old_load in src
new_load = 'rows = json.loads(' + repr(json.dumps(rows)) + ')'
src = src.replace(old_load, new_load)
src = src.replace('import json\n', 'import json\n', 1)
old_write = 'open(LAB + "/staging749/sgr749.json", "w").write(json.dumps(res))'
assert old_write in src
src = src.replace(old_write, 'pass  # fleet job: no lab-tree write; result via stdout')
open(LAB + "/staging754/sgr754.py", "w").write(src)
print("SGR754_PREPARED", len(src))
