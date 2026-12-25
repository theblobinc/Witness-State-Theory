# Composed evidence, resonance decay and dynamical obstructions

**Purpose and scope.** The mathematical witness apparatus must distinguish a constraint on admissible evidence from a new law of nature. This chapter develops a compositional inference fragment, applies it to a physical string rate, computes an absorptive contribution of the first massive level, and isolates restrictions on microscopic stabilization. The radius ansatz S and the neutral potential D are retained as clearly identified trial hypotheses. The chapter also constructs a tree-level interaction identity and the open string field theory tachyon-vacuum homotopy. No new microscopic vacuum of the circle or independent fundamental witness law is asserted.

# 11.1 Compositional evidence for quantitative claims

## 11.1.1 Scoped judgments, dependencies and acceptance

Let an interpretation $\mathfrak M$ consist of the specified carrier, domains, parameters, observables and trusted mathematical rules. A context $\Gamma$ fixes the observable definitions and domain hypotheses, not merely a human-readable title. Write $\Gamma\vdash o\in I$ for the assertion that the real observable $o$ lies in the closed rational interval $I=[l,u]$ under every interpretation satisfying $\Gamma$. The scope includes units, external state labels, approximation order and pole prescription whenever applicable. A dimensionless normalization of a physical quantity is a distinct observable and is not a unit conversion inferred from equal strings.

An evidence graph is a finite directed acyclic graph with ordered incoming edges. Each node contains a rule identifier, references to antecedents, a claim with its exact context and a rule-specific payload. A leaf may be an exact rational constant, or the result of a terminating scoped analytic checker. For this fragment an accepted leaf is sound by the mathematical theorem declared for its rule. A leaf that calls an untrusted checker or that lacks a satisfied side condition has status unknown, not accepted. For a graph with shared dependencies the same checked node is reused; it does not become two independent observations. The evidence family $\Pi$ of Section 1.1.5 can contain the graph and the root claim; its replay record names the grammar, rules, and executable checker. Acceptance is recomputation, not a vote over claimed statuses.

For addition and multiplication the real interval operations are

$$[l,u]+[a,b]=[l+a,u+b],\qquad [l,u][a,b]=[\min(la,lb,ua,ub),\max(la,lb,ua,ub)].\tag{11.1}$$

For $0\notin[a,b]$, inversion gives $[1/b,1/a]$, and multiplication by this interval encloses division. If the denominator interval contains zero the rule cannot be used, even if a separate argument could prove the observable nonzero. For a nonnegative interval the square rule is $[l^2,u^2]$; for a nonpositive interval it is $[u^2,l^2]$; for an interval straddling zero it is $[0,\max(l^2,u^2)]$. Taking a root claim to be the intersection of two bounds for the *same* observable in the *same* context is valid if the intersection is nonempty. An empty intersection means the accepted assumptions or implementation are inconsistent; it is not a certificate of arbitrary physical conclusions.

A transport rule requires a declared, verified relation between the source and target observable; for instance a unit conversion by a positive exact constant $c$ maps $[l,u]$ to $[cl,cu]$. A bijection between record types alone cannot transport an inequality. A conjunction rule may combine distinct claims in a common context (or a context whose hypotheses entail both), but neither implication nor independence is inferred from the existence of two records. A general analytic continuation rule does not exist in this fragment: agreement within a finite real interval error does not bound a continued value. For example $f_N(z)=\epsilon z^N$ obeys $|f_N(x)|\le\epsilon$ for $|x|\le1$, yet $f_N(2)=\epsilon2^N$. Continuation requires a separately justified analytic operator norm or analytic-domain bound, plus a prescription for poles. The graph must record that hypothesis as a dependency.

**Proposition 11.1 (sound scoped composition).** Suppose each admitted leaf rule is sound in its declared context, each internal node is accepted only after its typed inputs and side conditions have been validated, and its rule is one of the interval, conjunction, or verified transport rules above. Every accepted root is true in every interpretation satisfying its declared context. This includes approximate interval conclusions, not claims of exact equality unless the interval is a singleton.

