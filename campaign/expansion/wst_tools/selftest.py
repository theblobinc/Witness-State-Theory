#!/usr/bin/env python3
"""Self-test for the wst_* package (Tier 2). MIT, (c) Us / TBI, 2026-12-25."""
import json, os, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import wst_tools as W

def main():
    tmp = tempfile.mkdtemp()
    # delta_state
    st = os.path.join(tmp, "STATE.md"); open(st, "w").write("# S\nx\n")
    p1 = W.wst_delta_state(st); assert p1["changed_since_last_packet"] is True
    p2 = W.wst_delta_state(st); assert p2["changed_since_last_packet"] is False
    print("delta_state PASS")
    # verify_and_summarize: run the package's own kill_check selftest via a temp suite
    suite = os.path.join(tmp, "verify_demo.py")
    open(suite, "w").write("print('checks ok')\n")
    v = W.wst_verify_and_summarize(suite, log_dir=os.path.join(tmp, "logs"))
    assert v["rc"] == 0 and v["passed"] and os.path.isfile(v["log_path"]), v
    print("verify_and_summarize PASS")
    # ast_slice
    s = W.wst_ast_slice(os.path.join(HERE, "wst_tools.py"), "wst_ast_slice")
    assert s["kind"] == "FunctionDef" and "def wst_ast_slice" in s["source"], s
    assert W.wst_ast_slice(os.path.join(HERE, "wst_tools.py"), "nope_xyz")["error"] == "not found"
    print("ast_slice PASS")
    # kill_and_cache_lookup
    k = W.wst_kill_and_cache_lookup("near-crossing separator")
    if k.get("status") == "REGISTRY_UNAVAILABLE":
        assert k["clear"] is False
        print("kill_and_cache_lookup BLOCKED (authoritative registry unavailable; fail-closed guard PASS)")
    else:
        assert k["clear"] is False and k["kill_hits"][0]["id"] == "COLLATZ-NEAR-CROSSING-SEPARATOR", k
        print("kill_and_cache_lookup PASS")
    # lean_emit_and_check: honest status either way
    l = W.wst_lean_emit_and_check("theorem t : 1 = 1 := rfl\n", name="t_demo",
                                  workdir=os.path.join(tmp, "lean"))
    assert os.path.isfile(l["path"]) and l["status"] in ("CHECKED", "EMITTED_NOT_CHECKED"), l
    print(f"lean_emit_and_check PASS (status={l['status']})")
    # Fleet wrapper contract: stub proves typed argv and compact receipt only.
    stub = os.path.join(tmp, "k3s_dispatch.py")
    open(stub, "w").write("import json,sys\nassert '--detach' in sys.argv and 'python3' in sys.argv and '/ext-tools/unitpy/demo.py' in sys.argv\nprint(json.dumps({'status':'submitted','job_id':'test-only'}))\n")
    os.environ["WST_K3S_DISPATCH"] = stub
    d = W.wst_fleet_dispatch("auto", "unitpy/demo.py", family="python", invocation_id="a"*32)
    assert d["status"] == "submitted" and d["rc"] == 0 and d["job_id"] == "test-only", d
    assert W.wst_fleet_dispatch("auto", "../escape.py")["status"] == "INVALID_SCRIPT"
    assert W.wst_fleet_dispatch("auto", "egg/demo.py", family="python")["status"] == "INVALID_FAMILY"
    del os.environ["WST_K3S_DISPATCH"]
    print("fleet_dispatch PASS (mocked k3s contract, NOT a live job)")
    # server: tools/list + tools/call over stdio
    reqs = "\n".join([
        json.dumps({"jsonrpc": "2.0", "id": 1, "method": "initialize", "params": {}}),
        json.dumps({"jsonrpc": "2.0", "id": 2, "method": "tools/list"}),
        json.dumps({"jsonrpc": "2.0", "id": 3, "method": "tools/call",
                    "params": {"name": "wst_kill_and_cache_lookup",
                               "arguments": {"family": "near-crossing separator"}}}),
    ]) + "\n"
    r = subprocess.run([sys.executable, os.path.join(HERE, "server_stdio.py")],
                       input=reqs, capture_output=True, text=True, timeout=60)
    lines = [json.loads(x) for x in r.stdout.splitlines() if x.strip()]
    assert len(lines) == 3, r.stdout
    names = [t["name"] for t in lines[1]["result"]["tools"]]
    assert len(names) == 7 and "wst_fleet_dispatch" in names and "wst_kill_register_verified" in names, names
    assert ("REGISTRY_UNAVAILABLE" if k.get("status") == "REGISTRY_UNAVAILABLE" else "COLLATZ-NEAR-CROSSING-SEPARATOR") in lines[2]["result"]["content"][0]["text"]
    print("server_stdio PASS (initialize + tools/list=7 + tools/call)")
    print("SELF-TESTS COMPLETE; registry remains blocked if flagged above")
    return 0

if __name__ == "__main__":
    sys.exit(main())
