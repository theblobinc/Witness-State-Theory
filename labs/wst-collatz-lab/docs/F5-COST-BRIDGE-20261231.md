# F-5 — The measure-valued projection cost bridge: formulation and finite test

Dec 31, 2026 (America/Whitehorse). Work identity:
`collatz-f5-cost-bridge-20261231`. Cross-lab record: the Collatz density
branch (this tree) and the DUO Projection lab (definitions quoted with
provenance from its tree; its tree is not edited by this lane).

**Typed outcome: BRIDGE FORMULATED + FINITE-VERIFIED** — in the
task-relative, additive reading stated in §3, which is the reading the
frontier scan's proposal requires and a reading the Projection lab's
own programme already contains (the task-relative minimum
$b_{\min}(P,f)$). **The two unrestricted readings are REFUTED on named
finite instances (§4):** read with Projection's proved max-fibre
semantics, $M(\pi_R, X, C_\mu)$ equals the F-1 entrance-mass maximum
$\mathcal{M}(R)$, not the bad-union mass; read with the cardinality
cost, the priced quantities are bit counts, not masses. The bridge
therefore exists at exactly one point of the formalism, and this
record names that point, proves why the price is refinement-invariant
there, and verifies it instance by instance on the verified finite
quotient graphs.

## 1. The two cost structures, stated exactly

### 1.1 Projection side (DUO Projection lab, quoted from its tree)

The lab's primary objective is "the minimum sufficient witness
function $M(P,X,C)$: the minimum witness cost to recover or
distinguish states in an admissible domain $X$ under projection $P$
and cost function $C$. On a finite domain the bound is
$\lceil\log_2(\text{maximum fibre cardinality})\rceil$ under stated
encoding assumptions" (manuscript/main.tex, line 23). The cost
function $C$ is a parameter of the formalism; the proved core
instantiates it with cardinality. The lab's current-state head records
the proved core: "M(P,X,C) minimum-witness theory: fibre cost exactly
$\lceil\log_2|\mathrm{fibre}|\rceil$, attained by construction;
supplementary-witness construction hits $n-\mathrm{rank}$ exactly"
(STATE-CURRENT.md). Recursive refinement: "staged + reversible
composition Lean-proved; gain permanence proved;
RecursiveRefinement.lean compiled axiom-free. Greedy refinement is
NOT optimal in general — it matched the exhaustive optimum in 802/810
small cases (recorded negative result)" (STATE-CURRENT.md). The
stage cost of a refinement stage is exactly $n-\mathrm{rank}$, with
equality, and staged composition is path-independent (branch §22 scan
reading of the lab's records; H-2). The manuscript also carries a
task-relative extension, $b_{\min}(P,f)$, "treated in the programme
after this chapter's core results" (main.tex line 23; Lean:
step348_TaskRelative.lean, step379/380 TaskSupplementaryMinimum), and
its Q10 framing: the three labs' minimum problems "share one shape
without being identified… no result is transferred between labs
without re-verification in the receiving lab's terms" (main.tex
line 45). This record complies: everything below is re-verified in
the receiving (Collatz) terms, and the Projection-side statements are
quoted, not re-asserted.

Two features of the cardinality instantiation matter for what
follows. (a) The priced quantity is a **maximum over fibres**:
$M$ is governed by the single largest fibre. (b) The cost is
**logarithmic in cardinality**: splitting a fibre reduces the price
by bits, and the price of a union of fibres is not a function of the
prices of its parts.

### 1.2 Transport side (Collatz density branch, reviewed records)

