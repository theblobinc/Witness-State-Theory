# Fermat-114 rational projector — independent verification (Dec 31, 2026)

Work ID: `hodge-f114-projector-verify-20261231`. Verifier: Muse lane (this lab),
independent of the originating peer session.

## The claim (peer session, relayed by Hugh, Dec 31, 2026)

In the rational cyclic group algebra Q[C_114], let c = sum_t c(t) g^t with

  c(t) = (2·1_{2|t} − 1)(3·1_{3|t} − 1)(19·1_{19|t} − 1),  t ∈ Z/114.

Claimed: c*c = 114·c under group-algebra convolution, and c(−t) = c(t) for
all t; hence e = c/114 is a symmetric idempotent of rank 36 on the regular
representation.

## Method

Exact integer arithmetic only (Python stdlib, no floating point), computed
independently on prod3 and vm1 from the coefficient definition:

- the full coefficient vector c(t), t = 0..113;
- the full convolution c*c, compared against 114·c coefficient by coefficient;
- the symmetry c(−t) = c(t) for all t;
- the rank of e on the regular representation by three independent exact
  methods: (1) trace of the regular representation (an idempotent's rank is
  its trace; the left-multiplication matrix of c is circulant with diagonal
  c(0), so tr_reg(e) = c(0)); (2) Bareiss fraction-free rank of the 114×114
  integer circulant matrix of left multiplication by c; (3) exact cyclotomic
  eigenvalue count in Z[x]/(Phi_114(x)) — every eigenvalue of c computed
  exactly and checked to be 0 or 114, the count of 114s being the rank.

Driver: `driver.py`, sha256 617b8bd5b628dc59853350562ac169b93b8462a496e6b3ee158ba8a4f10a4363, staged on the recurrence share at
`f114proj-20261231/` (own work directory; no peer files touched).

## Results

Coefficient vector sha256 (comma-joined decimal): 770fa5411c76d1f527a7ab9ec920f295e607ce816ee741a704809922bb4d3c09.
c(0) = 36. Convolution c*c = 114·c exactly (maximum absolute coefficient
difference 0). Symmetry c(−t) = c(t) holds for all t. Eigenvalues of c are
exactly 0 (78 times) and 114 (36 times). Rank of e: 36 by trace, 36 by
Bareiss rank, 36 by cyclotomic eigenvalue count.

- prod3 receipt: 9c03b8685b1b6044683bc9241d6a5cbe0251ac029be94b67fd961be4eb2632ae (detached PID 2466405) (invocation ef70b8d9794d609551c38f4c3211d885)
- vm1 receipt: 9c03b8685b1b6044683bc9241d6a5cbe0251ac029be94b67fd961be4eb2632ae (detached PID 630737) (invocation ea18003c6f9fd1128da0d570d15c483d)
- The two node receipts are byte-identical: yes — identical sha256 on both nodes.

## Verdict

CONFIRMED, every component: c*c = 114·c, c(−t) = c(t), and e = c/114 is a
symmetric idempotent of rank exactly 36 on the regular representation.

## Scope

This is a finite group-algebra certificate for the Galois-orbit projector:
it verifies the idempotent and its rank inside Q[C_114] and nothing more.
It does NOT identify the projected Betti cycle class, and no geometric or
cohomological conclusion is drawn from it here.
