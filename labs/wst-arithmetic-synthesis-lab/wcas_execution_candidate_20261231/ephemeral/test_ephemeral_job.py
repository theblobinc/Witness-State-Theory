# SPDX-License-Identifier: MIT
import copy
from dataclasses import replace
import unittest

from ephemeral_job import Rejected, RuntimeAttestation, Template, check_plan, render_job

class StaticSecurityTests(unittest.TestCase):
    def setUp(self):
        self.t = Template("wcas-isolated", "wcas-wasi", "wcas-no-access", "prod3",
                          "registry.example/known-answer@sha256:" + "1"*64, "2"*64,
                          ("/opt/wcas/run-known-answer","--smoke"), 60, 60)
        self.a = RuntimeAttestation(self.t.namespace, self.t.runtime_class,
            self.t.service_account, self.t.node, self.t.image, self.t.artifact_sha256,
            "3"*64, "4"*64, "5"*64, 100, 300,
            True, True, True, True, True, True, True)
        # Test-only verifier: production MUST verify the authoritative evidence.
        self.ctx = dict(work_id="a"*32, template_key="known-answer",
            registry={"known-answer": self.t}, approved_nodes=frozenset({"prod3","vm1"}),
            attestation=self.a, verify_attestation=lambda a: a == self.a, now=120)
    def render(self, **updates):
        return render_job(**(self.ctx | updates))
    def test_safe_plan(self):
        p=self.render()
        check_plan(p, **self.ctx)
        self.assertEqual(p["kind"], "Job")
        pod=p["spec"]["template"]["spec"]
        self.assertEqual(pod["runtimeClassName"],"wcas-wasi")
        self.assertFalse(pod["automountServiceAccountToken"])
        self.assertFalse(pod["hostNetwork"])
        self.assertEqual(len(pod["containers"]),1)
        self.assertEqual(pod["volumes"],[{"name":"scratch","emptyDir":{"medium":"Memory","sizeLimit":"64Mi"}}])
        self.assertTrue(pod["containers"][0]["securityContext"]["readOnlyRootFilesystem"])
        self.assertEqual(p["spec"]["backoffLimit"],0)
        self.assertEqual(self.render(), p)
    def test_request_fields_rejected(self):
        for k,v in [("work_id","../../x"),("work_id","A"*32),("work_id","1"*31),
                    ("template_key","bad;echo"),("template_key","unregistered")]:
            with self.subTest(k=k,v=v),self.assertRaises(Rejected): self.render(**{k:v})
        with self.assertRaises(TypeError): self.render(command=["evil"])
    def test_registry_values_rejected(self):
        for update in [{"image":"registry.example/known-answer:latest"},
                       {"namespace":"default"},{"namespace":"kube-system"},{"runtime_class":""},
                       {"service_account":"default"},{"node":"prod4"},
                       {"artifact_sha256":"bogus"},{"command":("/bin/sh","-c","true")},
                       {"command":("/opt/x","$(SECRET)")},{"command":("run","--smoke")},{"command":("/opt/x",)},
                       {"deadline_seconds":0},{"deadline_seconds":301},{"ttl_seconds":0},
                       {"ttl_seconds":True}]:
            with self.subTest(update=update),self.assertRaises(Rejected):
                self.render(registry={"known-answer":replace(self.t,**update)})
    def test_attestation_fields_rejected(self):
        for update in [{"namespace":"wrong"},{"runtime_class":"wrong"},{"service_account":"wrong"},
                       {"node":"vm1"},{"image":"other"},{"artifact_sha256":"0"*64},
                       {"policy_sha256":"bad"},{"runtime_sha256":"bad"},{"evidence_sha256":"bad"},
                       {"observed_at":121},{"expires_at":180},{"expires_at":401},
                       {"namespace_default_deny":False},{"no_matching_allow_policy":False},
                       {"cni_negative_probe":False},{"runtime_network_disabled":False},
                       {"wasi_preopens_scratch_only":False},{"admission_guard_verified":False},
                       {"service_account_no_permissions":False},{"namespace_default_deny":1}]:
            with self.subTest(update=update),self.assertRaises(Rejected):
                self.render(attestation=replace(self.a,**update),verify_attestation=lambda a:True)
    def test_verifier_fail_closed(self):
        self.assertRaises(Rejected,self.render,verify_attestation=lambda a:False)
        self.assertRaises(Rejected,self.render,verify_attestation=lambda a:1)
        self.assertRaises(Rejected,self.render,verify_attestation=None)
        def fail(_): raise RuntimeError("authority unavailable")
        self.assertRaises(Rejected,self.render,verify_attestation=fail)
    def test_plan_mutations_rejected(self):
        for path,new in [
           (["metadata","namespace"],"default"),
           (["spec","ttlSecondsAfterFinished"],0),
           (["spec","activeDeadlineSeconds"],999999),
           (["spec","parallelism"],2),
           (["spec","template","spec","hostNetwork"],True),
           (["spec","template","spec","hostPID"],True),
           (["spec","template","spec","hostIPC"],True),
           (["spec","template","spec","automountServiceAccountToken"],True),
           (["spec","template","spec","runtimeClassName"],"runc"),
           (["spec","template","spec","nodeName"],"prod4"),
           (["spec","template","spec","volumes"],[{"name":"host","hostPath":{"path":"/"}}]),
           (["spec","template","spec","volumes"],[{"name":"pvc","persistentVolumeClaim":{"claimName":"persist"}}]),
           (["spec","template","spec","volumes",0,"emptyDir"],{}),
           (["spec","template","spec","initContainers"],[{"name":"evil","image":"evil"}]),
           (["spec","template","spec","containers",0,"securityContext","privileged"],True),
           (["spec","template","spec","containers",0,"securityContext","readOnlyRootFilesystem"],False),
           (["spec","template","spec","containers",0,"securityContext","capabilities"],{"add":["NET_ADMIN"]}),
           (["spec","template","spec","containers",0,"envFrom"],[{"secretRef":{"name":"secret"}}]),
           (["spec","template","spec","containers",0,"args"],["--network"]),
           (["spec","template","spec","containers",0,"command"],["/bin/sh"]),
           (["spec","template","spec","containers",0,"image"],"registry.example/known-answer:latest"),
           (["spec","template","spec","containers",0,"ports"],[{"hostPort":1234,"containerPort":1234}]),
           (["spec","template","spec","containers",0,"volumeMounts",0,"mountPropagation"],"Bidirectional"),
           (["spec","backoffLimit"],False),
        ]:
            p=copy.deepcopy(self.render()); dst=p
            for key in path[:-1]: dst=dst[key]
            dst[path[-1]]=new
            with self.subTest(path=path),self.assertRaises(Rejected):
                check_plan(p, **self.ctx)
    def test_removed_field_rejected(self):
        p=self.render();del p["spec"]["template"]["spec"]["securityContext"]
        with self.assertRaises(Rejected): check_plan(p,**self.ctx)
    def test_changed_attestation_requires_recheck(self):
        p=self.render()
        with self.assertRaises(Rejected): check_plan(p,**(self.ctx|{"now":250}))

if __name__ == "__main__": unittest.main()
