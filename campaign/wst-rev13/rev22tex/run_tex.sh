#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r22tex*.bin > tex22.tar.gz
echo SHA=$(sha256sum tex22.tar.gz | cut -c1-16)
rm -rf rev22tex && mkdir rev22tex && tar xzf tex22.tar.gz -C rev22tex
cd rev22tex
podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
