# Build the AMS manuscript on Overleaf

**Status: author-approved five-page AMS PDF included and inspected.** The current [paper/REPORT.pdf](paper/REPORT.pdf) contains the manuscript revision that reduces the Dell example to one paragraph and clarifies the Mathlib status. The author reports generating this PDF on Overleaf; its metadata identifies pdfTeX, but no Overleaf compilation log is in this repository. The source uses the official `amsart` class and A4 format. No local compilation was performed in this review.

## Compile future revisions with pdfLaTeX

1. Upload [paper/REPORT.tex](paper/REPORT.tex) to an Overleaf project.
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

No manual page breaks, margin overrides, table scaling, or decorative layout are used. Tables are sized to the normal AMS text width. The included PDF has been inspected for pagination, line breaking, embedded fonts, and link targets; repeat these checks for any later build.

## Validation status

Inspection on 28 November 2026 covered all five rendered pages, extracted text, metadata, embedded fonts, and PDF link targets. The title, author, full affiliation, academic email, revised abstract, section sequence, both tables, Dell paragraph, Mathlib-status sentence, results, and bibliography agree with the current source at the content level. No unresolved citation marker, clipping, or missing page was observed. All listed fonts are embedded with Unicode mappings. The PDF has no embedded files or JavaScript.

Observed PDF metadata:

| Field | Value |
|---|---|
| Pages and size | 5 pages; A4, 595.276 × 841.89 points |
| File size | 283,799 bytes |
| Author | Zoltán Gábor Molnár |
| Creator | LaTeX with hyperref |
| Producer | pdfTeX-1.40.29 |
| Creation and modification dates | `D:20261128011814Z` (28 November 2026, 01:18:14 UTC) |

These are embedded metadata values, not independently authenticated Overleaf build records. The PDF text matches the revised source at the content level, including the removed Dell section and added certification sentence. No compilation log, embedded source, or source-to-PDF hash attestation is available in the repository; the author has approved this exact PDF for deposit.

The source remains self-contained apart from the standard TeX dependencies listed above. This review did not compile the source, install software, or run Lean or Comparator.

## Integrity and manual publication

The actual PDF and current source bytes are covered by [SHA256SUMS](SHA256SUMS). Both manifests use paths relative to the repository root; run from that root:

```sh
sha256sum --check SHA256SUMS
sha256sum --check evidence/SHA256SUMS
```

The evidence manifest covers every file in `evidence/` except itself. The root manifest covers every public file except itself, including the evidence manifest and the PDF. Published sanitized-log hashes remain distinct from private original-log hashes.

The revised PDF and current source are covered by the root manifest. Retain any subsequently supplied Overleaf compilation log privately after reviewing it for private paths. A draft Zenodo ZIP has been created and inspected; the final ZIP must be rebuilt from the reviewed GitHub commit after these corrections are committed and pushed. The PDF remains in this repository but will be uploaded separately, outside that ZIP. See [PUBLICATION_CHECKLIST.md](PUBLICATION_CHECKLIST.md) for the remaining manual steps. No release, DOI, or Zenodo upload has occurred.