*Proof.* Order the finite acyclic graph topologically. Soundness of the leaves is an input. Assume all the antecedent claims of a node hold. For addition, the least and greatest sums are endpoint sums; multiplication is bilinear and its extrema over a rectangle occur at corners. Inversion is decreasing on each connected interval not containing zero. The square extrema follow from monotonicity on each half-line. Intersection and conjunction follow from both premises; verified transport follows by its stated map. Each rule therefore preserves truth in the context, and induction gives the root. A shared ancestor is used as the same proposition throughout, so no independence premise was used. This is a soundness result relative to the trusted leaf semantics, not a proof of the analytic leaf theorem by the graph itself. $\square$

A bounded graph format also admits a terminating validator: process a node only after all preceding required nodes, check exact scope, validate its rule and recompute its interval, then compare the declared conclusion. Reject forward references, extra or missing fields, cycles, mismatched observables and forged endpoints. A resource policy may reject excessively large records; rejection of a valid but unsupported argument is not falsification of its conclusion. A checker is incomplete by design for analytic methods outside the registered fragment.

## 11.1.2 Statistical statements and declared loss

The interval in an exact analytic judgment has deterministic coverage, whereas a statistical interval must name a probability space or sampling model. Let events $E_j$ mean that their individual interval claims cover their observables, and suppose under one declared joint model $\Pr(E_j^c)\le\epsilon_j$. The union bound gives

$$\Pr\left(\bigcap_{j=1}^m E_j\right)\ge1-\sum_{j=1}^m\epsilon_j.\tag{11.2}$$

On this intersection the deterministic composition rules apply. Thus a composed claim has failure probability at most $\min(1,\sum_j\epsilon_j)$ over its distinct statistical leaves. If a leaf is reused in a graph, the same event is counted once. To prove the formula, the indicator of a union is bounded by the sum of its indicators; take expectations. No independence is needed. Multiplication of confidence levels, by contrast, needs independence or a justified conditional model. Neither a posterior probability nor a frequentist coverage guarantee may be reinterpreted as the other. This establishes a semantics for declared loss in a common probability model; the executable fragment below uses deterministic rational enclosures only and does not verify experimental likelihoods or implement statistical inference.

# 11.2 A composed string-rate witness and a physical exclusion

Use the exclusive KK threshold process of Section 10.5.1, at fixed background and $0<x=\alpha'_EM^2<1$. The observable is the dimensionless rate $Y=k^{(0)}/(\kappa_9^4 M^7)$ for the specified dilaton polarization, not a thermal coefficient. Its trusted identification is (10.18), including the sphere-amplitude normalization of Section 10.5.1.1:

$$Y(x)=\frac{81}{24576\pi^3}F(x)^2,\qquad F(x)=\frac{\Gamma(1-x)}{\Gamma(1+x)}\left[\frac{\Gamma(1+x/2)}{\Gamma(1-x/2)}\right]^2.\tag{11.3}$$

The gamma product is positive here. Use the convergent expansion of $\log\Gamma(1+t)$ for $|t|<1$ (obtainable by expanding the Euler product; the absolutely convergent terms of degree at least two justify summation). The linear Euler-constant terms cancel and the even terms cancel between the two signs. Consequently

$$\log F(x)=2\sum_{\substack{j\ge3\\j\ {\rm odd}}}\frac{\zeta(j)}{j}(1-2^{1-j})x^j.\tag{11.4}$$

For integers $j\ge3$, $1\le\zeta(j)\le1+1/(j-1)\le3/2$ by the decreasing-integral comparison. Therefore the first term alone gives $\log F(x)\ge x^3/2$; the coefficient of every higher power is at most one, hence $\log F(x)\le x^3/(1-x)$. For $U=x^3/(1-x)<1$, use $e^y\ge1+y$ for $y\ge0$, and $e^U=\sum U^k/k!\le\sum U^k=1/(1-U)$. This produces rational endpoints without a numerical evaluation of gamma functions:

$$1+x^3/2\le F(x)\le(1-x^3/(1-x))^{-1}\quad(0<x<1,\ U<1).\tag{11.5}$$

