#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13 || exit 9
cat r14b*.bin > slim14b.tar.gz
SHA=$(sha256sum slim14b.tar.gz | cut -d' ' -f1)
rm -rf rev14tex; mkdir rev14tex; tar xzf slim14b.tar.gz -C rev14tex || exit 8
timeout 900 podman run --rm -v $PWD/rev14tex/typesetting:/work:Z docker.io/texlive/texlive:latest bash -lc 'cd /work; for ch in 8 11; do xelatex -interaction=nonstopmode Witness_State_Theory_Chapter_${ch}.tex >/dev/null 2>&1; xelatex -interaction=nonstopmode Witness_State_Theory_Chapter_${ch}.tex > xelatex_${ch}.log 2>&1; echo CH${ch}_RC=$?; grep "Output written" xelatex_${ch}.log; done' > texbuild_out.txt 2>&1
echo SHA=$SHA
cat texbuild_out.txt
