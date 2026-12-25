#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13/rev50pkg
printf '[containers]\nkeyring=false\n' > /datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v "$PWD:/pkg" docker.io/library/python:3.13-slim@sha256:8d9d0b8bcf6506481eae4907c18f5e3e7902e629f5f6d684f9e7c32e85e3ddf0 bash /pkg/run_remed_inside.sh > remed_run.log 2>&1
echo "PODMAN_RC=$?" >> remed_run.log
echo ALL_DONE >> remed_run.log
