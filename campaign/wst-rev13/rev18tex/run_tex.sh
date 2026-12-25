#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r18tex*.bin > tex18.tar.gz
echo SHA=$(sha256sum tex18.tar.gz | cut -c1-16)
rm -rf rev18tex && mkdir rev18tex && tar xzf tex18.tar.gz -C rev18tex
cd rev18tex
podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
