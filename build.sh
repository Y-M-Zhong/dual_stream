#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEXBIN="${HOME}/.TinyTeX/bin/x86_64-linux"

if [[ ! -x "${TEXBIN}/pdflatex" ]]; then
  echo "TinyTeX not found at ${TEXBIN}" >&2
  exit 1
fi

export PATH="${TEXBIN}:${PATH}"

build_main() {
  cd "${ROOT}"
  pdflatex -interaction=nonstopmode main.tex
  bibtex main
  pdflatex -interaction=nonstopmode main.tex
  pdflatex -interaction=nonstopmode main.tex
}

build_appendix() {
  cd "${ROOT}"
  pdflatex -interaction=nonstopmode ma.tex
  pdflatex -interaction=nonstopmode ma.tex
}

case "${1:-all}" in
  main)
    build_main
    ;;
  ma|appendix)
    build_appendix
    ;;
  all)
    build_main
    build_appendix
    ;;
  *)
    echo "Usage: $0 [main|ma|appendix|all]" >&2
    exit 2
    ;;
esac
