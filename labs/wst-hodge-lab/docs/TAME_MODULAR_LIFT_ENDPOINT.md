# Determinant-free endpoint for the tame rank route

27 December 2026. The large-minor endpoint currently proves integral Chow surjectivity by extracting determinant annihilators from two literal square matrices. The smaller tame-character route instead naturally proves independence of projected cycle classes. This note isolates the alternative **interface from that rank result to integral saturation**, distinct from the direct-sum character proof or the individual kernel block qualification.

## 1. Modular independence is sufficient; no integral basis of the cycle lattice is needed

Let $H_\mathbb Q\subset\mathbb Q^J$ be the actual rational Hodge space in integral Betti evaluation coordinates, and $H=H_\mathbb Q\cap\mathbb Z^J$. Let $L\subset H$ be the subgroup of actual algebraic cycle evaluations, including the full diagonal orbit. Suppose $\dim_\mathbb Q H_\mathbb Q\le n=1752$.

Fix $p=2$ or $3$. Suppose the tame assembly proves that $n$ vectors of $L$ have linearly independent reductions in $\mathbb F_p^J$. More generally, it suffices that they are independent under a linear map from these reductions to full orbit evaluations, because independence after a linear map implies independence before it.

If some $x\in H$ reduces outside the span of those $n$ vectors, the $n+1$ reductions would be independent. Any rational relation among their integral lifts can be cleared of denominators. Dividing out the highest common power of $p$ in its nonzero integer coefficients gives an integer relation having at least one coefficient nonzero modulo $p$, contradicting the modular independence. Thus $n+1$ independent reductions would give $n+1$ rationally independent elements of $H_\mathbb Q$, impossible. It follows that **every** $x\in H$ has reduction in the span of the $n$ algebraic reductions.

This argument does not require the reduction map on an arbitrary integral Hodge lattice to be injective, and it does not require choosing an integer basis for $L$. If the tame rank is proved on full orbit coordinates, first bind those coordinates to the chosen integral Betti evaluations (including the reference coordinate); then apply the same reasoning.


### Small p-normalization lemma for the formal rank-to-cover proof

There is an especially simple way to formalize the integer relation step without tracking a global gcd. Fix one coefficient of an arbitrary integral relation. Modular independence implies every coefficient is divisible by $p$. Write each coefficient as $p d_i$. Cancellation by the nonzero integer $p$ in each integral coordinate shows the $d_i$ again form a relation. If the selected original coefficient was nonzero, its replacement is nonzero and has strictly smaller absolute value because $p>1$. Strong induction on the absolute value of **that single selected coefficient** therefore proves that every integer relation is zero. Clearing rational denominators first supplies the rational-independence conclusion. This avoids an explicit primitive-vector/gcd algorithm or maximal p-adic valuation calculation.

The [unqualified primitive-relation draft](../lean/drafts/HodgePrimitiveIntegerRelation.lean) isolates this descent. It accepts the exact divisibility consequence of modular independence as an explicit premise and proves zero integer relations in coordinate form; the rational denominator-clearing and dimension step remain to be connected in Lean. The existing group-coordinate evaluation and other active direct-sum lanes are not modified.

## 2. Coordinatewise divisibility lifts inside the saturated Hodge subgroup

Choose integer lifts of the modular scalar coefficients of $x$ in the reduced cycle span, yielding $l\in L$ such that $x-l$ is divisible by $p$ in the ambient coordinates. Define $y=(x-l)/p\in\mathbb Z^J$. Since $p y=x-l\in H$ and $H_\mathbb Q$ is a rational linear subspace, saturation gives $y\in H$. This is exactly the already qualified lemma $\texttt{integralHodge\_saturated}$.

Hence the output of the modular rank proof can be stated without a determinant as

$$\forall x\in H\;\exists y\in H:\quad x-py\in L.$$

This is the only new input required for each bad prime by the short endpoint below.

## 3. Quotient-free lifting closure

For a subgroup $L$ of any abelian group $A$, write $\operatorname{LiftsMod}(L,p)$ for the displayed property. Induction gives the stronger statement for every natural exponent $a$:

$$\forall x\in A\;\exists y\in A:\quad x-p^a y\in L.$$

If $x-p^a y\in L$ and $y-pz\in L$, their sum after scaling the latter by $p^a$ is $x-p^{a+1}z\in L$. This is a group identity, not a quotient-dimension argument.

Apply the property for prime two ten times and prime three nine times. Their combination yields, for each $x\in H$, some $z\in H$ with

$$x-2^{10}3^9z\in L.$$

The existing integral Fourier annihilator says $20,155,392H\subseteq L$, and $20,155,392=2^{10}3^9$. Hence $x\in L$. No finite quotient argument, global square-minor extraction or new determinant annihilator is required. This is equivalently the elementary fact that both primes act surjectively on a quotient killed by their product of powers.

## 4. Proposed Lean adapter

The [unqualified draft HodgeTameLiftEndpoint](../lean/drafts/HodgeTameLiftEndpoint.lean) formalizes the intended interface in terms of the existing qualified coordinate lattice, cycle-class quotient and Fourier annihilator modules. It contains:

- the generic modular lift and powers lemma;
- the 2/3-primary closure and quotient class-map surjectivity;
- coordinatewise divisibility lifting using $\texttt{integralHodge\_saturated}$;
- an endpoint that reuses $\texttt{coordinateFourierAnnihilator}$ and accepts two modular lift premises **instead of** two global $\texttt{CheckedMinor}$ objects.

The formal direct-sum proof must still deliver the modular independence witness and the rank-to-cover argument in §1; this note does not claim that work is qualified. The actual coordinate/Hodge/Chow identifications and the Fourier identity also remain premises. The new draft has no terminal compiler receipt and must not be counted as kernel progress.

This interface reduces the final theorem integration cost of the tame route even if the original large-width certificate path continues independently.
