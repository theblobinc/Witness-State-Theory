#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13/rev47pkg
printf '[containers]\nkeyring=false\n' > /datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v "$PWD:/pkg" docker.io/library/python:3.13-slim bash /pkg/run_inside.sh > suites_run.log 2>&1
echo "PODMAN_RC=$?" >> suites_run.log
echo ALL_DONE >> suites_run.log
