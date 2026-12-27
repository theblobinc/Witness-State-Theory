# Independent nonlinear plane intersection check

2026-12-27. A new classical geometry check for the Aoki–Shioda seed, independent of its residue-period formula. This checks its **plane column**, not its primitive Pham evaluations or a Lean theorem.

## 1. Proper intersections, including multiplicities

Write the seed as

$$Z=V(x_0^2-c x_1 x_2,\ x_1^3+x_2^3+i x_3^3,\ x_4-\mu x_5)\subset X,\quad c^3=2,\ \mu=e^{\pi i/6}.$$

It is a pure Cohen–Macaulay surface of degree six by the regular-sequence argument in [EXPLICIT_INTEGRAL_SPANNING.md](EXPLICIT_INTEGRAL_SPANNING.md). Every linear phase plane is a regular codimension-two immersion in the smooth fourfold. If its intersection with $Z$ is zero-dimensional, its two local defining functions form a system of parameters on the Cohen–Macaulay local ring of $Z$, hence a regular sequence. Higher local Tor groups vanish; the intersection number is the scheme length. This does not replace nontransverse intersection multiplicities by counts of distinct points.

For a given matching and three odd twelfth-root phases, substitute the coordinates of the plane into the equations of $Z$. Unless the linear equation vanishes identically, it cuts out a projective line. Eliminate it exactly, then find the degree of the homogeneous greatest common divisor of the restricted binary quadratic and cubic. For binary forms $Q,R$ of degrees 2 and 3 with at least one nonzero, the degree of their gcd is $5-\operatorname{rank} S$, where $S$ is the five-by-five homogeneous Sylvester matrix. This follows from the kernel of the map $(U,V)\mapsto UQ+VR$ in degree four. The gcd includes the point at infinity. If both restrictions vanish identically, leave the intersection unresolved by this procedure.

## 2. Resolve excess cases without a residue formula

Fix two of the three pairs and their phases. The corresponding two hyperplanes cut the sextic in six distinct linear planes, one for each phase on the remaining pair. Their scheme cycle is the sum of these planes with coefficient one, since the remaining binary sextic splits into six distinct factors. In the Chow group its class is $h^2$. Thus the six pairings with $Z$ sum to $\deg Z=6$. If five have been found independently, the sixth equals six minus their sum. Iterate; retain any remaining unresolved cases.

For the matching $(0,1),(2,3),(4,5)$, the argument can also be checked by hand. Put $x_0=\alpha a,\ x_1=a,\ x_2=\beta b,\ x_3=b,\ x_4=\gamma d,\ x_5=d$. When $\gamma\ne\mu$, the linear equation gives $d=0$, and

$$Q=a(\alpha^2a-c\beta b),\qquad R=a^3+(\beta^3+i)b^3.$$

If $\beta^3=-i$, the gcd is $a$. If $\beta^3=i$, the gcd is the other linear factor, since $(c\beta/\alpha^2)^3=-2i$. The proper intersection number is 1 in either case. The six-phase sum then yields 1 for $\gamma=\mu$.

## 3. Exact replay

The new [independent checker](../src/aoki_plane_intersections.py) enumerates all 15 matchings and 216 phase triples. It computes the Sylvester ranks over the exact 12-coordinate field without using residues to find the pairings. Only after the geometric computation does it compare every resulting integer with the previously published determinant formula.

Production-4 run: exit 0, 4.401 seconds.

| Result | Count |
|---|---:|
| Proper scheme intersections computed directly | 3,132 |
| Excess or unresolved initial intersections recovered by six-phase identities | 108 |
| Independent agreement with determinant pairing | 3,240 / 3,240 |
| Intersection number | 1 for every plane |
| Remaining unresolved | 0 |

Consequently the Aoki–Shioda seed and all diagonal/permutation translates have zero *primitive* pairing with every linear plane, since $\deg Z/6=1$. This is a direct geometric verification of the corresponding reference-plane entries, including cases where the naive scheme-theoretic intersection is not proper.

