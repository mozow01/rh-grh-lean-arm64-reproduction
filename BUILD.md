# Build the AMS manuscript on Overleaf

**Status: awaiting the final Overleaf-generated AMS PDF.** The manuscript source uses the official `amsart` class. It has not been compiled locally, and no final `paper/REPORT.pdf` is included. The previous LibreOffice-rendered PDF is preserved privately and is not the final AMS PDF. The final page count is not yet known.

## Compile with pdfLaTeX

1. Upload `REPORT.tex` from the separately supplied Overleaf ZIP to a new Overleaf project. Alternatively, upload [paper/REPORT.tex](paper/REPORT.tex) on its own.
2. Set the main document to `REPORT.tex` and select **pdfLaTeX**. Use a current Overleaf TeX Live version.
3. Recompile. Overleaf normally performs the additional passes needed for citations; recompile again if references are still unresolved.
4. Review the compilation log for errors, undefined citations or references, missing fonts or characters, and overfull boxes. Inspect every PDF page, both tables, the bibliography, and clickable links.
5. Confirm that the displayed and extracted author name is **Zoltán Gábor Molnár**, that the contact is **molnar.zoltan.gabor@ttk.bme.hu**, and that the full institutional address ends **Budapest, Hungary**. Standard `amsart` places the institutional address and email at the end of the article.
6. Download the resulting PDF and compilation log and return them for validation and inclusion. If the source was edited on Overleaf, return that source too so the Markdown and LaTeX can remain consistent.

Only the manuscript source is needed. The bibliography is self-contained; there are no external `.bib` files, figures, custom classes, shell-escape commands, or Lean dependencies. Do not run the experiment scripts to build the manuscript.

## Source and standard dependencies

The source uses `\documentclass[11pt,a4paper]{amsart}` with standard AMS title, author, address, email, abstract, section, subject-classification, and keyword commands. The supplied MSC 2020 entries are Primary **68V20** and Secondary **68V15**, checked against the [official AMS classification](https://mathscinet.ams.org/mathscinet/msc/msc2020.html?s=68V20).

The standard TeX dependencies are `amsart.cls`, fontenc, inputenc, Latin Modern fonts (lmodern), microtype, booktabs, tabularx, array, xurl, listings, hyperref, and `glyphtounicode.tex`. These are standard TeX Live components. UTF-8 input, T1 font encoding, and ToUnicode mappings support extraction of the Hungarian author name. No local TeX distribution was installed.

The source uses standard AMS numerical citations and a `thebibliography` environment, following Section 7 of the [AMS Author Handbook](https://ctan.math.washington.edu/tex-archive/info/amscls-doc/Author_Handbook_Journals.pdf). Original source URLs and exact revisions are retained. The supplied descriptive title for the untitled announcement in reference [1] is enclosed in square brackets.

No manual page breaks, margin overrides, table scaling, or decorative layout are used. Tables are sized to the normal AMS text width. Final pagination, line breaking, font embedding, and link behavior require the actual Overleaf build.

## Validation status

Source-level checks cover the author metadata, required AMS commands, balanced LaTeX structure, citation keys, both table contents, mathematical observations, original source links, relative documentation links, public-file privacy, and CFF schema validity. These checks do not establish successful LaTeX compilation. PDF metadata, extracted text, fonts, page count, and visual layout remain unverified until the final PDF is returned.

Local inspection found no `pdflatex`, `lualatex`, `xelatex`, `tectonic`, or `kpsewhich` executable. Per the author's instruction, the chosen compilation route is Overleaf; no installation or local substitute is attempted.

## Incorporate the returned PDF

After verifying that the PDF corresponds to the reviewed source, place it at `paper/REPORT.pdf`. Retain the compilation log privately after checking that it contains no public-path leaks. Record the final page count and PDF provenance in this file, update [FILE_INVENTORY.md](FILE_INVENTORY.md), [README.md](README.md), and [PUBLICATION_CHECKLIST.md](PUBLICATION_CHECKLIST.md), then regenerate the root and evidence checksum manifests and release ZIP.

The file hash for the current `paper/REPORT.tex` is recorded in [SHA256SUMS](SHA256SUMS). If the source changes, compile and validate the matching PDF before updating the release. The PDF, author review, and license-scope decisions remain outstanding before publication.
