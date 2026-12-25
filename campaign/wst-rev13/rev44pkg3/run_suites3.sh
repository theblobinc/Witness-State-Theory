#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13/rev44pkg3
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v "$PWD:/pkg" docker.io/library/python:3.13-slim bash /pkg/run_inside3.sh > suites_run3.log 2>&1
echo "PODMAN_RC=$?"
