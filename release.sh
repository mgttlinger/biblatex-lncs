#!/usr/bin/env bash
set -euo pipefail

# keep macOS from adding ._* files to the archive
export COPYFILE_DISABLE=1

# CTAN requires PDF documentation
latexmk -pdf -interaction=nonstopmode -halt-on-error biblatex-lncs-test.tex
latexmk -c biblatex-lncs-test.tex

ctanify --notds --pkgname biblatex-lncs LICENSE README.md lncs.bbx lncs.cbx lncs.dbx biblatex-lncs-test.bib biblatex-lncs-test.tex biblatex-lncs-test.pdf
