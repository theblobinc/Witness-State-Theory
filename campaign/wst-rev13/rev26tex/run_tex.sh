#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r26tex*.bin > tex26.tar.gz
echo SHA=$(sha256sum tex26.tar.gz | cut -c1-16)
rm -rf rev26tex && mkdir rev26tex && tar xzf tex26.tar.gz -C rev26tex
cd rev26tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
