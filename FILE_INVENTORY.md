# Public file inventory

Verified against the filesystem on 28 November 2026. Every path below is relative to the public package root, **rh-grh-lean-arm64-reproduction/**. All listed files exist.

| Repository-relative path | Role |
|---|---|
| [BUILD.md](BUILD.md) | Overleaf pdfLaTeX build and final-PDF validation instructions |
| [CITATION.cff](CITATION.cff) | Citation metadata for Zoltán Gábor Molnár with full BME affiliation |
| [FILE_INVENTORY.md](FILE_INVENTORY.md) | This verified file inventory |
| [LICENSE](LICENSE) | Existing repository GPLv3 license text, preserved unchanged; scope confirmation pending |
| [LICENSE-NOTES.md](LICENSE-NOTES.md) | License decisions and retained third-party attribution |
| [OPEN_QUESTIONS.md](OPEN_QUESTIONS.md) | Remaining scientific qualifications and author decisions |
| [PUBLICATION_CHECKLIST.md](PUBLICATION_CHECKLIST.md) | Manual publication checklist |
| [README.md](README.md) | Package overview and navigation |
| [SHA256SUMS](SHA256SUMS) | Checksums of all public files except this manifest itself |
| [ZENODO_METADATA.md](ZENODO_METADATA.md) | Zenodo metadata template |
| [dell-experiment/README.md](dell-experiment/README.md) | Dell evidence provenance and reuse scope |
| [dell-experiment/RH_Dell_Demo.lean](dell-experiment/RH_Dell_Demo.lean) | Preserved-source transcription matching the reported checksum |
| [dell-experiment/result.json](dell-experiment/result.json) | Structured timing, exit status, and evidence attribution |
| [dell-experiment/theorem-output.txt](dell-experiment/theorem-output.txt) | Supplied theorem-query output |
| [evidence/EVIDENCE.md](evidence/EVIDENCE.md) | Evidence appendix, exact line references, and quantitative observations |
| [evidence/RECOVERED_EVIDENCE.md](evidence/RECOVERED_EVIDENCE.md) | Recovered terminal evidence and post-experiment observations |
| [evidence/SANITIZATION.md](evidence/SANITIZATION.md) | Public log redaction policy |
| [evidence/SHA256SUMS](evidence/SHA256SUMS) | Checksums of the public evidence files |
| [evidence/cache-download.log](evidence/cache-download.log) | Unchanged Dell cache log; final status recorded separately |
| [evidence/comparator-retry.log](evidence/comparator-retry.log) | Sanitized complete successful Comparator log |
| [evidence/rh-build.log](evidence/rh-build.log) | Sanitized complete successful source-build log |
| [paper/BUILD.md](paper/BUILD.md) | Pointer to Overleaf build instructions and pending-PDF status |
| [paper/REPORT.md](paper/REPORT.md) | Revised mathematical verification note |
| [paper/REPORT.tex](paper/REPORT.tex) | Self-contained official amsart source for Overleaf pdfLaTeX |
| [reproducibility/REPRODUCIBILITY.md](reproducibility/REPRODUCIBILITY.md) | Reproducibility appendix and read-only quantitative extraction |
| [reproducibility/RESOURCE_CONTROLS.md](reproducibility/RESOURCE_CONTROLS.md) | Recovered limits and portable execution controls |
| [reproducibility/comparator.json](reproducibility/comparator.json) | Pinned, unmodified Comparator configuration |
| [reproducibility/dependency-pins.json](reproducibility/dependency-pins.json) | Exact source and dependency revisions |
| [reproducibility/scripts/reproduce-arm64.sh](reproducibility/scripts/reproduce-arm64.sh) | Reconstructed ARM64 procedure; not run in this review |
| [reproducibility/scripts/reproduce-dell.sh](reproducibility/scripts/reproduce-dell.sh) | Reconstructed cached-reuse procedure; not run in this review |
| [reproducibility/third-party/Apache-2.0.txt](reproducibility/third-party/Apache-2.0.txt) | Retained upstream license |
| [reproducibility/third-party/GRH-NOTICE.txt](reproducibility/third-party/GRH-NOTICE.txt) | Retained upstream attribution notice |

## Final PDF pending

The self-contained `paper/REPORT.tex` uses the official AMS `amsart` class. The author will compile it on Overleaf. `paper/REPORT.pdf` is intentionally absent until the returned PDF has been validated; the previous Writer PDF is preserved privately.

## Private originals

The original rh-build.log, comparator-retry.log, and cache-download.log were accessible in the separate private evidence archive. Their absolute locations are retained only in the private audit record; they are not files in this public repository. The two main public logs above are sanitized copies with separate hashes. The cache log required no redaction. No private logs were copied into the package during this editorial revision. Previous manuscript and package versions are preserved privately.
