#!/usr/bin/env python3
"""wst_* tool package — CORE implementations (Tier 2, WST Expansion Programme).

MIT, (c) Us / TBI Contracting Inc., 2026-12-25.
BUILD-AND-STAGE-LOCALLY ONLY (programme Adaptation 2): this module is plain
Python, importable and CLI-runnable. The stdio server in server_stdio.py
exposes the same functions over JSON-RPC, but NO MCP client registration
exists or may be created from this package — activation waits for Hugh's
explicit go in the main chat.

Package standards (adopted from the MCP paste, matching the existing
~6,000-char connector truncation discipline):
  * terse tool schemas (see tools.json);
  * every tool result is capped at MAX_OUTPUT_CHARS; full logs go to a
    file whose path is returned instead of the log body.

Tools:
  wst_delta_state            — Tier 0d delta packet for a lab STATE file
  wst_verify_and_summarize   — run a verify_*.py suite, return rc + tail
  wst_ast_slice              — extract one named def/class from a .py file
  wst_kill_and_cache_lookup  — KILL_REGISTRY pre-flight + obstruction mine
  wst_lean_emit_and_check    — write a .lean snippet and check it if a
                               lean binary is available (never fakes a pass)
  wst_fleet_dispatch         — wrap the cluster run-ext.sh bounded runner
"""
import ast, hashlib, json, os, shutil, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
EXPANSION = os.path.dirname(HERE)
sys.path.insert(0, EXPANSION)

MAX_OUTPUT_CHARS = 6000

def _cap(obj):
    s = obj if isinstance(obj, str) else json.dumps(obj, indent=1, default=str)
    if len(s) > MAX_OUTPUT_CHARS:
        return s[:MAX_OUTPUT_CHARS] + "\n...[truncated at package standard 6000 chars]"
    return s

# ---------------------------------------------------------------- delta_state
def wst_delta_state(state_path, head_lines=60):
    import delta_packet
    pkt = delta_packet.packet_for(state_path, head_lines=head_lines)
    pkt["head"] = pkt["head"][:2000]
    return pkt

# ------------------------------------------------------- verify_and_summarize
def wst_verify_and_summarize(script_path, timeout_s=300, log_dir=None):
    import uuid
    from pathlib import Path
    script=Path(script_path).resolve()
    before=hashlib.sha256(script.read_bytes()).hexdigest()
    log_dir=Path(log_dir or os.path.join(HERE,"logs"));log_dir.mkdir(parents=True,exist_ok=True)
    run_id=uuid.uuid4().hex
    log_path=log_dir/("verify-"+before[:12]+"-"+run_id+".log")
    try:
        r=subprocess.run([sys.executable,str(script)],capture_output=True,text=True,timeout=timeout_s)
        rc,out=r.returncode,(r.stdout or "")+(r.stderr or "")
    except subprocess.TimeoutExpired as e:
        rc,out=-9,"TIMEOUT after "+str(timeout_s)+"s\n"+((e.stdout or b"").decode(errors="replace") if isinstance(e.stdout,bytes) else (e.stdout or ""))
    with log_path.open("x") as f:f.write(out)
    after=hashlib.sha256(script.read_bytes()).hexdigest() if script.is_file() else None
    return {"script":str(script),"rc":rc,"passed":rc==0 and before==after,"script_sha256":before,"script_unchanged":before==after,"run_id":run_id,"log_sha256":hashlib.sha256(log_path.read_bytes()).hexdigest(),"tail":[l for l in out.splitlines() if l.strip()][-8:],"log_path":str(log_path),"log_chars":len(out),"verification_scope":"execution receipt only; independent mathematical validation is separate"}

def wst_kill_register_verified(spec_path, commit=False):
    import importlib.util
    from pathlib import Path
    d=Path(EXPANSION).parent/"kill-registry"
    incoming=(d/"incoming").resolve()
    p=Path(spec_path).resolve()
    if not p.is_relative_to(incoming) or p.suffix!=".json" or not p.is_file() or p.stat().st_size>65536:raise ValueError("specification must be a bounded JSON file in kill-registry/incoming")
    if type(commit) is not bool:raise ValueError("commit must be boolean")
    sp=importlib.util.spec_from_file_location("register_verified_kill_v1",d/"register_verified_kill_v1.py");m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m)
    entry=m.qualify(m.ROOT,json.loads(p.read_text()))
    status=m.append(m.REG,entry) if commit else "validated-not-registered"
    return {"status":status,"id":entry["id"],"history_complete":False,"scope":entry["scope"]}


