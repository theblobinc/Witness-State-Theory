"""WG-ARP candidate primitives; no admission or authorization authority."""
from dataclasses import dataclass
from hashlib import shake_256
import math
import re
import struct

_DIGEST = re.compile(r"shake256-512:[0-9a-f]{128}")

def _digest(value):
    if not isinstance(value, str) or not _DIGEST.fullmatch(value):
        raise ValueError("invalid SHAKE256-512 identity")
    return value

def _label(value, limit):
    if not isinstance(value, str) or not value.strip() or len(value) > limit:
        raise ValueError("invalid label")
    return value

@dataclass(frozen=True)
class RepresentationProfile:
    encoder_id: str
    encoder_digest: str
    space_id: str
    modality: str
    dimension: int
    metric: str
    encoding: str = "float32-le"
    normalization: str = "none"

    def __post_init__(self):
        _label(self.encoder_id, 256)
        _digest(self.encoder_digest)
        _label(self.space_id, 256)
        _label(self.modality, 128)
        if type(self.dimension) is not int or self.dimension < 1:
            raise ValueError("invalid dimension")
        if self.metric not in ("cosine", "inner_product", "l2"):
            raise ValueError("invalid metric")
        if self.encoding != "float32-le" or self.normalization not in ("none", "unit_l2"):
            raise ValueError("invalid encoding or normalization")

    @property
    def partition(self):
        return (self.encoder_id, self.encoder_digest, self.space_id,
                self.modality, self.dimension, self.metric, self.encoding,
                self.normalization)

    def canonical_vector(self, values, *, max_dimension):
        if type(max_dimension) is not int or not 1 <= self.dimension <= max_dimension:
            raise ValueError("encoder/resource dimension ceiling")
        if len(values) != self.dimension:
            raise ValueError("dimension mismatch")
        data = bytearray()
        for value in values:
            if isinstance(value, (bool, str, bytes)):
                raise ValueError("invalid component")
            try:
                number = float(value)
                packed = struct.pack("<f", number)
                component = struct.unpack("<f", packed)[0]
            except (TypeError, ValueError, OverflowError, struct.error) as exc:
                raise ValueError("invalid component") from exc
            if not math.isfinite(component):
                raise ValueError("nonfinite component")
            data.extend(b"\x00" * 4 if component == 0 else packed)
        if self.metric == "cosine" or self.normalization == "unit_l2":
            norm = math.hypot(*(x[0] for x in struct.iter_unpack("<f", data)))
            if norm == 0 or (self.normalization == "unit_l2" and
                             not math.isclose(norm, 1.0, rel_tol=1e-5)):
                raise ValueError("invalid vector norm")
        return bytes(data)

    def vector_digest(self, values, *, max_dimension):
        return "shake256-512:" + shake_256(
            self.canonical_vector(values, max_dimension=max_dimension)).hexdigest(64)

# Independent receiving-side WG-SFM teaching candidate wire contract.
_TEACHER_FIXED = {
    "schema": "wg-sfm-recurrent-teacher-candidate/v1",
    "teacher_id": "wg-sfm-python-shared-cell-v1",
    "proposal_only": True,
    "source_witness_verified": False,
    "outcome_witness_verified": False,
    "promotion_witness_verified": False,
    "encoder_verified": False,
    "training_authority": False,
    "production_authority": False,
    "profile_id": "WG-SFM-SHARED-CELL-PY/1",
    "proposal_authority": False,
    "truth_authority": False,
    "proof_authority": False,
    "promotion_authority": False,
    "execution_authority": False,
    "external_mutation_authority": False,
    "self_model_write_authority": False,
    "self_kernel_write_authority": False,
    "witness_gate_required": True,
    "positive_cross_training_requires_promotion_witness": True,
    "negative_outcome_trains_sfm_avoidance_only": True,
}
_TEACHER_DYNAMIC = {
    "input_profile", "target_profile", "input_vector_digest", "target_vector_digest",
    "vector_bytes", "source_ref", "outcome_ref", "promotion_witness_ref",
}
_TEACHER_TRANSPORT = {"binding_digest", "input_values", "target_values"}


