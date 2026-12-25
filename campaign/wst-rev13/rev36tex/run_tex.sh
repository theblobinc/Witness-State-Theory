#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r36tex*.bin > tex36.tar.gz
echo SHA=$(sha256sum tex36.tar.gz | cut -c1-16)
rm -rf rev36tex && mkdir rev36tex && tar xzf tex36.tar.gz -C rev36tex
cd rev36tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
