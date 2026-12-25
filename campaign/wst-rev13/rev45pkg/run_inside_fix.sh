#!/bin/bash
cd /pkg/verification
pip install -q sympy==1.14.0 mpmath==1.3.0 numpy==2.3.5 > /pkg/pip_fix.log 2>&1
for f in verify_bundle_completeness.py verify_platt_leaf_scope.py verify_zero_consistency_labpage_rendering.py; do python3 "$f" > "$f.out" 2>&1; echo $? > "$f.exit"; done
echo INSIDE_FIX_DONE