The upper restriction is a sufficient certificate condition, not an amplitude singularity. At $x=1/2$, or $R/\ell_s=\sqrt2$ for the unit KK mode, the interval is $[17/16,4/3]$. The ratio to the field-theory threshold rate at the same mass and coupling is $Y/Y_{\rm FT}=F^2$. In particular it cannot be at most $9/8$, since $289/256>288/256=9/8$. This is an exact exclusion of a proposed upper bound for a concrete string process; it is not a new string interaction, nor an exclusion of an observed cosmological parameter. The lower bound remains valid for all $x\ge1/2$ below the first pole, without the upper-certificate condition.

The complete graph also encloses the absolute normalized rate $Y$. Take the beta-factor leaf of Section 10.7 (equal to $\pi$ under the trusted analytic identification). At $N=128$, let its endpoints be $L_\pi=S_{128}$, $U_\pi=S_{128}+4/257$. Both are positive. Combining the two analytic leaves through the square, cube, reciprocal, product and exact constant rules gives

$$\frac{81(17/16)^2}{24576U_\pi^3}\le Y(1/2)\le\frac{81(4/3)^2}{24576L_\pi^3}.\tag{11.6}$$

**Proposition 11.2 (composed physical rate enclosure).** Under the fixed-radius Type II sphere benchmark and the trusted identifications in (11.3) and Section 10.7, the record produced by `verify_composed_witness.py` establishes (11.6) and rejects the alternative assertion $Y/Y_{\rm FT}\le9/8$ at $x=1/2$.

*Proof.* Equation (11.4) and the comparison inequalities establish the gamma leaf (11.5); Section 10.7 establishes the beta leaf. Their domains and the positive denominator are checked before multiplication and inversion. The exact constant $81/24576$ and the identities in (11.3) bind the root to the physical observable. Proposition 11.1 gives the interval and the rational inequality $289>288$ excludes the alternative bound. The record contains the original beta evidence rather than a guessed decimal value of $\pi$. $\square$

The checker uses a fixed, typed dependency graph for this physical claim: the context binds $x$, external polarizations, perturbative order, frame and normalization. It recomputes both leaf bounds, the intermediate intervals and the exclusion comparison, and validates canonical rational endpoints. It does not accept a graph with an arbitrary name attached to an interval. The two analytic identifications and the sphere amplitude are trusted mathematical/physical inputs; they are not compiled proofs. This instance makes the apparatus an instrument for exclusion and uncertainty propagation, without claiming an independent empirical consequence of a new law. The exclusion is a consequence of ordinary string dynamics, made mechanically auditable through the witness calculus. No measurement at this radius or accessible experimental test is asserted.

# 11.3 A microscopic absorptive operator at the self-dual resonance

## 11.3.1 Neutral two-dilaton contribution

In the benchmark of Chapter 8, let $s_0=4M^2$ be the bare mass squared of the first neutral massive level at the self-dual radius. Use a finite positive physical carrier for this level in the conventional tachyon-free Type II theory; the existence and analytic normalization of this carrier and the cut theorem are the reference inputs of Sections 10.1 and 10.5, not conclusions about the neutral EFT D. Write $g(u)$ for the vector of three-point couplings to an outgoing pair of identical neutral ten-dimensional dilaton polarizations with momenta in opposite directions $u\in S^7$. The residue of the four-neutral-dilaton amplitude is, by physical factorization,

$$g(v)^\dagger g(u)=\kappa_9^2s_0^2 P(u\cdot v),\qquad P(z)=\frac{(3+z^2)^2}{16}.\tag{11.7}$$

This relation fixes the Gram kernel, not the coordinates of the coupling vectors in an arbitrary degenerate-level basis. Define the absorptive operator for just that decay channel, with the convention $W=-\operatorname{Im}\Sigma$ in the dressed inverse propagator of Section 10.5.3. The two-particle cut contains the identical-particle completeness factor $1/2!$, and $2W$ is the cut. Thus for normalized angular measure $d\omega=d\Omega_7/\Omega_7$,

$$W_{00}=\frac{\Phi_2^{(9)}(s_0)}4\int_{S^7} g(u)g(u)^\dagger\,d\omega(u).\tag{11.8}$$

In particular $W_{00}$ is positive semidefinite. If $G:L^2(S^7,d\omega)\to\mathcal H_{s_0}$ maps $f$ to $\int g(u)f(u)d\omega$, its adjoint is contraction with $g$. The nonzero spectra of $GG^\dagger$ and $G^\dagger G$ coincide, by mapping an eigenvector of positive eigenvalue with $G$ or $G^\dagger$. The latter is the integral operator of (11.7).