Fix a threshold $R$ and the one-step signed shortcut map
$S_s(x) = (3x+s)/2$ for odd $x$, $x/2$ for even $x$ ($s = \pm 1$). The
entrance projection $\pi_R$ sends a start $n$ to the block of its
first visit to the band $I_R = [\lceil R/2\rceil, R-1]$ in the
cycle-contracted first-return quotient, or to the exit value if the
orbit never enters the band. Its fibres are the **entrance fibres**
$E_v$; $B_v$ is the basin fibre (starts whose orbit visits block
$v$); $d_v$ and $\mu_v$ are their masses (densities in the reviewed
infinite reading; exact start counts in the finite shadow). The
entrance-basin inversion is a **proved identity** (review record
docs/REVIEW-CHATGPT-AFFINE-CYCLE-ENTRANCE-20261231.md §B):
$\mu_v = d_v - \sum_{u\to v} d_u$, i.e. the basin fibre partitions as
$B_v = E_v \;\sqcup\; \bigsqcup_{u\to v} B_u$, recursing on a finite
acyclic graph. The boundary-flux formula prices a vertex set $T$:
$\mu(E_T) = \sum_{v\in T,\, F(v)\notin T} d_v \;-\; \sum_{u\notin T,\,
F(u)\in T} d_u$, where $E_T = \bigsqcup_{v\in T} E_v$.

The transport lane prices fibre unions **by mass**: the capacity
target is $\mu(E_{\mathrm{bad}}) = q(r) - q(R)$, where
$E_{\mathrm{bad}} = \bigsqcup_{y\in I_R,\, m(y)\ge r} E_y$ is the
bad-endpoint fibre union and $q$ is the never-below mass (review
record docs/REVIEW-CHATGPT-PARALLEL-CRITICAL-PATH-20261231.md §C:
the transport equation $q(r)-q(R) = \sum_{y\in I_R, m(y)\ge r}
\mu_R(y)$ holds with correct bookkeeping; the capacity hypothesis
built on it remains unproved, as that record states). The priced
quantity is a **sum over fibres** of a measure: additive over
disjoint unions, no maximum, no logarithm.

### 1.3 The mismatch (frontier scan, H-1)

The WCAS frontier scan (WCAS tree
recursive-state/crosslab-evidence/wcas-crosslab-20261231-collatz-frontier-scan.md,
H-1) matched the two sides at partition level — the inversion is the
same recursion shape as Projection's realized refinement — and named
the cost mismatch exactly: "The Projection lab's proved
minimum-witness theorem prices a witness by separation cost:
$M(P,X,C) = \lceil\log_2|\mathrm{fibre}|\rceil$ for the cardinality
cost. The transport lane's capacity target,
$\mu(E_{\mathrm{bad}}) = q(r)-q(R)$, prices a fibre union by mass
(density), not by log-cardinality. No theorem in the Projection
lab's current records prices fibres by measure. Missing witness,
named: a measure-valued cost bridge — a cost functional $C_\mu$ on
witnesses under which $M(\pi_R, \mathrm{starts}, C_\mu)$ equals
entrance mass." Frontier F-5 is that named witness. Its proposed
deciding probe: "a definition-level check on the $R=512$ quotient
(256 vertices, computed in this scan) — whether greedy and
exhaustive refinement under $C_\mu$ price the $E_t$ sets at their
exact entrance masses (14,257 and 16,875 in this scan's finite
shadow)."

## 2. Why no single price can be both — the invariant

A cost functional that restricted to both sides' prices on every
fibre system would have to satisfy, for disjoint fibres $A, B$ in
one priced family, both the measure law
$C(A\sqcup B) = C(A) + C(B)$ (transport side) and the bottleneck law
that the price of a family is its largest member's price, on a
log-cardinality scale (Projection side, proved form). These are
incompatible already on the verified finite data of §5: on the
$R=512$ quotient, the odd-vertex and even-vertex entrance families
are disjoint, their masses add ($14{,}257 + \mu_{\mathrm{even}} =
\sum_v \mu_v$), while their max-fibre prices do not (the maximum
over the union is the maximum of the two maxima, not their sum).
Any bridge must therefore choose which law the adjoined cost
satisfies. The transport side is the one that cannot move — its
quantity is a theorem-level mass, not a convention — so the bridge
adjoins the **measure** law to the $M$ formalism and reads $M$ in
the one form in which a measure price is meaningful: task-relatively,
where the priced object is a specified union of fibres.

## 3. The bridge, formulated

