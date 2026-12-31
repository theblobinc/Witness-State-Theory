#!/bin/sh
# Entrypoint for the prooffinder engine container (and its container2wasm image).
#   pf-entry selfcheck   -> verify_install.py + headline summary JSON (default)
#   pf-entry <cmd...>    -> run that command instead (e.g. a worker.py query)
set -e
if [ "$1" = "selfcheck" ]; then
  cd /opt/prooffinder
  python3 verify_install.py
  python3 headline.py
  exit 0
fi
exec "$@"
