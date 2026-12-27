# SPDX-License-Identifier: MIT OR Apache-2.0
"""Bounded full temporal chain replay against independently pinned expectations.
Historical verification is not current authorization or an admission receipt.
"""
from __future__ import annotations
from .temporal_meta_witness_v1 import verify_transition
from .reversible_semantic_projection_v1 import reverse
from .crypto_primitives import contract_canonical_bytes, framed_shake256_digest
MAX_STEPS=128
MAX_COORDINATES=1048576
def replay_chain(records, *, expected_scopes, expected_head_ref, trusted_public_key):
    if type(records) is not list or not 1<=len(records)<=MAX_STEPS: raise ValueError("chain_length")
    if type(expected_scopes) is not list or len(expected_scopes)!=len(records): raise ValueError("expected_scopes")
    if not isinstance(expected_head_ref,str): raise ValueError("external_head_required")
    previous=None; refs=[]; objects=[]; used=0
    for position,(record,expected) in enumerate(zip(records,expected_scopes),1):
        if type(record) is not dict or set(record)!={"projection","scope","signature"}: raise ValueError("record_fields")
        if type(expected) is not dict or expected.get("sequence")!=position: raise ValueError("sequence")
        p=record["projection"]; v=p.get("vector") if isinstance(p,dict) else None
        if type(v) is not list: raise ValueError("vector")
        used+=len(v)
        if used>MAX_COORDINATES: raise ValueError("chain_coordinate_budget")
        receipt=verify_transition(p,record["scope"],record["signature"],trusted_public_key=trusted_public_key,expected_scope=expected,prior=previous)
        refs.append(receipt["temporal_transition_ref"])
        objects.append(reverse(p))
        previous=record
    if refs[-1]!=expected_head_ref: raise ValueError("external_head_mismatch")
    body={"schema":"xavi-wg/temporal-chain-replay/v1","head_ref":refs[-1],"transition_refs":refs,
          "steps":len(refs),"coordinates":used,"full_chain_verified":True,"external_head_matched":True,
          "signature_verified":True,"current_policy_verified":False,"freshness_verified":False,
          "replay_uniqueness_verified":False,"production_authority":False}
    digest=framed_shake256_digest("XAVI/WG-TEMPORAL/CHAIN-REPLAY/v1",[contract_canonical_bytes(body)])
    return {"receipt":dict(body,receipt_ref="shake256-512:"+digest.hex()),"objects":objects}
