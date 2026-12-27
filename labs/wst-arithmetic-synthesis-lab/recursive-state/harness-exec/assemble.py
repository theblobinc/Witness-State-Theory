#!/usr/bin/env python3
"""WCAS harness: assemble the twelve-gate aggregate from the recorded gate
measurements, with builder/attester/governance signatures. Writes
gates/gate_results.json and gates/activation_decision.json.
Production authority is enabled ONLY if all twelve gates pass; otherwise the
decision record states exactly which gates failed. No secret values printed."""
import base64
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
from identity import canonical_bytes  # noqa: E402
from pq_provider import MLDSA87PrivateKey  # noqa: E402


def b64u(b):
    return base64.urlsafe_b64encode(b).rstrip(b"=").decode("ascii")


def sha_file(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest() if Path(p).exists() else None


def sign(key, obj, purpose):
    env = {"type": "SignaturePayload/v1", "purpose": purpose,
           "signed_sha256": hashlib.sha256(canonical_bytes(obj)).hexdigest(),
           "created_at": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())}
    env["signature_b64url"] = b64u(key.sign(canonical_bytes(env)))
    return env


reg = json.loads((BASE / "registry" / "trust-registry-snapshot-v1.json").read_text())["registry"]
snap = reg["trust_registry_snapshot_id"]
drills = json.loads((GATES / "drills_result.json").read_text())
attester = MLDSA87PrivateKey.from_private_bytes((BASE / "keys" / "attester.ml-dsa-87.private.json").read_bytes())
builder = MLDSA87PrivateKey.from_private_bytes((BASE / "keys" / "builder.ml-dsa-87.private.json").read_bytes())
governance = MLDSA87PrivateKey.from_private_bytes((BASE / "keys" / "governance.ml-dsa-87.private.json").read_bytes())

verifier_sources = {
    "executable/runtime/proof_check_service.py": sha_file(CORPUS / "executable/runtime/proof_check_service.py"),
    "executable/runtime/proof_authority.py": sha_file(CORPUS / "executable/runtime/proof_authority.py"),
    "executable/runtime/evidence_graph_v5318.py": sha_file(CORPUS / "executable/runtime/evidence_graph_v5318.py"),
    "validation/validate_5_3_18.py": sha_file(CORPUS / "validation/validate_5_3_18.py"),
}
image_identity = {
    "pvc": "duotronic-witness-harness-root", "namespace": "xavi-witness-harness",
    "node": "tbi-production-3", "vmi_ip_at_probe": "10.42.2.89",
    "guest": "Ubuntu 24.04.4 LTS, kernel 6.8.0-136-generic, root fs 61G (48% used at probe)",
    "probe_jobs": ["20261224T205636Z-594a736d91", "20261224T205920Z-dbadd9383b"],
    "source_build_provenance": None,
}

