#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r33tex*.bin > tex33.tar.gz
echo SHA=$(sha256sum tex33.tar.gz | cut -c1-16)
rm -rf rev33tex && mkdir rev33tex && tar xzf tex33.tar.gz -C rev33tex
cd rev33tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
