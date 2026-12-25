#!/bin/bash
# WST Rev50 gate shard runner — runs INSIDE the pinned container on a shard node.
# Args: <listfile in /pkg> <workers> <nodename>
# Fixed pattern (external review §6): receipts go to a FRESH results directory,
# every suite runs in a fresh copy of the package tree, and the script's final
# exit status is nonzero if any suite in the shard failed.
cd /pkg/verification || exit 99
pip install -q sympy==1.14.0 mpmath==1.3.0 numpy==2.3.5 > /pkg/pip.log 2>&1
python3 -c "import sys, sympy, mpmath, numpy; print(sys.version.split()[0], sympy.__version__, mpmath.__version__, numpy.__version__)" > /pkg/ENV.txt
rm -rf /pkg/results && mkdir -p /pkg/results
export SHARD_NODE="$3"
run_one() {
  f="$1"
  d=$(mktemp -d)
  cp -r /pkg/verification "$d/verification"
  cp /pkg/Witness_State_Theory_Chapter_*.md /pkg/WST_Chapter_11_Verification_Appendix.md "$d/"
  cp -r /pkg/typesetting /pkg/formal /pkg/witness-lab-package "$d/" 2>/dev/null
  cp /pkg/frontmatter*.tex "$d/" 2>/dev/null
  cp -r /pkg/campaign "$d/" 2>/dev/null
  cp /pkg/Witness_State_Theory_Rev43_Manuscript.zip "$d/" 2>/dev/null
  cd "$d/verification" || exit 99
  python3 "$f" > "/pkg/results/$f.out" 2>&1
  echo $? > "/pkg/results/$f.exit"
  echo "$SHARD_NODE $(date -u +%FT%TZ)" > "/pkg/results/$f.node"
  cd /pkg/verification
  rm -rf "$d"
}
export -f run_one
xargs -P "$2" -I{} bash -c 'run_one "$@"' _ {} < "/pkg/$1"
fails=$(grep -L '^0$' /pkg/results/*.exit 2>/dev/null | wc -l)
total=$(ls /pkg/results/*.exit 2>/dev/null | wc -l)
echo "SHARD suites=$total failures=$fails" > /pkg/results/SHARD_DONE.txt
date -u +%FT%TZ >> /pkg/results/SHARD_DONE.txt
echo SHARD_DONE
[ "$fails" -eq 0 ]
