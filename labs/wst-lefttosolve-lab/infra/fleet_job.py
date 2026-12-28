#!/usr/bin/env python3
"""Render an isolated WST fleet checker Job; apply only through the WG control plane."""
import argparse
import hashlib
import json
import re
from pathlib import Path

PINNED_IMAGE = re.compile(r"[a-zA-Z0-9][a-zA-Z0-9._:/-]*@sha256:[0-9a-f]{64}")
JOB_NAME = re.compile(r"[a-z0-9]([-a-z0-9]*[a-z0-9])?")
PROBLEM = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]{0,199}")

def render(image, name, node=None, problem=None, candidate=None):
    if not PINNED_IMAGE.fullmatch(image):
        raise ValueError("registry image digest required")
    if not JOB_NAME.fullmatch(name) or len(name) > 50:
        raise ValueError("invalid job name")
    if (problem is None) != (candidate is None):
        raise ValueError("problem and reviewed candidate required together")
    labels = {"app": "wst-lefttosolve", "checker-job": name}
    spec = {
        "serviceAccountName": "wst-worker", "automountServiceAccountToken": False,
        "restartPolicy": "Never", "enableServiceLinks": False,
        "securityContext": {"runAsNonRoot": True, "runAsUser": 10001, "runAsGroup": 10001,
                            "seccompProfile": {"type": "RuntimeDefault"}},
        "containers": [{"name": "checker", "image": image, "imagePullPolicy": "IfNotPresent",
                        "args": ["probe"], "securityContext": {"allowPrivilegeEscalation": False,
                            "capabilities": {"drop": ["ALL"]}, "privileged": False},
                        "resources": {"requests": {"cpu": "1", "memory": "4Gi", "ephemeral-storage": "4Gi"},
                                      "limits": {"cpu": "2", "memory": "8Gi", "ephemeral-storage": "16Gi"}}}]
    }
    if node:
        spec["nodeSelector"] = {"kubernetes.io/hostname": node}
    meta = {"namespace": "wst-fleet"}
    resources = []
    # Additive K8s network policies: verify no other policy allows these pods.
    resources.append({"apiVersion": "networking.k8s.io/v1", "kind": "NetworkPolicy",
        "metadata": {**meta, "name": name + "-deny"},
        "spec": {"podSelector": {"matchLabels": labels}, "policyTypes": ["Ingress", "Egress"],
                 "ingress": [], "egress": []}})
    if candidate is not None:
        if not PROBLEM.fullmatch(problem):
            raise ValueError("invalid problem identifier")
        body = candidate.read_bytes()
        if not body or len(body) > 500_000:
            raise ValueError("candidate empty or too large for ConfigMap")
        digest = hashlib.sha256(body).hexdigest()
        resources.append({"apiVersion": "v1", "kind": "ConfigMap", "immutable": True,
            "metadata": {**meta, "name": name + "-candidate", "labels": labels},
            "data": {"candidate.lean": body.decode("utf-8")}})
        c = spec["containers"][0]
        c["args"] = ["check", "--id", problem, "--sha256", digest, "--candidate", "/input/candidate.lean"]
        c["volumeMounts"] = [{"name": "candidate", "mountPath": "/input", "readOnly": True}]
        spec["volumes"] = [{"name": "candidate", "configMap": {"name": name + "-candidate"}}]
    resources.append({"apiVersion": "batch/v1", "kind": "Job", "metadata": {**meta, "name": name, "labels": labels},
        "spec": {"backoffLimit": 0, "activeDeadlineSeconds": 1200, "ttlSecondsAfterFinished": 86400,
                 "template": {"metadata": {"labels": labels}, "spec": spec}}})
    return {"apiVersion": "v1", "kind": "List", "items": resources}

if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--image", required=True)
    p.add_argument("--name", required=True)
    p.add_argument("--node")
    p.add_argument("--problem")
    p.add_argument("--candidate", type=Path)
    a = p.parse_args()
    print(json.dumps(render(a.image, a.name, a.node, a.problem, a.candidate), indent=2))
