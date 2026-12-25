#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13/rev45pkg
podman run --rm -v "$PWD:/pkg" docker.io/library/python:3.13-slim bash /pkg/run_inside_fix2.sh > fix2_run.log 2>&1
echo PODMAN_RC=$?
