import json, os
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
p = os.path.join(LAB, "data", "rnd_persistence_050_supp.json")
d = json.load(open(p))
d["classification"] = ("computationally verified within stated bounds: in the wider scan "
  "(odd n in [3,19999], witness length <= 80) every trajectory's FIRST crossing "
  "descends -- non-descending first crossings: 0 of 9999. This is further "
  "computational evidence for the tau_W = tau_D hard direction (first crossing = "
  "first descent), NOT a proof of it; the Lean 050 survival case (L0/L1) is "
  "formally proved but has no sampled instance in either range, because a "
  "sampled survival instance would refute tau_W = tau_D in range.")
d["rnd_cap_checks"] = 0
d["note"] = "supersedes the pre-scripted classification written by driver46b; counts unchanged"
open(p, "w").write(json.dumps(d, indent=1))
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write("\n- ERRATUM (run 49, same run): the supplementary note above was\n  pre-scripted in driver46b and misstated the outcome. Correct reading:\n  non-descending first crossings = 0 of 9,999 scanned -- the survival\n  case was NOT exercised computationally; instead the scan is further\n  evidence for the tau hard direction (every first crossing in range\n  descends). data/rnd_persistence_050_supp.json classification corrected\n  in place by driver46c. The Lean 050 theorems are unaffected (formally\n  proved; the survival case is the open tau direction's negation case).\n")
print(json.dumps({"corrected": True, "nd_first_crossing": d["nondescent_first_crossing"], "scanned": d["trajectories_scanned"]}))
