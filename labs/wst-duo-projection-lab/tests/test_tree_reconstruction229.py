import json, sys
sys.path.insert(0, "src")
from tree_reconstruction229 import analyse522

EXPECTED = {'records': {'2': {'1/10': {'lambda': '4/5', 'd_lambda_sq': '32/25', 'verdict': 'reconstructible'}, '1/5': {'lambda': '3/5', 'd_lambda_sq': '18/25', 'verdict': 'nonreconstructible'}, '1/4': {'lambda': '1/2', 'd_lambda_sq': '1/2', 'verdict': 'nonreconstructible'}, '1/3': {'lambda': '1/3', 'd_lambda_sq': '2/9', 'verdict': 'nonreconstructible'}}, '3': {'1/10': {'lambda': '4/5', 'd_lambda_sq': '48/25', 'verdict': 'reconstructible'}, '1/5': {'lambda': '3/5', 'd_lambda_sq': '27/25', 'verdict': 'reconstructible'}, '1/4': {'lambda': '1/2', 'd_lambda_sq': '3/4', 'verdict': 'nonreconstructible'}, '1/3': {'lambda': '1/3', 'd_lambda_sq': '1/3', 'verdict': 'nonreconstructible'}}, '4': {'1/10': {'lambda': '4/5', 'd_lambda_sq': '64/25', 'verdict': 'reconstructible'}, '1/5': {'lambda': '3/5', 'd_lambda_sq': '36/25', 'verdict': 'reconstructible'}, '1/4': {'lambda': '1/2', 'd_lambda_sq': '1', 'verdict': 'boundary_nonreconstructible'}, '1/3': {'lambda': '1/3', 'd_lambda_sq': '4/9', 'verdict': 'nonreconstructible'}}, '9': {'1/10': {'lambda': '4/5', 'd_lambda_sq': '144/25', 'verdict': 'reconstructible'}, '1/5': {'lambda': '3/5', 'd_lambda_sq': '81/25', 'verdict': 'reconstructible'}, '1/4': {'lambda': '1/2', 'd_lambda_sq': '9/4', 'verdict': 'reconstructible'}, '1/3': {'lambda': '1/3', 'd_lambda_sq': '1', 'verdict': 'boundary_nonreconstructible'}}}, 'path_flip': {'1/10': ['0', '1/10', '9/50', '61/250', '369/1250'], '1/5': ['0', '1/5', '8/25', '49/125', '272/625'], '1/4': ['0', '1/4', '3/8', '7/16', '15/32'], '1/3': ['0', '1/3', '4/9', '13/27', '40/81']}, 'summary': {'records': 16, 'reconstructible': 8, 'boundary_nonreconstructible': 2, 'nonreconstructible': 6, 'boundary_cases': [[4, '1/4'], [9, '1/3']], 'path_signal_at_L4_all_below_half': True, 'leaf_counts_d3': [1, 3, 9, 27, 81]}}
fails = 0
got = analyse522()
if got != EXPECTED:
    fails += 1; print("MISMATCH", got, EXPECTED)
outj = {"failures": fails, "cases": 16, "summary": got["summary"], "records": got["records"]}
print(json.dumps(outj))
assert fails == 0, outj
