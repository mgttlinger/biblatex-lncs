#!/usr/bin/env bash
set -euo pipefail

# CTAN requires PDF documentation
latexmk -pdf -interaction=nonstopmode -halt-on-error biblatex-lncs-test.tex
latexmk -c biblatex-lncs-test.tex

ctanify --notds --pkgname biblatex-lncs LICENSE README.md lncs.bbx lncs.cbx lncs.dbx biblatex-lncs-test.bib biblatex-lncs-test.tex biblatex-lncs-test.pdf
