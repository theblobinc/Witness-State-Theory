# SPDX-License-Identifier: MIT OR Apache-2.0
"""Pure replay-to-retrieval preparation. Not a current-policy or execution gate."""
from __future__ import annotations
import hashlib
import re
from .crypto_primitives import contract_canonical_bytes, framed_shake256_digest
from .meta_witness_codec_v1 import canonical_meta
from .reversible_semantic_projection_v1 import search_vector
from .temporal_chain_replay_v1 import replay_chain

def _ref(value):
    if type(value) is not str or not re.fullmatch(r"shake256-512:[0-9a-f]{128}",value):
        raise ValueError("commitment_required")
    return value

def prepare_replayed_context(context, records, *, expected_scopes,
                             expected_head_ref, expected_profile_ref,
                             trusted_public_key):
    """Expectations and verifier key must come from trusted server-side custody.

    The caller must authenticate the principal, resolve current policy and verify
    chain freshness/uniqueness independently before retrieval or dispatch.
    This helper neither queries Memory nor grants admission.
    """
    raw=canonical_meta(context)
    _ref(expected_head_ref)
    _ref(expected_profile_ref)
    replay=replay_chain(records,expected_scopes=expected_scopes,
                        expected_head_ref=expected_head_ref,
                        trusted_public_key=trusted_public_key)
    head=replay["objects"][-1]
    if canonical_meta(head["object"])!=raw:
        raise ValueError("context_binding")
    projection=records[-1]["projection"]
    state=projection["state"]
    if state["profile_ref"]!=expected_profile_ref:
        raise ValueError("projection_profile_mismatch")
    vector=search_vector(projection)
    body={"schema":"xavi-wg/replayed-context-candidate/v1",
          "context_ref":"shake256-512:"+hashlib.shake_256(raw).hexdigest(64),
          "chain_receipt_ref":replay["receipt"]["receipt_ref"],
          "head_ref":expected_head_ref,
          "scope":dict(expected_scopes[-1]),
          "profile_ref":expected_profile_ref,
          "projection_ref":state["projection_ref"],
          "feature_dimension":len(vector),
          "feature_vector":vector,
          "temporal":dict(head["temporal"]),
          "historical_replay_verified":True,
          "current_policy_verified":False,
          "freshness_verified":False,
          "replay_uniqueness_verified":False,
          "semantic_admission":False,
          "production_authority":False,
          "witness_gate_required":True}
    return dict(body,candidate_ref="shake256-512:"+framed_shake256_digest(
        "XAVI/WG-REPLAYED-CONTEXT/CANDIDATE/v1",[contract_canonical_bytes(body)]).hex())
