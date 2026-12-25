#!/bin/bash
cd /pkg/verification
pip install -q sympy==1.14.0 mpmath==1.3.0 numpy==2.3.5 > /pkg/pip_remed.log 2>&1
python3 -c "import sys, sympy, mpmath, numpy; print(sys.version.split()[0], sympy.__version__, mpmath.__version__, numpy.__version__)" > /pkg/ENV_REMED.txt
while read -r n; do f="verify_$n.py"; python3 "$f" > "$f.out" 2>&1; echo $? > "$f.exit"; done < /pkg/remed77.txt
echo INSIDE_DONE
