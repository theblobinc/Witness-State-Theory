#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13/rev24pkg
XDG_RUNTIME_DIR=/datastore2/xavi-wg/math/wst-rev13/xdg24 CONTAINERS_CONF=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v "$PWD:/pkg" docker.io/library/python:3.13-slim bash /pkg/run_inside.sh > suites_run.log 2>&1
echo "PODMAN_RC=$?"
