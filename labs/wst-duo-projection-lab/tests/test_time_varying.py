import sys
sys.path.insert(0, "src")
from exact_matrix import (Mat, observability, observability_tv, rank_profile_tv,
                          rank_profile_lti, singular_values_float,
                          effective_dimension_float, gramian_condition_float)

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

I2 = Mat.eye(2); swap = Mat([[0, 1], [1, 0]]); P = Mat([[1, 0]])
# (i) LTI plateau: A=I, row space span(e1) is A-invariant -> permanent plateau
check("LTI plateau profile (A=I,P=[1 0],k=1..5) = [1,1,1,1,1]",
      rank_profile_lti(I2, P, 5) == [1, 1, 1, 1, 1])
check("LTI plateau via TV wrapper agrees",
      rank_profile_tv([I2, I2, I2, I2], [P] * 5) == [1, 1, 1, 1, 1])
# (ii) TV caveat: plateau of length 1, then new information
check("TV regression profile [A0=I, A1=swap] = [1,1,2]",
      rank_profile_tv([I2, swap], [P, P, P]) == [1, 1, 2])
check("TV stack at full length has rank 2",
      observability_tv([I2, swap], [P, P, P]).rank() == 2)
check("TV with constant A=swap matches LTI observability ranks",
      rank_profile_tv([swap, swap, swap], [P] * 4) == rank_profile_lti(swap, P, 4))
# Numerical observability, separate from exact rank
M = Mat([[1, 0], [0, 1]])
check("identity singular values ~ [1,1]",
      all(abs(a - b) < 1e-9 for a, b in zip(singular_values_float(M), [1.0, 1.0])))
check("identity effective dimension at tol 1e-2 = 2", effective_dimension_float(M, 0.01) == 2)
check("identity condition ~ 1", abs(gramian_condition_float(M) - 1.0) < 1e-9)
W = Mat([[100, 0], [0, 1]])
check("diag(100,1): exact rank 2 but effective dim at tol 2.0 is 1",
      W.rank() == 2 and effective_dimension_float(W, 2.0) == 1)
check("diag(100,1) condition ~ 100", abs(gramian_condition_float(W) - 100.0) < 1e-6)
Z = Mat([[1, 0], [0, 0]])
check("rank-1: effective dim at tol 1e-2 = 1, condition inf",
      effective_dimension_float(Z, 0.01) == 1 and gramian_condition_float(Z) == float("inf"))
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
