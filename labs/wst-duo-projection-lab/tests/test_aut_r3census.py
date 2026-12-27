import json, sys
sys.path.insert(0, "src")
from aut_r3census import analyse530

EXPECTED = {"brute": {"2,1": {"p": 2, "lam": 1, "brute": 24, "violations": 0, "formula": 24}, "3,1": {"p": 3, "lam": 1, "brute": 432, "violations": 0, "formula": 432}, "3,2": {"p": 3, "lam": 2, "brute": 72, "violations": 0, "formula": 72}}, "structured": {"5,4": {"p": 5, "lam": 4, "structured": 800, "bad": 0, "candidates": 800, "formula": 800}, "5,2": {"p": 5, "lam": 2, "structured": 400, "bad": 0, "candidates": 400, "formula": 400}, "5,1": {"p": 5, "lam": 1, "structured": 12000, "bad": 0, "candidates": 12000, "formula": 12000}}, "table": {"3,1": 432, "3,2": 72, "5,1": 12000, "5,2": 400, "5,3": 400, "5,4": 800, "7,1": 98784, "7,2": 1764, "7,3": 1764, "7,4": 1764, "7,5": 1764, "7,6": 3528}, "summary": {"records": 6, "brute_p2_l1": 24, "brute_p3_l1": 432, "brute_p3_l2": 72, "viol_total": 0, "struct_p5_l4": 800, "struct_p5_l2": 400, "struct_p5_l1": 12000, "struct_bad_total": 0, "table_p7_l6": 3528, "table_p7_l2": 1764, "table_p5_l3": 400}}
fails = 0
got = analyse530()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 10, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
