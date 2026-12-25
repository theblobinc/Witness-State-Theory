#!/bin/bash
# WST Rev50 gate shard launcher — runs on the shard NODE host.
# Args: <pkgdir> <listfile> <workers> <nodename>
cd "$1" || exit 1
nohup podman run --rm -v "$PWD:/pkg" docker.io/library/python:3.13-slim@sha256:8d9d0b8bcf6506481eae4907c18f5e3e7902e629f5f6d684f9e7c32e85e3ddf0 bash /pkg/run_shard_inside.sh "$2" "$3" "$4" > shard_run.log 2>&1 &
echo LAUNCHED
