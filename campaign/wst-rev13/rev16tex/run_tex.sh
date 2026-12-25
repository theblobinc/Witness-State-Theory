#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r16tex*.bin > tex16.tar.gz
echo SHA=$(sha256sum tex16.tar.gz | cut -c1-16)
rm -rf rev16tex && mkdir rev16tex && tar xzf tex16.tar.gz -C rev16tex
cd rev16tex
podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
