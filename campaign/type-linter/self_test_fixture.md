# Self-test fixture for type_lint.py v0

Planted violations (each must be flagged with the named rule) and known-clean
steps (none may be flagged). Markers are HTML comments; the scanner strips
comments before scanning.

## Planted violations

Setting the first-order deformation $\epsilon$, with $\epsilon^2=0$, equal to the small-coupling expansion in $g_s$ identifies the two backgrounds as dual. <!-- EXPECT-FLAG:R1 -->

The BRST-exact term $Q\psi$ produces a $1/\delta$ pole, and the regulator $\delta$ cancels it exactly, leaving a finite physical term. <!-- EXPECT-FLAG:R2 -->

Uniqueness in the $\alpha' \to 0$ supergravity limit lifts back to the full string theory, so the vacuum is unique there as well. <!-- EXPECT-FLAG:R3 -->

Shrinking the radius while pinching the handle, $q \to 0$, and taking $\alpha' \to 0$ in either order gives the same double limit. <!-- EXPECT-FLAG:R4 -->

The ultraviolet divergence cancels against the infrared volume divergence, leaving a finite answer. <!-- EXPECT-FLAG:R5 -->

We use $\log(ab) = \log a + \log b$ throughout the computation. <!-- EXPECT-FLAG:R10 -->

The projector is a dimensionless factor here, so it multiplies the amplitude as the number $1$. <!-- EXPECT-FLAG:R8 -->

The boundary term is dropped, and the remaining integral over the open space is finite. <!-- EXPECT-FLAG:R12 -->

## Known-clean steps

The deformation satisfies $\epsilon^2 = 0$, so the truncated jet keeps only the first-order term. <!-- CLEAN -->

The flat term $e^{-c/g}$ is invisible to the perturbative series at every order. <!-- CLEAN -->

The BRST-exact state $Q\psi$ vanishes in the physical inner product. <!-- CLEAN -->

In the limit $\alpha' \to 0$ the massive tower decouples from the massless sector. <!-- CLEAN -->

With the sheet index $k$ fixed and the cut placed along the negative real axis, $\log(ab) = \log a + \log b$ holds on this sheet. <!-- CLEAN -->

The boundary term is retained under the stated falloff conditions and carried through the computation. <!-- CLEAN -->

Holding the ultraviolet scale fixed, the finite part is extracted by the stated subtraction. <!-- CLEAN -->
