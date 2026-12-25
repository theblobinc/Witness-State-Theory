#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13/rev45pkg
export CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf
podman run --rm -v "$PWD:/pkg" docker.io/library/python:3.13-slim bash /pkg/run_inside_cont.sh > suites_cont.log 2>&1
echo CONT_DONE >> suites_cont.log
