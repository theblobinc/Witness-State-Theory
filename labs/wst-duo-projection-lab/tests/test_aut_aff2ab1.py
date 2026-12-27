import json, sys
sys.path.insert(0, "src")
from aut_aff2ab1 import analyse528

EXPECTED = {"brute": {"2": {"p": 2, "brute": 4, "violations": 0, "formula": 4}, "3": {"p": 3, "brute": 36, "violations": 0, "formula": 36}}, "formula": {"2": {"p": 2, "formula": 4}, "3": {"p": 3, "formula": 36}, "5": {"p": 5, "formula": 400}, "7": {"p": 7, "formula": 1764}, "11": {"p": 11, "formula": 12100}, "13": {"p": 13, "formula": 24336}}, "summary": {"records": 6, "brute_p2": 4, "brute_p3": 36, "viol_p2": 0, "viol_p3": 0, "formula_p5": 400, "formula_p7": 1764, "formula_p11": 12100, "formula_p13": 24336}}
fails = 0
got = analyse528()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 10, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
