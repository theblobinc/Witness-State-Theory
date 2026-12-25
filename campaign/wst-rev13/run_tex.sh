#!/bin/bash
set -u
BASE=/datastore2/xavi-wg/math/wst-rev13
mkdir -p $BASE/tex_out
cd $BASE/pkg/typesetting
podman run --rm -v $BASE/pkg/typesetting:/work -v $BASE/tex_out:/out texlive/texlive:latest bash -c '
cd /work
total=0
for f in Witness_State_Theory_Chapter_*.tex; do
  b="${f%.tex}"
  xelatex -interaction=nonstopmode -halt-on-error "$f" > "/out/$b.pass1.log" 2>&1
  rc1=$?
  xelatex -interaction=nonstopmode -halt-on-error "$f" > "/out/$b.pass2.log" 2>&1
  rc2=$?
  pages=$(pdfinfo "$b.pdf" 2>/dev/null | awk "/^Pages:/ {print \$2}")
  echo "$b rc=$rc1/$rc2 pages=${pages:-?}"
  total=$((total + ${pages:-0}))
done
echo "TOTAL_PAGES=$total"
' 2>&1 | tail -14
