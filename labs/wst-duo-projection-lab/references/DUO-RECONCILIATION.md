# DUO / collapse-fibre reconciliation — evidence pass (bootstrap B, 2026-12-20)
Status: EVIDENCE COLLECTED; adoption decisions recorded at the end. Nothing here redefines DUO; upstream files are input only.

## verify_collapse_fibre.py copies found: 25
- rev50pkg copy/copies: ['/datastore2/xavi-wg/math/rev50fix/pkg/verification/verify_collapse_fibre.py', '/datastore2/xavi-wg/math/wst-rev13/rev50pkg/verification/verify_collapse_fibre.py']
- designated current successor (highest rev dir, then mtime): `/datastore2/xavi-wg/math/rev50fix/pkg/verification/verify_collapse_fibre.py`

## rev50pkg: `/datastore2/xavi-wg/math/rev50fix/pkg/verification/verify_collapse_fibre.py` sha256=9529603b18dedc1554120af73e54557ab26ec68b156c0217b4dd22217afd3ade size=6520
Definitions/constants extracted:
```
L29: INF = "inf"
L30: CHECKS = 0
L33: def check(cond):
L39: def kappa(p, a=F(0)):
L44: def kappa_rational(num, den, a=F(0)):
L52: def main():
L118: def make_record(p, q, relation):
L126: def relation_of(p, q):
L135: def check_record(rec):
```
Germ/zero-type/collapsed lines (first 40):
```
ZT_p classifies germs.  The fibre kappa_p^{-1}(0) is a set of germs, not
distinct germs can share one class (x + x^2 and x + x^3 both have type
same germ  =>  same zero type  =>  same collapsed value,
has no finite value at a pole (the Lean kernel's partial collapsed
verify_zero_types.py.  Flat germs are definition-level labels in the
from verify_zero_types import zero_type, rational_zero_type, peval
"""Finite collapsed value of a polynomial germ (its value at a)."""
"""Partial collapse of a rational germ: None at a pole, else value."""
# 1. The fibre over 0 is a set of germs, partitioned by zero type.
classes.setdefault(zero_type(p, A), []).append(p)
check(zero_type(p, A) == t and kappa(p, A) == 0)
#    same zero type => same collapsed value; converses fail.
if zero_type(p, A) == zero_type(q, A):
check(zero_type(x, A) == (1, F(1)) and zero_type(x2, A) == (2, F(1)))
# Type-equal but germ-distinct: x + x^2 vs x + x^3, both (1, 1).
check(zero_type(g1, A) == zero_type(g2, A) == (1, F(1)))
t = zero_type(p, A)
check(rational_zero_type(num, den, A) == t_expected)
# A rational germ with nonnegative order has its finite kappa, and
check(rational_zero_type(x, one, A) == (1, F(1)))
check(rational_zero_type((F(3), F(1)), one, A) == (0, F(3)))
# 4. Records: relations between two germs, recomputed and checked.
return "same_germ"
if zero_type(p, A) == zero_type(q, A):
return "same_type_distinct_germ"
make_record(x, x, "same_germ"),
make_record(g1, g2, "same_type_distinct_germ"),
for wrong in ("same_germ", "same_type_distinct_germ",
```

