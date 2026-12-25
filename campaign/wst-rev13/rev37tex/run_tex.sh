#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r37tex*.bin > tex37.tar.gz
echo SHA=$(sha256sum tex37.tar.gz | cut -c1-16)
rm -rf rev37tex && mkdir rev37tex && tar xzf tex37.tar.gz -C rev37tex
cd rev37tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