For real spherical harmonics on $S^7$ orthonormal in normalized measure, the addition theorem reads $\sum_{m=1}^{h_l}Y_{lm}(u)Y_{lm}(v)=h_l C_l^3(u\cdot v)/C_l^3(1)$, with $h_l=\binom{l+7}{7}-\binom{l+5}{7}$ (the second binomial is zero for $l<2$). This follows by rotation invariance of the reproducing kernel and evaluating at coincident points, where its constant value integrates to its dimension. The dimensions $h_0,h_2,h_4$ are $1,35,294$. Combining the expansion (10.19b) with $C_2^3(1)=21$ and $C_4^3(1)=126$ gives the following nonzero eigenvalues of the partial absorptive operator:

| Harmonic degree | Multiplicity | Eigenvalue divided by $\kappa_9^2 M^9/(768\pi^3)$ |
|---|---:|---:|
| 0 | 1 | $783/1280$ |
| 2 | 35 | $13/1280$ |
| 4 | 294 | $1/8960$ |

Here $\Phi_2^{(9)}(4M^2)=M^5/(3072\pi^3)$ and $s_0^2=16M^4$, so the factor in (11.8) is exactly $\kappa_9^2 M^9/(768\pi^3)$. The weighted sum of the three rational eigenvalues is one, agreeing with $P(1)=1$ and the trace of (11.8). The rank is 330. This rank counts the subspace seen by this one decay channel; it is not the degeneracy of the entire first massive string level.

**Proposition 11.3 (partial absorptive spectrum).** Subject to the stated physical pole and cut normalization, the neutral two-dilaton channel fixes the positive operator spectrum above on its coupling image, with zero action on the orthogonal complement. The full absorptive matrix, if evaluated at the same bare shell and to the same order, satisfies $W_{\rm total}\succeq W_{00}$, because each additional open physical channel contributes a positive Gram integral. In particular at least 330 eigenvalues of $W_{\rm total}$ are positive and its trace is at least $\kappa_9^2 M^9/(768\pi^3)$.

*Proof.* The addition theorem diagonalizes $G^\dagger G$ as above. Nonzero eigenvectors map to the coupling image and exhaust it. Each cut adds a sum of positive outer products, so the difference is positive semidefinite; the trace and rank bounds follow, or equivalently the variational eigenvalue principle gives the ordered eigenvalue bounds. $\square$

Dividing a partial eigenvalue by $m_R=2M$ has width units, but does not identify a physical pole width unless the complete mass and absorptive matrices and the residue normalization are diagonalized consistently. Other open channels include other polarizations and charged pairs where allowed. The real shift is not fixed by this Gram kernel. The charged threshold coupling has the mixed residue $9\kappa_9^2M^4$ against the neutral pair; by rotational invariance it couples only to the neutral scalar harmonic at threshold, though it may also have components invisible to that channel. The nonzero neutral scalar eigenvalue guarantees a nonzero partial damping contribution, not a closed one-dimensional invariant subspace of the full self-energy. Thus (11.8) is microscopic one-channel information on the matrix, not a finite inclusive rate at the equilibrium radius.

## 11.3.2 When a narrow shifted resonance invalidates the bare thermal estimate

A separate precise result concerns the one-pole model, not the full string matrix. Retain a scalar mass shift $\Delta$ and $w=m_R\Gamma>0$ constant in a small energy window, hold the smooth threshold numerator fixed, and introduce $y=p^2/(MT)$, $d=\Delta/(4MT)$, $e=w/(4MT)$. The Maxwell measure becomes $y^3e^{-y}dy/6$. For a cutoff $p_c$ the integral is truncated at $y_c=p_c^2/(MT)$; extending the smooth local-pole model to infinity defines the mathematical comparison function

$$I(d,e)=\frac16\int_0^\infty\frac{y^3e^{-y}}{(y-d)^2+e^2}\,dy,\qquad \langle k\rangle_{\rm model}=\frac{KM^2}{16T^2}I(d,e).\tag{11.9}$$

