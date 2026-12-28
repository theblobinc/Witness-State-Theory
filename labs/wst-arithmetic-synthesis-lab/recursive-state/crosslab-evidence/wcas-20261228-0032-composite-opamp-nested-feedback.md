# TI composite op-amp (nested feedback) — WCAS analogue assessment

- Source: https://www.youtube.com/watch?v=PdlIgxJshVA
- Supplied by: Hugh, Dec 28, 2026, 12:32 AM (America/Whitehorse)
- Circuit source: Texas Instruments OPA187 datasheet §8.2.5, Figure 45, "Programmable Power Supply" (Copyright © 2016, Texas Instruments Incorporated)
- Provenance schematics: `workspace/user/media_library/image/image-f7624da3.png` (TI original), `workspace/user/media_library/image/image-4b548c4b.png` (redraw)
- Scope: source material for WCAS's logical semantic systems (analogue assessment). Library grounding: `src/wcas_components/` + `campaign/DIFFERENTIAL_METHOD.md` §9.

## Circuit summary

DAC8581 (16-bit, ±5 V) → OPA187 precision stage → OPA548 high-current power stage (±30 V rails, Output = ±25 V, overall gain 5). The two op-amps are connected in series with their negative feedback loops tied together: the final output is fed back to the inverting inputs of BOTH stages, so the precision stage directly monitors and controls what happens at the output — cancelling the power stage's temperature drift, input offset voltage and 1/f noise, as long as the power stage stays within its linear limits. Network values: R1 10 kΩ (to GND), R2 1 kΩ, R3 10 kΩ (interstage), R4 40 kΩ (output feedback), C1 500 nF across R4, C2 500 nF across the precision stage's feedback (frequency compensation — dominant pole — because two controllers in one loop add phase shift and can turn negative feedback into positive feedback and oscillate). Nested variant in a TI application note: precision OPA277 + high-power OPA512 in a nested feedback loop — the compound circuit keeps the power stage's current/swing/slew while inheriting the precision stage's low offset and drift: combined specs no single op-amp achieves.

## Classification

| Element | Classification | Basis |
|---|---|---|
| Composite/nested feedback (precision stage encloses power stage) | ALREADY PRESENT | The programme's core architecture: exact verifiers enclose approximate producers (fleet/ML propose, exact computation and Lean dispose); §9.1's op-amp row one level up. |
| Sense the correction at the FINAL output | PRESENT-BUT-UNNAMED | Done at the Prize collector (final programs verified, not solver intermediates) and in cross-node identical-log-sha checks; violated wherever avenue verdicts rest on intermediate metrics; the ledger's P = verified yield / compute is the unnamed attempt to sense at the output. |
| Error cancellation, systematic vs random | PRESENT-BUT-UNNAMED | Producer bias is cancelled by the enclosing exact loop (any candidate exits exact-or-rejected); noise is never cancelled, only routed around (fleet strain fallback). Standing example pair: LTS's systematic overstatement (auditable) vs exit-128 noise (not auditable away). |
| Two controllers, one loop → oscillation; cure = dominant pole | PRESENT-BUT-UNNAMED + BUILDABLE GAP → WCAS-AV-LOOPAUDIT | Same phenomenon at the steering layer: the Dec 27 Hodge STATE fork was two drivers correcting one state with no dominance rule, and it oscillated into two lineages; the cure actually applied (single-writer lanes, the Dec 28 Hodge item split) IS a dominant-pole assignment. Amendment 1 is the same cure family one layer down. |
| Compensation C1/C2 (damping in the feedback path) | ALREADY PRESENT | Schmitt dwell + the Amendment 1 band are WCAS's feedback-path compensation (respond to sustained error, ignore fast error); inverse recorded: DiscrepancyAmplifyingGate is deliberate anti-compensation, used where fast response is wanted. |
