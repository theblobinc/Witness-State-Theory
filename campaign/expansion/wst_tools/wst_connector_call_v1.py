#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""One-shot WST connector through the existing authenticated Xavi Ops host_command.
No listening port, new credentials, shell interpolation, or independent auth plane.
"""
import argparse,base64,json,re,sys
from pathlib import Path
import server_stdio as rpc
D=Path(__file__).resolve().parent
ROOT=D.parent.parent.parent
TOOLS={x["name"]:x for x in rpc.MANIFEST["tools"]}
def validate(req):
 if not isinstance(req,dict) or req.get("jsonrpc")!="2.0" or req.get("method") not in ("initialize","tools/list","tools/call"):raise ValueError("unsupported request")
 if req.get("method")=="tools/call":
  p=req.get("params",{});name=p.get("name");a=p.get("arguments",{})
  if name not in TOOLS or not isinstance(a,dict):raise ValueError("unknown tool or arguments")
  schema=TOOLS[name]["inputSchema"];props=schema.get("properties",{})
  if set(a)-set(props) or set(schema.get("required",[]))-set(a):raise ValueError("argument schema mismatch")
  for k in ("state_path","script_path","py_path"):
   if k in a:
    f=Path(a[k]);f=(ROOT/f if not f.is_absolute() else f).resolve()
    if not f.is_relative_to(ROOT.resolve()) or not f.is_file():raise ValueError("path must be a canonical WST file")
    a[k]=str(f)
  if name=="wst_kill_register_verified":
   if type(a.get("commit",False)) is not bool:raise ValueError("invalid commit flag")
   f=Path(a["spec_path"]);f=(ROOT/f if not f.is_absolute() else f).resolve()
   if not f.is_relative_to((ROOT/"campaign/kill-registry/incoming").resolve()) or not f.is_file() or f.suffix!=".json":raise ValueError("invalid registry specification path")
   a["spec_path"]=str(f)
  if name=="wst_lean_emit_and_check" and (not isinstance(a.get("name","snippet"),str) or not re.fullmatch(r"[A-Za-z0-9_-]{1,80}",a.get("name","snippet"))):raise ValueError("invalid Lean artifact name")
  if name=="wst_verify_and_summarize" and (not isinstance(a.get("timeout_s",300),int) or not 1<=a.get("timeout_s",300)<=600):raise ValueError("invalid verification timeout")
  if name=="wst_delta_state" and (not isinstance(a.get("head_lines",60),int) or not 1<=a.get("head_lines",60)<=200):raise ValueError("invalid head_lines")
  if name=="wst_fleet_dispatch" and not a.get("invocation_id"):raise ValueError("stable invocation_id required")
  if name=="wst_fleet_dispatch" and a.get("detach",True) is not True:raise ValueError("remote connector dispatch must be detached")
 return req
def main():
 ap=argparse.ArgumentParser();g=ap.add_mutually_exclusive_group(required=True);g.add_argument("--health",action="store_true");g.add_argument("--request-b64")
 a=ap.parse_args()
 if a.health:
  import wst_tools
  known=wst_tools.wst_kill_and_cache_lookup("COLLATZ-NEAR-CROSSING-SEPARATOR")
  novel=wst_tools.wst_kill_and_cache_lookup("unrelated qualification family xyz")
  assert known["clear"] is False and novel["clear"] is True and len(TOOLS)==7 and "wst_kill_register_verified" in TOOLS
  print(json.dumps({"status":"ready","tools":sorted(TOOLS),"registry":"replacement-1","history_complete":False}));return
 v=a.request_b64
 if len(v)>24000 or not re.fullmatch(r"[A-Za-z0-9_-]+={0,2}",v):raise ValueError("invalid transport payload")
 raw=base64.urlsafe_b64decode(v+"="*(-len(v)%4))
 if len(raw)>16000:raise ValueError("request too large")
 req=validate(json.loads(raw));out=rpc.handle(req);print(json.dumps(out,separators=(",",":")))
if __name__=="__main__":
 try:main()
 except Exception as e:print(json.dumps({"error":type(e).__name__+": "+str(e)[:300]}));sys.exit(2)
