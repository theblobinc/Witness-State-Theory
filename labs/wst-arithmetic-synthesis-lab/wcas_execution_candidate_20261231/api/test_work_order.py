import unittest
import hashlib
from threading import Lock
from concurrent.futures import ThreadPoolExecutor
from dataclasses import replace
import json
from work_order import *

# A test-only queue model; production binds to existing task queue.
class FakeQueue:
    def __init__(self): self.items, self.lock = {}, Lock()
    def get(self, key):
        with self.lock: return self.items.get(key)
    def put_if_absent(self, key, data):
        with self.lock:
            if key in self.items: return self.items[key], False
            self.items[key] = data
            return data, True

def validate(p):
    fields(p, {"n"})
    if type(p["n"]) is not int or not (0 <= p["n"] <= 100):
        raise ContractError("bounded exact test required")

class Tests(unittest.TestCase):
    def setUp(self):
        self.i = Instrument("sha256:example", "v1", "MIT", "INSTRUMENT_ADOPTED",
                   frozenset({"LAB_TEST", "API_REQUEST"}), frozenset({"prod3", "vm1"}),
                   "ephemeral-no-network", validate, validate,
                   lambda p,o: o == str(p["n"]**2).encode(),
                   lambda p,o: o == str(p["n"]**2).encode())
        self.registry = {"square": self.i}
        self.q = FakeQueue()
        self.r = dict(work_id="w1",kind="LAB_TEST",instrument="square",payload={"n":9},target="prod3",smoke=False)
    def submit(self, **kw):
        return admit(dict(self.r, **kw), principal="mcp:principal", registry=self.registry, queue=self.q)
    def test_admit_retry(self):
        a, b = self.submit(), self.submit()
        self.assertTrue(a.created); self.assertFalse(b.created)
        self.assertEqual(a.order_hash,b.order_hash)
        self.assertEqual(a.receipt_path,b.receipt_path)
        self.registry.clear()
        self.assertEqual(self.submit().order_hash,a.order_hash)
    def test_collision(self):
        self.submit()
        for delta in [{"payload":{"n":8}},{"target":"vm1"},{"smoke":True}]:
            with self.assertRaises(ContractError): self.submit(**delta)
    def test_concurrent(self):
        with ThreadPoolExecutor(max_workers=12) as e: a=list(e.map(lambda _:self.submit(),range(100)))
        self.assertEqual(sum(x.created for x in a),1)
        self.assertEqual(len({x.order_hash for x in a}),1)
    def test_bad_orders(self):
        for delta in [{"work_id":"../w"}, {"target":"prod4"},{"shell":"ls"},{"requester":"other"},
                      {"payload":{"n":-1}},{"payload":{"n":True}},{"payload":{"n":3.0}},{"payload":{"n":1,"argv":[]}},
                      {"smoke":1}, {"instrument":"absent"},{"receipt_path":"/tmp/x"},{"kind":"other"}]:
            with self.subTest(delta=delta), self.assertRaises(ContractError): self.submit(**delta)
        self.assertEqual(len(self.q.items),0)
    def test_unqualified(self):
        self.registry["square"]=replace(self.i,status="UNQUALIFIED")
        with self.assertRaises(ContractError): self.submit()
        with self.assertRaises(ContractError): self.submit(kind="API_REQUEST",smoke=True)
        self.assertTrue(self.submit(smoke=True).created)
    def test_nonisolated_smoke(self):
        self.registry["square"]=replace(self.i,status="UNQUALIFIED",sandbox="host")
        with self.assertRaises(ContractError): self.submit(smoke=True)
    def test_receipt(self):
        a=self.submit(); order=next(iter(self.q.items.values())); output=b"81"
        r=dict(schema=RECEIPT_SCHEMA,order_hash=a.order_hash,backend="prod3",attempt="attempt1",
               exit_code=0,output_hash=hashlib.sha256(output).hexdigest(),timed_out=False)
        def check(rec=r, data=output, backend="prod3"):
            return reflect(order,rec,output=data,authenticated_backend=backend,active_attempt="attempt1",registry=self.registry)
        self.assertTrue(check())
        self.assertFalse(check(dict(r,exit_code=1)))
        self.assertFalse(check(dict(r,timed_out=True)))
        self.assertFalse(check(dict(r,output_hash=hashlib.sha256(b"80").hexdigest()),b"80"))
        for delta in [{"order_hash":"0"*64},{"backend":"vm1"},{"output_hash":"0"*64},{"verdict":True},{"exit_code":False},{"attempt":"attempt2"}]:
            with self.subTest(delta=delta),self.assertRaises(ContractError): check(dict(r,**delta))
        with self.assertRaises(ContractError): check(backend="vm1")
        self.registry["square"]=replace(self.i,verifier_version="v2")
        with self.assertRaises(ContractError): check()
    def test_principal_scope(self):
        a=self.submit(); b=admit(self.r,principal="mcp:second",registry=self.registry,queue=self.q)
        self.assertNotEqual(a.receipt_path,b.receipt_path)
        self.assertTrue(b.created)
    def test_decode(self):
        self.assertEqual(decode_wire(b'{"n":3}'),{"n":3})
        for wire in [b'{"n":1,"n":2}', b'{"n":NaN}', b'{"n":1.0}', b'{"n":']:
            with self.assertRaises(ContractError): decode_wire(wire)
    def test_canonical(self):
        self.assertEqual(canonical({"b":2,"a":1}),b'{"a":1,"b":2}')
        for x in [2**53,float("nan"),{1:2}, {"value": "x"*262145}]:
            with self.assertRaises(ContractError): canonical(x)

if __name__=="__main__": unittest.main()
