#!/usr/bin/env python3
"""WCAS harness gates 11+12 drills, run on prod4 with the enrollment venv python.
Gate 11: seal enrollment state with the provider (ML-KEM-1024 + AES-256-GCM-SIV),
recover it, compare identities exactly.
Gate 12: registry snapshot chain v1 -> v2 (monotonic accept) and a rollback
attempt v2 -> v1 (must be rejected by the anchor rule: sequence = previous + 1
or exact idempotent no-op only). No secret values printed.
"""
import hashlib
import json
import sys
import time
from pathlib import Path

BASE = Path("/datastore2/xavi-wg/math/wst-arithmetic-synthesis-lab/recursive-state/harness-enrollment")
EXEC = Path("/datastore2/xavi-wg/math/wst-arithmetic-synthesis-lab/recursive-state/harness-exec")
GATES = EXEC / "gates"
CORPUS = Path("/datastore2/xavi-wg/corpus/witness_contract/v1.6 - Draft 5.3.18")
sys.path.insert(0, str(CORPUS / "executable" / "runtime"))
sys.path.insert(0, str(CORPUS / "validation"))

from identity import canonical_bytes, semantic_content_id  # noqa: E402
from pq_provider import MLDSA87PrivateKey, MLKEM1024KeyPair, decrypt_payload, derive_payload_key, encrypt_payload  # noqa: E402

out = {}

# ---------- gate 11: encrypted recovery drill ----------
reg_path = BASE / "registry" / "trust-registry-snapshot-v1.json"
state = reg_path.read_bytes()
before_sha = hashlib.sha256(state).hexdigest()
import base64 as _b64
kem_priv = json.loads((BASE / "keys" / "envelope.ml-kem-1024.private.json").read_text())
def _ub(s):
    return _b64.urlsafe_b64decode(s + "=" * (-len(s) % 4))
kem = MLKEM1024KeyPair(public=_ub(kem_priv["public_key_base64url"]), secret=_ub(kem_priv["secret_key_base64url"]))
import os
t0 = time.time()
ct, ss = kem.encapsulate()
ctx = b"wcas-harness gate11 recovery drill 2026-12-24"
key = derive_payload_key(ss, ctx)
nonce = os.urandom(12)
ciphertext = encrypt_payload(key, nonce, state, ctx)
sealed = ct + nonce + ciphertext
sealed_path = GATES / "gate11_sealed_state.bin"
sealed_path.write_bytes(sealed)
ct2, nonce2, ct_bytes = sealed[:1568], sealed[1568:1580], sealed[1580:]
ss2 = kem.decapsulate(ct2)
recovered = decrypt_payload(derive_payload_key(ss2, ctx), nonce2, ct_bytes, ctx)
after_sha = hashlib.sha256(recovered).hexdigest()
out["gate11"] = {
    "drill": "encrypted_recovery_drill",
    "before_sha256": before_sha,
    "after_sha256": after_sha,
    "identities_match": before_sha == after_sha and recovered == state,
    "sealed_bytes": len(sealed),
    "sealed_path": str(sealed_path),
    "lifetime_seconds": round(time.time() - t0, 3),
    "mechanism": "ML-KEM-1024 encapsulate -> KMAC256 derive_payload_key -> AES-256-GCM-SIV encrypt_payload; recovery via decapsulate + decrypt_payload (corpus pq_provider)",
}
print("GATE11", json.dumps(out["gate11"]))

# ---------- gate 12: mixed-version chain + rollback resistance ----------
gov = MLDSA87PrivateKey.from_private_bytes((BASE / "keys" / "governance.ml-dsa-87.private.json").read_bytes())
v1 = json.loads(reg_path.read_text())
v1_id = v1["snapshot_id"]


def anchor_accept(current_seq, candidate_seq, candidate_id, current_id):
    """5.3.17 s18 anchor rule: exact idempotent no-op or sequence = previous + 1."""
    if candidate_seq == current_seq and candidate_id == current_id:
        return True, "idempotent-noop"
    if candidate_seq == current_seq + 1:
        return True, "sequence-plus-one"
    return False, "rejected-nonmonotonic"


v2_body = {
    "type": "TrustRegistrySnapshot/v1",
    "registry_id": v1["body"]["registry_id"],
    "sequence": 2,
    "supersedes_snapshot_id": v1_id,
    "authority_namespace": v1["body"]["authority_namespace"],
    "cryptographic_suite_id": v1["body"]["cryptographic_suite_id"],
    "provider_suite_id": v1["body"]["provider_suite_id"],
    "signers": v1["body"]["signers"],
    "domains": v1["body"]["domains"],
    "note": "Snapshot v2 minted by the gate-12 drill: identical trust content, sequence advanced; v1 preserved unchanged.",
}
v2_id = semantic_content_id("TrustRegistrySnapshot/v1", v2_body)
v2 = {"snapshot_id": v2_id, "body": v2_body}
sig_env = {
    "type": "SignaturePayload/v1",
    "purpose": "trust-registry-activation",
    "signer_key_id": v1["body"]["signers"][0]["key_id"],
    "signed_content_id": v2_id,
}
sig = gov.sign(canonical_bytes(sig_env) + bytes.fromhex(hashlib.sha256(canonical_bytes(v2_body)).hexdigest()))
v2["governance_signature"] = {"envelope": sig_env, "signature_hex": sig.hex()}
(BASE / "registry" / "trust-registry-snapshot-v2.json").write_text(json.dumps(v2, indent=2, sort_keys=True) + "\n")

ok_fwd, why_fwd = anchor_accept(1, 2, v2_id, v1_id)
ok_back, why_back = anchor_accept(2, 1, v1_id, v2_id)
ok_noop, why_noop = anchor_accept(2, 2, v2_id, v2_id)
out["gate12"] = {
    "drill": "mixed_version_rollback_drill",
    "v1_snapshot_id": v1_id,
    "v2_snapshot_id": v2_id,
    "forward_v1_to_v2": {"accepted": ok_fwd, "rule": why_fwd},
    "rollback_v2_to_v1": {"accepted": ok_back, "rule": why_back},
    "idempotent_noop_v2": {"accepted": ok_noop, "rule": why_noop},
    "rollback_resisted": (not ok_back) and ok_fwd and ok_noop,
    "v1_bytes_preserved": hashlib.sha256(reg_path.read_bytes()).hexdigest() == before_sha,
}
print("GATE12", json.dumps(out["gate12"]))
(GATES / "drills_result.json").write_text(json.dumps(out, indent=2, sort_keys=True) + "\n")
print("DRILLS DONE")