At $d=e=0$, $I=1/6$, recovering (10.19c). At $d\le0$ and $e\ge0$ the denominator is at least $y^2$, so dominated convergence gives this bare limit as both parameters vanish. More generally if $|d|\le C e$ for a fixed finite $C$, then $y^2\le2(y-d)^2+2d^2\le2\max(1,C^2)[(y-d)^2+e^2]$. The integrable majorant is a constant times $ye^{-y}$, proving the same limit along any such path. No interchange of the limits is justified merely by $|d|,e\ll1$.

For fixed $d>0$ the Poisson kernel $e/[(y-d)^2+e^2]$ tends weakly to $\pi\delta(y-d)$ on the positive axis. A direct proof splits into $|y-d|<\eta$ and its complement: the latter is bounded by $e/\eta^2$ times the integrable numerator; on the former uniform continuity bounds the difference between the numerator and its value at $d$, and the integral of the kernel tends to $\pi$. Consequently

$$\lim_{e\downarrow0} e I(d,e)=\frac{\pi}{6}d^3e^{-d}\quad(d>0).\tag{11.10}$$

A positive shift can yield a contribution proportional to the inverse width even when the shift is small compared with the thermal scale. For sequences $d\to0^+$, $e/d\to0$ the contribution from $|y-d|\le e$ alone is bounded below by a positive constant times $d^3/e$ for sufficiently small $d$. Indeed $y\ge d/2$, $e^{-y}\ge e^{-2d}$, and the denominator is at most $2e^2$ on an interval of length $2e$. Thus the often invoked double hierarchy $|\Delta|,w\ll MT$ is insufficient by itself; the ratio of shift to width matters. This is a proved obstruction to inferring the interacting rate from a bare Maxwell moment. It does not establish either hierarchy for the actual compactified string spectrum, whose real self-energy and inclusive channels remain necessary. The full interacting $k_i$ at $\rho=0$ is still not known here.

# 11.4 Vacuum ansatz, source scaling and controlled obstructions

## 11.4.1 A restricted class of microscopic classical sources

The flat supersymmetric circle benchmark has an exact radius modulus. S in Chapter 8 is a balanced-radius ansatz, not a principle forced by evidence or duality. The formalism does not turn an admissible record into a dynamical vacuum-selection law. D is a neutral trial EFT, not a potential on the exact supersymmetric family. The following analysis asks whether adding specified microscopic ingredients, rather than stipulating a function of the moduli, can supply a joint minimum.

Retain the product circle ansatz of Section 8.6 in string frame, with $R=\ell_s e^\rho$, constant scalars and nine-dimensional Einstein conversion $\sqrt{-g_{9,S}}=e^{18\phi_9/7}\sqrt{-g_E}$. For a positive RR kinetic term in the conventional Type II string-frame action, the factor multiplying its squared field strength has no $e^{-2\Phi}$. A circle RR one-form field strength with fixed axion monodromy, $F_1=q\,d\theta$, has squared norm $q^2/R^2$. In massive IIA the Romans mass is a zero-form $F_0=m$. The corresponding local potential terms at fixed charge are proportional to

$$V_{F_1}=C_1 e^{18\phi_9/7-\rho},\qquad V_{F_0}=C_0 e^{18\phi_9/7+\rho},\qquad C_i\ge0.\tag{11.11}$$

The first uses $R\times R^{-2}$ and the second $R\times1$ in the circle integration. These are separate alternative Type II descriptions, not a simultaneous F0 and F1 background on one circle. Flux quantization and any required monodromy or orientifold projections are further conditions; neither flux is part of benchmark B. A spacetime-filling D8 or O8 localized on the circle has the string-frame tension term $T\,e^{-\Phi}\sqrt{-g_{9,S}}$ and hence $V_{8}=C_8 e^{11\phi_9/7-\rho/2}$ with sign inherited from its tension. For a mutually BPS D8/O8 system, RR charge and tension are proportional with the same choice of orientation and units; on an unwarped constant-scalar truncation in which total charge vanishes, the net localized tension term cancels. This is an algebraic statement about that truncation, not a solution of the localized field equations: discontinuous $F_0$, warping, orientifold charges and local boundary conditions require separate treatment. It cannot be used to rule out all orientifold backgrounds. These terms demonstrate why merely naming flux does not produce the negative intermediate coefficient of Proposition 10.5.

