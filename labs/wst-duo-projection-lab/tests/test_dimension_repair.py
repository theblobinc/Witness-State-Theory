import sys
sys.path.insert(0, "src")
from exact_matrix import Mat, stack, observability, d_unresolved

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

# --- Adopted-directive item 1: reviewer's zero-row table (PERMANENT) ---
check("Mat.zero(0,3) has shape 0x3", Mat.zero(0, 3).shape == (0, 3))
check("nullity of the zero map R^3 -> R^0 is 3", Mat.zero(0, 3).nullity() == 3)
check("coord_delete(3, []) is 0x3", Mat.coord_delete(3, []).shape == (0, 3))
m30 = Mat([[], [], []])  # 3 rows, 0 cols
check("3x0 matrix has shape 3x0", m30.shape == (3, 0))
check("transpose of a 3x0 matrix is 0x3", m30.T().shape == (0, 3))
check("transpose of a 0x3 matrix is 3x0", Mat.zero(0, 3).T().shape == (3, 0))
A3 = Mat.eye(3); P3 = Mat.coord_delete(3, [0])
O0 = observability(A3, P3, 0)
check("empty observability stack for a 3-dim system is 0x3", O0.shape == (0, 3))
check("empty stack rank 0, D_unresolved(0) = 3", O0.rank() == 0 and d_unresolved(A3, P3, 0) == 3)

# --- Consequences / consistency ---
check("0x3 != 0x0 (typed distinction preserved)", Mat.zero(0, 3) != Mat.zero(0, 0))
check("kernel of zero map R^3 -> R^0 is all of R^3",
      len(Mat.zero(0, 3).kernel_basis()) == 3)
check("stack of zero-row blocks keeps columns",
      stack(Mat.zero(0, 3), Mat.zero(0, 3)).shape == (0, 3))
check("zero map R^0 -> R^0 has nullity 0", Mat.zero(0, 0).nullity() == 0)
check("product with 0-row factor keeps codomain",
      (Mat.zero(0, 3) @ Mat.eye(3)).shape == (0, 3))
check("apply through 0x3 gives empty tuple", Mat.zero(0, 3).apply((1, 2, 3)) == ())

# --- Non-degenerate behaviour unchanged ---
check("coord_delete(3,[0,2]) shape/rank", Mat.coord_delete(3, [0, 2]).shape == (2, 3)
      and Mat.coord_delete(3, [0, 2]).rank() == 2)
check("eye(3) rank/nullity", Mat.eye(3).rank() == 3 and Mat.eye(3).nullity() == 0)
check("solve still exact", Mat([[2, 0], [0, 2]]).solve((2, 4)) == (1, 2))

print("FAILURES:", fails)
sys.exit(1 if fails else 0)
