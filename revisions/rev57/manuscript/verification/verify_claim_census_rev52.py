"""Rev 52 gate pin cascade: claim census re-baselined on the Rev 52 tree.

Supersedes (does not edit) verify_claim_census_rev51.py / _v2.py: those
suites assert the Rev 51 baselines (118 / 119 nodes) against a live
extraction, and Rev 52 sections added exactly one node.  This suite
reruns the SAME extraction and status rule (imported from the v1
module), asserts the v2 graph file still reads 119 nodes, asserts the
live Rev 52 baseline exactly (120 nodes; PROVED 49, FINITE-CHECKED 43,
CONDITIONAL 23, IMPORTED 4, OPEN 1; edges 72; import-closure clean
112), names the delta (added: Proposition 11.5n, FINITE-CHECKED,
Ch. 11; removed: none), and writes claim_census_rev52.json.
Code layer: plain 0 under the declared code-layer exemption.
"""
import copy, importlib.util, json
from pathlib import Path
HERE = Path(__file__).resolve().parent
WORK = HERE.parent
spec = importlib.util.spec_from_file_location("census_v1", HERE / "verify_claim_census_rev51.py")
v1 = importlib.util.module_from_spec(spec); spec.loader.exec_module(v1)
CHECKS = 0
def check(c, m):
    global CHECKS; CHECKS += 1
    if not c: raise AssertionError(m)
def main():
    old = json.loads((HERE / "claim_census_rev51_v2.json").read_text())
    check(old["counts"]["total_nodes"] == 119, "v2 graph still 119")
    census = v1.build_census(WORK, WORK)
    cnt = census["counts"]
    check(cnt["total_nodes"] == 120, "live total 120")
    check(cnt["status_PROVED"] == 49 and cnt["status_FINITE-CHECKED"] == 43
          and cnt["status_CONDITIONAL"] == 23 and cnt["status_IMPORTED"] == 4
          and cnt["status_OPEN"] == 1, "status counts")
    check(cnt["edges"] == 72 and cnt["import_closure_clean"] == 112, "edges/closure")
    oldk = {n["key"] for n in old["nodes"]}; newk = {n["key"] for n in census["nodes"]}
    check(newk - oldk == {"Proposition 11.5n"} and not (oldk - newk), "delta is exactly Prop 11.5n")
    node = [n for n in census["nodes"] if n["key"] == "Proposition 11.5n"][0]
    check(node["status"] == "FINITE-CHECKED" and node["chapter"] == 11, "added node kind/chapter")
    (HERE / "claim_census_rev52.json").write_text(json.dumps(census, indent=1) + "\n")
    back = json.loads((HERE / "claim_census_rev52.json").read_text())
    check(back["counts"] == cnt and len(back["nodes"]) == 120, "graph round-trips")
    honest = {"format": "wst-claim-census-rev51-v1", "total_nodes": 120,
              "status_sum": 120, "duo_total": v1.duo_encode(120),
              "import_closure_clean": 112}
    check(v1.check_census_record(honest, census), "honest record accepted")
    for f in [dict(honest, total_nodes=119), dict(honest, status_sum=119),
              dict(honest, duo_total=v1.duo_encode(119)),
              dict(honest, import_closure_clean=111),
              dict(honest, format="wst-claim-census-rev52-v9"),
              {k: v for k, v in honest.items() if k != "duo_total"}]:
        check(not v1.check_census_record(f, census), "forged rejected")
    print(f"OK verify_claim_census_rev52: {CHECKS} checks passed")
if __name__ == "__main__":
    main()
