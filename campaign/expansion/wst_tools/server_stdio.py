#!/usr/bin/env python3
"""Minimal JSON-RPC stdio server for the wst_* package (Tier 2, staged).

MIT, (c) Us / TBI Contracting Inc., 2026-12-25.
STAGED ONLY: this file is never registered with any MCP host by this
programme. It exists so the package is activation-ready (tools/list +
tools/call over stdio) the moment Hugh gives the explicit go in the main
chat, via the custom-connector flow — no DCR, no unilateral registration.
"""
import json, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import wst_tools

MANIFEST = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "tools.json")))

def handle(req):
    method = req.get("method")
    rid = req.get("id")
    if method == "initialize":
        return {"jsonrpc": "2.0", "id": rid, "result": {
            "protocolVersion": "2024-11-05",
            "serverInfo": {"name": "wst_tools", "version": MANIFEST["version"]},
            "capabilities": {"tools": {}}}}
    if method == "tools/list":
        return {"jsonrpc": "2.0", "id": rid, "result": {"tools": MANIFEST["tools"]}}
    if method == "tools/call":
        p = req.get("params", {})
        result = wst_tools.call(p.get("name", ""), **(p.get("arguments") or {}))
        return {"jsonrpc": "2.0", "id": rid, "result": {
            "content": [{"type": "text", "text": wst_tools._cap(result)}],
            "isError": "error" in result}}
    if method and method.startswith("notifications/"):
        return None
    return {"jsonrpc": "2.0", "id": rid,
            "error": {"code": -32601, "message": f"method not found: {method}"}}

def main():
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        rid = None
        try:
            req = json.loads(line)
            rid = req.get("id")
            resp = handle(req)
        except Exception as e:
            # Activation fix (Dec 25, 2026): carry the request id on error
            # responses — an id:null error leaves a strict client waiting
            # forever for a response that will never match its request.
            resp = {"jsonrpc": "2.0", "id": rid,
                    "error": {"code": -32700, "message": f"{type(e).__name__}: {e}"}}
        if resp is not None:
            print(json.dumps(resp), flush=True)

if __name__ == "__main__":
    main()
