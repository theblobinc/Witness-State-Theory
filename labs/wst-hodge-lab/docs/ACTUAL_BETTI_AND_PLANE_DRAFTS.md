# Actual singular cohomology and plane geometry — proof drafts

The qualified singular homology object in HodgeFermatSingularBetti is the starting point. These new modules are **not qualified**; no reported theorem depends on their successful compilation.

## Cohomology construction

Use the singular chain complex of the actual complex projective Fermat quotient with integral coefficients. Let C_n be its n-th chain group, d_n the differential. Define H^4 as ker(d_5^*) / im(d_4^*) and H_4 as ker(d_4) / im(d_5). For a cocycle f and cycle z the evaluation is f(z). If z is replaced by z+d_5 b, the extra value is zero by the cocycle condition. If f is replaced by f+g∘d_4, the extra value is zero by the cycle condition. Thus evaluation descends to both quotients, linearly. The draft implements this with Submodule.liftQ twice. No UCT or free-lattice assumption is needed for well-definedness; identification with the existing categorical homology and perfection of the evaluation require additional theorems.

## Linear plane vertical slice

For eta_i^6 = −1, send [u:v:w] to [u:eta_0 u:v:eta_1 v:w:eta_2 w]. Each pair cancels in the Fermat equation. The map is homogeneous and its coordinate projection onto positions 0,2,4 recovers the input vector, hence it induces an injective projective map. The draft proves continuity and defines the induced actual integral homology pushforward and natural evaluation pullback. It does not construct the orientation class of CP² or identify it with a Chow cycle class. This is the next needed step before a nonzero plane period can be bound to an actual cohomology evaluation.

## Remaining bridge

1. Establish orientation and fundamental class of the plane, Poincaré duality and compatibility with algebraic cycle classes.
2. Prove the Pham chain boundary theorem in actual singular chains, then integral basis and period normalization.
3. Identify all signed entries with geometric evaluations and verify corresponding representatives for the other cycle families.
4. Complete global projective scheme, purity, Chow rational equivalence and all kernel blocks; instantiate the qualified conditional endpoint.

No unconditional geometric theorem is claimed. General Hodge remains open.
