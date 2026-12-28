# Degree 114, B quotient: obstruction to proper F-hollow toric projections

This exact arithmetic result is not an obstruction to uniruledness or to a non-toric rational covering family. It eliminates the strategy of obtaining a rational generic fiber by projecting the B Newton simplex along a monomial torus map.

For B=(1,25,43,57,102) and m=114, represent the simplex vertices by the five barycentric basis vectors. Integral support normals on the character lattice, modulo adding a constant to every coordinate, can be represented uniquely by integral k with min(k)=0, k nonzero, k·B=0 mod 114. A point is in the Fine interior iff its barycentric vector lambda (sum=1) has k·lambda >= 1 for every such k. This uses support minima at the original simplex vertices, all normalized to zero.

Consider the five normals

    K0=(0,0,0,0,19)
    K1=(0,0,0,2,0)
    K2=(0,1,5,0,1)
    K3=(1,5,0,0,1)
    K4=(3,1,2,0,0).

Their matrix has nonzero determinant and
K0+12K1+2K2+3K3+7K4=24(1,1,1,1,1).
A nonzero direction d in the kernel of any proper projection has sum d=0. At least two of the five numbers Ki·d are nonzero: exactly one is precluded by the positive relation, and none by nonsingularity. Any support normal of the projected simplex pulls back to an original support normal with k·d=0 (even if the quotient introduces a sublattice). Thus at least two of the five K rows are irrelevant to its Fine interior.

For nine of ten choices of omitted pair, the following rational barycentric points obey all remaining normal inequalities:

    U=(3/16,3/16,3/16,1/4,3/16)
    V=(14/57,8/57,7/114,1/2,1/19)
    W=(7/74,6/37,11/74,1/2,7/74)
    X=(3/26,2/13,3/26,1/2,3/26)
    Y=(3/26,3/26,2/13,1/2,3/26)

    (0,1): U   (0,2): V   (0,4): W
    (1,2): U   (1,3): U   (1,4): U
    (2,3): V   (2,4): X   (3,4): Y

All coordinates are positive, so an integer k with any k_i>floor(1/lambda_i) automatically has k·lambda>1. The given replay script exhausts the finite remaining box by exact rational arithmetic. It checks the congruence, the normalization, the omission, and the inequality.

If exactly the exceptional pair (0,3) is omitted, the equations sum d=0, K1·d=K2·d=K4·d=0 force d proportional to (4,-14,1,0,9); the matrix of these four equations has rank four. For this direction the positive vector

    lambda=(4/63,1/36,197/504,1/2,1/56)

satisfies all inequalities for k·d=0 (166 exact checks in its finite box).

Therefore any positive-dimensional proper lattice projection of the four-dimensional simplex has nonempty Fine interior: choose any nonzero kernel direction, and project the corresponding certified point. This also covers projections with kernel dimension greater than one; their support normals are a subset of those orthogonal to the chosen direction.

For a nondegenerate Laurent hypersurface, a generic fiber of a monomial torus projection is nondegenerate: the pullback of each exposed face of the projected polytope selects an exposed face of the original, and its hypersurface is smooth. Generic smoothness in characteristic zero applied to its map to the base torus gives smooth generic face fibers (or empty fibers if nondominant). There are finitely many faces. Coefficients of merged projected exponents cannot vanish identically because their distinct original exponents differ by distinct base characters. Consequently the generic projected-fiber Newton polytope is the projected simplex. The nonempty Fine interior then yields nonnegative Kodaira dimension for its positive-dimensional nondegenerate hypersurface fibers by standard toric hypersurface results (e.g. Batyrev, arXiv:2307.16306, Cor. 5.6). In particular this route cannot give a generic rational curve or rational surface fiber. No claim is made about nonmonomial maps, rational curves not obtained as fibers, or the existence of the desired degree-114 carrier.

Replay:

    python3 src/fermat_114_b_projection_obstruction.py

The output is the machine-readable certificate fermat-114-b-projection-obstruction.json. This is a finite arithmetic proof replay, not a kernel-verified Lean theorem.
