import json, sys
sys.path.insert(0, "src")
from aut_census_controls import analyse527

EXPECTED = {'aff_brute': {'2': {'p': 2, 'brute': 2, 'formula': 2}, '3': {'p': 3, 'brute': 6, 'formula': 6}, '5': {'p': 5, 'brute': 20, 'formula': 20}, '7': {'p': 7, 'brute': 42, 'formula': 42}}, 'ab_brute': {'2': {'p': 2, 'brute': 168, 'formula': 168}}, 'formula': {'2': {'p': 2, 'aff_formula': 2, 'ab_formula': 168}, '3': {'p': 3, 'aff_formula': 6, 'ab_formula': 11232}, '5': {'p': 5, 'aff_formula': 20, 'ab_formula': 1488000}, '7': {'p': 7, 'aff_formula': 42, 'ab_formula': 33784128}, '11': {'p': 11, 'aff_formula': 110, 'ab_formula': 2124276000}, '13': {'p': 13, 'aff_formula': 156, 'ab_formula': 9726417792}}, 'summary': {'records': 6, 'aff_brute_p2': 2, 'aff_brute_p3': 6, 'aff_brute_p5': 20, 'aff_brute_p7': 42, 'aff_formula_p11': 110, 'aff_formula_p13': 156, 'ab_brute_p2': 168, 'ab_formula_p3': 11232, 'ab_formula_p5': 1488000, 'ab_formula_p7': 33784128, 'ab_formula_p11': 2124276000, 'ab_formula_p13': 9726417792}}
fails = 0
got = analyse527()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 12, "summary": got["summary"]}
print(json.dumps(outj))
assert fails == 0, outj
