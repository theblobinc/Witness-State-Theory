# PhantasticUniverse/formal-research Hodge intake — 2026-12-30

Second collaborator upstream, added to the watch at the owner's
request: <https://github.com/PhantasticUniverse/formal-research/tree/main/papers/hodge-conjecture>
(author: Xavier Butler; repository license reported as `NOASSERTION`
by the GitHub API at intake, so papers are cited, not redistributed,
in this lab).

## Survey at head `476511ef` (2026-12-30T08:14:04Z)

Six preprint tracks, each with a dependency-free Python verifier.
All six verifiers were fetched hash-pinned and run locally
(`PYTHONDONTWRITEBYTECODE=1`, stdlib only); all exit 0:

| Track | Verifier SHA-256 (prefix) | Result |
|---|---|---|
| markman-weil-n45-frontier | `f80eddd85ef9dc10` | ALL VERIFICATIONS PASSED |
| kuznetsov-son-fourfolds | `55169832cde76213` | ALL TRACK 2 VERIFICATIONS PASSED |
| fano-inertia-and-n5-jump-divisors | `375f7ce19caf75bf` | ALL TRACK 3 VERIFICATIONS PASSED |
| quartic-gauss-manin-prolongation | `8b6f4fc2d6875606` | ALL TRACK 4 VERIFICATIONS PASSED |
| nodal-discriminant-and-catalecticant-obstructions | `bcf0557dc84af3fb` | ALL TRACK 5 VERIFICATIONS PASSED |
| sextic-thomas-degree-bounds | `169e7f3117b2e2ec` | ALL TRACK 6 VERIFICATIONS PASSED |

Scope of this verification: the scripts' internal exact arithmetic
identities check out as programs. The papers' geometric theorems
(Weil-type abelian varieties, Kuznetsov components, Fano inertia,
Gauss–Manin prolongation, catalecticant obstructions, Thomas degree
bounds) have **not** been independently audited here and enter the
lab only as research inputs, under the same admission rules as other
unrefereed material. No Lean files are present in this subtree (the
README points to the author's `open-math-agents` work for those).

Most relevant lanes for this lab's current frontier: track 6
(sextic degree bounds — compare our apolarity Pass-1 degree-cap
questions), track 5 (catalecticant obstructions — apolarity-adjacent),
and track 4 (quartic Gauss–Manin prolongation — deformation lane).
Any concrete identity imported from these tracks must be replayed in
lab code and cited to the track before reliance.
