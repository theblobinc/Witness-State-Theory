# SPDX-License-Identifier: MIT
"""Pure WCAS Job manifest construction. No cluster access or authority.

Only trusted server configuration may populate the registry/attestation. The
attestation verifier must consult an independent trusted authority; never use
a caller-provided boolean, signature key, or unchecked JSON as verification.
This module validates pre-admission plans, not admitted pods or live isolation.
"""
from dataclasses import dataclass
from typing import Callable, Mapping
import re

HEX32 = re.compile(r"[0-9a-f]{32}")
HEX64 = re.compile(r"[0-9a-f]{64}")
IMAGE = re.compile(r"[a-z0-9][a-z0-9._:/-]*@sha256:[0-9a-f]{64}")
DNS = re.compile(r"[a-z0-9](?:[-a-z0-9]*[a-z0-9])?")
HOST = re.compile(r"[a-z0-9](?:[-.a-z0-9]*[a-z0-9])?")
MAX_ATTESTATION_AGE = 300

class Rejected(ValueError):
    """No plan should be emitted on rejection."""

@dataclass(frozen=True)
class Template:
    # Configuration from the server's reviewed immutable registry, never request.
    namespace: str
    runtime_class: str
    service_account: str
    node: str
    image: str
    artifact_sha256: str
    command: tuple[str, ...]  # fixed reviewed executable and arguments
    deadline_seconds: int = 60
    ttl_seconds: int = 60

@dataclass(frozen=True)
class RuntimeAttestation:
    # Evidence must bind the exact policy, runtime, namespace and template.
    namespace: str
    runtime_class: str
    service_account: str
    node: str
    image: str
    artifact_sha256: str
    policy_sha256: str
    runtime_sha256: str
    evidence_sha256: str
    observed_at: int
    expires_at: int
    namespace_default_deny: bool
    no_matching_allow_policy: bool
    cni_negative_probe: bool
    runtime_network_disabled: bool
    wasi_preopens_scratch_only: bool
    admission_guard_verified: bool
    service_account_no_permissions: bool

Verifier = Callable[[RuntimeAttestation], bool]

def _require(condition: bool, reason: str) -> None:
    if not condition:
        raise Rejected(reason)

def _dns(x: object, label: str) -> None:
    _require(type(x) is str and len(x) <= 63 and DNS.fullmatch(x) is not None,
             "invalid " + label)

def _hex64(x: object, label: str) -> None:
    _require(type(x) is str and HEX64.fullmatch(x) is not None, "invalid " + label)

def _check_template(t: Template, approved_nodes: frozenset[str]) -> None:
    _require(type(t) is Template, "untrusted template type")
    _dns(t.namespace, "namespace")
    _dns(t.runtime_class, "RuntimeClass")
    _dns(t.service_account, "service account")
    _require(t.namespace not in {"default", "kube-system", "kube-public", "kube-node-lease"},
             "unsafe default/system namespace")
    _require(t.service_account != "default", "default service account prohibited")
    _require(type(t.node) is str and len(t.node) <= 253 and HOST.fullmatch(t.node) is not None
             and t.node in approved_nodes, "node not independently approved")
    _require(type(t.image) is str and IMAGE.fullmatch(t.image) is not None,
             "registry image digest required")
    _hex64(t.artifact_sha256, "WASM artifact digest")
    _require(type(t.command) is tuple and 2 <= len(t.command) <= 32
             and all(type(x) is str and 0 < len(x) <= 512 and all(ord(c) >= 32 and ord(c) != 127 for c in x)
                     for x in t.command), "fixed server command must include explicit nonempty args")
    _require(t.command[0].startswith("/") and "$" not in "".join(t.command),
             "fixed absolute command required; no variable expansion")
    # No shell/interpreter escape surface in this narrowly scoped candidate.
    _require(t.command[0].rsplit("/", 1)[-1] not in
             {"sh", "bash", "zsh", "dash", "fish", "env", "python", "python3", "node"},
             "generic shell/interpreter entrypoint prohibited")
    _require(type(t.deadline_seconds) is int and 1 <= t.deadline_seconds <= 300,
             "invalid active deadline")
    _require(type(t.ttl_seconds) is int and 1 <= t.ttl_seconds <= 300, "invalid cleanup TTL")

def _check_attestation(t: Template, a: RuntimeAttestation, now: int,
                       verify: Verifier) -> None:
    _require(type(a) is RuntimeAttestation and callable(verify), "attestation required")
    _require(type(now) is int and type(a.observed_at) is int and type(a.expires_at) is int,
             "trusted timestamps required")
    _require(0 <= now - a.observed_at <= MAX_ATTESTATION_AGE and
             now + t.deadline_seconds + 5 <= a.expires_at and
             a.expires_at <= a.observed_at + MAX_ATTESTATION_AGE,
             "stale, future, or too-short attestation")
    for key in ("namespace", "runtime_class", "service_account", "node", "image", "artifact_sha256"):
        _require(getattr(a, key) == getattr(t, key), "attestation mismatch: " + key)
    for key in ("policy_sha256", "runtime_sha256", "evidence_sha256"):
        _hex64(getattr(a, key), key)
    for key in ("namespace_default_deny", "no_matching_allow_policy", "cni_negative_probe",
                "runtime_network_disabled", "wasi_preopens_scratch_only",
                "admission_guard_verified", "service_account_no_permissions"):
        _require(getattr(a, key) is True, "attestation did not establish " + key)
    try:
        valid = verify(a)
    except Exception as exc:
        raise Rejected("attestation verifier failed closed") from exc
    _require(valid is True, "unverified attestation")

