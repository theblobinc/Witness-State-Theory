# Euler-totient residue flux on the Fermat frontier

2026-12-28 — collaborator symmetry/projection idea, made into a finite exact certificate.

For a six-exponent vector a and conductor m, define

    A(u) = sum_i (u*a_i mod m)
    C(u,v) = sum_i floor(((u*a_i mod m)+(v*a_i mod m))/m).

A is the numerator of the usual residue age. The Fermat fourfold
combinatorial Hodge-type criterion is A(u)=3m for every unit u modulo m
(with the standard nonzero character coordinates and zero-sum condition).
This is a criterion for the rational Hodge-character orbit, not its algebraicity.

The Lean file proves the finite test is equivalent to the infinite natural
unit-multiplier condition, with exactly phi(m) representatives. The residue
flux law is

    A(u+v) + m*C(u,v) = A(u)+A(v).

The carry count obeys the additive cocycle identity

    C(u,v)+C(u+v,w) = C(v,w)+C(u,v+w).

Thus additive step compositions have no independent path-dependent
hysteresis in this model. This is not a theorem about analytic monodromy,
a non-Euclidean metric, or physical dimensions.

Even conductors need special care: two unit multipliers are odd and their
sum is even, hence not a unit. Instead take an arbitrary shift t with both
u and u+t units. If the orbit is balanced then

    m*C(u,t) = A(t).

The carry count for that shift is independent of the starting unit. This
corrects the potentially vacuous two-unit-sum formulation at all current
frontier degrees. In particular there is no additional symmetry breaker
detectable merely by choosing a different path through the same residues.

## Verified frontier

All eight orbit records in extended-chain-frontier.json have Lean-proved
balanced unit multipliers. The separate Python replay checked:
308 unit multipliers and 12,272 ordered admissible endpoint pairs.
For each record and every shift t modulo m it records A(t)/m, the number
of starting units with u+t a unit, and the common carry if one exists.
All even shifts have such endpoints; odd shifts do not for these even
conductors. The receipt preserves rather than merges those eight records;
the four geometric seeds at 70,110,114,168 are a conditional lattice
reduction from earlier work, not a consequence of this arithmetic.

Lean 4.35.0 compiled the proof, including all eight explicit finite
certificates via kernel decide, on our pinned Mathlib. The audited 14
theorems have only propext, Classical.choice, Quot.sound. No sorryAx,
native decision axiom, or geometric closure is claimed.

## Kalmár and geometry distinction

The collaborator's Euler-totient-weighted Kalmár function is already in
src/kalmar_conductor_surface_family.py: K(1)=1 and
K(n)=sum_{d|n,d>1} phi(d)*K(n/d). It constructs branch coefficients for
the K3 models. Our residue flux uses phi(m) to count unit multipliers
instead; it is not a proof that these distinct constructions agree.

An actual seashell-inspired algebraic model would need a specified
variety, action, morphism and cohomological correspondence. Rotational
appearance or a projected silhouette is insufficient. In particular,
this calculation neither creates a new non-ruling divisor on a Kalmár K3
nor supplies a nonzero exact projection on a Fermat eigenspace.

## Reproduce

From the lab root:

```sh
python3 src/audit_fermat_totient_flux.py --json-out /tmp/flux.json
cd ../../campaign/wst435/proj435
lake env lean ../../../labs/wst-hodge-lab/lean/drafts/HodgeTotientFlux.lean
```

The lean path from proj435 is three parent directories to the repository.
Compare /tmp/flux.json with witnesses/fermat-totient-flux-20261228.json.