Positive RR terms belong to the class of Proposition 10.3. If either is nonzero and the remaining terms are dilaton-flat or have nonnegative coefficients and positive slopes, a joint stationary point is impossible. A net negative tension term, different exponent or warping is an escape from that class, not automatically a stationary solution. In particular the coefficient of a genus contribution is not necessarily nonnegative; positivity of its dilaton exponent alone is not the same-sign hypothesis. The restriction does not prove that every perturbative string potential is impossible.

## 11.4.2 Control criterion including nonperturbative corrections

Let the leading nonzero vacuum term in a patch be $V_L=e^{a\phi_9}F(\rho)$, $a>0$, and write all remaining terms as $E(\rho,\phi_9)$, allowing arbitrary signs, higher genus or nonperturbative corrections. Suppose $F$ is nonzero throughout the patch and the asserted control includes the derivative bound $|\partial_{\phi_9}E|\le\eta a|V_L|$ with $0\le\eta<1$. Then

$$|\partial_{\phi_9}V|\ge(1-\eta)a|V_L|>0.\tag{11.12}$$

If instead the control is the energy bound $|E|\le\eta |V_L|$, then $V$ cannot vanish. These statements follow directly from the reverse triangle inequality. Both allow either sign of $F$, and neither depends on a finite genus expansion. They clarify the difference between a small correction to an energy and a small correction to its derivative.

For an explicit nonperturbative subclass, put $z=e^{\phi_9}$ and consider a finite number of terms $E_j=e^{b_j\phi_9}A_j(\rho)\exp[-c_j/z^{p_j}]$, with $c_j,p_j>0$, real $b_j$ and bounded coefficients in a compact radius patch on which $|F|\ge f_0>0$. Their dilaton derivatives are $(b_j+c_j p_j z^{-p_j})E_j$. After division by $a|V_L|$ each ratio is bounded by a constant times a power of $z$ times $\exp[-c_j/z^{p_j}]$. As $z\to0^+$ this tends to zero for every finite power (substitute $t=z^{-p_j}$ and use the exponential series). Therefore sufficiently weak coupling in that patch satisfies (11.12) regardless of the signs of the instanton coefficients. Higher perturbative powers with uniformly bounded coefficients and derivatives satisfy the same relative bound when small enough; an infinite asymptotic series cannot be assumed uniformly bounded.

**Proposition 11.4 (controlled single-leading-source obstruction).** A nonzero leading term of the specified form cannot have a stationary dilaton where all competing derivatives obey the relative bound in (11.12). In particular finite exponentially suppressed corrections of the above form cannot stabilize it at sufficiently weak coupling on the compact patch. A zero-energy point also requires failure of any strict leading-energy dominance bound. The proof is the inequality and weak-coupling limit just derived. This obstruction is stronger than the positive-source result but remains a control-region theorem. It does not cover a vanishing leading term, cancellations between comparably sized derivatives, racetrack effects with appropriately tuned small leading terms, an infinite uncontrolled series, or backgrounds with new fields and geometry. $\square$

The conditional example of Section 10.6.1 evades this theorem by construction, with contributions comparable in the vacuum equations. A microscopic model would have to provide both this competition and control over neglected terms. The flat circle with 32 supercharges does not itself supply those ingredients. Neither a flux compactification with all constraints solved nor a nonperturbative superpotential generating D is obtained here. In particular the evidence graph cannot infer a vacuum law by selecting the background with the easiest proof.

# 11.5 Interacting BRST identities from open string field theory

## 11.5.1 Classical action and tree Ward cancellation

Use the conventional Witten open bosonic string field theory [11R1] on a fixed conformal background, with associative star product (written by juxtaposition), nilpotent degree-one derivation $Q$, and a cyclic BPZ trace $\operatorname{Tr}$ nonzero at ghost number three. On the common product domain, $\operatorname{Tr}(QA)=0$ and $\operatorname{Tr}(AB)=(-1)^{|A||B|}\operatorname{Tr}(BA)$. The action for an odd ghost-number-one field is

