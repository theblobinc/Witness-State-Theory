# WST Hodge Conjecture Lab

Independent research within Witness State Theory, inspired by Patrick Kelava's RationalHodge project. The upstream project is separate and its results are not attributed to WST. **The general Hodge conjecture remains open; this repository does not claim to solve it.**

## Current research status — 27 December 2026

The rational Hodge conjecture for the Fermat sextic fourfold is a known special case (Shioda; see [replication-v2.md](docs/replication-v2.md)). The lab initially reproduced that result. It has since developed explicit cycles and **two conditional classical integral-spanning arguments** for the sextic. These use published geometric comparison theorems and exact arithmetic certificates. They are not yet fully kernel-checked geometric theorems in Lean.

| Evidence | Current status |
|---|---|
| Explicit algebraic cycles | Defining equations, smooth divisor and cone construction; exact residue and intersection checks |
| Integral Betti presentation | 2,605 primitive basis elements plus degree-one plane; full rank 2,606 |
| Integral Gram pairing | Exact determinant +1 reported; Hodge signature and Poincaré duality agree for the true pairing |
| Full Hodge lattice | Rank 1,752 under the cited geometric comparison |
| Modular spanning | Exact full rank 1,752 at both primes 2 and 3 |
| Constructive Fourier multiplier | 2,592 = 2^5 · 3^4, minimal for the coefficient ideals from the 125 selected representatives |
| Explicit annihilator | 20,155,392 = 2^10 · 3^9, not asserted globally minimal |
| Lean qualification | 15 modules / 141 audited declarations / 29 axiom-free in recent qualified batches |
| Large kernel replay | 56 blocks prepared (28 per prime); exact computation checked, full Lean compilation and soundness bridge outstanding |
| Full geometric Lean theorem | Conditional assembly draft; not qualified |

The original discriminant-based argument and the newer constructive Fourier annihilator route are preserved as independent arithmetic approaches. The latter does not require the earlier discriminant or Gram determinant witness. No finite computation alone establishes the geometric interpretation or resolves the general conjecture.

## Read the evidence in dependency order

1. [Explicit divisor and cone construction](docs/EXPLICIT_DIVISOR_CONSTRUCTION.md) — actual equations, smoothness evidence and algebraic cycles.
2. [Explicit integral spanning](docs/EXPLICIT_INTEGRAL_SPANNING.md) — classical comparison hypotheses and first spanning route.
3. [Integral Betti presentation](docs/INTEGRAL_BETTI_PRESENTATION.md) — integer row operations, basis and exact Gram pairing.
4. [Certificate interpreters](docs/CERTIFICATE_INTERPRETER.md) — exact rank replay and source-bound verification.
5. [Discriminant-free sextic spanning](docs/DISCRIMINANT_FREE_SEXTIC_SPANNING.md) and [principal-ideal improvement / kernel replay](docs/PRINCIPAL_IDEAL_AND_KERNEL_REPLAY.md) — constructive bad-prime exclusion, reduced multiplier and generated proof blocks.
6. [Geometry frontier](docs/GEOMETRY_FRONTIER.md), [proof obligations](docs/proof-obligations.md), and [Lean qualification](docs/LEAN_QUALIFICATION.md) — the remaining formal dependencies and receipt standards.

The [live research ledger](STATE.md) records chronological work, explicit limitations and exact source/receipt references; the dated documents above are snapshots and must not be mistaken for the latest compiler state. Higher-degree work is separate: [degree seven](docs/FERMAT_SEPTIC_SPANNING.md) and [degrees eight and nine](docs/HIGHER_FERMAT_CONE_AND_PRODUCT.md) are conditional finite-case research, not claims of the general theorem or priority over published work.

## Scientific boundary and release gate

- **Classical result:** the sextic integral spanning argument is a proof candidate conditional on the cited Pham/Betti and residue comparisons and the identification of genuine algebraic cycles. It is not a proof from Lean foundations.
- **Formal result:** the endpoint involves genuine Chow groups, integral Betti cohomology and the cycle-class map, not arbitrary vector spaces satisfying supplied assumptions. The scheme gluing, cycle purity/multiplicities, residue correspondence, and packed kernel replay need formal integration.
- **Evidence:** exact computation, classical cited inputs, unqualified drafts, and source-bound Lean kernel receipts are distinct. The historical `HodgeRankData` use of `native_decide` is separately disclosed; it is not counted as an axiom-free kernel certificate. See [Lean qualification](docs/LEAN_QUALIFICATION.md).
- **Analytic QCR:** special-function certificates do not establish algebraicity without a proved comparison to cycle classes.

## Layout and reproduction

- `src/`: deterministic finite computations, explicit cycle construction, Fourier and certificate interpreters.
- `tests/`: regression and adversarial tests.
- `witnesses/`: compact source-bound finite evidence.
- `results/`: replay receipts (not all host-local receipts are included in the public snapshot).
- `docs/`: proofs, qualification scope and dependency roadmap.
- `lean/`: qualified modules and unqualified drafts under `lean/drafts/`.
- `upstream/`: attribution and pinned source reference.
- `tools/`: bounded worker and optional rootless timer.

The original v1 baseline comprised four lanes: sextic census, cyclotomic plane, rational projector and analytic QCR. V2 adds cycle-intersection and Fermat-frontier screening. The sweep contains **22 degree/dimension combinations total, including the sextic fourfold baseline** (21 additional cases).

For the six baseline lanes, run in an isolated checkout:

```sh
python3 src/run.py --force
```

The baseline runner uses the Python standard library. The extended exact verification and regression suite additionally use NumPy, SymPy, a C++ compiler and compatible Lean/Mathlib where specified; see each linked proof package for reproducible commands and prerequisites. The full regression suite may be substantial and is best run on an authorized compute worker:

```sh
python3 -m unittest discover -s tests -v
```

For the current integral method and blockwise Lean replay, follow [PRINCIPAL_IDEAL_AND_KERNEL_REPLAY.md](docs/PRINCIPAL_IDEAL_AND_KERNEL_REPLAY.md). Generated literal matrices are intentionally excluded from Git; regenerate them from the compact sources and witnesses. A successful compiler receipt must bind the exact source and dependencies, toolchain, exit code and axiom audit. Timeouts, hashes alone, and unqualified drafts are not passes.
