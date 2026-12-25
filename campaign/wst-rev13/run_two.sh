#!/bin/bash
set -u
BASE=/datastore2/xavi-wg/math/wst-rev13
mkdir -p $BASE/suites_out2
podman run --rm -v $BASE/pkg:/pkg:ro -v $BASE/suites_out2:/out python:3.13 bash -c '
pip install -q sympy==1.14.0 mpmath==1.3.0 numpy 2>/dev/null
python3 -c "import numpy; print(\"numpy\", numpy.__version__)"
cp -r /pkg/verification /tmp/v && cd /tmp/v
for f in verify_capstone.py verify_composed_witness.py; do
  python3 "$f" > "/out/$f.log" 2>&1
  echo "$f rc=$?"
done
' 2>&1 | tail -5
