# Criteria empirics — finite shadows of the two new closure criteria (Dec 31, 2026)

Status: FINITE EVIDENCE ONLY. Every number below is an exact finite count
over an explicitly bounded start set. Finite counts are evidence about
finite shadows of the criteria; they are not density estimates, and no
density conclusion is drawn from them. Drivers and receipts:
results/criteria-empirics-20261231/ (this folder). All computation ran as
detached drivers on prod3/vm1; no heavy compute on prod4.

Units (invocation_id = first 32 hex of sha256("critemp-20261231|<unit>")):
- A occupation scaling: a45e54b408e7b333764327b165397425, prod3 pid 1038276, terminal receipt receipt-occupation.json.
- B entrance scaling: 50af924c442f0042e55365b8b4fd9c75, vm1 pid 506906 (first launch crashed on a driver defect — a band vertex with no first-return edge was left unassigned in the cycle-contraction pass; no receipt existed; the driver was patched and relaunched under the SAME identity, pid 519181), terminal receipt receipt-entrance.json.
- C cycle-flux shadow: 582e8068498901f5b7ac5cf4ff4547a9, prod3 pid 1038698, terminal receipt receipt-flux.json.

## 1. Band-maximum / occupation scaling (Unit A)

Conventions identical to the reviewed occupation replay
(results/annular-occupation-review-20261231/): one-step map
(3x+s)/2 on odd x, x/2 on even x; starts 1..262,144 (eight times the
reviewed range); per-target count = number of starts whose orbit visits
the target (distinct visits), by reverse mass propagation with cycle
collapse. Mass conservation and predecessor-count monotonicity pass on
every edge in both systems (416,544 positive vertices; 416,670 negative).
Band targets: present vertices a with R <= a <= (3R+1)/2, a odd, 3 ∤ a
(the reviewed replay's present-vertex convention). A1 and A2 are the
finite analogues sum(count/X) and sum((count/X)^2) over the band.

Positive system (normalized maximum = max count / 262,144):

| R | targets | max count | max normalized | A1 finite | A2 finite |
|---|---------|-----------|----------------|-----------|-----------|
| 4096 | 683 | 6,883 | 0.026257 | 1.229156 | 0.00727537 |
| 8192 | 1,365 | 6,916 | 0.026382 | 1.329723 | 0.00568481 |
| 16384 | 2,731 | 4,524 | 0.017258 | 1.349617 | 0.00432352 |
| 32768 | 5,461 | 4,399 | 0.016781 | 1.254284 | 0.00212591 |
| 65536 | 10,923 | 4,093 | 0.015614 | 1.150169 | 0.00107517 |

Negative system:

| R | targets | max count | max normalized | A1 finite | A2 finite |
|---|---------|-----------|----------------|-----------|-----------|
| 4096 | 683 | 13,167 | 0.050228 | 1.394028 | 0.01305946 |
| 8192 | 1,365 | 12,353 | 0.047123 | 1.363541 | 0.00842934 |
| 16384 | 2,731 | 6,043 | 0.023052 | 1.266361 | 0.00302266 |
| 32768 | 5,461 | 6,024 | 0.022980 | 1.279816 | 0.00273243 |
| 65536 | 10,923 | 1,906 | 0.007271 | 1.106510 | 0.00061985 |

Reading, recorded without forcing an interpretation: the finite
band-maximum is flat between R = 4096 and R = 8192 in both systems and
decreases at every step from R = 16384 onward in both systems. The
negative system's normalized maximum is about twice the positive
system's at R = 4096 through R = 32768 and falls below it at
R = 65,536. The band-maximum criterion concerns divergent components;
the negative system's extra components are cycles, not divergence, so
an elevated negative band-maximum at moderate R is a finite-shadow
datum about cycle-component basins entering the bands, not evidence
about divergence either way. The A2 finite analogue decreases
monotonically in R in both systems across the whole table; the A1
finite analogue does not decrease (it is a sum over a growing number of
targets and is not the criterion's quantity).

## 2. Entrance-mass scaling (Unit B)

Peer's finite definitions (CHATGPT-AFFINE-CYCLE-ENTRANCE-20261231.md
section B): signed shortcut one-step map; band I_R = [ceil(R/2), R-1];
first-return graph on the band contracted over directed cycles;
d_v = number of starts in [R, N] whose orbit visits block v; mu_v =
number whose first band visit lies in block v.

Positive control: the peer's own algorithm at N = 8192, R = 512,
s = +1 reproduces the peer's pair EXACTLY: raw basin sum 57,638,
exact entrance mass 7,681 at censoring window t = 0; the inversion
identity d_v = mu_v + sum_{u->v} d_u holds on every block, and the
boundary-flux formula equals the exact entrance mass at every
censoring window t in {0,1,2,4,8,16,32,64}.

Scaling at X = 1,000,000 starts (starts in [R, X]), both signs:
the inversion identity holds on every contracted block at every R
(identity_all_blocks true throughout), and the boundary-flux formula
matches the exact entrance mass on every E_t set tested.

Positive system (starts in [R, 1,000,000]):

| R | blocks | raw basin sum (t=0) | exact entrance mass (t=0) | overcount ratio |
|---|--------|---------------------|---------------------------|-----------------|
| 512 | 256 | 7,456,879 | 999,489 | 7.4607 |
| 1024 | 512 | 6,914,069 | 998,977 | 6.9211 |
| 2048 | 1,024 | 5,602,078 | 997,953 | 5.6136 |
| 4096 | 2,048 | 5,992,696 | 995,905 | 6.0173 |

Negative system:

| R | blocks | raw basin sum (t=0) | exact entrance mass (t=0) | overcount ratio |
|---|--------|---------------------|---------------------------|-----------------|
| 512 | 256 | 3,845,361 | 999,489 | 3.8473 |
| 1024 | 512 | 4,053,537 | 998,977 | 4.0577 |
| 2048 | 1,024 | 4,311,341 | 997,953 | 4.3202 |
| 4096 | 2,048 | 4,626,982 | 995,905 | 4.6460 |

At t = 0 the exact entrance mass equals the number of starts whose
orbit visits the band, which at these scales is every start in
[R, X] (a first passage below R necessarily lands in I_R). The raw
basin sum counts each start once per distinct block visited, so the
overcount ratio is the mean number of band blocks a trajectory
visits: roughly 5.6 to 7.5 in the positive system and 3.8 to 4.6 in
the negative system across this range, with no monotone trend in R
in either system over this window. The inversion removes exactly
this overlap, by identity, at every scale tested.

## 3. Cycle-flux finite shadow (Unit C)

Ordinary map T_s(x) = x/2 if x even, 3x+s if x odd; starts 1..1,000,000;
d_a^hat = count[a]/X with count[a] = number of starts whose orbit
reaches a (reverse mass propagation, cycle collapse; 2,168,611 positive
vertices, 2,174,029 negative; mass conservation holds in both).
Delta_s(a) = count[2a] + count[odd predecessor] - count[a], with odd
predecessor (a-1)/3 when a = 4 (mod 6) for s = +1 and (a+1)/3 when
a = 2 (mod 6) for s = -1.

Exact finite facts (not approximations):
- At every nonperiodic a <= 4096, in BOTH systems, Delta count(a) is
  exactly -1: count[a] = count[2a] + count[odd predecessor] + 1, the
  +1 being the single start n = a itself. The density statement
  Delta(a) = 0 at nonperiodic points is the X -> infinity shadow of
  this exact -1/X.
- Summed over a full cycle C, the finite identity is exact:
  sum_{a in C} Delta count(a) = mass(C) - |C|, i.e.
  sum Delta^hat = empirical component mass - |C|/X. The boundary error
  is exactly |C|/X and shrinks in X, as the criterion's derivation
  predicts. Positive cycle {1,2,4}: mass count 1,000,000, sum Delta
  count 999,997 (difference -3). Negative cycles: {1,2}: mass 327,679,
  sum 327,677 (difference -2); {5,7,10,14,20}: mass 323,351, sum
  323,346 (difference -5); the 17-cycle (18 members: 17, 25, 34, 37,
  41, 50, 55, 61, 68, 74, 82, 91, 110, 122, 136, 164, 182, 272): mass
  348,970, sum 348,952 (difference -18).
- The flux partial sums agree exactly with the Delta partial sums:
  J_count(N) = sum_{a <= N} Delta count(a) at N = 4096 in both systems
  (995,904). J^hat(N) values: positive 0.999744, 0.999488, 0.998976,
  0.997952, 0.995904 at N = 256, 512, 1024, 2048, 4096; negative
  0.997622, 0.999475, 0.998976, 0.993138, 0.995904. In both systems
  J^hat(N) sits near the total cycle mass (1.0 at this range, since
  every start up to 1,000,000 terminates in a known cycle), and in the
  negative system it sits far above d_1^hat = 0.327679, the excess
  being the two nontrivial cycles' combined mass 0.672321 — the finite
  shadow of the criterion lim J(N) = d_1 if and only if no nontrivial
  cycles, behaving as the criterion predicts on a control that HAS
  nontrivial cycles. No defect found.

## 4. Scoping

All three units are finite evidence about finite shadows. Unit A's
decreasing band-maximum and A2 analogue are consistent with, and do
not establish, the occupation criterion's limit statements. Unit B
verifies the entrance inversion as an exact finite identity at every
scale tested and measures the overcount the inversion removes. Unit C
verifies the cycle-flux criterion's finite mechanism exactly,
including its boundary error term. None of this excludes a divergent
trajectory or a nontrivial cycle.
