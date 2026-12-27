# Canonical CRT coordinate transport for tame source binding

27 December 2026. This handles the small CRT reindexing gate needed by the independently published [canonical local-source checker](../src/tame_canonical_local_source.mjs). It is separate from qualifying literal matrices, direct-sum rank assembly or actual singular cohomology.

## 1. Exact coordinate bijections

For the bad prime $p$ let $q=6/p$. The map $(w,t)\mapsto q w+p t\bmod6$ from $\mathbb Z/p\times\mathbb Z/q$ is additive and bijective. Its inverses are

| prime | CRT coordinate | inverse on $g\in\mathbb Z/6$ |
|---|---|---|
| 2 | $3w+2t$ | $(g\bmod2,\ 2g\bmod3)$ |
| 3 | $2w+3t$ | $(2g\bmod3,\ g\bmod2)$ |

These small finite equalities directly connect the affine primitive label order with the tame/wild decomposition, independently of the rank certificates.

## 2. Canonical shifted local transform

For a shifted source coordinate write $q w+s\equiv q u+p r\bmod6$ using the CRT inverse. Then

$$q w+p t+s=q u+p(t+r)\pmod6.$$

For any function $v:\mathbb Z/6\to K$ in the appropriate finite field, a substitution $t'=t+r$ gives

$$\sum_t \omega^{-a t}v(qw+pt+s)
 =\omega^{a r}\sum_{t'}\omega^{-a t'}v(qu+pt').$$

This is the **positive** phase. The canonical local sum depends on the wild label $u$ and character $a$, not on the original shift $s$. Products of disjoint local factors multiply these phase factors. The exact arithmetic checker found 421 reusable canonical tables with 3,786 signed terms across all selected blocks.

The [unqualified Lean draft](../lean/drafts/HodgeTameCanonicalCRT.lean) expresses both CRT maps and inverses, addition compatibility and canonical shifted index identities using the exact Fin encodings. Its final two statements apply the already qualified arbitrary-profile local translation lemmas from HodgeTameLocalDFT, not a separate full transform replay.

## 3. Independent regression and qualification boundary

An exact finite regression in memory exercised 24 inverse cases, 72 addition cases, 72 canonical-index cases, and **173,700 arbitrary-profile transport cases** (147,456 p=2 over all $4^6$ profiles and 26,244 p=3 over all $3^6$ profiles). Every equality passed.

The draft is not yet Lean-qualified: the live MCP connector was intermittently unavailable and the isolated staging/qualification attempt has no verified terminal compile receipt. The finite regression is not a substitute for kernel checking. The draft is intended to discharge one small shared reindexing lemma once qualification resumes. Finite-product distribution, coefficient-field linkage, selected literal equalities, all rank blocks and the actual geometric comparison remain separate. No additional rank or qualified module has been counted.
