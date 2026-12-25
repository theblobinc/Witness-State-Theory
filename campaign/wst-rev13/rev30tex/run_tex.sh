#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r30tex*.bin > tex30.tar.gz
echo SHA=$(sha256sum tex30.tar.gz | cut -c1-16)
rm -rf rev30tex && mkdir rev30tex && tar xzf tex30.tar.gz -C rev30tex
cd rev30tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
