#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r21tex*.bin > tex21.tar.gz
echo SHA=$(sha256sum tex21.tar.gz | cut -c1-16)
rm -rf rev21tex && mkdir rev21tex && tar xzf tex21.tar.gz -C rev21tex
cd rev21tex
podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
