# Point-free Macaulay apolarity extractor — scope and exact results

Implements the associate's "Idea 1" frontend (zero sample points of the
unknown surface): given only a quartic `G` and a degree-6 Jacobian-ring
representative `Sigma` of a primitive (2,2)-class on the quartic
fourfold `X = V(G)`, compute exactly over `QQ`

`ker( . Sigma : R_G(e) -> R_G(6+e) )`,  `R_G = S / Jac(G)`.

Code: [`src/apolarity_extractor.py`](../src/apolarity_extractor.py);
tests: [`src/test_apolarity_extractor.py`](../src/test_apolarity_extractor.py).

## Exact results (Fermat quartic, independently corroborated)

Jacobian dimensions equal the coefficients of `(1+t+t^2)^6`:
`1, 6, 21, 50, 90, 126, 141, 126, 90, 50, 21, 6, 1` (socle 12;
`R_G(6) = 141 = h^{2,2}_{prim}`).

| class | e=1 kernel | e=2 kernel | e=3 kernel |
|---|---|---|---|
| monomial `(2,2,2,0,0,0)` | 3 | 15 | 43 |
| generic rational combination | 0 | 0 | 1 |

The monomial row is predicted independently by counting quotient
monomials meeting `supp(Sigma)` (in this ring `x_i^3 = 0`), and every
returned kernel basis element is replayed through exact multiplication
and Jacobian reduction. A non-member (`x_3^2`) is verified not to
annihilate.

## Admission scope (what this does and does not prove)

- Apolarity is a **necessary** condition: a surface representing the
  class must satisfy `(I_e(Z) + Jac(G)_e)/Jac(G)_e ⊆ ker(.Sigma)`
  (the Jacobian ideal need not lie inside `I(Z)`, so the sum-ideal
  form is the correct one). A zero kernel in
  degree `e` therefore *excludes* degree-`e` equations of such a
  surface; a nonzero kernel does **not** prove a surface exists
  (parasitic apolar forms occur already in the generic degree-3 case
  above). This is a Gate-1 candidate/exclusion frontend, not Gate-3
  geometric realization.
- Filtering parasitic kernel elements needs extra certified structure
  (the associate's "Idea 2": Beilinson-monad matrix syzygies
  `B(z) A(z) = 0 mod G`, Porteous degeneracy loci, and a nonzero
  pairing against the actual cycle class). None of that is claimed here.
- The associate's set-theoretic PDE, Clifford-hexeract/Argon-10/GLOVE
  learner, detached-guidance passes and dashboard (reported
  2026-12-30, files on the associate's machine, not yet pushed to
  `rationalhodge`) are, under this lab's admission rules, candidate
  generators in the same sense as the sigmoid/Kalmár lanes: their
  reported runs consume sample points of a known carrier or assume a
  bounded-mass positive carrier, neither of which is part of the Hodge
  input. Their own stated boundary — an a priori Pass-1 degree cap for
  an arbitrary unknown `Aut(X) = {1}` variety from periods alone — is
  exactly the open geometric existence problem, so the PDE/learner
  stack does not close it. When those files are pushed, the hourly
  watch will intake and kernel-qualify the Lean modules the same way
  as the Dec30 batch; the PDE itself enters the lab only as a
  candidate-generation heuristic whose outputs must pass the exact
  gates (this extractor included) before any geometric reliance.

## Paired controls and complete-intersection certificate (2026-12-30)

For `Sigma = x0^2 x2^2 x4^2` the non-Fermat quartic
`F = sum_{i=0,2,4} (x_i^3 x_{i+1} + x_{i+1}^4)` and the Fermat quartic
give identical kernel profiles (3/15/43 in degrees 1/2/3), but the
recovered degree-1 equations cut out a plane contained in the first
quartic (`x1=x3=x5=0`, restriction exactly zero) and not in the second
(`x0=x2=x4=0`, remainder `x1^4+x3^4+x5^4`). Kernel dimensions alone
therefore never certify containment; the engine now checks it.

The positive plane carries an exact complete-intersection certificate
`F = x1(x0^3+x1^3) + x3(x2^3+x3^3) + x5(x4^3+x5^3)`, and its Jacobian
determinant `P_Z` satisfies `P_Z = -27 * Sigma` in `R_G(6)` with
nonzero socle pairing — a detecting witness for this control, verified
exactly. Rationality qualification matters: on the Fermat side the
same monomial is a Hodge character of unit-orbit size 2, so the
rational Betti class is the orbit sum, not the monomial alone.
Selecting geometric subideals of the full annihilator (whose lift is
Artinian, hence has empty projective locus) remains the open
filtering step; see the monad-syzygy item in the frontier programme.
