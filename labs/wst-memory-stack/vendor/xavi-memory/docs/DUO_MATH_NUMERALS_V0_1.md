# DUO-Math Numerals v0.1 — Xavi Backend/Witness Standard

This document defines the active DUO-Math numeral contract used by Xavi Memory and witness gates.

## Canonical profile

`xavi-duo-math/numerals-v0.1`

Positive semantic counting begins at `1`. Native DUO numerals do not contain a `0` digit.

### Left realized count `H(r)`

The immediately recognizable hand is `1..9`. Counts beyond nine use a recursive bijective continuation alphabet restricted to uppercase `A..J`:

`1,2,...,9,1A,2A,...,9A,1B,...,9J,1AA,...`

For positive `r`:

- `d=((r-1) mod 9)+1`
- `g=floor((r-1)/9)`
- `H(r)=d + BijectiveAJ(g)`

### Right modular identity `R(c)`

The modular/right identity is a separate recursive bijective alphabet restricted to lowercase `a..j`:

- `R(0)` is empty
- `R(1..10)=a..j`
- then `aa,ab,...,aj,ba,...`

Uppercase letters are never right identities. Lowercase letters are never part of a raw realized count.

## Adjustable-mod counting

For DUO Mod `M>1`, define `S=M-1` and uniquely decompose every positive count as:

`N=cS+r`, with `1<=r<=S` and `c>=0`.

The numeral is:

`H(r)R(c)`

Examples:

- Mod 5: `1,2,3,4,1a,2a,3a,4a,1b,...`
- Mod 10: `1,2,3,4,5,6,7,8,9,1a,2a,...`
- Mod 11: `1,2,3,4,5,6,7,8,9,1A,1a,2a,...`

For DUO Mod `1`, the canonical stream is `1R(N)`: `1a,1b,...,1j,1aa,...`.

## Modulus-bound identity

A DUO glyph is not a globally sufficient numeric identity. Canonical meaning is the complete pair `(external_count, modulus)` together with the deterministic decomposition:

- `schema_version`: `xavi-duo-math/numeral-context/v1`
- `profile`: `xavi-duo-math/numerals-v0.1`
- `external_count`: `N`
- `modulus`: `M`
- `span`: `M-1` for `M>1`
- `cycle`: `c`
- `remainder`: `r`
- `left`: `H(r)`
- `right`: `R(c)`
- `numeral`: `H(r)R(c)`

For example, external count `20` projects as `2i` in Mod 3, `4d` in Mod 5, `2b` in Mod 10, `1Aa` in Mod 11, `2a` in Mod 19, and `1a` in Mod 20. Holding a legal symbol fixed instead gives an affine relation in the modulus: for `H(r)R(c)`, `N=c(M-1)+r`; therefore `2b=2M` wherever its left state is legal.

## Witness-gate contract

Every new Memory state receipt binds:

- `step_ordinal`: positive semantic ordinal/external count
- `step_numeral`: the complete modulus-bound context object
- `step_label`: compatibility/display alias of `step_numeral.numeral`
- `step_numeral_profile`: `xavi-duo-math/numerals-v0.1`
- `step_numeral_modulus`: the explicit modulus used by the witness serialization

Memory uses DUO Mod `1` as the canonical absolute-count transport for step witnesses. This does not make Mod 1 a universal display base; front-end or domain-specific projections must specify the requested modulus and recompute the context from the same external count.

The deterministic witness gate never accepts a glyph as standalone numeric authority. It recomputes every context field from `external_count` and `modulus` and rejects the candidate before persistence if any field differs.

Storage engines may retain conventional zero-origin counters internally. The only allowed boundary is explicit conversion: storage count `0` maps to semantic ordinal `1`; semantic ordinals themselves remain one-origin.

## Token ambiguity over a modulus window

Because a visible token is not self-decoding, the backend also exposes a deterministic, non-authoritative ambiguity descriptor for a **bounded** modulus window. For a positive token `H(r)R(c)`, ordinary contexts are legal for `M >= r+1` and obey

`N(M) = c(M-1) + r = cM + (r-c)`.

The right identity therefore gives the exact value shift per `+1` modulus. A token with `c=0`, such as `1A`, may be legal under many moduli while representing one constant value; a token with `c>0`, such as `1a` or `2b`, generally changes value with the modulus. The descriptor distinguishes `modulus-only` ambiguity from `modulus-and-value` ambiguity and reports the legal modulus interval, affine law, first/last count, candidate count, and distinct-value count.

This metadata never chooses a modulus and has `authority:false`. Witness admission still requires one explicit modulus-bound numeral context; ambiguity analysis cannot supply or infer witness authority.

## Fixed-count modulus quotient bands

The dual view holds the external count `N` fixed while the modulus changes. Let `n=N-1` and `d=M-1`. The cycle/right-identity ordinal is

`c=floor(n/d)`.

Rather than scan every modulus independently, equal values of `c` form exact quotient bands. Within one band the left state is the affine ramp

`r(M)=N-c(M-1)`,

so every `+1` modulus changes the left state by exactly `-c`. This is the dual of the fixed-token law, where the realized external value changes by `+c` per modulus.

Distinct positive quotient bands through DUO Mod `N` can be enumerated by jumping directly to `floor((N-1)/c)` boundaries. Their count is `O(sqrt(N))` and is bounded by `2*floor(sqrt(N-1))`. For `M>N`, `c=0` and the representation enters the constant raw-ordinal tail `H(N)`.

The backend quotient-band descriptor has `authority:false`. It is deterministic representation/topology metadata and never changes witness truth authority.


## Inverse token/count modulus resolution

A visible token alone is ambiguous, but a visible token together with an independently known external count can constrain or determine the modulus. For a positive token `H(r)R(c)` and ordinary `M>1`:

`N = c(M-1) + r`.

Therefore, when `c>0`, any compatible ordinary modulus must satisfy:

`M = (N-r)/c + 1`.

A solution exists only when that quotient is integral and the left state is legal (`M >= r+1`). When `c=0`, the token is constant across modulus: if `N=r`, every legal ordinary modulus `M>=r+1` is compatible; otherwise none is. Mod `1` is checked separately under its special `1R(N)` rule.

The backend exposes this as the diagnostic schema `xavi-duo-token-count-modulus-resolution/v1`, classified as `unique`, `bounded-family`, `unbounded-family`, or `none`. Resolution is **not authority**: every result carries `authority=false`, and witness admission still requires an explicit modulus-bound numeral context.
