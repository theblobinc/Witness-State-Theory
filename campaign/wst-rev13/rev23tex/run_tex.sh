#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r23tex*.bin > tex23.tar.gz
echo SHA=$(sha256sum tex23.tar.gz | cut -c1-16)
rm -rf rev23tex && mkdir rev23tex && tar xzf tex23.tar.gz -C rev23tex
cd rev23tex
podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
