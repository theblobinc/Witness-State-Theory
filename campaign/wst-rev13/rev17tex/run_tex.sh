#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r17tex*.bin > tex17.tar.gz
echo SHA=$(sha256sum tex17.tar.gz | cut -c1-16)
rm -rf rev17tex && mkdir rev17tex && tar xzf tex17.tar.gz -C rev17tex
cd rev17tex
podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
