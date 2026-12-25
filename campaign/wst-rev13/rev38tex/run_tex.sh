#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r38tex*.bin > tex38.tar.gz
echo SHA=$(sha256sum tex38.tar.gz | cut -c1-16)
rm -rf rev38tex && mkdir rev38tex && tar xzf tex38.tar.gz -C rev38tex
cd rev38tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