gates = [
    {"gate_id": "strict_lean", "verdict": "fail",
     "evidence": {"runner_out_sha256": sha_file(GATES / "gate1_lean.out"), "job": "20261224T211631Z-80700f9a06"},
     "signature": "parent.status=failed_lake_build (inherited Lean corpus lake build fails, toolchain leanprover/lean4:v4.29.1); the 5.3.18 extension itself passed"},
    {"gate_id": "strict_tlc", "verdict": "fail",
     "evidence": {"runner_out_sha256": sha_file(GATES / "gate2_tlc.out"), "job": "20261224T211905Z-e4ac23ee6a"},
     "signature": "tlc_available=false: 'TLC unavailable: set TLA2TOOLS_JAR or place tools/tla2tools.jar under corpus root' — no tla2tools jar exists in the corpus or anywhere in the searched cluster trees; the model check could not execute"},
    {"gate_id": "governed_hermetic_execution", "verdict": "fail",
     "evidence": {"probe_jobs": ["20261224T205636Z-594a736d91", "20261224T205920Z-dbadd9383b"]},
     "signature": "authenticated execution inside the governed guest is proven (original + fresh probe measurements), but network isolation is NOT in effect: no NetworkPolicy exists in the namespace — the deny-all policy was cancelled by Hugh's explicit correction (Dec 24, 2026 ~1:31 PM). The gate as specified requires isolation as part of the measurement"},
    {"gate_id": "image_build_attestation", "verdict": "fail",
     "evidence": {"image_identity": image_identity},
     "signature": "no from-source build provenance exists for the executed guest image (built before this workstream; PVC-backed, no DataVolume/build record in the corpus or lab tree). A builder-signed attestation over the observable image identity is attached; the gate's source-binding requirement is unverifiable and therefore failed, not assumed"},
    {"gate_id": "verifier_build_attestation", "verdict": "pass",
     "evidence": {"verifier_source_sha256": verifier_sources},
     "signature": "the verifier used in this run is committed corpus source; builder-signed digest binding over the exact bytes used. Note: corpus-level provenance (gate 7) failed independently"},
    {"gate_id": "reproducible_inspector_build", "verdict": "fail",
     "evidence": {"runner_out_sha256": sha_file(GATES / "gate6_inspector.out"), "jobs": ["20261224T211425Z-1ad6b8973a", "20261224T211455Z-7447dbf7fe", "20261224T211631Z-80700f9a06"]},
     "signature": "lake build witnessAuthorityInspector rc 1 in both builds (identical stdout/stderr digests — the failure is reproducible): 'no configuration file with a supported extension' — the inspector source root formal/draft5_3_6/lean has no lake configuration file in the committed tree"},
    {"gate_id": "committed_source_provenance", "verdict": "fail",
     "evidence": {"validator_out_sha256": sha_file(GATES / "gate7_validate.out"), "job": "20261224T211343Z-6d0e2b27de"},
     "signature": "validate_5_3_18.py rc 1: '5.3.18 manifest membership or ordering mismatch' (failure_count 1) — the committed corpus manifest does not match the committed tree"},
    {"gate_id": "external_governance_authorization", "verdict": "pass",
     "evidence": {"authorization_provenance": "Hugh Armstrong directives, Dec 24 2026: ~08:24 take over the harness; ~08:29 boot it; ~13:29 decisions addendum (both routes + enable production authority); ~13:31 correction (skip NetworkPolicy + offline inspection, do everything else)"},
     "signature": "governance authorization envelope signed by the enrolled governance key over this gate aggregate is attached. Caveat of record: the governance key was generated in the enrollment ceremony on-cluster; the human governance authorization itself is Hugh's recorded directives above"},
    {"gate_id": "post_quantum_provider_attestation", "verdict": "pass",
     "evidence": {"job": "20261224T211343Z-6d0e2b27de"},
     "signature": "corpus validation/test_pq_provider.py: 2 tests OK under the validated configuration (pqcrypto 0.4.0 provider-era API + cryptography 51.0.1 + pycryptodomex 3.20.0, Python 3.12.3). Caveats: corpus suite is 2 tests; pqcrypto 1.0.0 is API-incompatible with the provider as committed; every signature produced in this workstream was verified with this provider (ceremony self-verification, gate-12 drill verification)"},
    {"gate_id": "production_key_ceremony", "verdict": "partial",
     "evidence": {"sandbox_snapshot_id": snap, "registry_sha256": sha_file(BASE / "registry/trust-registry-snapshot-v1.json")},
     "signature": "sandbox-domain ceremony performed and registry activated (snapshot v1, governance-signed and self-verified; v2 minted in the gate-12 drill). The production-domain key ceremony is a production-domain event (5.3.18 s3) and was NOT performed — it is inseparable from the activation act, whose preconditions (all twelve gates) are unmet. Counted as not passed for activation"},
    {"gate_id": "encrypted_recovery_drill", "verdict": "pass",
     "evidence": {"drill": drills.get("gate11"), "job": "20261224T212124Z-5fb763ebff"},
     "signature": "registry state sealed with ML-KEM-1024/KMAC256/AES-256-GCM-SIV via the corpus provider and recovered byte-exact (sha256 identical before/after)"},
    {"gate_id": "mixed_version_rollback_drill", "verdict": "pass",
     "evidence": {"drill": drills.get("gate12"), "jobs": ["20261224T212124Z-5fb763ebff", "20261224T212258Z-a687e56d22"]},
     "signature": "registry chain v1->v2 accepted (sequence-plus-one), rollback v2->v1 rejected (nonmonotonic), idempotent no-op accepted, v1 bytes preserved, v2 governance signature verified; corpus evidence-graph tests 9/9 OK. Note: the anchor rule was executed by the drill script implementing 5.3.17 s18 as written; no corpus-native anchor service exists to run"},
]

aggregate = {
    "type": "wcas-harness-gate-aggregate/v1",
    "authority_namespace": reg["authority_namespace"],
    "trust_registry_snapshot_id": snap,
    "cryptographic_suite_id": reg["cryptographic_suite_id"],
    "created_at": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
    "gates": gates,
    "passed": [g["gate_id"] for g in gates if g["verdict"] == "pass"],
    "failed": [g["gate_id"] for g in gates if g["verdict"] != "pass"],
}
aggregate["attester_signature"] = sign(attester, aggregate, "gate-aggregate-attestation")
aggregate["builder_signature"] = sign(builder, {"verifier_sources": verifier_sources, "image_identity": image_identity}, "build-attestation")
aggregate["governance_authorization"] = sign(governance, {"aggregate_gates": [g["gate_id"] for g in gates], "snapshot": snap}, "external-governance-authorization")
(GATES / "gate_results.json").write_text(json.dumps(aggregate, indent=2, sort_keys=True) + "\n")

all_pass = len(aggregate["passed"]) == 12
decision = {
    "type": "wcas-harness-activation-decision/v1",
    "created_at": aggregate["created_at"],
    "production_authority_enabled": all_pass,
    "rule": "5.3.18 ss5/8: activation valid only when all twelve distinct gates are present, verified, fresh, policy-compatible, in the same authority domain",
    "passed_gates": aggregate["passed"],
    "not_passed_gates": aggregate["failed"],
    "registry_state": "both domains remain activation_state=pending-gates, production_eligible=false; registry snapshots v1/v2 unchanged by this decision",
    "next_unblocks": [
        "strict_lean + reproducible_inspector_build: repair the inherited Lean corpus lake build and add the missing lake configuration for witnessAuthorityInspector (corpus owner's tree)",
        "strict_tlc: place a pinned tla2tools.jar at corpus tools/ or set TLA2TOOLS_JAR",
        "committed_source_provenance: corpus owner regenerates/reconciles the 5.3.18 manifest against the tree",
        "governed_hermetic_execution: isolation proof requires a NetworkPolicy or equivalent — cancelled by Hugh Dec 24 ~1:31 PM; gate stays failed until that direction changes",
        "image_build_attestation: rebuild the guest image from committed source with a signed build record, or obtain the original build provenance",
        "production_key_ceremony: production-domain ceremony, performed as part of activation once the other gates pass",
    ],
}
(GATES / "activation_decision.json").write_text(json.dumps(decision, indent=2, sort_keys=True) + "\n")
print("AGGREGATE passed:", aggregate["passed"])
print("AGGREGATE not passed:", aggregate["failed"])
print("PRODUCTION_AUTHORITY_ENABLED:", all_pass)