def verify_recurrent_teacher_candidate(candidate, *, max_dimension, max_vector_bytes):
    """Verify exact candidate integrity; no witness, inference or training authority.

    This receiver reconstructs its own Memory-local profiles. It does not import
    Runtime classes, trust sender authority flags or consult a learned core.
    Digest consistency alone is not authentication or replay prevention.
    """
    from dataclasses import asdict, fields
    from hmac import compare_digest
    import json

    if type(candidate) is not dict or set(candidate) != (
        set(_TEACHER_FIXED) | _TEACHER_DYNAMIC | _TEACHER_TRANSPORT
    ):
        raise ValueError("teacher_candidate_schema")
    for key, expected in _TEACHER_FIXED.items():
        value = candidate[key]
        if type(value) is not type(expected) or value != expected:
            raise ValueError("teacher_candidate_authority_or_schema")
    for key in ("source_ref", "outcome_ref", "promotion_witness_ref", "binding_digest",
                "input_vector_digest", "target_vector_digest"):
        _digest(candidate[key])
    profile_keys = {field.name for field in fields(RepresentationProfile)}
    profiles = []
    for key in ("input_profile", "target_profile"):
        raw = candidate[key]
        if type(raw) is not dict or set(raw) != profile_keys:
            raise ValueError("teacher_candidate_profile_schema")
        if any(type(raw[k]) is not str for k in profile_keys - {"dimension"}):
            raise ValueError("teacher_candidate_profile_type")
        profiles.append(RepresentationProfile(**raw))
    if type(max_dimension) is not int or not all(
        1 <= p.dimension <= max_dimension for p in profiles
    ):
        raise ValueError("teacher_candidate_dimension_ceiling")
    size = 4 * sum(p.dimension for p in profiles)
    if (type(max_vector_bytes) is not int or size > max_vector_bytes
            or type(candidate["vector_bytes"]) is not int or candidate["vector_bytes"] != size):
        raise ValueError("teacher_candidate_vector_budget")
    canonical = []
    for prefix, profile, value_key in zip(
        ("input", "target"), profiles, ("input_values", "target_values")
    ):
        values = candidate[value_key]
        if type(values) is not list or len(values) != profile.dimension or any(
            type(x) not in (int, float) for x in values
        ):
            raise ValueError("teacher_candidate_vector_schema")
        encoded = profile.canonical_vector(values, max_dimension=max_dimension)
        actual = "shake256-512:" + shake_256(encoded).hexdigest(64)
        if not compare_digest(actual, candidate[prefix + "_vector_digest"]):
            raise ValueError("teacher_candidate_vector_commitment")
        canonical.append([row[0] for row in struct.iter_unpack("<f", encoded)])
    binding = {key: candidate[key] for key in _TEACHER_FIXED.keys() | _TEACHER_DYNAMIC}
    binding["input_profile"], binding["target_profile"] = map(asdict, profiles)
    encoded = json.dumps(binding, sort_keys=True, separators=(",", ":"),
                         ensure_ascii=False, allow_nan=False).encode("utf-8")
    actual = "shake256-512:" + shake_256(
        b"XAVI/WG-SFM/RECURRENT-TEACHER/v1\x00" + encoded
    ).hexdigest(64)
    if not compare_digest(actual, candidate["binding_digest"]):
        raise ValueError("teacher_candidate_binding_commitment")
    return {
        **binding, "binding_digest": actual,
        "input_values": canonical[0], "target_values": canonical[1],
        "integrity_verified": True, "witnesses_authenticated": False,
        "execution_authorized": False, "training_admitted": False,
    }


def candidate_binding(*, object_id, object_type, profile, values, witness_ref, max_dimension):
    """Return exact candidate claims for independent witness/ACL verification."""
    from dataclasses import asdict
    return {"schema": "wg-arp-v1", "object_id": _digest(object_id),
            "object_type": _label(object_type, 256), "profile": asdict(profile),
            "vector_digest": profile.vector_digest(values, max_dimension=max_dimension),
            "witness_ref": _digest(witness_ref)}
