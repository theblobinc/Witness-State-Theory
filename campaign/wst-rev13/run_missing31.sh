#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13/rev31pkg
printf '[containers]\nkeyring=false\n' > ../containers-nokeyring.conf
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v "$PWD:/pkg" docker.io/library/python:3.13-slim bash -c 'cd /pkg/verification; for f in verify_*.py; do if [ ! -f "$f.exit" ]; then python3 "$f" > "$f.out" 2>&1; echo $? > "$f.exit"; fi; done; echo MISSING_DONE' > suites_missing31.log 2>&1
echo PODMAN_RC=$?
echo N=$(ls verification/*.py.exit | wc -l)
echo NONZERO=$(grep -L '^0$' verification/*.py.exit | wc -l)