**Definition (measure cost $C_\mu$).** Let $\mu$ be a measure on the
start set $X$ (in the finite shadow: counting measure; in the
density reading: the basin-density measure of the reviewed records,
where it exists). For any set $A \subseteq X$ that is a union of
fibres of a refinement of $\pi_R$, set $C_\mu(A) := \mu(A)$.

**Definition (task-relative minimum under $C_\mu$).** For a vertex
set $T$ of the quotient, let $E_T = \bigsqcup_{v\in T} E_v$. A
witness $W$ (a refinement of $\pi_R$) is **$T$-admissible** if
$E_T$ is an exact union of $W$-fibres — $W$ separates $E_T$ from its
complement. Set
$M(\pi_R, X, C_\mu; T) := \min_{W\; T\text{-admissible}}
C_\mu(\text{union of } W\text{-fibres inside } E_T)$.

**Bridge statement.**
(i) *(Refinement invariance.)* For every $T$-admissible $W$, the
union of $W$-fibres inside $E_T$ is $E_T$ itself, so
$M(\pi_R, X, C_\mu; T) = \mu(E_T)$: the minimum is attained by
every admissible witness, in particular by the coarsest one. Applied
to $T = T_{\mathrm{bad}}(r, R) = \{v : m(\mathrm{rep}\, v) \ge r\}$,
the transport capacity is exactly an $M$-shaped quantity:
$\mu(E_{\mathrm{bad}}) = q(r) - q(R) = M(\pi_R, X, C_\mu;
T_{\mathrm{bad}})$.
(ii) *(Staged form.)* The entrance recursion is a staged refinement
of each basin fibre $B_v$ into the entrance fibres of its subtree.
Pricing the stage at block $v$ by the entrance mass it extracts,
$\mu_v$, the total stage cost over any complete refinement of $B_v$
telescopes to $d_v$, independent of the order in which stages are
taken (path-independence, the same property Projection's staged
composition carries, here by associativity of the measure sum over
the fixed fibre family). The boundary-flux formula of §1.2 is the
set-level form of this price: it computes $C_\mu(E_T)$ from basin
masses on the boundary of $T$ alone.
(iii) *(The witness, in DUO terms.)* A witness of the bridge is the
typed refinement tree over the quotient DAG: each node $v$ carries
the triple $(d_v, \mu_v, F(v))$ — basin mass, entrance mass,
return image — with the typed distinction the measure forces:
blocks with $\mu_v = 0$ are **pure-transport** vertices (basin mass
passes through; no start enters there), a different typed state
from a block absent from the quotient, and from an exit. The
inversion identity at each node is the node's certificate; the flux
formula at a set $T$ is the set-level certificate. §5 counts the
pure-transport blocks in the tested quotients.

**Scope.** The bridge is a definition-level identification plus
finite verification. It does **not** prove the transport capacity
hypothesis (which concerns the size of $\mu(E_{\mathrm{bad}})$, not
its price form), it does not touch density existence (the density
reading of (i) is conditional on the reviewed basin-density inputs,
exactly as the transport record states), and it transfers no
Projection theorem into the branch: Projection's proved results are
about the cardinality instantiation, and (i)–(ii) are proved here
from the measure axioms and the reviewed inversion identity, not
imported.

## 4. The refuted readings (named instances)

