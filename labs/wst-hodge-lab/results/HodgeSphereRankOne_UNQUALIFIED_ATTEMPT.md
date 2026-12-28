# HodgeSphereRankOne — UNQUALIFIED attempt

**Status: UNQUALIFIED (Lean timed out).** The accompanying [exact attempted source](../lean/drafts/HodgeSphereRankOne.lean) is a proposed assembly, not a kernel-qualified theorem. No homology rank or higher-dimensional orientation-generator result is claimed from this file. It is excluded from qualified module and declaration counts.

## Exact attempted artifact

- Source commit: [acb9e1ab831315fa8017cd8ac6c2ae7b910279a9](https://github.com/theblobinc/Witness-State-Theory/commit/acb9e1ab831315fa8017cd8ac6c2ae7b910279a9)
- Source Git blob: `8580a1ba29febb17794e8c436f7c46ade3423bec` (exact publication readback).
- Source SHA-256: `a205d190aab53a97c147fae38773879e4f2d26326c8e4fe63b5b6c65f3f11ae9` (VM1 rehash).
- Pinned Lean 4.35.0 executable SHA-256: `bf8d54e4714cc4b03d3f6bb34c83b7202b87e49c8bfcbff6895c085bb90ceb38`.
- Pinned Mathlib commit: `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- Actual terminal return code: **124** after **66.071 seconds** (bounded Lean timeout).
- Compile log SHA-256: `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` (empty).
- Exact terminal attempt receipt SHA-256: `f19646269b44d969529890237c4d62ad19ed00fd770cb74bd3bb24d2f92603d9`.
- No compiled artifact, no completed axiom audits and no source diagnostics were returned.

A subsequent split to the sphere chart/connecting prefix timed out after 67.524 seconds with no output or artifact, and a separate chart contraction retry timed out after 110.086 seconds with no output or artifact. These are terminal resource/elaboration timeouts, not successful checks or proof-error determinations. The previously qualified component results remain valid; the proposed recursive assembly must still be kernel-checked.

## Direct qualified dependency receipts

| Actual imported module | Qualified source-bound receipt |
| --- | --- |
| `HodgeSphereCoverAugmentedHomology` | [Actual overlap homology and chart vanishing](https://github.com/theblobinc/Witness-State-Theory/blob/20c0ae722d6d0efcfbc513e1feb484b35a12d24e/labs/wst-hodge-lab/witnesses/lean-sphere-cover-augmented-homology-qualification.json) |
| `HodgeAugmentedSmallCover` | [Actual augmented small-cover exact row](https://github.com/theblobinc/Witness-State-Theory/blob/622deb85861b8d6f5b0107d3ce464aec2f8fd6f9/labs/wst-hodge-lab/witnesses/lean-augmented-small-cover-qualification.json) |
| `HodgeAugmentedCoverMiddle` | [Actual middle product contraction under component contractions](https://github.com/theblobinc/Witness-State-Theory/blob/bffeb3e745225bc61f777235928e0805253c039b/labs/wst-hodge-lab/witnesses/lean-augmented-cover-middle-qualification.json) |
| `HodgeAugmentedContractibleSpace` | [Actual contractible-space augmented construction](https://github.com/theblobinc/Witness-State-Theory/commit/85d52f073492807de3488043a248cb67e49c60e2) |
| `HodgeAugmentedSmallCoverComparison` | [Actual small-to-ambient homotopy comparison](https://github.com/theblobinc/Witness-State-Theory/blob/d21b9706d5bf26b13e738539939659b3219a0d63/labs/wst-hodge-lab/witnesses/lean-augmented-small-cover-comparison-qualification.json) |
| `HodgeModuleCatConnecting` | [Actual categorical connecting isomorphism](https://github.com/theblobinc/Witness-State-Theory/blob/9e005d63b75c3324f5146d4b5a0576080e974bf3/labs/wst-hodge-lab/witnesses/module-cat-connecting-author-receipt.json) |

Relevant qualified prerequisites: [actual zero-sphere integral reduced homology](https://github.com/theblobinc/Witness-State-Theory/blob/d346ee506bc55cc9c78817944ab14ee17e2689e7/labs/wst-hodge-lab/witnesses/lean-sphere-zero-reduced-qualification.json), [additive connecting homology](https://github.com/theblobinc/Witness-State-Theory/blob/fe1394bd16522f2d85a736ed8ebe4a96bcc1611f/labs/wst-hodge-lab/witnesses/additive-connecting-author-receipt.json), and [actual small-cover intersection](https://github.com/theblobinc/Witness-State-Theory/blob/2f19f61f323b7833550c2dd1ee70aa77cac22b0c/labs/wst-hodge-lab/witnesses/lean-small-cover-intersection-qualification.json).

## Scope of the proposed assembly

The attempted recursion composes the actual augmented small-cover comparison with the graded connecting isomorphism and actual overlap-to-lower-sphere homology isomorphism, starting from the qualified zero-sphere generator. The target is `(augmented (sphereTop n)).homology (n+1) ≃ₗ[ℤ] ℤ` for every natural number `n`. Even a successful rank theorem would not alone identify a particular higher-dimensional geometric orientation class as its generator. No such theorem has been established by this timed-out attempt.

Next qualification action: diagnose import/elaboration latency using a separate minimal import-only run, then check the actual chart or direct component middle-acyclicity specialization, followed by the degree step and recursion. Do not count or relaunch an unsettled attempt as a qualified result.
