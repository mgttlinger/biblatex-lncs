# `splncs04.bst` and `biblatex-lncs` side by side

This directory contains entries for all entry types and fields of Springer's `splncs04.bst`
(`splncs04-comparison.bib`) and two documents that typeset them:

- `splncs04-comparison-bibtex.tex` typesets them with BibTeX and `splncs04.bst`.
- `splncs04-comparison-biblatex.tex` shows each entry as typeset by `splncs04.bst`, as typeset by this style,
  and as given in the database, so that differences can be spotted by eye.

Compile with `latexmk splncs04-comparison-bibtex splncs04-comparison-biblatex` (LuaLaTeX, BibTeX and biber, see `.latexmkrc`;
the repository's style files are used, not the installed ones).
The order matters: the second document reads the `.bbl` file of the first one.
The `Build` workflow builds both PDFs and uploads them as artifact `splncs04-comparison`.

## Intended differences

- The month is not printed: `(1981)` instead of `(Jul 1981)`.
- The word after a colon in a title is lowercased (`pipeline: composing`); BibTeX keeps its case.
- `Lecture Notes in Computer Science` is shortened to `LNCS`, and the publisher of LNCS, LNAI and LNBIP volumes is `Springer, Heidelberg`.
- An entry with `crossref` shows the data of its parent instead of a citation of it (`In: Nagel and Lehner [26]`).
- Initials of hyphenated given names keep the hyphen (`H.-C.` instead of `H.C.`).
- `eprint` is printed.
- A `type` given for a report is printed as is (`Research Report` instead of `Research report`).
- An entry with neither author, editor, organization nor `key` is sorted by its title; BibTeX warns and puts it first.