(i) **Max-fibre reading.** If $M(\pi_R, X, C_\mu)$ is read with the
proved core's max-over-fibres semantics, its value is
$\max_v \mu_v$ — which is the F-1 entrance-mass maximum
$\mathcal{M}(R)$, a different branch quantity (branch §24/F-1). On
the scan's $R=512$ quotient: $\max_v\mu_v = 891$ starts against
$\mu(E_{\mathrm{odd}}) = 14{,}257$ and $\mu(E_{\mathrm{uq}}) =
16{,}875$. The scan's phrase "$M(\pi_R, \mathrm{starts}, C_\mu)$
equals entrance mass" is therefore **false in the max-fibre
reading** and true exactly in the task-relative reading of §3 —
which is a reading the Projection programme itself contains
($b_{\min}(P,f)$), so the bridge is an identification inside the
shared formalism, not an amendment imposed on it.
(ii) **Cardinality reading.** With $C = C_{\mathrm{card}}$ the
priced quantities are bit counts: $\lceil\log_2 \max_v |E_v|\rceil
= \lceil\log_2 891\rceil = 10$ bits and $\lceil\log_2 |E_T|\rceil
= 14$ bits at the same instances where the masses are $891$,
$14{,}257$, $16{,}875$ starts. No equality with mass is possible;
the two prices answer different questions (distinguishing cost vs
transported mass).
(iii) **Strategy-dependence does not transport.** Under the
cardinality cost, greedy refinement can overshoot the exhaustive
optimum (Projection's recorded 802/810). Under $C_\mu$ the price of
a set is strategy-independent by (ii): §5 verifies greedy
(largest-basin-first) and exhaustive (level-order) staged pricing
agree exactly on every tested set. The greedy gap is a
cardinality-cost phenomenon; it has no $C_\mu$ analogue.

## 5. Finite test

**Instrument.** An independent reimplementation of both published
quotient constructions (`results/f5-cost-bridge-20261231/f5_driver.py`,
sha256 `51cfe87b…`), run on prod3 and on vm1; all six output files
are byte-identical across the two nodes (receipt shas below). Two
specs. **Part A (criteria-empirics spec):** $X = 1{,}000{,}000$,
starts $[R, X]$, first band visit of the start's own orbit,
$R \in \{512, 1024\}$, $s \in \{+1, -1\}$. **Part B (frontier-scan
spec):** $X = 32{,}768$, starts $[R, X]$, basin profiles by successor
closure, $s = +1$, $R \in \{512, 1024\}$.

**Instrument validation (before any bridge check is read).** Part A
reproduces receipt-entrance.json: block counts 256/512, inversion
identity true, and every published $E_t$ exact mass — e.g. $s=+1$,
$R=512$: $999{,}489 / 998{,}873 / 892{,}990 / 492{,}872 / 277{,}250$
at $t = 0/8/16/32/64$; $s=-1$, $R=1024$: $998{,}977 / 952{,}183 /
718{,}052 / 671{,}654$ at $t = 0/16/32/64$. Part B reproduces the
scan's probe_A aggregates exactly: 256 vertices / 213 edges at
$R=512$, 512 / 428 at $R=1024$, identity failures 0, maximum
$\mu$-fractions $891/32{,}257$ and $680/31{,}745$, odd-vertex masses
$14{,}257 / 15{,}305$, upper-quartile masses $16{,}875 / 16{,}185$.

**Checks, on every quotient:** (a) the inversion identity at every
block; (b) subtree telescoping, $\sum_{w \in \mathrm{subtree}(v)}
\mu_w = d_v$, at every block (clause (ii) at basin level); (c) for
every test set, three pricings — flat $\sum\mu$, boundary flux, and
staged pricing under two different staging orders (greedy
largest-basin-first; level order, ancestors before descendants) —
all required to agree (clauses (i)–(ii)); (d) singleton flux at
every block; (e) 100 seeded random subsets; (f) the finite transport
identity $\#\{n : m(n) \ge r\} - \#\{n : m(n) \ge R\} = \mu(T(r))$
(clause (i) at the transport instance); (g) the odd/even additivity
contrast of §2. Test sets: $E_t$ for $t \in \{0,1,2,4,8,16,32,64\}$
(Part A), transport sets $T(r)$, the full vertex set, $d_v$-threshold
sets and the odd/upper-quartile sets (Part B), all singletons, the
random subsets. In total: 2,304 blocks passed (a), (b), (d); 600
random subsets passed (c); 54 named sets passed all three pricings.

**Part B — the F-5 probe's own ground.** At $R = 512$: the odd and
upper-quartile sets price at exactly their entrance masses under
$C_\mu$ — $14{,}257$ and $16{,}875$, by flat sum, by flux, and by
both staged orders. The max-fibre price at the same quotient is
$891$ starts (§4(i)); the cardinality prices are $\lceil\log_2
891\rceil = 10$ and $\lceil\log_2 14{,}257\rceil = 14$ bits
(§4(ii)). Additivity instance: $\mu_{\mathrm{odd}} +
\mu_{\mathrm{even}} = 14{,}257 + 18{,}000 = 32{,}257 =
\mu(\mathrm{total})$, while the max prices combine as $\max(634,
891) = 891 \ne 1{,}525$ — the two cost laws on one line. At
$R = 1024$: odd $15{,}305$ and upper-quartile $16{,}185$ price
exactly under all three pricings; additivity $15{,}305 + 16{,}440 =
31{,}745$; max prices $\max(680, 575) = 680 \ne 1{,}255$.

**Part A.** All four (sign, $R$) quotients: identity failures 0;
telescoping at every block; every $E_t$ set prices by flux and by
both staged orders at exactly the published receipt mass. Transport
identity: in the positive system it is the correct trivial shadow
($0 = 0$ at $(512, 256)$ and $(1024, 512)$ — every start's orbit
minimum is 1). In the negative system it is nontrivial and exact:
$R = 512$: $\mu(T(5)) = 671{,}998$ (167 blocks), $\mu(T(17)) =
348{,}804$ (87 blocks); $R = 1024$: $\mu(T(5)) = 671{,}654$ (344
blocks), $\mu(T(17)) = 348{,}622$ (182 blocks) — in each case equal
to $\#\{n : m(n) \ge r\} - \#\{n : m(n) \ge R\}$ counted directly
over the starts. So in the finite shadow the capacity quantity
$\hat q(r) - \hat q(R)$ **is** the task-relative $M$-price of the
transport set, at exactly the instances the capacity target names.
(Observation, recorded without a claimed theorem: at both $R$,
$\mu(T(5))$ equals the $E_{64}$ exact mass — $671{,}998$ /
$671{,}654$ — although the two sets are defined differently.)
Max-fibre prices at this spec (§4(i) completeness): $\max_v \mu_v
= 28{,}288$ ($s{=}+1$, $R{=}512$), $21{,}090$ ($+1$, $1024$),
$33{,}884$ ($-1$, $512$), $23{,}422$ ($-1$, $1024$) starts.

**Pure-transport blocks.** $\mu_v = 0$ blocks: **0 in all six
quotients** (likewise $d_v = 0$ blocks: 0). The typed state of
§3(iii) is defined but unpopulated at these parameters: every
quotient block is both visited and first-entered by at least one
start.

**Receipts** (`results/f5-cost-bridge-20261231/`, each computed
independently on prod3 and vm1, byte-identical): driver sha256
`51cfe87be489d41dff805aee12e300e518a6ba861e44582e64629a689ccedb1a`;
`out-pA-p1-512.json` `0ea54ede…`, `out-pA-p1-1024.json`
`6e2e9a83…`, `out-pA-m1-512.json` `aad1c091…`,
`out-pA-m1-1024.json` `7997a5a1…`, `out-pB-512.json` `a7795ca2…`,
`out-pB-1024.json` `c3ff413f…` (full hashes in the receipt files'
companion listing in the same directory).

## 6. What this closes and what it leaves open

F-5's missing witness is supplied at the level the frontier named
it: a definition (the $C_\mu$ adjunction and the task-relative
minimum), a proof that the priced quantity is the transport mass
(refinement invariance + telescoping, from the reviewed inversion
identity), and instance-level verification on the verified finite
quotients. H-1 is accordingly upgraded from "partition-level match
only" to **partition-level match with a priced bridge in the
task-relative reading**, with the boundary of validity stated in
§4. What remains open is unchanged and is not this bridge's
business: the capacity hypothesis itself, D4's effective rate, and
the density-existence inputs. For the Projection lab, the usable
content is the pair of facts that (a) its $M(P,X,C)$ formalism
already contains, in its task-relative branch, the slot the
transport lane needs, and (b) the measure instantiation of that
slot is degenerate in a precise sense — every admissible witness
attains the minimum — which is exactly why transport arguments
never need to optimize over witnesses.
