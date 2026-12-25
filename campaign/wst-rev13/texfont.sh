#!/bin/bash
timeout 300 podman run --rm docker.io/texlive/texlive:latest bash -lc 'kpsewhich texgyredejavu-math.otf; kpsewhich DejaVuSerif.ttf; ls $(kpsewhich -var-value=TEXMFDIST)/fonts/opentype/public/ 2>/dev/null | head -20; fc-list 2>/dev/null | grep -ci dejavu' 2>&1 | head -30