## current successor: `/datastore2/xavi-wg/math/rev50fix/pkg/verification/verify_collapse_fibre.py` sha256=9529603b18dedc1554120af73e54557ab26ec68b156c0217b4dd22217afd3ade size=6520
Definitions/constants extracted:
```
L29: INF = "inf"
L30: CHECKS = 0
L33: def check(cond):
L39: def kappa(p, a=F(0)):
L44: def kappa_rational(num, den, a=F(0)):
L52: def main():
L118: def make_record(p, q, relation):
L126: def relation_of(p, q):
L135: def check_record(rec):
```
Germ/zero-type/collapsed lines (first 40):
```
ZT_p classifies germs.  The fibre kappa_p^{-1}(0) is a set of germs, not
distinct germs can share one class (x + x^2 and x + x^3 both have type
same germ  =>  same zero type  =>  same collapsed value,
has no finite value at a pole (the Lean kernel's partial collapsed
verify_zero_types.py.  Flat germs are definition-level labels in the
from verify_zero_types import zero_type, rational_zero_type, peval
"""Finite collapsed value of a polynomial germ (its value at a)."""
"""Partial collapse of a rational germ: None at a pole, else value."""
# 1. The fibre over 0 is a set of germs, partitioned by zero type.
classes.setdefault(zero_type(p, A), []).append(p)
check(zero_type(p, A) == t and kappa(p, A) == 0)
#    same zero type => same collapsed value; converses fail.
if zero_type(p, A) == zero_type(q, A):
check(zero_type(x, A) == (1, F(1)) and zero_type(x2, A) == (2, F(1)))
# Type-equal but germ-distinct: x + x^2 vs x + x^3, both (1, 1).
check(zero_type(g1, A) == zero_type(g2, A) == (1, F(1)))
t = zero_type(p, A)
check(rational_zero_type(num, den, A) == t_expected)
# A rational germ with nonnegative order has its finite kappa, and
check(rational_zero_type(x, one, A) == (1, F(1)))
check(rational_zero_type((F(3), F(1)), one, A) == (0, F(3)))
# 4. Records: relations between two germs, recomputed and checked.
return "same_germ"
if zero_type(p, A) == zero_type(q, A):
return "same_type_distinct_germ"
make_record(x, x, "same_germ"),
make_record(g1, g2, "same_type_distinct_germ"),
for wrong in ("same_germ", "same_type_distinct_germ",
```

## S54-related files under wst-rev13: 0

S54.1 / five-axis mention lines (first 60):
```

```

