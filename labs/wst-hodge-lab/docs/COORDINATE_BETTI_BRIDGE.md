# The integral Betti coordinate bridge

## Scope

This note isolates the purely algebraic part of evaluation injectivity from the remaining geometric comparison. The proposed Lean module HodgeCoordinateLattice defines the integral Hodge lattice in coordinates instead of assuming an unrelated lattice and a supplied embedding into its rationalization. It does not prove the integral Pham/residue theorem, construct singular homology in Lean, or identify residue formulas with Betti evaluations.

## 1. Integral cohomology from integral homology

Let X be the complex Fermat sextic fourfold. The integral homology version of Lefschetz gives H_3(X,Z) = H_3(P^5,Z) = 0. The universal coefficient theorem in degree 4 therefore reads

    0 = Ext^1_Z(H_3(X,Z),Z) → H^4(X,Z)
      → Hom_Z(H_4(X,Z),Z) → 0.

The evaluation map is thus an integral isomorphism, not a rational comparison or an identification by a Gram determinant. In particular H^4(X,Z) is torsion-free. Looijenga's 2010 Corollary 2.2 identifies the primitive projective homology via the Pham group-ring presentation; the lab's retained unit-pivot generators furnish a candidate integral basis therein. The degree map on full middle homology has a degree-one plane section, giving the nonorthogonal direct sum of the primitive homology and Z[P]. The section is a plane, not h² (whose degree is 6). See Braun et al., §2.4 and the source map in CLASSICAL_PREMISE_MAP.md.

Once the presented generators are identified with the actual 2,605 primitive homology generators, together with the degree-one plane, the preceding UCT isomorphism realizes H^4 as Z^2606 by integral evaluations. Neither the computed full Gram determinant nor a perfect orthogonal splitting is needed for this implication.

## 2. The integral Hodge lattice is a saturated inverse image

Write J for the full Betti basis index set and identify rationalized cohomology with Q^J by the same evaluation coordinates. Let V be the Q-linear subspace of rational classes whose complexification is of Hodge type (2,2). Define

    A = { a in Z^J : a_Q belongs to V }.

This is the saturated subgroup, not a separately asserted free lattice. If m is a nonzero integer and m a belongs to A, then a_Q = (1/m)(ma)_Q belongs to V. The canonical rationalization A → V is injective coordinatewise. No torsion quotient has been omitted because the UCT argument above establishes that integral H^4 is torsion-free. When working with a different variety, the torsion-free reduction must either be proved independently or handled explicitly.

Via the classical Fermat Hodge character comparison, h^{2,2} is 1,751 primitive characters plus the single ambient direction. Consequently dim_Q V ≤ 1,752, by extension of scalars to C. Equality need not be supplied separately: the independent cycle minor gives the opposite bound. This is a useful distinction: an enumerated collection of 1,751 labels does not itself prove the Hodge decomposition.

## 3. Evaluation injectivity with only an upper bound

Let I index 1,752 selected cycle rows and 1,752 selected Betti coordinates. Write w_i in A for their actual integral classes, and pick : I → J for the coordinate selection. Define

    e_Z(a)_i = a_(pick i)
    e_Q(v)_i = v_(pick i)
    B_Q(c) = Σ_j c_j (w_j)_Q
    M_(j,i) = (w_j)_(pick i).

Then, without supplying any extra compatibility premise, e_Q(B_Q(c)) = M_Q^T c by the definition of both maps. The transpose is necessary because rows are cycles. If det M ≠ 0, e_Q is surjective and dim_Q V ≥ |I|. Combined with dim_Q V ≤ |I|, e_Q is bijective. Since e_Z and e_Q commute under coordinate cast, e_Z is injective.

A nonzero determinant modulo either 2 or 3 suffices for det M ≠ 0; no determinant value of 1 is required. In particular det M = 2 mod 3 is sufficient.

The proposed HodgeCoordinateLattice module makes this dimension argument and its definitions explicit. A separate premise locating the selected evaluations in the geometric Betti lattice remains essential.

## 4. Binding the entries: precise goal remaining

For each integral subvariety cycle row Z_j and selected homology basis member b_i, one must prove the equality of actual integer evaluations

    <cl_B(Z_j), b_i> = M_(j,i)

where the right side is the deterministic signed matrix used by the packed exact-input and rank certificates. The hypothesis must cover all entries selected by every relevant minor; a hash, computed equality between two implementations, or equality of self-intersection numbers is insufficient to discharge it.

For the Pham coordinates this equality uses the exact residue-to-Pham normalization, the selected orientation conventions, the identification of the retained relation-quotient generators, and the geometric comparison for each cycle type. For the additional plane coordinate it uses its genuine geometric intersection number, not a rational projection. The equality must also hold for translates under the actual geometric automorphism action. The UCT step reduces this requirement to equality of integral functionals on the basis; it does not prove the equality itself.

## 5. What this does and does not eliminate

Once the geometric coordinate identification and per-cycle Hodge membership are available, the abstract integral Hodge group, rationalization, coordinate selection, compatibility, and injectivity in the conditional spanning assembly may be instantiated from definitions. The only dimension premise needed is the upper bound supplied by the geometrically established Hodge decomposition. The signed matrix identification and nonzero determinant still need to bind to the actual cycles; the geometric Chow cycle-class map, its invariance under rational equivalence, and Fourier representative geometry remain outstanding. The mathematical argument is not a claim that these are already formalized in Mathlib or Lean.

## 6. Cycle group and relations from generators

A second module, HodgeCoordinateChowAssembly, uses the free abelian group on an index type Z and the subgroup generated by a relation family rel : D → FreeAbelianGroup Z. In the intended interpretation, Z is the type of integral codimension-two subvarieties of the fourfold, D parametrizes principal divisors on codimension-one subvarieties, and rel is their proper pushforward as codimension-two cycles, with multiplicities. A fundamental class function w : Z → A extends by the free-abelian universal property to an integral cycle-class homomorphism; one need only prove that each generator rel(d) maps to zero, not posit an arbitrary containment of a separately supplied rational-equivalence subgroup in the kernel. The quotient and its induced map are then constructed by definition.

The endpoint uses the two literal signed coordinate minors of this constructed homomorphism, the dimension upper bound and the scalar annihilator 20,155,392. It constructs the two evaluation maps and their injectivity, integer combination maps, determinant annihilators, prime elimination, and surjectivity on the quotient. In particular there are no independent premises for a supplied rationalization map, coordinate selection compatibility, injectivity, exact dimension equality, or containment of the abstract relation subgroup. It still requires actual geometric generator and relation types, the actual fundamental classes, vanishing on principal-divisor pushforwards, the Hodge subspace comparison, exact geometric entry binding, certified determinant residues, and Fourier annihilation to instantiate this statement for the sextic.

