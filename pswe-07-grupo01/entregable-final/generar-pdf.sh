#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

pandoc Entregable_Final_Mattermost.md \
    --from=gfm \
    --lua-filter=pdf-layout.lua \
    --pdf-engine=xelatex \
    -V geometry:margin=2cm \
    -V papersize:a4 \
    -V fontsize=10pt \
    -V lang=es \
    -V colorlinks=true \
    -V urlcolor='blue!60!black' \
    -V linkcolor='blue!60!black' \
    -V mainfont='Latin Modern Roman' \
    -V monofont='Latin Modern Mono' \
    -o Entregable_Final_Mattermost.pdf