## wst-memory-stack hashed modules in inventory: 57

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_external_count_law_monitor.py`
```
L17: DUO_EXTERNAL_COUNT_LAW_MONITOR_SCHEMA = "xavi-duo-external-count-law-monitor/v1"
L21: def _pos_int(value: object, label: str) -> int:
L27: def external_count_law_monitor(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_external_count_law_segmentation.py`
```
L17: DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SCHEMA = "xavi-duo-external-count-law-segmentation/v1"
L21: def _pos_int(value: object, label: str) -> int:
L27: def external_count_law_segmentation(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_external_count_schedule_order.py`
```
L16: DUO_EXTERNAL_COUNT_SCHEDULE_ORDER_SCHEMA_VERSION = "xavi-duo-external-count-schedule-order/v1"
L20: def _pos_int(value: object, label: str) -> int:
L26: def external_count_schedule_order(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_finite_difference_modulus.py`
```
L15: DUO_FINITE_DIFFERENCE_MODULUS_SEQUENCE_SCHEMA = "xavi-duo-finite-difference-modulus-sequence/v1"
L19: def _positive_int(value: object, label: str) -> int:
L25: def _nonnegative_int(value: object, label: str) -> int:
L31: def _exact_descriptor(value: int) -> dict[str, object]:
L43: def _normalize_positive_token(token: object, index: int) -> str:
L57: def _window_moduli(window: dict[str, object]) -> Iterator[int]:
L66: def _difference_key_from_prefix(prefix: Sequence[int], min_modulus: int, width: int) -> list[int]:
L75: def _rewind_difference_key(residues: Sequence[int], steps: int, width: int) -> list[int]:
L84: def _modulus_history_from_difference_key(
L96: def _key_descriptor(residues: Sequence[int], min_modulus: int) -> dict[str, object]:
L104: def _cartesian_window_prefixes(windows: Sequence[dict[str, object]], index: int = 0, prefix: list[int] | None = None):
L116: def finite_difference_modulus_sequence_ambiguity(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_monitor_evidence.py`
```
L12: DUO_LAW_MONITOR_EVIDENCE_RECEIPT_SCHEMA = "xavi-duo-law-monitor-evidence-receipt/v1"
L13: DUO_LAW_MONITOR_SOURCE_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-SOURCE/v1"
L14: DUO_LAW_MONITOR_HISTORY_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-HISTORY/v1"
L15: DUO_LAW_MONITOR_EVENTS_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVENTS/v1"
L16: DUO_LAW_MONITOR_EVIDENCE_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE/v1"
L24: def _monitor_from_descriptor(descriptor: Mapping[str, Any]) -> Mapping[str, Any]:
L36: def _validate_source_descriptor(descriptor: Mapping[str, Any]) -> Mapping[str, Any]:
L56: def _digest(domain: str, value: Any) -> str:
L60: def build_duo_law_monitor_evidence_receipt(
L106: def verify_duo_law_monitor_evidence_receipt(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_monitor_evidence_chain.py`
```
L14: DUO_LAW_MONITOR_EVIDENCE_CHAIN_SCHEMA = "xavi-duo-law-monitor-evidence-chain/v1"
L15: DUO_LAW_MONITOR_EVIDENCE_CHAIN_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN/v1"
L19: def _positive_safe_integer(value: object, label: str) -> int:
L25: def _optional_duoid(value: object, label: str) -> str | None:
L33: def verify_duo_law_monitor_evidence_chain_entries(
L106: def verify_duo_law_monitor_evidence_chain(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_monitor_evidence_chain_continuation.py`
```
L11: DUO_LAW_MONITOR_EVIDENCE_CHAIN_CONTINUATION_SCHEMA = "xavi-duo-law-monitor-evidence-chain-continuation/v1"
L12: DUO_LAW_MONITOR_EVIDENCE_CHAIN_CONTINUATION_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-CONTINUATION/v1"
L16: def _positive_safe_integer(value: object, label: str) -> int:
L22: def continue_duo_law_monitor_evidence_chain_checkpoints(
L128: def verify_duo_law_monitor_evidence_chain_continuation(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_monitor_evidence_chain_extension.py`
```
L16: DUO_LAW_MONITOR_EVIDENCE_CHAIN_EXTENSION_SCHEMA = "xavi-duo-law-monitor-evidence-chain-extension/v1"
L17: DUO_LAW_MONITOR_EVIDENCE_CHAIN_EXTENSION_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-EXTENSION/v1"
L21: def _duoid(value: object, label: str) -> str:
L27: def _positive_safe_integer(value: object, label: str) -> int:
L33: def _validate_base_chain_checkpoint(chain: Mapping[str, Any], expected_digest: str) -> dict[str, Any]:
L91: def extend_duo_law_monitor_evidence_chain(
L174: def verify_duo_law_monitor_evidence_chain_extension(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_monitor_evidence_chain_lineage.py`
```
L15: DUO_LAW_MONITOR_EVIDENCE_CHAIN_LINEAGE_SCHEMA = "xavi-duo-law-monitor-evidence-chain-lineage/v1"
L16: DUO_LAW_MONITOR_EVIDENCE_CHAIN_LINEAGE_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-LINEAGE/v1"
L34: def _duoid(value: object, label: str) -> str:
L40: def _positive_safe_integer(value: object, label: str) -> int:
L46: def _validate_checkpoint(
L105: def prove_duo_law_monitor_evidence_chain_lineage(
L203: def verify_duo_law_monitor_evidence_chain_lineage(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_monitor_evidence_chain_projection.py`
```
L12: DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_SCHEMA = "xavi-duo-law-monitor-evidence-chain-projection/v1"
L13: DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_DIGEST_DOMAIN = "DUO-MATH/LAW-MONITOR-EVIDENCE-CHAIN-PROJECTION/v1"
L17: def _positive_safe_integer(value: object, label: str) -> int:
L23: def project_duo_law_monitor_evidence_chain_checkpoint(
L111: def verify_duo_law_monitor_evidence_chain_projection(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_monitor_evidence_chain_projection_path_independence.py`
```
L13: DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_INDEPENDENCE_SCHEMA = (
L16: DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_INDEPENDENCE_DIGEST_DOMAIN = (
L22: def _positive_safe_integer(value: object, label: str) -> int:
L28: def _checkpoint_list(value: object, *, max_checkpoints: int) -> list[dict[str, Any]]:
L52: def prove_duo_law_monitor_evidence_chain_projection_path_independence(
L159: def verify_duo_law_monitor_evidence_chain_projection_path_independence(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_monitor_evidence_chain_projection_path_refinement_invariance.py`
```
L13: DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_REFINEMENT_INVARIANCE_SCHEMA = (
L16: DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_PATH_REFINEMENT_INVARIANCE_DIGEST_DOMAIN = (
L21: def _pairs(proof: Mapping[str, Any]) -> list[tuple[int, str]]:
L27: def _subsequence_positions(
L41: def prove_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
L124: def verify_duo_law_monitor_evidence_chain_projection_path_refinement_invariance(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_monitor_evidence_chain_projection_transitivity.py`
```
L13: DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_TRANSITIVITY_SCHEMA = (
L16: DUO_LAW_MONITOR_EVIDENCE_CHAIN_PROJECTION_TRANSITIVITY_DIGEST_DOMAIN = (
L22: def _positive_safe_integer(value: object, label: str) -> int:
L28: def prove_duo_law_monitor_evidence_chain_projection_transitivity(
L120: def verify_duo_law_monitor_evidence_chain_projection_transitivity(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_segmentation_evidence.py`
```
L14: DUO_EXTERNAL_COUNT_LAW_SEGMENTATION_SOURCE_SCHEMA = "xavi-duo-external-count-law-segmentation-source/v1"
L15: DUO_LAW_SEGMENTATION_PROVENANCE_SCHEMA = "xavi-duo-evidence-provenance/v1"
L16: DUO_LAW_SEGMENTATION_EVIDENCE_RECEIPT_SCHEMA = "xavi-duo-law-segmentation-evidence-receipt/v1"
L17: DUO_LAW_SEGMENTATION_SOURCE_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-SOURCE/v1"
L18: DUO_LAW_SEGMENTATION_OBSERVATIONS_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-OBSERVATIONS/v1"
L19: DUO_LAW_SEGMENTATION_PROVENANCE_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-PROVENANCE/v1"
L20: DUO_LAW_SEGMENTATION_RESOLUTION_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-RESOLUTION/v1"
L21: DUO_LAW_SEGMENTATION_HISTORY_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-HISTORY/v1"
L22: DUO_LAW_SEGMENTATION_DESCRIPTOR_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-DESCRIPTOR/v1"
L23: DUO_LAW_SEGMENTATION_SEGMENTS_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-SEGMENTS/v1"
L24: DUO_LAW_SEGMENTATION_CHANGE_POINTS_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-CHANGE-POINTS/v1"
L25: DUO_LAW_SEGMENTATION_UNRESOLVED_TAIL_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-UNRESOLVED-TAIL/v1"
L26: DUO_LAW_SEGMENTATION_PERSISTENCE_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-PERSISTENCE/v1"
L27: DUO_LAW_SEGMENTATION_EVIDENCE_DIGEST_DOMAIN = "DUO-MATH/LAW-SEGMENTATION-EVIDENCE/v1"
L41: def _digest(domain: str, value: Any) -> str:
L45: def _nonempty_string(value: object, label: str) -> str:
L52: def _validate_provenance(provenance: object) -> Mapping[str, Any]:
L68: def _validate_source(source: Mapping[str, Any]) -> tuple[dict[str, Any], Mapping[str, Any]]:
L93: def build_duo_law_segmentation_evidence_receipt(
L156: def verify_duo_law_segmentation_evidence_receipt(receipt: Mapping[str, Any], source: Mapping[str, Any]) -> bool:
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_law_segmentation_memory_admission.py`
```
L15: DUO_LAW_SEGMENTATION_MEMORY_ADMISSION_SCHEMA = "xavi-duo-law-segmentation-memory-admission/v1"
L16: DUO_LAW_SEGMENTATION_SRNN_REFERENCE_SCHEMA = "xavi-duo-law-segmentation-srnn-reference/v1"
L30: def _verified_segmentation(source: Mapping[str, Any], receipt: Mapping[str, Any]) -> dict[str, Any]:
L56: def _compact_segments(segmentation: Mapping[str, Any]) -> list[dict[str, Any]]:
L71: def _compact_change_points(segmentation: Mapping[str, Any]) -> list[dict[str, Any]]:
L85: def duo_law_segmentation_srnn_reference(
L122: def duo_law_segmentation_memory_observation_kwargs(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_math.py`
```
L16: DUO_NUMERAL_STANDARD = "DUO-Math Numerals v0.1"
L17: DUO_MATH_PROFILE = "xavi-duo-math/numerals-v0.1"
L18: DUO_TOKEN_AMBIGUITY_WINDOW_SCHEMA_VERSION = "xavi-duo-token-ambiguity-window/v1"
L19: DUO_COUNT_MODULUS_BANDS_SCHEMA_VERSION = "xavi-duo-count-modulus-bands/v1"
L20: DUO_TOKEN_COUNT_MODULUS_RESOLUTION_SCHEMA_VERSION = "xavi-duo-token-count-modulus-resolution/v1"
L21: DUO_NUMERAL_CONTEXT_SCHEMA_VERSION = "xavi-duo-math/numeral-context/v1"
L24: DUO_WITNESS_MODULUS = 1
L25: DUO_LEFT_ALPHABET = "ABCDEFGHIJ"
L26: DUO_RIGHT_ALPHABET = "abcdefghij"
L29: def _bijective_encode(value: int, alphabet: str, *, field: str) -> str:
L43: def _bijective_decode(text: str, alphabet: str, *, field: str) -> int:
L59: def left_continuation_from_group(group: int) -> str:
L64: def group_from_left_continuation(text: str) -> int:
L68: def right_identity_from_count(count: int) -> str:
L73: def count_from_right_identity(text: str) -> int:
L77: def encode_magnitude(magnitude: int) -> str:
L86: def decode_magnitude(symbol: str) -> int:
L98: def encode_mod_count(count: int, modulus: int) -> str:
L116: def decode_mod_count(symbol: str, modulus: int) -> int:
L145: def decompose_mod_count(count: int, modulus: int) -> dict[str, int | str]:
L184: def project_mod_count(count: int, moduli: list[int] | tuple[int, ...]) -> list[dict[str, int | str]]:
L194: def count_modulus_band_count(count: int) -> int:
L206: def count_modulus_bands(
L379: def resolve_modulus_for_count(
L515: def token_ambiguity_window(token: str, *, min_modulus: int = 1, max_modulus: int) -> dict[str, object]:
L595: def encode_signed(value: int) -> str:
L606: def decode_signed(symbol: str) -> int | str:
L619: def ordinal_from_codec_count(count: int) -> int:
L626: def codec_count_from_ordinal(ordinal: int) -> int:
L633: def ordinal_label(ordinal: int) -> str:
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_modulus_history_forecast.py`
```
L10: DUO_MODULUS_HISTORY_FORECAST_SCHEMA = "xavi-duo-modulus-history-forecast/v1"
L14: def _pos_int(value: object, label: str) -> int:
L20: def _levels(history: list[int], min_modulus: int, width: int, order: int) -> list[list[int]]:
L28: def modulus_history_forecast(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_modulus_history_forecast_validation.py`
```
L10: DUO_MODULUS_HISTORY_FORECAST_VALIDATION_SCHEMA = "xavi-duo-modulus-history-forecast-validation/v1"
L14: def _pos_int(value: object, label: str) -> int:
L20: def modulus_history_forecast_validation(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_modulus_history_law_monitor.py`
```
L13: DUO_MODULUS_HISTORY_LAW_MONITOR_SCHEMA = "xavi-duo-modulus-history-law-monitor/v1"
L17: def _pos_int(value: object, label: str) -> int:
L23: def _sig_key(signature: object) -> tuple[object, object] | None:
L29: def modulus_history_law_monitor(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_modulus_history_law_segmentation.py`
```
L11: DUO_MODULUS_HISTORY_LAW_SEGMENTATION_SCHEMA = "xavi-duo-modulus-history-law-segmentation/v1"
L15: def _pos_int(value: object, label: str) -> int:
L21: def modulus_history_law_segmentation(
L57: def add_work(value: object) -> None:
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_modulus_history_law_stability.py`
```
L11: DUO_MODULUS_HISTORY_LAW_STABILITY_SCHEMA = "xavi-duo-modulus-history-law-stability/v1"
L15: def _pos_int(value: object, label: str) -> int:
L21: def modulus_history_law_stability(
L116: def sig_key(row: dict[str, object]) -> tuple[object, object]:
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_modulus_history_rolling_forecast_validation.py`
```
L10: DUO_MODULUS_HISTORY_ROLLING_FORECAST_VALIDATION_SCHEMA = "xavi-duo-modulus-history-rolling-forecast-validation/v1"
L13: def _pos_int(value: object, label: str) -> int:
L18: def modulus_history_rolling_forecast_validation(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_modulus_history_schedule_order.py`
```
L15: DUO_MODULUS_HISTORY_SCHEDULE_ORDER_SCHEMA = "xavi-duo-modulus-history-schedule-order/v1"
L19: def _positive_int(value: object, label: str) -> int:
L25: def modulus_history_schedule_order(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_modulus_history_walk_forward_validation.py`
```
L15: DUO_MODULUS_HISTORY_WALK_FORWARD_VALIDATION_SCHEMA = "xavi-duo-modulus-history-walk-forward-validation/v1"
L19: def _pos_int(value: object, label: str) -> int:
L25: def modulus_history_walk_forward_validation(
```

### `/datastore2/xavi-wg/math/wst-memory-stack/vendor/xavi-memory/src/xavi_memory/duo_relative_modulus.py`
```
L19: DUO_RELATIVE_MODULUS_RESOLUTION_SCHEMA = "xavi-duo-relative-modulus-resolution/v1"
L22: def _parse_positive_token(token: str) -> dict[str, object]:
L45: def resolve_relative_modulus(
```

## Adoption decisions (this lab, pending deeper S54.1 reading)
- The lab ADOPTS the anchor chain as upstream-stated: same germ => same zero
  type => same collapsed value, neither implication reversing; dimensional
  analogue (same state => same witnessed projection => same numerical
  projection) is INVESTIGATED, not assumed.
- The directive's proposed classification list is NOT adopted wholesale.
  Terms are provisionally sorted: (i) candidate algebraic/typed outcomes
  (AdditiveIdentity, MultiplicativeAnnihilation, ExactCancellation,
  ProjectedOut, Empty); (ii) epistemic/observational metadata
  (Unobserved, Unknown, Undefined, BelowResolution, NoObservedEvents);
  (iii) information-status metadata (InformationDiscarded/Preserved/
  Recoverable/Irrecoverable); (iv) dynamical status (Terminal, Recurrent,
  Realized, Inadmissible). Final reconciliation requires the S54.1 five-axis
  source text; if it is not locatable in-tree, that is recorded as
  UNRESOLVED, not papered over.
- Classification of this document: computationally verified within stated
  bounds (extractions are verbatim line pulls with hashes above).
