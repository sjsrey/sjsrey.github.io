# Build the CV PDF from the section files. The website pages include the
# section files directly; scripts/build-cv.sh runs this Makefile and copies
# rey_cv.pdf to files/ before Quarto renders.
#
#   make          build rey_cv.pdf (same as `make pdf`)
#   make full.md  just the concatenated Markdown
#   make doc      Word version
#   make clean    remove generated files
#
# PANDOC, PDFLATEX and LATEXFLAGS can be overridden, e.g.
#   make PANDOC="quarto pandoc" PDFLATEX=tectonic LATEXFLAGS=

PANDOC   ?= pandoc
PDFLATEX ?= pdflatex
LATEXFLAGS ?= -interaction=nonstopmode -halt-on-error

SECTIONS = appointments.md pubs.md presentations.md grants.md teaching.md service.md

.PHONY: all pdf doc clean
.DELETE_ON_ERROR:

all: pdf
pdf: rey_cv.pdf
doc: rey_cv.docx

full.md: $(SECTIONS)
	cat $(SECTIONS) > $@

rey_cv.tex: full.md newhead.tex newfooter.tex
	$(PANDOC) -V colorlinks=true -V linkcolor=blue -N full.md -t latex -o body.tex
	sed -e 's/section{/section*{/' -e 's/\\textasciitilde{}/\\~/g' body.tex > body2.tex
	cat newhead.tex body2.tex newfooter.tex > $@
	rm -f body.tex body2.tex

rey_cv.pdf: rey_cv.tex
	$(PDFLATEX) $(LATEXFLAGS) rey_cv.tex > /dev/null \
		|| (tail -40 rey_cv.log; exit 1)
	rm -f rey_cv.log rey_cv.aux rey_cv.out

rey_cv.docx: full.md
	$(PANDOC) full.md -o $@

clean:
	rm -f full.md rey_cv.tex rey_cv.pdf rey_cv.docx rey_cv.log rey_cv.aux rey_cv.out \
		rey_cv.fls rey_cv.fdb_latexmk body.tex body2.tex
