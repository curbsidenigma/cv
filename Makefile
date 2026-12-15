.PHONY: all check clean watch watch-es

# One entry file per language edition; all share src/main.tex.
EDITIONS := cv.en.tex cv.es.tex
# Copies named for sharing (e.g. as an email attachment). No accents, for
# ATS and mail clients; keep in step with the download names that
# curbsidenigma.com sets in curbsidenigma-portfolio's staticwebapp.config.json.
SHARE_NAME := Gerardo-Dominguez-Ramirez-CV

all:
	latexmk -xelatex $(EDITIONS)
	cp build/cv.en.pdf build/$(SHARE_NAME)-EN.pdf
	cp build/cv.es.pdf build/$(SHARE_NAME)-ES.pdf

check: all
	python3 scripts/check_pdf.py

watch:
	latexmk -xelatex -pvc cv.en.tex

watch-es:
	latexmk -xelatex -pvc cv.es.tex

clean:
	latexmk -C $(EDITIONS)
	rm -rf build
