import json, sys
sys.path.insert(0, "src")
from aut_r3lam2 import analyse529

EXPECTED = {"brute": {"2": {"p": 2, "brute": 4, "violations": 0, "swapped": 0, "formula": 4}, "3": {"p": 3, "brute": 72, "violations": 0, "swapped": 36, "formula": 36}}, "formula": {"2": {"p": 2, "formula": 4}, "5": {"p": 5, "formula": 400}, "7": {"p": 7, "formula": 1764}, "11": {"p": 11, "formula": 12100}, "13": {"p": 13, "formula": 24336}, "3": {"p": 3, "formula": 72}}, "summary": {"records": 6, "brute_p2": 4, "brute_p3": 72, "viol_p2": 0, "viol_p3": 0, "swapped_p3": 36, "formula_p5": 400, "formula_p7": 1764, "formula_p11": 12100, "formula_p13": 24336}}
fails = 0
got = analyse529()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 10, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
