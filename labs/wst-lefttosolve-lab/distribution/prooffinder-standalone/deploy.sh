#!/bin/sh
# Deploy the standalone prooffinder bundle onto a bare Linux VM
# (the planned host is a fresh KubeVirt VM on the WST cluster
# intranet, 10.77.0.x; the same script serves any Linux host).
#
#   ./deploy.sh [install-dir]        default /opt/prooffinder-standalone
#
# The script copies the bundle, verifies the runtime prerequisites,
# runs the install self-check in the installed location, and leaves
# the worker entry point ready for an orchestrator to call. It
# installs nothing system-wide and starts no service: the worker is
# a command-line program an orchestrator invokes (see
# ORCHESTRATOR.md).
set -eu

SRC=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
DEST=${1:-/opt/prooffinder-standalone}

echo "== prooffinder standalone deploy"
echo "   source: $SRC"
echo "   dest:   $DEST"

if ! command -v python3 >/dev/null 2>&1; then
    echo "ERROR: python3 not found on PATH; the standalone engine needs Python 3." >&2
    exit 1
fi
python3 -c 'import sys; assert sys.version_info >= (3, 8), sys.version' \
    || { echo "ERROR: Python 3.8 or newer is required." >&2; exit 1; }
echo "   python3: $(python3 --version 2>&1)"

if command -v node >/dev/null 2>&1; then
    echo "   node:    $(node --version) (WASM runner available)"
else
    echo "   node:    not found (only needed for the WASM runner in wasm/)"
fi

mkdir -p "$DEST"
cp -r "$SRC"/. "$DEST"/
echo "   bundle copied."

echo "== running install self-check in $DEST"
(cd "$DEST" && python3 verify_install.py)

cat <<EOF

== deploy complete
Worker entry point:
    python3 $DEST/worker.py --job job.json --out result.json
Engine run:
    python3 $DEST/run_prooffinder.py --out-dir $DEST/out
WASM core (if Node.js is present and the module is built):
    node $DEST/wasm/runner.mjs payload.json
The contracts are in $DEST/ORCHESTRATOR.md. The worker opens no
listening service; an orchestrator on the intranet drives it by
invoking the commands above.
EOF
