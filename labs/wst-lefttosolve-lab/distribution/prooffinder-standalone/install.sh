#!/bin/sh
# Install the standalone prooffinder bundle on your own machine: copy it to
# a target directory, check the runtimes, and run the install self-check.
#
#   ./install.sh [target-dir]     (default: /opt/prooffinder-standalone)
#
# Requirements: python3 (3.8+) for the engine and the self-check; node
# (any recent version) only for the WASM runner under wasm/.
set -e
SRC=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
DEST=${1:-/opt/prooffinder-standalone}

echo "installing prooffinder standalone bundle"
echo "  from: $SRC"
echo "  to:   $DEST"

command -v python3 >/dev/null 2>&1 || { echo "ERROR: python3 not found on PATH" >&2; exit 1; }
python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 8) else 1)' \
  || { echo "ERROR: python3 >= 3.8 required" >&2; exit 1; }
echo "  python3: $(python3 --version 2>&1)"
if command -v node >/dev/null 2>&1; then
  echo "  node:    $(node --version) (WASM runner available)"
else
  echo "  node:    not found (only needed for the WASM runner)"
fi

mkdir -p "$DEST"
cp -R "$SRC/prooffinder" "$SRC/reduction_graph" "$SRC/data" "$SRC/wasm" "$DEST/"
cp "$SRC/run_prooffinder.py" "$SRC/verify_install.py" "$SRC/worker.py" \
   "$SRC/README.md" "$SRC/ORCHESTRATOR.md" "$SRC/LICENSE" "$DEST/"
[ -f "$SRC/PACKAGING-MANIFEST.json" ] && cp "$SRC/PACKAGING-MANIFEST.json" "$DEST/" || true

echo "running install self-check in $DEST ..."
cd "$DEST" && python3 verify_install.py
echo "install complete. Worker entry point: python3 $DEST/worker.py --job job.json --out result.json"
