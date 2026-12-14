# CV

[![Build CV](https://github.com/curbsidenigma/cv/actions/workflows/build.yml/badge.svg)](https://github.com/curbsidenigma/cv/actions/workflows/build.yml)
[![Live PDF](https://img.shields.io/badge/CV-live%20PDF-blue)](https://curbsidenigma.github.io/cv/cv.en.pdf)
[![PDF en español](https://img.shields.io/badge/CV-PDF%20en%20espa%C3%B1ol-blue)](https://curbsidenigma.github.io/cv/cv.es.pdf)
[![Made with LaTeX](https://img.shields.io/badge/Made%20with-LaTeX-008080?logo=latex&logoColor=white)](https://www.latex-project.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow)](LICENSE)

My curriculum vitae, written in LaTeX, in English and Spanish.

## Structure

```
cv.en.tex              # English edition entry point (sets the language)
cv.es.tex              # Spanish edition entry point
src/
  main.tex             # shared layout: preamble, personal data, macros, section order
  header.tex           # name, title, contact line
  en/                  # English text, one file per section (edit these)
    meta.tex           # language, headline, location, PDF keywords
    summary.tex
    experience.tex
    skills.tex
    publications.tex
    education.tex
  es/                  # Spanish text, same files as en/
scripts/check_pdf.py   # PDF quality checks shared by local builds and CI
build/                 # generated: PDFs and LaTeX by-products (git-ignored)
assets/fonts/          # bundled Nunito Sans weights and SIL OFL license
```

## Build

Requires a TeX distribution (TeX Live / MiKTeX) with `latexmk` and XeLaTeX.
Packages used: `fontspec`, `polyglossia`, `geometry`, `enumitem`, `titlesec`, `hyperref`, and
`xcolor`. Nunito Sans is loaded from `assets/fonts/`; no system font installation
or font download is needed to build the PDF.
PDF checks also require Python 3 and Poppler (`pdfinfo`, `pdftotext`).

On Debian/Ubuntu:

```bash
sudo apt-get update
sudo apt-get install make latexmk texlive-xetex texlive-latex-extra python3 poppler-utils
```

```bash
make            # build build/cv.en.pdf (English) and build/cv.es.pdf (Spanish)
make check      # build and validate both one-page PDFs
make watch      # rebuild the English edition on save
make watch-es   # rebuild the Spanish edition on save
make clean      # remove the build/ folder
```

Or directly: `latexmk -xelatex cv.en.tex` / `latexmk -xelatex cv.es.tex`.
To check a single edition: `python3 scripts/check_pdf.py cv.es`.

`make check` rejects, for each edition, extra pages, overfull boxes, missing glyphs, missing
sections, and author/title metadata that do not match the extracted text.
It checks the section headings listed per edition in `scripts/check_pdf.py`;
update that list when renaming or adding sections. Review the PDF visually as well:
these checks do not guarantee its appearance or compatibility with every ATS.

## Published PDF

On every push to `main`, CI builds and validates both PDFs, then deploys them to
GitHub Pages. These links serve the latest successfully deployed PDFs:

```
https://curbsidenigma.github.io/cv/cv.en.pdf   # English (the site root redirects here)
https://curbsidenigma.github.io/cv/cv.es.pdf   # Spanish
```

`cv.pdf` is also published as a copy of the English edition, so links shared
before the Spanish edition existed keep working.

Enable it once under **Settings → Pages → Build and deployment → Source:
GitHub Actions**. Pull requests still build the PDF (as a downloadable
workflow artifact) but do not deploy.

New runs cancel older runs for the same branch or pull request. The workflow
can also be started manually from the Actions tab; only `main` deploys.

Actions are pinned to commit SHAs and Dependabot proposes monthly updates.
The TeX Live image is pinned by digest in `.github/workflows/build.yml`.
To update it, inspect `docker buildx imagetools inspect
ghcr.io/xu-cheng/texlive-full:latest`, replace the digest, and review the PDF
artifact from a passing pull-request build before merging. Local TeX versions
may differ from CI, so byte-identical local and CI PDFs are not guaranteed.

## Editing

Personal details shared by both editions (name, email, links) live at the top
of `src/main.tex`. Language-specific details (headline, location, PDF keywords)
live in `src/<lang>/meta.tex`, and the text lives in `src/en/` and `src/es/`.

Keep the editions in sync: when you change one, make the same change in the
other and run `make check`, since Spanish runs longer and may need tighter
wording to stay on one page. To add a section, create the file in both `src/en/`
and `src/es/`, `\input` it from `src/main.tex`, and add its headings to
`scripts/check_pdf.py`.

## License

See [LICENSE](LICENSE) for the source. Bundled Nunito Sans fonts use the
[SIL Open Font License](assets/fonts/OFL.txt); see their
[provenance](assets/fonts/README.md).