def render_job(*, work_id: str, template_key: str, registry: Mapping[str, Template],
               approved_nodes: frozenset[str], attestation: RuntimeAttestation,
               verify_attestation: Verifier, now: int) -> dict:
    """Return a Job only. No sibling resources, host mutation, or caller command.

    Requests contain only work identity and a registry key. All other arguments
    originate in trusted server context. The caller must reject repeated work
    identities with conflicting canonical payloads before invoking this helper.
    """
    _require(type(work_id) is str and HEX32.fullmatch(work_id) is not None, "invalid work identity")
    _dns(template_key, "template key")
    _require(template_key in registry, "template not registered")
    t = registry[template_key]
    _check_template(t, approved_nodes)
    _check_attestation(t, attestation, now, verify_attestation)
    labels = {"app": "wcas-ephemeral", "wcas-work-id": work_id, "wcas-template": template_key}
    annotations = {
        "wcas.artifact-sha256": t.artifact_sha256,
        "wcas.attestation-sha256": attestation.evidence_sha256,
        "wcas.policy-sha256": attestation.policy_sha256,
        "wcas.runtime-sha256": attestation.runtime_sha256,
    }
    # Exact pod security contract. No host paths, network-facing Service, PVC,
    # per-job ConfigMap, credentials, c2w-net, additional volumes, or sidecars.
    pod = {
        "runtimeClassName": t.runtime_class,
        "serviceAccountName": t.service_account,
        "automountServiceAccountToken": False,
        "enableServiceLinks": False,
        "hostNetwork": False, "hostPID": False, "hostIPC": False,
        "shareProcessNamespace": False,
        "nodeSelector": {"kubernetes.io/hostname": t.node},
        "restartPolicy": "Never",
        "terminationGracePeriodSeconds": 5,
        "securityContext": {
            "runAsNonRoot": True, "runAsUser": 10001, "runAsGroup": 10001,
            "fsGroup": 10001, "seccompProfile": {"type": "RuntimeDefault"},
        },
        "containers": [{
            "name": "lab", "image": t.image, "imagePullPolicy": "IfNotPresent",
            "command": [t.command[0]], "args": list(t.command[1:]),
            "workingDir": "/scratch",
            "env": [{"name": "HOME", "value": "/scratch"}, {"name": "TMPDIR", "value": "/scratch"}],
            "securityContext": {
                "allowPrivilegeEscalation": False, "privileged": False,
                "readOnlyRootFilesystem": True, "capabilities": {"drop": ["ALL"]},
                "runAsNonRoot": True, "runAsUser": 10001, "runAsGroup": 10001,
                "seccompProfile": {"type": "RuntimeDefault"},
                "procMount": "Default",
            },
            "resources": {
                "requests": {"cpu": "100m", "memory": "128Mi", "ephemeral-storage": "64Mi"},
                "limits": {"cpu": "1", "memory": "512Mi", "ephemeral-storage": "128Mi"},
            },
            "volumeMounts": [{"name": "scratch", "mountPath": "/scratch", "mountPropagation": "None"}],
        }],
        "volumes": [{"name": "scratch", "emptyDir": {"medium": "Memory", "sizeLimit": "64Mi"}}],
    }
    return {
        "apiVersion": "batch/v1", "kind": "Job",
        "metadata": {"namespace": t.namespace, "name": "wcas-" + work_id,
                     "labels": dict(labels), "annotations": dict(annotations)},
        "spec": {
            "backoffLimit": 0, "parallelism": 1, "completions": 1,
            "activeDeadlineSeconds": t.deadline_seconds,
            "ttlSecondsAfterFinished": t.ttl_seconds,
            "template": {"metadata": {"labels": dict(labels), "annotations": dict(annotations)},
                         "spec": pod},
        },
    }

def check_plan(plan: dict, **trusted_context) -> None:
    """Require byte-type-equivalent JSON content to one fresh expected plan.

    Not for admitted Job objects: Kubernetes adds defaults/status. A live
    reconciler must independently validate admitted Pod spec and cleanup.
    """
    import json
    expected = render_job(**trusted_context)
    try:
        observed = json.dumps(plan, sort_keys=True, separators=(",", ":"), allow_nan=False)
        wanted = json.dumps(expected, sort_keys=True, separators=(",", ":"), allow_nan=False)
    except (TypeError, ValueError) as exc:
        raise Rejected("invalid JSON plan") from exc
    _require(type(plan) is dict and observed == wanted, "plan differs from exact approved manifest")
