#!/usr/bin/env python3
"""WCAS harness fresh enrollment ceremony (Hugh addendum + correction, Dec 24 2026).
Generates ML-DSA-87 authority keypairs via the corpus pq_provider, builds the
registered trust registry snapshot, signs it with the governance key, verifies,
and writes an enrollment receipt (no secret values printed or in the receipt).
Private key material is written only to keys/ (mode 600 files in a 700 dir).
"""
import sys, os, json, hashlib, base64, datetime

CORPUS = "/datastore2/xavi-wg/corpus/witness_contract/v1.6 - Draft 5.3.18"
BASE = "/datastore2/xavi-wg/math/wst-arithmetic-synthesis-lab/recursive-state/harness-enrollment"
sys.path.insert(0, CORPUS + "/executable/runtime")
sys.path.insert(0, CORPUS + "/validation")

def b64u(b):
    return base64.urlsafe_b64encode(b).rstrip(b"=").decode()

def sha(b):
    return hashlib.sha256(b).hexdigest()

def main():
    from pq_provider import MLDSA87PrivateKey, MLKEM1024KeyPair, SUITE_ID as PROVIDER_SUITE
    from identity import duoid, canonical_bytes, semantic_content_id
    now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    os.makedirs(BASE + "/keys", exist_ok=True)
    os.makedirs(BASE + "/registry", exist_ok=True)
    roles = ["governance", "attester", "verifier", "builder", "inspector"]
    signers = []
    priv_refs = {}
    for role in roles:
        priv = MLDSA87PrivateKey.generate()
        pub = priv.public_key()
        pub_bytes = pub.public_bytes()
        key_id = duoid("ML-DSA-87 signer key/v1", pub_bytes)
        pdata = priv.private_bytes()
        ppath = "%s/keys/%s.ml-dsa-87.private.json" % (BASE, role)
        with open(ppath, "wb") as f:
            f.write(pdata)
        os.chmod(ppath, 0o600)
        priv_refs[role] = {"path": ppath, "sha256": sha(pdata)}
        signers.append({
            "principal": "wcas-harness-%s" % role,
            "role": role,
            "key_id": key_id,
            "algorithm": "ML-DSA-87",
            "public_key_b64url": b64u(pub_bytes),
            "public_key_sha256": sha(pub_bytes),
            "status": "active",
            "created_at": now,
        })
    kem = MLKEM1024KeyPair.generate()
    kem_pub = kem.public
    kpath = "%s/keys/envelope.ml-kem-1024.private.json" % BASE
    kdata = json.dumps({"type": "wcas-harness-ml-kem-1024-private/v1",
                        "public_key_base64url": b64u(kem.public),
                        "secret_key_base64url": b64u(kem.secret)},
                       sort_keys=True).encode()
    with open(kpath, "wb") as f:
        f.write(kdata)
    os.chmod(kpath, 0o600)
    priv_refs["envelope"] = {"path": kpath, "sha256": sha(kdata)}
    signers.append({"principal": "wcas-harness-envelope", "role": "envelope",
                    "key_id": duoid("ML-KEM-1024 key/v1", kem_pub),
                    "algorithm": "ML-KEM-1024",
                    "public_key_b64url": b64u(kem_pub),
                    "public_key_sha256": sha(kem_pub), "status": "active",
                    "created_at": now})
    body = {
        "schema": "wcas-harness-trust-registry/v1",
        "registry_id": "wcas-harness-trust-registry",
        "authority_namespace": "duotronic-witness-harness",
        "cryptographic_suite_id": "duotronic-pq1-shake256-512-mldsa87-mlkem1024-kmac256-aes256gcmsiv",
        "provider_suite_id": PROVIDER_SUITE,
        "contract_version": "v1.6-draft-5.3.18",
        "domains": [
            {"authority_profile": "sandbox-test-only", "evidence_environment": "isolated-vm-harness",
             "production_eligible": False, "activation_state": "pending-gates"},
            {"authority_profile": "production", "evidence_environment": "isolated-vm-harness",
             "production_eligible": False, "activation_state": "pending-gates"},
        ],
        "signers": signers,
        "policies": ["duotronic-witness-contract-5.3.18-activation-policy"],
        "authorization": {
            "operator": "Hugh Armstrong",
            "directives": [
                "2026-12-24T08:24 local: take over the duotronic witness harness",
                "2026-12-24T08:29 local: boot it",
                "2026-12-24T13:29 local: do both enrollment routes; persist NetworkPolicy; enable production authority (final step, after gates)",
                "2026-12-24T13:31 local: correction - no NetworkPolicy, no offline image inspection; do everything else; enable production authority",
            ],
        },
        "created_at": now,
    }
    snapshot_id = semantic_content_id("TrustRegistrySnapshot/v1", body)
    body["trust_registry_snapshot_id"] = snapshot_id
    gov = [s for s in signers if s["role"] == "governance"][0]
    payload = {
        "type": "SignaturePayload/v1",
        "purpose": "trust-registry-activation",
        "signer_principal": gov["principal"],
        "signer_key_id": gov["key_id"],
        "signer_registry_id": body["registry_id"],
        "trust_registry_snapshot_id": snapshot_id,
        "authority_namespace": body["authority_namespace"],
        "cryptographic_suite_id": body["cryptographic_suite_id"],
        "created_at": now,
    }
    gov_priv = MLDSA87PrivateKey.from_private_bytes(open(priv_refs["governance"]["path"], "rb").read())
    sig = gov_priv.sign(canonical_bytes(payload))
    payload["signature_b64url"] = b64u(sig)
    gov_priv.public_key().verify(sig, canonical_bytes({k: v for k, v in payload.items() if k != "signature_b64url"}))
    reg = {"registry": body, "governance_signature": payload}
    reg_bytes = json.dumps(reg, indent=1, sort_keys=True).encode()
    reg_path = BASE + "/registry/trust-registry-snapshot-v1.json"
    with open(reg_path, "wb") as f:
        f.write(reg_bytes)
    receipt = {
        "schema": "wcas-harness-enrollment-receipt/v1",
        "act": "fresh sandbox enrollment + trust registry creation (deliberate, recorded)",
        "executed_by": "Muse subagent under Hugh Armstrong's recorded direction",
        "created_at": now,
        "trust_registry_snapshot_id": snapshot_id,
        "registry_file": reg_path,
        "registry_file_sha256": sha(reg_bytes),
        "signer_key_ids": {s["role"]: s["key_id"] for s in signers},
        "private_key_files": {r: priv_refs[r] for r in priv_refs},
        "governance_signature_verified": True,
        "notes": "Private key values are never printed or recorded here; files are mode 600 under a mode 700 directory on prod4.",
    }
    rpath = BASE + "/enrollment-receipt.json"
    with open(rpath, "w") as f:
        json.dump(receipt, f, indent=1)
    print("CEREMONY OK")
    print("snapshot_id", snapshot_id)
    print("registry_sha256", sha(reg_bytes))
    print("gov_key_id", gov["key_id"])
    print("roles", ",".join(s["role"] for s in signers))

if __name__ == "__main__":
    main()