# ------------------------------------------------------------------ ast_slice
def wst_ast_slice(py_path, name):
    src = open(py_path).read()
    tree = ast.parse(src)
    for node in ast.walk(tree):
        if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)) and node.name == name:
            seg = ast.get_source_segment(src, node)
            return {"path": py_path, "name": name, "kind": type(node).__name__,
                    "lineno": node.lineno, "source": seg}
    return {"path": py_path, "name": name, "error": "not found",
            "available": [n.name for n in ast.walk(tree)
                          if isinstance(n, (ast.FunctionDef, ast.ClassDef))]}

# ------------------------------------------------------- kill_and_cache_lookup
def wst_kill_and_cache_lookup(family, obj=None):
    import kill_check, obstruction_schema
    try:
        reg = kill_check.load(kill_check.DEFAULT)
        if not isinstance(reg, dict) or not isinstance(reg.get("entries"), list) or not reg["entries"]:
            raise ValueError("missing or empty registry entries")
    except (OSError, ValueError, TypeError):
        from pathlib import Path
        indexed = []
        try:
            index = json.loads((Path(kill_check.DEFAULT).parent / "RECOVERED_INDEX.json").read_text())
            if index.get("authoritative") is False:
                keys = {str(family).strip().casefold(), str(obj or "").strip().casefold()} - {""}
                for e in index.get("entries", []):
                    ident = e.get("source", "").rsplit(":", 1)[-1]
                    if keys & {ident.casefold(), str(e.get("name", "")).casefold()}:
                        indexed.append({"id": ident, "verdict": e.get("verdict"), "lab": e.get("lab"), "source": e.get("source")})
        except (OSError, ValueError, TypeError, AttributeError):
            pass
        return {"status": "REGISTRY_UNAVAILABLE", "clear": False,
                "kill_hits": [], "recovered_index_hits": indexed,
                "reason": "authoritative KILL_REGISTRY is missing, empty or invalid; recovered index is non-authoritative; do not launch duplicate search"}
    hits = kill_check.find(reg, family, obj)
    probe = {"id": "probe", "lab": "query",
             "signature": {"family": family, "objects": [obj] if obj else []}}
    mined = obstruction_schema.mine([probe], [e for e in reg.get("entries", []) if not e.get("recovered")])
    return {"family": family, "object": obj,
            "kill_hits": [{"id": h["id"], "verdict": h["verdict"],
                           "scope": h["scope"]} for h in hits],
            "clear": not hits, "mine": mined, "registry_kind": reg.get("schema", "legacy"),
            "history_complete": reg.get("history_complete", True),
            "clear_scope": "known records only; no claim of exhaustive historical coverage"}

# --------------------------------------------------------- lean_emit_and_check
def wst_lean_emit_and_check(snippet, name="snippet", workdir=None):
    workdir = workdir or os.path.join(HERE, "lean_stage")
    os.makedirs(workdir, exist_ok=True)
    path = os.path.join(workdir, f"{name}.lean")
    with open(path, "w") as f:
        f.write(snippet)
    lean = shutil.which("lean")
    if not lean:
        return {"path": path, "status": "EMITTED_NOT_CHECKED",
                "reason": "no lean binary on this host (Lean lives on the cluster nodes); snippet staged for a node-side check, NOT verified"}
    r = subprocess.run([lean, path], capture_output=True, text=True, timeout=600)
    return {"path": path, "status": "CHECKED", "rc": r.returncode,
            "passed": r.returncode == 0,
            "output_tail": (r.stdout + r.stderr).splitlines()[-8:]}

# -------------------------------------------------------------- fleet_dispatch
def _find_run_ext():
    """Resolve the qualified k3s dispatcher; no implicit Podman/SSH fallback."""
    from pathlib import Path
    env = os.environ.get("WST_K3S_DISPATCH")
    candidates = [Path(env)] if env else []
    candidates.append(Path(__file__).resolve().parents[3] / "corpus/ext-tools/runtimes/k3s_dispatch.py")
    return next((str(p) for p in candidates if p.is_file()), None)

