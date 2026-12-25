#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r31tex*.bin > tex31.tar.gz
echo SHA=$(sha256sum tex31.tar.gz | cut -c1-16)
rm -rf rev31tex && mkdir rev31tex && tar xzf tex31.tar.gz -C rev31tex
cd rev31tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
