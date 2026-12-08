#!/usr/bin/env bash
# Run before quarto (pixi task `sync-cv`, a dependency of render/preview/publish):
# build the CV in the cv repo and stage its section
# files in _cv/ (gitignored; Quarto ignores _-prefixed dirs) and the PDF in
# files/. Pages include the staged files with {{< include _cv/... >}}.
#
# The cv repo is found via $CV_DIR, else ../cv, else ~/projects/cv.
set -euo pipefail

if [ -z "${CV_DIR:-}" ]; then
  for d in ../cv "$HOME/projects/cv"; do
    if [ -f "$d/pubs.md" ]; then CV_DIR=$d; break; fi
  done
fi
if [ -z "${CV_DIR:-}" ] || [ ! -f "$CV_DIR/pubs.md" ]; then
  echo "sync-cv: cv repo not found; set CV_DIR=/path/to/cv" >&2
  exit 1
fi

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

make -s -C "$CV_DIR" "${make_args[@]}" full.md pdf

# Copy only on change, so `quarto preview` doesn't loop on its own output.
sync() { cmp -s "$1" "$2" || cp "$1" "$2"; }
mkdir -p _cv files
for f in full.md pubs.md presentations.md grants.md teaching.md service.md appointments.md; do
  sync "$CV_DIR/$f" "_cv/$f"
done
sync "$CV_DIR/rey_cv.pdf" files/rey_cv.pdf
