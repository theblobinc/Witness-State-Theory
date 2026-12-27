"""Run746 patch 2: gen22 backward-join guard (f must be materialised)."""
P = "/datastore2/xavi-wg/math/wst-prize-lab/par_stage/src/par_solvers.py"
src = open(P).read()
old = """        done = False
        for f, fc in list(depth_cost.items()):
            if done:
                break"""
new = """        done = False
        for f, fc in list(depth_cost.items()):
            if done:
                break
            if f not in node_of:
                continue  # run746: depth_cost holds unmaterialised values too"""
if old in src and "depth_cost holds unmaterialised" not in src:
    src = src.replace(old, new, 1)
    open(P, "w").write(src)
    print("join-guard applied")
else:
    print("join-guard skipped")
import hashlib
print(len(src), hashlib.sha256(src.encode()).hexdigest()[:16])
import py_compile; py_compile.compile(P, doraise=True); print("compile ok")
