# From actual named cycles to the determinant endpoint

This is a conditional formal algebra bridge for the Fermat sextic program. It does not produce the Chow group, Betti lattice, residue comparison, or geometric pairings.

Let C be an abelian group of cycles, R a subgroup of relations, A the proposed integral Hodge lattice, and cl:C→A an additive map killing R. Let I be a finite index set and z_j∈C named cycle representatives, with homomorphisms v_i:A→Z. Define

    B(c) = sum_j c_j cl(z_j)
    e(x)_i = v_i(x).

Both are additive, and B(c) belongs to cl(C): an explicit preimage is sum_j c_j z_j. If the v_i have joint kernel zero then e is injective. If the recorded signed matrix has entries

    M[j,i] = v_i(cl(z_j)),

additivity gives e(B(c)) = M^T c, exactly, for every integer coefficient vector c. The transpose is forced by the convention that cycles label rows and evaluations label columns. No extra whole-matrix map equality needs to be assumed.

The previously qualified adjugate theorem then proves that det(M) annihilates A/cl(C). For two choices of z and v, modulo-2 nonzero determinant and modulo-3 nonzero determinant, together with the already identified Fourier annihilator 20,155,392, imply cl(C)=A. The integer Euclidean identities used for both nonzero modulo-3 residues are derived from remainder hypotheses (not extra quotient witnesses). Since R≤ker cl, the induced map C/R→A is surjective.

## What this eliminates

- Separately supplied arbitrary B and e maps.
- A supplied statement that B sends all coefficient vectors into cl(C).
- A supplied equality e(B(c))=M^T c for every c.
- Explicit witnesses t2/t3 for the integer determinant residue arithmetic.

## What remains genuinely geometric or computational

1. Construct and identify C, R, A, and cl with the actual algebraic cycles, rational equivalence, integral Betti Hodge sublattice and cycle-class map.
2. Show the selected v_i are actual integral cohomological evaluations and their joint kernel vanishes. One route is to identify the rational evaluation map, show surjectivity from a nonzero minor, establish equal finite dimensions, and descend injectivity to the integral lattice.
3. Identify the matrix entries with the actual signed residue/Betti pairings. The paired kernel certificate checks the finite signed data and modular elimination, not this geometric comparison.
4. Complete the full modular rank assembly and connect it to the stated determinant remainder hypotheses. Full determinant extraction is not necessary, but a sound nonzero-determinant reduction is.
5. Instantiate the Fourier annihilator in A/cl(C), including actual integral algebraic representatives.

The dependency chain is now entrywise: actual geometry and correct signed pairing → determinant annihilator → arithmetic closure → quotient cycle-class surjectivity. The theorem is conditional at precisely the remaining inputs.
