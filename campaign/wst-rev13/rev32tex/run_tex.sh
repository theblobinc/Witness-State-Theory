#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r32tex*.bin > tex32.tar.gz
echo SHA=$(sha256sum tex32.tar.gz | cut -c1-16)
rm -rf rev32tex && mkdir rev32tex && tar xzf tex32.tar.gz -C rev32tex
cd rev32tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
