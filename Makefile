# Makefile for ICPC Team Reference Document (MinimumSpankingTree | MITAOE)
MAIN = main

.PHONY: all tectonic xelatex pdflatex clean

all: tectonic

tectonic:
	tectonic $(MAIN).tex

xelatex:
	xelatex -interaction=nonstopmode $(MAIN).tex
	xelatex -interaction=nonstopmode $(MAIN).tex

pdflatex:
	pdflatex -interaction=nonstopmode $(MAIN).tex
	pdflatex -interaction=nonstopmode $(MAIN).tex

clean:
	rm -f *.aux *.log *.out *.toc *.fls *.fdb_latexmk *.synctex.gz
