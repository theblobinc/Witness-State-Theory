# Localized cap image via the actual small-cover comparison

**Status (2026-12-28 UTC):** classical chain-level support argument
building on the newly kernel-qualified
[actual supported relative-chain cap](../lean/HodgeSupportedSingularCap.lean).
This is a reduction for localized Thom and divisor class support, not a
proof of supported Poincaré duality or a new Lean qualification.

Let \(Z\subset X\) be closed, \(A=X\setminus Z\), and let \(U\)
be an open neighborhood of \(Z\), so \(X=U\cup A\) is an open cover.
A relative integral cochain \(\alpha\in C^p(X,A;\mathbb Z)\)
is an actual ambient cochain which annihilates the included
\(C_p(A)\); assume \(\delta\alpha=0\). The qualified cap map
kills included \(A\)-chains, because the front face of a simplex
included from \(A\) is still included from \(A\). A back face of a
simplex in \(U\) is likewise a simplex in \(U\), so cap of an
included \(U\)-chain is the inclusion of the cap of the restricted
cochain on \(U\). All these statements are chain-level, not merely
statements about supports of geometric realizations.

## 1. Localized cap of a small cycle

Write \(L=C_*(U)+C_*(A)\subset C_*(X)\), the actual small-chain
subcomplex. If the [small-to-full comparison](SMALL_RELATIVE_DEFORMATION_RETRACTION.md)
is established for this cover, any ambient homology class has a
representative cycle \(c\in L_n\) and any equality in ambient homology
between small cycles can be witnessed by a small boundary. Choose an
actual decomposition \(c=i_U(c_U)+i_A(c_A)\).
By the included-image annihilation,
\[
\alpha\cap c=i_U\big((i_U^*\alpha)\cap c_U\big).
\]
Let \(z=(i_U^*\alpha)\cap c_U\). The usual cap differential identity
and \(\delta\alpha=0\), \(dc=0\) imply \(d(i_U z)=0\).
Actual singular inclusion \(i_U\) is degreewise injective, so
\(dz=0\) already in \(C_*(U)\).

In particular the ambient cap class is not just abstractly supported
near \(Z\): it is the pushforward of the genuine local homology class
\([z]\in H_{n-p}(U;\mathbb Z)\).

## 2. Independence of the choices

**Small-chain decomposition.** If \(c=i_Uc'_U+i_Ac'_A\)
as well, then
\(i_U(c_U-c'_U)=-i_A(c_A-c'_A)\) lies in the included \(A\)-image.
Cap with \(\alpha\) kills that difference in the ambient chain
group. Injectivity of \(i_U\) implies equality of the two local
chains, not just their homology classes. This proves that the local
cap on \(L\) is a uniquely determined additive map without needing
a canonical splitting of \(L\) into summands.

**Small cycle representative.** If \(c-c'=db\) for \(b\in L_{n+1}\),
choose \(b=b_U+b_A\) under inclusions. Cap with the cocycle and apply
the cycle-level cap differential identity (with the degree-appropriate
sign). Because included \(A\)-chains are annihilated, the resulting
difference of the local cycles is the boundary of the local cap of
\(b_U\) in \(C_*(U)\), up to the usual cap sign. Injectivity of
\(i_U\) promotes the ambient boundary identity to the local identity.
The small-to-full comparison supplies such a small \(b\) whenever
two small representatives of the same ambient class are compared.

**Relative cohomology representative.** Replace \(\alpha\) by
\(\alpha+\delta\beta\) for an actual relative cochain \(\beta\)
annihilating \(C(A)\). In the ambient chain group, the cap differential
applied to \(\beta\) and \(c\) states that
\((\delta\beta)\cap c\) is a boundary, with primitive a signed
\(\beta\cap c\), since \(dc=0\). Both cap expressions are images of
the corresponding local cap of \(c_U\), by the same included-image
annihilation for \(\beta\) and \(\delta\beta\). Thus the boundary is
already in the local \(U\)-chain complex, via injectivity of \(i_U\).
This proves independence using the actual relative coboundary,
rather than an arbitrary ambient one whose primitive might not
annihilate \(A\).

Consequently, once the small-chain comparison and appropriate cap
differential identities are established, there is an actual pairing
\[
H^p(X,X\setminus Z;\mathbb Z)\times H_n(X;\mathbb Z)
   \longrightarrow H_{n-p}(U;\mathbb Z),
\]
whose pushforward to \(X\) is the ordinary ambient cap by the image
of the relative class. The local class is compatible under nested
open neighborhoods \(Z\subset U'\subset U\): use a representative
small for the cover \(U',A\), also small for \(U,A\), and invoke
independence of small representatives. No assertion is made that
these groups for arbitrary neighborhoods identify with \(H_*(Z)\)
without an additional neighborhood deformation retraction or a
supported duality theorem.

## 3. Actual target for a smooth transverse zero locus

For the actual common-zero surface of the Fermat fourfold, the
qualified local charts exhibit the ordered two normal coordinates.
In a product normal-coordinate box whose zero slice is the surface
patch, projection to the zero slice is a homotopy inverse of its
inclusion, via straight-line contraction of the normal factor.
A compatible global tubular neighborhood, or a supported gluing
argument replacing it, is still needed for the compact surface.
The localized cap pairing above is the chain-level support
prerequisite: applying it to an integral Thom generator and the
ambient fundamental class would give a local class, and the
normal orientation/fiber normalization would identify this as the
fundamental class of the actual zero locus.

The remaining formal tasks are precisely the actual small-cover
comparison, cap naturality into the included \(U\)-complex, the
degree-specific chain/cochain representative differential identities
(including the neighbors needed for coboundaries/boundaries),
the supported class pairing and the actual normal generator and
orientation compatibility. The qualified supported cap map (currently
the \((2,4)\) differential, with its general chain-level lift)
is the first of these concrete prerequisites. This note does not
establish the localized Thom or Chern identity, global duality,
geometric Chow/Betti map, or unconditional Hodge theorem.
