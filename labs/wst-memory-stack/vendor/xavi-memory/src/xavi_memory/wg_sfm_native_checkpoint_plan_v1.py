# SPDX-License-Identifier: MIT
"""Typed native checkpoint candidate planning; never executes training.

The expected plan and target profile must come from the trusted deployment,
not the teacher candidate. Only exact native-state targets are admitted by
this version; an independently qualified typed transform is a future mode.
"""
import copy
import math
import struct
from dataclasses import asdict
from .wg_adaptive_representation_v1 import RepresentationProfile, verify_recurrent_teacher_candidate
from .wg_sfm_teacher_witness_v1 import _commit, _ref

SCHEMA = "wg-sfm-native-checkpoint-plan/v1"
FIELDS = {"schema", "parent_checkpoint_ref", "binding_ref", "input_profile",
          "target_profile", "state_dim", "learning_rate_ppm", "max_grad_norm_milli",
          "steps", "max_projection_bytes", "state_update", "target_transform",
          "input_normalization", "target_normalization"}


def plan_ref(plan):
    if type(plan) is not dict or set(plan) != FIELDS or plan["schema"] != SCHEMA:
        raise ValueError("native_checkpoint_plan_schema")
    _ref(plan["parent_checkpoint_ref"])
    _ref(plan["binding_ref"])
    for field in ("input_profile", "target_profile"):
        if type(plan[field]) is not dict:
            raise ValueError("native_checkpoint_plan_profile")
        profile = RepresentationProfile(**plan[field])
        if asdict(profile) != plan[field]:
            raise ValueError("native_checkpoint_plan_profile")
    d = plan["state_dim"]
    if type(d) is not int or not 4 <= d <= 4096 or d % 2:
        raise ValueError("native_checkpoint_plan_state_dim")
    for field, lower, upper in (("learning_rate_ppm",1,100000),
                                ("max_grad_norm_milli",1,5000),
                                ("max_projection_bytes",1,134217728)):
        value = plan[field]
        if type(value) is not int or not lower <= value <= upper:
            raise ValueError("native_checkpoint_plan_budget")
    if (type(plan["steps"]) is not int or plan["steps"] != 1
            or plan["state_update"] is not False
            or plan["target_transform"] != "exact-native-state"
            or plan["input_normalization"] != "native-unit-l2"
            or plan["target_normalization"] != "native-unit-l2"):
        raise ValueError("native_checkpoint_plan_mode")
    if plan["target_profile"]["dimension"] != d:
        raise ValueError("native_checkpoint_target_dimension")
    return _commit(b"XAVI/WG-SFM/NATIVE-CHECKPOINT-PLAN/v1", plan)


def prepare_native_sample(candidate, plan, *, expected_plan_ref,
                          expected_parent_checkpoint_ref, trusted_target_profile,
                          max_dimension, max_vector_bytes, max_projection_bytes):
    """Return a typed sample specification, not an authorization or executor."""
    candidate, plan = copy.deepcopy(candidate), copy.deepcopy(plan)
    _ref(expected_plan_ref)
    _ref(expected_parent_checkpoint_ref)
    ref = plan_ref(plan)
    if ref != expected_plan_ref or plan["parent_checkpoint_ref"] != expected_parent_checkpoint_ref:
        raise ValueError("native_checkpoint_plan_identity")
    if type(trusted_target_profile) is not RepresentationProfile:
        raise ValueError("native_checkpoint_trusted_target_required")
    verify_recurrent_teacher_candidate(candidate, max_dimension=max_dimension,
                                       max_vector_bytes=max_vector_bytes)
    if (candidate["binding_digest"] != plan["binding_ref"]
            or candidate["input_profile"] != plan["input_profile"]
            or candidate["target_profile"] != plan["target_profile"]
            or plan["target_profile"] != asdict(trusted_target_profile)):
        raise ValueError("native_checkpoint_profile_binding")
    inp = RepresentationProfile(**plan["input_profile"])
    target = RepresentationProfile(**plan["target_profile"])
    projection_bytes = 8 * plan["state_dim"] * (inp.dimension + 1)
    if (type(max_projection_bytes) is not int or max_projection_bytes < 1
            or projection_bytes > min(max_projection_bytes, plan["max_projection_bytes"])):
        raise ValueError("native_checkpoint_projection_budget")
    x = [v[0] for v in struct.iter_unpack("<f", inp.canonical_vector(
        candidate["input_values"],max_dimension=max_dimension))]
    y = [v[0] for v in struct.iter_unpack("<f", target.canonical_vector(
        candidate["target_values"],max_dimension=max_dimension))]
    if math.hypot(*x) == 0 or math.hypot(*y) == 0:
        raise ValueError("native_checkpoint_zero_vector")
    profile_ref = _commit(b"XAVI/WG-ARP/RECURRENT-INPUT/v1", asdict(inp))
    return dict(schema="wg-sfm-native-checkpoint-sample/v1",
                training_plan_ref=ref, parent_checkpoint_ref=expected_parent_checkpoint_ref,
                binding_ref=candidate["binding_digest"], representation_profile_ref=profile_ref,
                modality="arp-profile:"+profile_ref, input_vector=x, teacher_vector=y,
                teacher_id="wg-sfm-profile:"+_commit(b"XAVI/WG-SFM/NATIVE-TARGET/v1",asdict(target)),
                provenance_digest=candidate["binding_digest"], evidence_weight=1.0,
                learning_rate=plan["learning_rate_ppm"]/1000000,
                max_grad_norm=plan["max_grad_norm_milli"]/1000,
                projection_parameter_bytes=projection_bytes, update_state=False,
                training_admitted=False, execution_authorized=False,
                production_authority=False, promotion_authority=False)
