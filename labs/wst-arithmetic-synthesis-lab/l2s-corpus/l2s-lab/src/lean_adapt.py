"""Conservative, exact-brief-bound Lean proof renderer.
Never runs source files, sends evidence, or claims mathematical equivalence.
"""
import argparse
import hashlib
import json
import re
from pathlib import Path
from challenge_tracks import TRACKS, config, stage, save_exact, digest
from problem_discovery import problem_id
from lease_manager import locked, write_json

TEMPLATE = re.compile(r"^theorem OMA\.solution\s*:\s*type_of%\s+@([A-Za-z0-9_.']+)\s*:=\s*by\s*$")
IMPORT = re.compile(r"^import (?:[A-Za-z0-9_.']|«[A-Za-z0-9_.-]+»)+(?: (?:[A-Za-z0-9_.']|«[A-Za-z0-9_.-]+»)+)*$")
DECL = re.compile(r"^[A-Za-z_][A-Za-z0-9_.']*$")
FORBIDDEN = re.compile(r"\b(?:sorry|admit|native_decide|unsafe|axiom)\b|^\s*(?:#eval|run_cmd|elab|macro|import|set_option)\b", re.M)
MAX = 200_000

def contract(raw):
    text=raw.decode("utf-8")
    # The brief is untrusted data. Only accept the narrow documented template,
    # never a command or arbitrary code block in the prose/history.
    sections=re.split(r"(?m)^== YOUR FILE =+\s*$",text)
    if len(sections)!=2: raise ValueError("missing/duplicate YOUR FILE marker")
    before, after=sections
    exact=re.split(r"(?m)^== THE EXACT LEAN TARGET[^\n]*$",before)
    if len(exact)!=2: raise ValueError("missing/duplicate exact target marker")
    lines=after.splitlines()
    imports=[]; header=None; placeholder=False
    for line in lines:
        if not line.strip() or line.startswith("--"): continue
        if header is None and IMPORT.fullmatch(line):
            imports.append(line); continue
        if header is None and TEMPLATE.fullmatch(line):
            header=line; continue
        if header is not None and line.strip()=="sorry":
            placeholder=True;break
        raise ValueError("unsupported official template; review manually")
    if not (imports and header and placeholder): raise ValueError("incomplete official template")
    declaration=TEMPLATE.fullmatch(header).group(1)
    return {"brief_sha256":digest(raw),"imports":imports,"header":header,"upstream_declaration":declaration,
            "exact_target_sha256":digest(exact[1].encode()),"scope":"template extracted from untrusted brief; checker and semantic review required"}

def source_body(raw, declaration=None):
    text=raw.decode("utf-8")
    if declaration:
        if not DECL.fullmatch(declaration): raise ValueError("invalid source declaration")
        # Conservative, one terminal theorem with explicit := by; no attempt
        # to translate arbitrary dependent types or copy ambient declarations.
        pat=re.compile(r"(?m)^(?:theorem|lemma) "+re.escape(declaration)+r"(?=\s|:)[\s\S]*?:=\s*by[ \t]*\n")
        matches=list(pat.finditer(text))
        if len(matches)!=1: raise ValueError("cannot isolate reviewed source theorem")
        text=text[matches[0].end():]
        if any(l.strip() and not l.startswith((" ","\t")) for l in text.splitlines()):
            raise ValueError("source theorem is not a single terminal indented body")
    if not text.strip() or len(text.encode())>MAX or FORBIDDEN.search(text):
        raise ValueError("empty or prohibited candidate body")
    # All content is inside the exact tactic block; lint is not a sandbox or a proof.
    import textwrap
    body=textwrap.dedent(text).strip("\n")
    return "\n".join("  "+l if l else "" for l in body.splitlines())

def render(c, body, owner):
    if owner!="theblobinc": raise ValueError("unexpected owner")
    return ("\n".join(c["imports"])+"\n\n-- Credit: @"+owner+"\n"+c["header"]+"\n"+body+"\n").encode()

def load_contract(base, ident):
    b=json.loads((base/"brief.json").read_text())
    if b["id"]!=ident: raise ValueError("wrong brief id")
    path=(base/b["brief_path"]).resolve()
    if not path.is_relative_to((base/"briefs").resolve()): raise ValueError("invalid brief path")
    raw=path.read_bytes()
    if digest(raw)!=b["brief_sha256"]: raise ValueError("brief changed")
    c=contract(raw)
    save_exact(base/"contracts"/c["brief_sha256"]/"agent.txt",raw)
    write_json(base/"contract.json",dict(c,id=ident,source=b["source"]))
    return c

def adapt(track,ident,base,source,brief_sha,source_sha,declaration=None,owner="theblobinc"):
    c=load_contract(base,ident)
    if c["brief_sha256"]!=brief_sha: raise ValueError("reviewed brief hash does not match")
    if source.is_symlink() or not source.is_file() or source.stat().st_size>MAX: raise ValueError("invalid source")
    raw=source.read_bytes()
    if digest(raw)!=source_sha: raise ValueError("reviewed source hash does not match")
    body=source_body(raw,declaration)
    result=render(c,body,owner); h=digest(result)
    dest=base/"adapted"/h/(ident+".lean")
    save_exact(dest,result)
    # Store immutable source snapshot privately (never publish source or corpus automatically).
    save_exact(base/"adapted"/h/"source.txt",raw)
    receipt=stage(track,ident,base,dest,brief_sha)
    receipt.update({"source_sha256":source_sha,"source_declaration":declaration,"upstream_declaration":c["upstream_declaration"],"contract_sha256":digest((base/"contract.json").read_bytes()),"status":"adapted exact-template candidate; NOT checked or accepted"})
    write_json(base/"adapted"/h/"adaptation.json",receipt)
    return receipt

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("track",choices=["collatz","hodge","catalogue"])
    p.add_argument("action",choices=["contract","adapt"]);p.add_argument("--problem")
    p.add_argument("--source",type=Path);p.add_argument("--declaration");p.add_argument("--brief-sha");p.add_argument("--source-sha")
    a=p.parse_args();ident=problem_id(a.problem or config(a.track)["problem_id"])
    base=TRACKS/a.track/"runtime"/ident
    with locked(base/"track.lock",blocking=False):
        if a.action=="contract":out=load_contract(base,ident)
        else:
            if not a.source or not a.brief_sha or not a.source_sha: raise ValueError("reviewed source and both hashes required")
            out=adapt(a.track,ident,base,a.source,a.brief_sha,a.source_sha,a.declaration)
    print(json.dumps(out,indent=2))
if __name__=="__main__":main()
