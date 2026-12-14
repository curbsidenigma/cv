.PHONY: all check clean watch watch-es

# One entry file per language edition; all share src/main.tex.
EDITIONS := cv.en.tex cv.es.tex

all:
	latexmk -xelatex $(EDITIONS)

check: all
	python3 scripts/check_pdf.py

watch:
	latexmk -xelatex -pvc cv.en.tex

watch-es:
	latexmk -xelatex -pvc cv.es.tex

clean:
	latexmk -C $(EDITIONS)
	rm -rf build
