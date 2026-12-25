#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r35tex*.bin > tex35.tar.gz
echo SHA=$(sha256sum tex35.tar.gz | cut -c1-16)
rm -rf rev35tex && mkdir rev35tex && tar xzf tex35.tar.gz -C rev35tex
cd rev35tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