def wst_fleet_dispatch(node="auto", script=None, args=None, timeout_s=600, family=None, invocation_id=None, detach=True):
    """Dispatch an explicitly typed, repository-relative script via k3s Jobs."""
    import json, pathlib, re, sys, uuid
    repos = {"python":{"py-dimensional-analysis","unitpy","rerum","torch-jet","bilt"},
             "julia":{"TaylorSeries.jl","HyperDualNumbers.jl"},
             "rust":{"egg","egglog","tpt-physics","tpt-math","tpt-fem","tpt-science"},
             "r":{"symbolic"},
             "lean":{"wst-lean"}}
    runner = _find_run_ext()
    if not runner:
        return {"status":"RUNNER_UNAVAILABLE","reason":"qualified k3s dispatcher not enrolled on this connector host"}
    if node not in {"auto","prod3","prod4","vm1"}:return {"status":"INVALID_TARGET"}
    if not isinstance(script,str) or len(script)>512:return {"status":"INVALID_SCRIPT"}
    path=pathlib.PurePosixPath(script)
    if path.is_absolute() or ".." in path.parts or len(path.parts)<2:return {"status":"INVALID_SCRIPT","reason":"use repository-relative path"}
    family=family or next((f for f,rs in repos.items() if path.parts[0] in rs),None)
    if family not in repos or path.parts[0] not in repos[family]:return {"status":"INVALID_FAMILY"}
    if not isinstance(timeout_s,int) or not 30<=timeout_s<=3600:return {"status":"INVALID_DEADLINE"}
    if not isinstance(detach,bool):return {"status":"INVALID_DETACH"}
    a=args or []
    if not isinstance(a,list) or len(a)>32 or any(not isinstance(x,str) or "\0" in x or len(x)>1024 for x in a):return {"status":"INVALID_ARGS"}
    target="/ext-tools/"+str(path)
    if family=="python" and path.suffix==".py":argv=["python3",target,*a]
    elif family=="julia" and path.suffix==".jl":argv=["julia",target,*a]
    elif family=="r" and path.suffix.lower()==".r":argv=["Rscript",target,*a]
    elif family=="rust" and path.name=="Cargo.toml":argv=["cargo","run","--offline","--target-dir","/tmp/target","--manifest-path",target,"--",*a]
    elif family=="lean" and path.suffix==".lean":argv=["lean",target,*a]
    else:return {"status":"INVALID_SCRIPT","reason":"script extension does not match family"}
    ident=invocation_id or uuid.uuid4().hex
    if not isinstance(ident,str) or not re.fullmatch("[a-f0-9]{32}",ident):return {"status":"INVALID_INVOCATION_ID"}
    cmd=[sys.executable,runner,"--json","--target",node,"--deadline",str(timeout_s),"--invocation-id",ident]
    if detach:cmd.append("--detach")
    cmd += [family,*argv]
    try:r=subprocess.run(cmd,capture_output=True,text=True,timeout=timeout_s+120 if not detach else 45)
    except subprocess.TimeoutExpired:return {"status":"UNCONFIRMED","invocation_id":ident,"reason":"query or retry same invocation id; never mint duplicate"}
    try:out=json.loads(r.stdout)
    except (ValueError,TypeError):return {"status":"FLEET_NOT_QUALIFIED" if "not qualified" in r.stderr else "DISPATCH_FAILED","rc":r.returncode,"invocation_id":ident,"reason":r.stderr.strip()[:300]}
    out["rc"]=r.returncode
    return out


TOOLS = {
    "wst_delta_state": wst_delta_state,
    "wst_verify_and_summarize": wst_verify_and_summarize,
    "wst_kill_register_verified": wst_kill_register_verified,
    "wst_ast_slice": wst_ast_slice,
    "wst_kill_and_cache_lookup": wst_kill_and_cache_lookup,
    "wst_lean_emit_and_check": wst_lean_emit_and_check,
    "wst_fleet_dispatch": wst_fleet_dispatch,
}

def call(tool_name, **kwargs):
    # NOTE (activation fix, Dec 25, 2026): the dispatcher parameter must
    # not be called "name" — wst_ast_slice and wst_lean_emit_and_check
    # both take a "name" argument, which collided at this call site and
    # raised TypeError before the try below could run.
    if tool_name not in TOOLS:
        return {"error": f"unknown tool {tool_name}", "tools": sorted(TOOLS)}
    try:
        return TOOLS[tool_name](**kwargs)
    except Exception as e:
        return {"error": f"{type(e).__name__}: {e}", "tool": tool_name}

if __name__ == "__main__":
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument("tool")
    ap.add_argument("kwargs", nargs="?", default="{}", help="JSON kwargs")
    a = ap.parse_args()
    print(_cap(call(a.tool, **json.loads(a.kwargs))))
