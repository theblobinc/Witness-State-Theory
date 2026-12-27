#!/usr/bin/env python3
"""Delta-state packet generator (Tier 0d, WST Expansion Programme).

MIT, (c) Us / TBI Contracting Inc., 2026-12-25.
Generalizes the Collatz STATE_HEAD pattern to every lab: at run start, emit
a compact packet = head of the lab's STATE file + the delta since the last
packet (stored alongside as <state>.delta-head.json). A plateau run reads
only the packet; the full STATE is read only when the delta is non-empty
in a section the run owns. This is the ADAPTED zero-LLM gatekeeper: runs
still run, verdict and report -- they just start cheap.

Usage: delta_packet.py --state PATH [--head-lines 60] [--out PACKET.json]
       delta_packet.py selftest
"""
import argparse, hashlib, json, os, sys, datetime

def packet_for(state_path, head_lines=60):
    with open(state_path, errors="replace") as f:
        lines = f.readlines()
    digest = hashlib.sha256("".join(lines).encode()).hexdigest()
    sidecar = state_path + ".delta-head.json"
    prev = {}
    if os.path.exists(sidecar):
        try: prev = json.load(open(sidecar))
        except Exception: prev = {}
    changed = (prev.get("state_sha256") != digest)
    pkt = {"lab_state": state_path, "generated_utc": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
           "state_sha256": digest, "total_lines": len(lines),
           "changed_since_last_packet": changed,
           "prev_sha256": prev.get("state_sha256"),
           "head": "".join(lines[:head_lines])}
    with open(sidecar, "w") as f: json.dump({"state_sha256": digest, "generated_utc": pkt["generated_utc"]}, f)
    return pkt

def selftest():
    import tempfile
    p = os.path.join(tempfile.mkdtemp(), "STATE.md")
    open(p, "w").write("# STATE\nline2\n")
    k1 = packet_for(p); assert k1["changed_since_last_packet"] is True
    k2 = packet_for(p); assert k2["changed_since_last_packet"] is False
    open(p, "a").write("line3\n")
    k3 = packet_for(p); assert k3["changed_since_last_packet"] is True and k3["total_lines"] == 3
    print("selftest PASS: first packet changed, repeat packet unchanged, append detected")
    return 0

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--state"); ap.add_argument("--head-lines", type=int, default=60)
    ap.add_argument("--out"); ap.add_argument("cmd", nargs="?")
    a = ap.parse_args()
    if a.cmd == "selftest": return selftest()
    if not a.state: ap.error("--state required (or 'selftest')")
    pkt = packet_for(a.state, a.head_lines)
    txt = json.dumps(pkt, indent=1)
    if a.out: open(a.out, "w").write(txt)
    print(txt); return 0

if __name__ == "__main__":
    sys.exit(main())
