#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r25tex*.bin > tex25.tar.gz
echo SHA=$(sha256sum tex25.tar.gz | cut -c1-16)
rm -rf rev25tex && mkdir rev25tex && tar xzf tex25.tar.gz -C rev25tex
cd rev25tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
