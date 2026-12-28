# Compact-support route to the geometric integral fundamental class

This is a proof plan with explicit outstanding kernel obligations, not a theorem receipt. It uses actual singular chains over integers throughout. The Fermat sextic fourfold has real dimension eight.

## Qualified inputs (December 28, 2026)

- Actual Fermat point-relative H8 is infinite cyclic, with the chart-independent ordered generator; all other point-relative homology vanishes (`HodgeFermatAmbientPointOrientation`).
- Actual boundary-relative cube class restricts at every interior point to the canonical translated ambient local orientation. Arbitrary positive dilation and translation are now qualified (`HodgeCubeInteriorOrientation`, `HodgeFermatAmbientCubeOrientation`, `HodgeFermatAffineCubeOrientation`).
- Actual positive-degree relative supported homology Mayer–Vietoris gluing is available on quotient representatives (`HodgeSupportHomologyGluing`); the actual open-support and literal local-pair comparison are now qualified (`HodgeSupportHomologyComparison`, `HodgeSupportHomologyLocalPair`).
- Actual positive-degree supported cohomology long exactness is independently qualified; this does not by itself prove homology fundamental class gluing.

## 1. Compact convex support in a coordinate space

For a nonempty compact convex set K in a real vector space V of dimension d, fix x in K and translate x to zero. The complement of K lies in the punctured space. Choose a large radius R with K strictly inside its ball. The radial deformation on the punctured space toward the radius-R sphere restricts to a deformation on V minus K: for a ray from x, the convex set meets that ray in an initial segment, so increasing an outside point's distance cannot enter K; decreasing a point outside the radius-R sphere stops at a radius still beyond K. Both complements therefore retract to the same sphere. The actual restriction H_i(V,V minus K) to H_i(V,V minus {x}) is an isomorphism, via the actual relative triple / chain equivalence. This argument includes degenerate rectangles and singleton faces. No interior assumption on K is needed.

## 2. Finite unions of coordinate rectangles

For a finite family of closed rectangles, any nonempty finite intersection is a compact convex rectangle, possibly degenerate. Induct on the number of rectangles, using the supported homology Mayer–Vietoris sequence for compact supports. The intersection of the last rectangle with the preceding union is a union of fewer rectangular intersections. It follows that supported homology in degrees above d vanishes, and the map from degree-d supported homology to all point-supported degree-d groups is jointly injective. Empty support has zero relative homology. For injectivity, a class restricting to zero at each point restricts to zero on each of the two subunions by induction, and the preceding intersection group in degree d+1 vanishes; the Mayer–Vietoris exactness supplies uniqueness.

## 3. Arbitrary compact coordinate support

The inclusion order of compact supports reverses the direction of relative homology restriction maps. For fixed compact K, every relative cycle is represented by a finite integral singular chain whose boundary is supported in V minus K. The finitely many boundary simplex images are compact and disjoint from K. Therefore there is an open neighborhood U of K avoiding their union. Choose a sufficiently fine finite union of closed coordinate rectangles K' with K in its interior and K' contained in U. The same chain represents a relative cycle supported on K'; it restricts to the original cycle on K.

For degree above d, finite-union vanishing proves the class on K' vanishes and hence so does the original class. For joint detection in degree d, suppose the class on K restricts to zero at each x in K. A relative boundary witness at x comprises finitely many actual singular simplices; the discrepancy chain is supported in V minus {x} and its compact image avoids a neighborhood of x. The same witness then kills the class on a sufficiently small closed box about x. Use compactness and a finite refinement by closed boxes lying in those witness neighborhoods, also avoiding the boundary support. The class on the union restricts to zero on each box, and finite-union joint injectivity kills it. Restricting to K finishes. The finite witness proof avoids presupposing a filtered-colimit theorem.

For existence in a compact subset K of a single chart cube interior, restrict the common cube class to K using actual neighborhood excision. Its images at every point of K equal the canonical local orientation by the qualified affine cube comparison. For K not contained in one chart cube, use the next step rather than assuming an enclosing cube fits its chart.

## 4. Finite chart cover and global existence

For any compact K in a Hausdorff manifold with the qualified local chart data, choose finitely many chart cube interiors covering K. Take compact pieces K_i contained in those interiors, with union K; a finite shrinking is possible using smaller closed chart cubes. Use the single-chart vanishing and joint detection from Steps 2–3, via open-neighborhood excision. Induct over the pieces. At each step the intersection is compact and is contained in the last chart interior. The two ordered local classes agree pointwise on the intersection; joint detection proves equal restrictions. Supported Mayer–Vietoris then supplies the union lift, unique because the intersection group in degree d+1 vanishes. The same induction proves degree >d vanishing and joint detection for K.

Take K equal to the compact Fermat manifold. Its complement is empty. The actual class in H8(X,X minus K)=H8(X,empty) identifies with the integral singular fundamental class in H8(X); its images at every actual point equal the qualified canonical orientation. This is the required geometric endpoint, before subsequent cap-product duality, supported Thom, Chern and Chow comparisons.

## Qualification policy

Each step must be tied to actual relative complexes, true support subsets, and genuine restriction morphisms (inclusion of complements). Do not substitute external abstract ranks or assume injectivity/vanishing for general compact K. Kernel-qualified local rank and overlap identities are prerequisites but not sufficient for the global theorem. Step 1 is now kernel-qualified by `HodgeCompactConvexSupport` and `HodgeCompactBoxSupport`: actual canonical compact convex/closed box restriction is an isomorphism in all degrees, without full-dimensionality. The finite compact chain-witness ingredient of Step 3 is also qualified by `HodgeCompactChainWitness`. The compact chart cube geometry (not the orientation-class equality yet) is qualified by `HodgeFermatCompactChartCube`. Steps 2, 3's remaining class-level continuity and finite refinement, and Step 4 remain mathematical proof obligations; this document is an implementation roadmap.
