#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13/rev29pkg
printf '[containers]\nkeyring=false\n' > ../containers-nokeyring.conf
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v "$PWD:/pkg" docker.io/library/python:3.13-slim bash -c 'cd /pkg/verification; for f in verify_two_loop_*.py verify_typeII_*.py verify_typed_wire_and_extensions.py verify_weyl_resonance.py verify_zero_type_extension.py verify_zero_types.py; do python3 "$f" > "$f.out" 2>&1; echo $? > "$f.exit"; done; echo MISSING_DONE' > suites_missing.log 2>&1
echo PODMAN_RC=$?
echo N=$(ls verification/*.py.exit | wc -l)
echo NONZERO=$(grep -L '^0$' verification/*.py.exit | wc -l)
