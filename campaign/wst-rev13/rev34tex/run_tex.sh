#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r34tex*.bin > tex34.tar.gz
echo SHA=$(sha256sum tex34.tar.gz | cut -c1-16)
rm -rf rev34tex && mkdir rev34tex && tar xzf tex34.tar.gz -C rev34tex
cd rev34tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
