#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r39tex*.bin > tex39.tar.gz
echo SHA=$(sha256sum tex39.tar.gz | cut -c1-16)
rm -rf rev39tex && mkdir rev39tex && tar xzf tex39.tar.gz -C rev39tex
cd rev39tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
