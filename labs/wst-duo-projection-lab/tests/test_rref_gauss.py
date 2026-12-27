import sys; sys.path.insert(0, str(__file__).rsplit("/tests/",1)[0]+"/src")
from rref_gauss import rref_pivots
assert rref_pivots([[1,1],[1,0]])==[0,1]
assert rref_pivots([[1,0],[1,0]])==[0]
assert rref_pivots([[0,1],[1,0]])==[0,1]
print("rref_gauss tests PASS")
