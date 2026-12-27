import json, sys
sys.path.insert(0, "src")
from aut_heisenberg import analyse526

EXPECTED = {'formula': {'2': {'p': 2, 'formula': 24}, '3': {'p': 3, 'formula': 432}, '5': {'p': 5, 'formula': 12000}, '7': {'p': 7, 'formula': 98784}, '11': {'p': 11, 'formula': 1597200}, '13': {'p': 13, 'formula': 4429152}}, 'brute_h3': {'2': {'p': 2, 'brute': 24, 'formula': 24, 'z_violations': 0, 'match': True}, '3': {'p': 3, 'brute': 432, 'formula': 432, 'z_violations': 0, 'match': True}}, 'brute_sl2': {'2': {'p': 2, 'brute': 24}, '3': {'p': 3, 'brute': 24}}, 'summary': {'records': 6, 'h3_formula_p2': 24, 'h3_formula_p3': 432, 'h3_formula_p5': 12000, 'h3_formula_p7': 98784, 'h3_formula_p11': 1597200, 'h3_formula_p13': 4429152, 'h3_brute_p2': 24, 'h3_brute_p3': 432, 'h3_zviol_p2': 0, 'h3_zviol_p3': 0, 'sl2_brute_p2': 24, 'sl2_brute_p3': 24}}
fails = 0
got = analyse526()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 10, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