$$S[\Psi]=-\frac1{g_o^2}\operatorname{Tr}\left(\frac12\Psi Q\Psi+\frac13\Psi^3\right).\tag{11.13}$$

Vary it using the trace and BRST derivation to obtain $\delta S=-g_o^{-2}\operatorname{Tr}[\delta\Psi(Q\Psi+\Psi^2)]$. Write $E=Q\Psi+\Psi^2$. Since $Q(\Psi^2)=(Q\Psi)\Psi-\Psi Q\Psi$, one has $QE+[\Psi,E]=0$. This Bianchi identity yields invariance under $\delta_\Lambda\Psi=Q\Lambda+\Psi\Lambda-\Lambda\Psi$ for even gauge parameter $\Lambda$. At the algebraic BV level extend the field to all ghost grades with coefficients of complementary Grassmann parity, so the total field is odd. When the BPZ trace defines the nondegenerate odd symplectic pairing and products are defined, the Hamiltonian vector field of (11.13) is the graded Maurer--Cartan vector field. Its square vanishes: regarding the field-space differential $s$ as odd and anticommuting with $Q$, $s^2\Psi=-Q(s\Psi)+(s\Psi)\Psi-\Psi(s\Psi)=0$ for $s\Psi=Q\Psi+\Psi^2$. The BV bracket then has zero Hamiltonian vector field for $(S,S)$ by graded Jacobi; its constant is zero at the origin. This is the classical master equation on the declared cyclic algebra, not the quantum master equation or a construction of the measure on all string fields.

At tree level in Siegel gauge, on the regular off-shell intermediate carrier with $L_0\ne0$, the strip operator is $h=b_0/L_0$. The BRST identity $\{Q,b_0\}=L_0$ gives $Qh+hQ=1$; the Schwinger representation of $1/L_0$ follows first for positive real part of $L_0$, followed by the declared analytic continuation. For ordered ghost-number-one BRST-closed open-string states $a,b,c,d$, the two planar cubic diagrams have the cyclic expression (suppressing the common coupling and external conventions)

$$\mathcal A_4(a,b,c,d)=\operatorname{Tr}(ab\,h(cd))+\operatorname{Tr}(bc\,h(da)).\tag{11.14}$$

Take $a=Q\lambda$ with $|\lambda|=0$ and the other states closed. The first term is $\operatorname{Tr}(Q(\lambda b)h(cd))=\operatorname{Tr}(\lambda bcd)$ because $\lambda b$ is odd and $Qh(cd)=cd$. The second uses $dQ\lambda=-Q(d\lambda)$, hence is $-\operatorname{Tr}(bc\,d\lambda)+\operatorname{Tr}(bc\,Qh(d\lambda))$. The last term vanishes because $Q(bc)=0$ and the trace of a BRST derivative is zero. Cyclicity for even $\lambda$ cancels the first two terms. This derives the Ward identity directly from the cubic action and its propagator; it is the cancellation of the adjacent boundaries of the two ordered strip diagrams. The argument assumes the propagator and trace exist on these products and that both intermediate operators are off their poles. Meromorphic continuation then gives decoupling of the corresponding residues wherever defined. For a simple pole, the strip propagator residue is $b_0$ times the projection to the on-shell level, with the conversion from $L_0$ to the chosen invariant included; its stationary BRST pairing is the one used in Proposition 10.1. Thus in this tree-level open bosonic SFT carrier the relevant sewing and Ward ingredients have an action-level origin rather than being independent hypotheses. A proof of the complete worldsheet moduli-cell coverage and analytic equivalence, all loop Ward identities, and tachyon-free scattering about a stable background is not supplied by this four-point cancellation. Open bosonic perturbation theory is about an unstable brane.

## 11.5.2 A nontrivial tachyon-vacuum homotopy

On the wedge-state subalgebra of open bosonic SFT consider the standard analytic Erler--Schnabl solution [11R2]. Its admissible domain is the one where wedge-state products, the inverse $f=(1+K)^{-1}$ and the BRST action are defined, with the usual Schwinger prescription $f=\int_0^\infty e^{-t}e^{-tK}dt$. Use $[K,B]=0$, $B^2=c^2=0$, $Bc+cB=1$, $QK=0$, $QB=K$, $Qc=cKc$. These are reference algebraic identities; the following is an explicit calculation within them. Define

