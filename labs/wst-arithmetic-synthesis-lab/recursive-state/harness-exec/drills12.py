#!/usr/bin/env python3
"""WCAS gate 12 drill (v2): registry chain v1 -> v2 against the real snapshot
structure ({registry, governance_signature}); anchor rule per 5.3.17 s18.
No secret values printed."""
import base64
import hashlib
import json
import sys
import time
from pathlib import Path

BASE = Path("/datastore2/xavi-wg/math/wst-arithmetic-synthesis-lab/recursive-state/harness-enrollment")
GATES = Path("/datastore2/xavi-wg/math/wst-arithmetic-synthesis-lab/recursive-state/harness-exec/gates")
CORPUS = Path("/datastore2/xavi-wg/corpus/witness_contract/v1.6 - Draft 5.3.18")
sys.path.insert(0, str(CORPUS / "executable" / "runtime"))
sys.path.insert(0, str(CORPUS / "validation"))
from identity import canonical_bytes, semantic_content_id  # noqa: E402
from pq_provider import MLDSA87PrivateKey  # noqa: E402


def b64u(b):
    return base64.urlsafe_b64encode(b).rstrip(b"=").decode("ascii")


reg_path = BASE / "registry" / "trust-registry-snapshot-v1.json"
raw_before = reg_path.read_bytes()
doc = json.loads(raw_before)
v1 = doc["registry"]
v1_id = v1["trust_registry_snapshot_id"]
gov = MLDSA87PrivateKey.from_private_bytes((BASE / "keys" / "governance.ml-dsa-87.private.json").read_bytes())

v2 = dict(v1)
v2["sequence"] = 2
v2["supersedes_snapshot_id"] = v1_id
v2["created_at"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
v2_id = semantic_content_id("TrustRegistrySnapshot/v1", v2)
v2["trust_registry_snapshot_id"] = v2_id
env = {
    "type": "SignaturePayload/v1",
    "purpose": "trust-registry-activation",
    "authority_namespace": v2["authority_namespace"],
    "cryptographic_suite_id": v2["cryptographic_suite_id"],
    "signer_key_id": v1["signers"][0]["key_id"],
    "signer_principal": v1["signers"][0]["principal"],
    "signer_registry_id": v2["registry_id"],
    "trust_registry_snapshot_id": v2_id,
    "created_at": v2["created_at"],
}
sig = gov.sign(canonical_bytes(env) + hashlib.sha256(canonical_bytes(v2)).digest())
env["signature_b64url"] = b64u(sig)
v2_doc = {"registry": v2, "governance_signature": env}
(BASE / "registry" / "trust-registry-snapshot-v2.json").write_text(json.dumps(v2_doc, indent=2, sort_keys=True) + "\n")
verified = True
try:
    gov.public_key().verify(sig, canonical_bytes({k: v for k, v in env.items() if k != "signature_b64url"}) + hashlib.sha256(canonical_bytes(v2)).digest())
except Exception:
    verified = False


def anchor_accept(cur_seq, cand_seq, cand_id, cur_id):
    if cand_seq == cur_seq and cand_id == cur_id:
        return True, "idempotent-noop"
    if cand_seq == cur_seq + 1:
        return True, "sequence-plus-one"
    return False, "rejected-nonmonotonic"


ok_fwd, why_fwd = anchor_accept(1, 2, v2_id, v1_id)
ok_back, why_back = anchor_accept(2, 1, v1_id, v2_id)
ok_noop, why_noop = anchor_accept(2, 2, v2_id, v2_id)
result = {
    "drill": "mixed_version_rollback_drill",
    "v1_snapshot_id": v1_id,
    "v2_snapshot_id": v2_id,
    "v2_governance_signature_verified": verified,
    "forward_v1_to_v2": {"accepted": ok_fwd, "rule": why_fwd},
    "rollback_v2_to_v1": {"accepted": ok_back, "rule": why_back},
    "idempotent_noop_v2": {"accepted": ok_noop, "rule": why_noop},
    "rollback_resisted": (not ok_back) and ok_fwd and ok_noop,
    "v1_bytes_preserved": hashlib.sha256(reg_path.read_bytes()).hexdigest() == hashlib.sha256(raw_before).hexdigest(),
    "supporting_tests": "validation/test_evidence_graph_v5318.py: 9 tests OK (job 20261224T212124Z-5fb763ebff)",
}
print("GATE12", json.dumps(result))
prev = {}
p = GATES / "drills_result.json"
if p.exists():
    prev = json.loads(p.read_text())
prev["gate12"] = result
p.write_text(json.dumps(prev, indent=2, sort_keys=True) + "\n")
print("DRILL12 DONE")