## 4. All three degree-six nonlinear seeds

A second [independent checker](../src/degree6_nonlinear_plane_intersections.py) constructs weighted-linear and cubic-triple-linear factor identities explicitly, then applies precisely the same homogeneous length and six-phase completion algorithm. The right linear coordinate pair is $(4,5)$ for weighted-linear and $(3,4)$ for cubic-triple-linear. The residue determinant comparison is separate from the geometric computation. Production-4 returned exit 0 in 7.945 seconds for both families.

| Family | Proper | Six-phase completion | Matched | Unresolved |
|---|---:|---:|---:|---:|
| Aoki–Shioda | 3,132 | 108 | 3,240 | 0 |
| Weighted-linear | 3,132 | 108 | 3,240 | 0 |
| Cubic-triple-linear | 3,132 | 108 | 3,240 | 0 |
| **Total** | **9,396** | **324** | **9,720** | **0** |

| Family / pairing | −4 | 0 | 1 | 2 | 6 |
|---|---:|---:|---:|---:|---:|
| Aoki–Shioda | 0 | 0 | 3240 | 0 | 0 |
| Weighted-linear | 12 | 348 | 2520 | 348 | 12 |
| Cubic-triple-linear | 36 | 1044 | 1080 | 1044 | 36 |

Negative pairings arise in the excess cases resolved by cycle identities, not negative scheme lengths. These checks now cover all reference-plane pairings for the three degree-six nonlinear seed orbits by covariance; other nonlinear seeds and the explicit signed cone combination still need independent plane-column checks.

## 5. Degree-twelve Type3 full replay

For types with two quadratics and a cubic, restrict to the plane and work in its ternary homogeneous coordinate ring. If the two quadratic restrictions are coprime, their intersection is a finite degree-four complete intersection; the degree-five quotient by the additional cubic computes the zero-dimensional intersection length. Otherwise, if a linear combination of the quadratics is coprime to the cubic, use that degree-six complete intersection and quotient by the other quadratic. Degree five again suffices by the complete-intersection Hilbert function: for a complete intersection of degrees $a,b$ on the plane, the Hilbert function stabilizes at $ab$ in degree $a+b-2$. Since the finite scheme has no higher cohomology, taking sections of its quotient by the third equation gives the length at degree $a+b-2+d_3=5$.

Coprimeness of homogeneous forms of degrees $a,b$ is checked by injectivity of the coefficient multiplication map in degree $a+b-1$. If the quadratics are not coprime, try $q_1+kq_2$ for $k=0,1,2,3$ against the cubic. Each irreducible factor of the cubic not common to both quadratics makes at most one value of $k$ bad; the cubic has at most three distinct factors. If none of the four choices works, retain the case as potentially excess. The rank of the degree-five ideal component is computed over the exact coefficient field with fraction-free row operations, followed by independent determinant comparison. Six-phase sums now equal 12.

The [Type3 checker](../src/type3_plane_intersections.py) verifies all 3,240 phase planes in 20.494 seconds on Production-4, exit 0.

| Result | Count |
|---|---:|
| Proper exact Hilbert lengths | 3,204 |
| Excess cases resolved by six-phase identities | 36 |
| Independent determinant comparisons matched | 3,240 / 3,240 |
| Remaining unresolved | 0 |

The pairing histogram is −2:36, 0:216, 1:288, 2:2160, 3:288, 4:216, 6:36. Together with the three degree-six seed families, **12,960/12,960** plane-column comparisons are now independently verified (12,600 proper geometric lengths, 360 excess cases resolved). Remaining degree-twelve families and the explicit signed cone still need this direct check.

The actual integral Pham basis, nonlinear primitive period signs, general cycle-class construction, literal Lean certificate assembly and full unconditional geometric sextic theorem remain outstanding. The general Hodge conjecture remains open.
