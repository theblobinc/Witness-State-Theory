# Exact scalar period annihilators for the nine Kalmár pencils

2026-12-28 research continuation. This produces a nonzero order-32
scalar differential operator for each of the nine toric period germs,
in a compact rational matrix-inverse/determinant representation. It is
not a fitted recurrence, an expanded polynomial coefficient list, or a
claim that order 32 is minimal on the compact K3.

## Exact algebraic reduction
Use the unnormalized variable z=t/M and Laurent P=F/(x²y²), Q=1-zP.
The germ is I(z)=CT Q^(-1/2). For r>=1 let E_r be the square Laurent
support [-2r,2r]^2. An integral of a numerator N in E_r with denominator
Q^(r+1/2) is unchanged by adding the numerator of an exact torus
derivative. If A is a monomial in E_(r-1), these numerators are

    G_(r,x,A) = 2Q D_x A - (2r-1) A D_x Q
    G_(r,y,A) = 2Q D_y A - (2r-1) A D_y Q,

where D_x=x*d/dx and D_y=y*d/dy. Dividing by Q^(r+1/2) gives twice
the torus derivative of A/Q^(r-1/2), whose constant term vanishes
on the convergent germ. All matrix entries are integer affine
polynomials in z, reconstructed exactly from the coefficient table.

At r=2 select 49 divergence columns followed by 32 monomial columns
B, making L(z) an 81-by-81 matrix. At r=3 select Q times those same 32
monomials followed by 137 divergence columns, making H(z) a
169-by-169 matrix. Exact modular column elimination at z=17 modulo
65521 proves that both square determinants are nonzero over Q(z).
Each certificate records the literal column labels and pivot products.
A second control at z=23 modulo 65519 also passes for every pencil
(with independently selected bases).

## Exact rational connection and scalar operator
Let V be the column of 32 periods CT(x^a y^b / Q^(5/2)) indexed by B.
Let b(z) be the last 32 entries of L(z)^(-1) applied to the
coefficient vector of Q² in E_2, so I=b^T V.
For each B_j the derivative numerator is (5/2) P B_j in E_3.
Form the matrix R with those 32 numerator columns. Let

    C(z) = transpose(first 32 rows of H(z)^(-1) R).
    V' = C V.
    ell_0 = b^T; ell_(k+1) = ell_k' + ell_k C.
    W = stack_rows(ell_0, ..., ell_31).

All of these are exact rational-function expressions defined by the
recorded finite matrices; inverse can mean adjugate/determinant.
By construction I^(k)=ell_k V. The coefficient-vector recipe is

    lambda = ell_32 W^(-1)
    L_scalar = (d/dz)^32 - sum_(j=0)^31 lambda_j (d/dz)^j.

It annihilates I because ell_32=lambda W. The formula is an explicit
straight-line rational representation of all 33 monic coefficients,
not a guess from known Taylor terms. To qualify it we must establish
det W != 0: the separate modular probe expands L,H and inverses at
z=17, computes the power-series fundamental matrix F'=CF, F(0)=Id
in the local variable h=z-17, and obtains the rows ell_k/k! from
b^T F. The first 32 rows have rank 32 in all nine cases. Since every
denominator at this specialization is a unit, and 32! is nonzero
modulo 65521, this proves det W is a nonzero rational function.
The second basis/specialization/prime independently gives rank 32
for all nine cases. The receipts include the specialized monic
coefficient ratios and their literal row identity verification.
No modular calculation is used to infer vanishing of a polynomial
over Q; invertibility follows from a single nonzero specialization.

For the normalized variable t=M z, substitute z=t/M and
d/dz=M d/dt, or rescale to a monic t-operator.

## Scope and next gate
The operator is exact in determinant form. Its coefficients were not
expanded into high-degree polynomials, factored, or reduced to the
minimal compact-K3 differential module. The 32-dimensional finite
torus reduction can contain more directions than the compact K3
period module, so its cyclic rank must not be interpreted as a
minimal K3 Picard-Fuchs order or Picard number. It is an annihilator
for the actual toric Taylor period by the exact derivative identity.
Next identify/compute the compact factor, extract singularities and
local exponents, compare target Fermat differential modules and
initial data, and construct the geometric correspondence. No
geometric seed or Fermat residual has been certified by this result.

## Replay
```sh
python src/kalmar_exact_gauss_manin.py --pairs '2,3;2,5;2,7;2,11;2,19;3,7;3,19;5,7;5,11' --json-out /tmp/gm.json
OPENBLAS_NUM_THREADS=1 python src/kalmar_cyclic_rank_probe.py --certificates /tmp/gm.json --json-out /tmp/cyclic.json
```
The second control is reproducible by calling build(p,q,z=23,prime=65519)
then run(certificate) in the respective modules. NumPy integer matrix
products are strictly bounded below int64 overflow at these dimensions
and moduli; all arithmetic is modular integer arithmetic.
