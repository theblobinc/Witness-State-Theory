#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r19tex*.bin > tex19.tar.gz
echo SHA=$(sha256sum tex19.tar.gz | cut -c1-16)
rm -rf rev19tex && mkdir rev19tex && tar xzf tex19.tar.gz -C rev19tex
cd rev19tex
podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
