LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
for rel, lo, hi in (("lean/AxiomCheck139.lean", 12394, 12408),
                    ("lean/WitnessedLie/AxiomCheckWL135.lean", 2689, 2702)):
    try:
        lines = open(LAB + "/" + rel).read().splitlines()
        print(rel, "total", len(lines))
        for i in range(lo, min(hi, len(lines))):
            print(i + 1, repr(lines[i][:160]))
    except Exception as e:
        print(rel, "ERR", e)
