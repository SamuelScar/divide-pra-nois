#!/usr/bin/env bash
set -euo pipefail

raiz="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

for comando in latexmk pdflatex biber; do
    if ! command -v "$comando" > /dev/null 2>&1; then
        echo "Dependência necessária não encontrada: $comando" >&2
        exit 1
    fi
done

temporarios="$(mktemp -d)"
trap 'rm -rf -- "$temporarios"' EXIT

cd "$raiz/docs"
latexmk -pdf -interaction=nonstopmode -halt-on-error \
    -outdir="$temporarios" -jobname=divide-pra-nois main.tex

cp -- "$temporarios/divide-pra-nois.pdf" divide-pra-nois.pdf
echo "PDF gerado: $raiz/docs/divide-pra-nois.pdf"