$$A=Bf,\qquad \Psi=(c+cKBc)f=c-cKc A.\tag{11.15}$$

Since $A^2=0$, $QA=Kf=1-f$. Also $Q(cKc)=cKcKc-cKcKc=0$, so $Q\Psi=cKcf$. Compute $\Psi A=cA=cBf$. For the reverse order,

$$A cKc A=Bf cKc Bf=Bf(cK-Kc)f.\tag{11.16}$$

Indeed $cB=1-Bc$ and $BfcKB=BfK$; only $B,K,f$ have been commuted. It follows that $A\Psi=Bfc-Bf(cK-Kc)f=Bf(1+K)cf=Bcf$. Hence $\Psi A+A\Psi=f$. Finally $\Psi^2=(c-cKcA)\Psi=-cKcA\Psi=-cKcBcf=-cKcf$, using $cBc=c$. This proves $Q\Psi+\Psi^2=0$ in the given algebra. With the shifted differential $Q_\Psi X=QX+\Psi X-(-1)^{|X|}X\Psi$,

$$Q_\Psi A=Kf+f=1.\tag{11.17}$$

For any $Q_\Psi$-closed $X$ for which $AX$ lies in the domain, $Q_\Psi(AX)=X-AQ_\Psi X=X$. Thus the shifted cohomology is trivial on that domain. This is the open tachyon vacuum, where a disappearance of open-string physical states is expected; it is not a stable open-string scattering spectrum. The analytic solution and its brane tension cancellation are established in [11R2]; the energy integral and domain-completion theorem are not re-proved here. Closed-string tachyon condensation and a quantum superstring BV measure remain separate. This calculation is nevertheless an interacting homotopy on a nontrivial solution, rather than a shift of a quadratic tachyon mass.

# 11.6 Scope of the remaining physical problem

The witness evidence rules give sound scoped composition and a physical exclusion within an established amplitude law. They do not fix which action nature realizes. A physical law selecting a unique radius or generating D must supply its own microscopic degrees of freedom, interaction and observable consequences. The restricted source analysis rules out certain controlled mechanisms, not every compactification. A partial absorptive matrix and the shifted thermal limit prove why one exclusive pole is insufficient for a finite inclusive thermal coefficient. The real and imaginary mixing matrices over the entire degenerate level, with the appropriate compact loop prescription, remain necessary. A bound on the rate at a different radius cannot be substituted into the self-dual gas model.

The algebraic BV and tree Ward calculations do not establish a global all-genus contour proof or a nonperturbative definition of the circle theory. The two-loop metric coefficient still requires a direct counterterm derivation. General interacting RNS, heterotic and Type I amplitudes and compactifications with genuine multi-field stabilization are not constructed by these additions. The exact Type II circle and its protected duality relations remain benchmarks, not a nonperturbative definition of D. The evidence graph can validate only its registered rules; it cannot certify arbitrary analytic continuation, empirical likelihoods or new dynamics. The Lean source for the composition fragment is supplied separately; compilation must be demonstrated before claiming kernel verification.

# 11.7 References

- [11R1] E. Witten, *Non-commutative geometry and string field theory*, Nucl. Phys. B 268 (1986) 253–294, DOI: 10.1016/0550-3213(86)90155-0.
- [11R2] T. Erler and M. Schnabl, *A simple analytic solution for tachyon condensation*, JHEP 10 (2009) 066, arXiv:0906.0979, DOI: 10.1088/1126-6708/2009/10/066. The wedge-state solution and algebra are reference inputs.
- [11R3] A. Sen, *One loop mass renormalization of unstable particles in superstring theory*, JHEP 11 (2016) 050, arXiv:1607.06500, DOI: 10.1007/JHEP11(2016)050. The physical matrix cut prescription is a reference input.
- [11R4] J. Polchinski, *String Theory*, Vol. 2, Cambridge University Press (1998), Type II low-energy actions, RR fields and D-branes. The source terms in Section 11.4 use conventional string-frame leading tensions and kinetic terms.
- [11R5] NIST Digital Library of Mathematical Functions, §5.7, gamma-function series and Euler product, https://dlmf.nist.gov/5.7 .
