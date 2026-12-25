#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r15tex*.bin > tex15.tar.gz
echo SHA=$(sha256sum tex15.tar.gz | cut -c1-16)
rm -rf rev15tex && mkdir rev15tex && tar xzf tex15.tar.gz -C rev15tex
cd rev15tex
podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
