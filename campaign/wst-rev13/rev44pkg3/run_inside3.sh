#!/bin/bash
cd /pkg/verification
pip install -q sympy==1.14.0 mpmath==1.3.0 numpy==2.3.5 > /pkg/pip.log 2>&1
python3 -c "import sys, sympy, mpmath, numpy; print(sys.version.split()[0], sympy.__version__, mpmath.__version__, numpy.__version__)" > /pkg/ENV.txt
for f in verify_bundle_completeness.py verify_operational_register.py verify_zero_consistency_labpage_rendering.py; do python3 "$f" > "$f.out" 2>&1; echo $? > "$f.exit"; done
echo INSIDE3_DONE
