#!/usr/bin/env python3
"""Generate per-kernel axiom-audit files for the WST formal tree (T48.0).

For each kernel X.lean, writes Audit_X.lean = X.lean + one
`#print axioms <fully-qualified name>` line per theorem/lemma declared
in X.lean (namespace-aware). Compiling Audit_X.lean under the pinned
project and capturing stdout gives the axiom audit; the modular tree's
audit must diff 0 against the Rev 57 (blanket `import Mathlib`)
baseline audit, with sorryAx appearing nowhere.
"""
import re, sys, os

KERNELS = ["CollapseTowerKernel", "CompositionKernel", "GeneralCompositionKernel",
           "VirasoroBRSTKernel", "WireKernel", "WitnessCore", "ZeroTypeKernel"]

def audit_lines(path):
    src = open(path).read()
    ns_stack = []
    out = []
    for line in src.splitlines():
        m = re.match(r"\s*namespace\s+([\w.]+)", line)
        if m:
            ns_stack.append(m.group(1)); continue
        if re.match(r"\s*end\s*$", line) and ns_stack:
            ns_stack.pop(); continue
        m = re.match(r"\s*(?:theorem|lemma)\s+([\w'’.]+)", line)
        if m:
            name = m.group(1)
            out.append(".".join(ns_stack + [name]) if ns_stack else name)
    return out

def main(src_dir, out_dir):
    os.makedirs(out_dir, exist_ok=True)
    total = 0
    for k in KERNELS:
        p = os.path.join(src_dir, k + ".lean")
        names = audit_lines(p)
        total += len(names)
        with open(os.path.join(out_dir, f"Audit_{k}.lean"), "w") as f:
            f.write(open(p).read())
            if not open(p).read().endswith("\n"): f.write("\n")
            for n in names:
                f.write(f"#print axioms {n}\n")
        print(f"{k}: {len(names)} theorems")
    print(f"TOTAL_THEOREMS {total}")

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
