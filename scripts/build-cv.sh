#!/usr/bin/env bash
# Run before quarto (pixi task `build-cv`, a dependency of render/preview/
# publish): build the CV from the section files in _cv/ (full.md for the CV
# page and home page, rey_cv.pdf) and copy the PDF to files/.
set -euo pipefail
cd "$(dirname "$0")/.."

# Prefer a system pandoc/pdflatex; fall back to Quarto's pandoc and tectonic.
PANDOC=${PANDOC:-$(command -v pandoc || echo "quarto pandoc")}
if [ -z "${PDFLATEX:-}" ]; then
  if command -v pdflatex >/dev/null; then
    PDFLATEX=pdflatex
  else
    PDFLATEX=tectonic LATEXFLAGS=
  fi
fi
make_args=(PANDOC="$PANDOC" PDFLATEX="$PDFLATEX")
[ -n "${LATEXFLAGS+x}" ] && make_args+=(LATEXFLAGS="$LATEXFLAGS")

make -s -C _cv "${make_args[@]}" full.md pdf

# Copy only on change, so `quarto preview` doesn't loop on its own output.
cmp -s _cv/rey_cv.pdf files/rey_cv.pdf || cp _cv/rey_cv.pdf files/rey_cv.pdf
