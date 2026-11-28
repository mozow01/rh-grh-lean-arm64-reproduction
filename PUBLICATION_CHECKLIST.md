# Final publication checklist

**Status: published on [Zenodo](https://zenodo.org/records/24615971) on 28 November 2026, DOI [10.5281/zenodo.24615971](https://doi.org/10.5281/zenodo.24615971).** The author-approved five-page AMS PDF and reproducibility ZIP are deposited; the existing GitHub repository and remote are retained.

## Completed publication preparation

- [x] Record Zoltán Gábor Molnár as the author in the manuscript, CITATION.cff, and Zenodo metadata, with the supplied full departmental affiliation. The intended public academic contact is molnar.zoltan.gabor@ttk.bme.hu. The published Zenodo record lists ORCID 0000-0001-7870-0179.
- [x] Prepare a self-contained `amsart` manuscript for Overleaf pdfLaTeX with MSC 2020 and keywords.
- [x] Inspect the revised five-page `paper/REPORT.pdf`, its metadata, text, fonts, links, and rendered pages against the current source; record author-supplied Overleaf provenance in BUILD.md.
- [x] Confirm that this exact PDF is the author-approved export for deposit; retain the compilation log privately if available.
- [x] Retain the existing checkout and remote; preserve the former root GPLv3 text as LICENSE-GPL-3.0 and retain all upstream notices. Earlier valid GPL grants remain effective.
- [x] Approve the mathematical scope, recovered-evidence attribution, and AI disclosure.
- [x] Apply the approved CC BY 4.0 manuscript/documentation and Apache-2.0 two-script licensing; document generated records, upstream rights, and the retained GPLv3 Dell demonstration in LICENSE-NOTES.md.
- [x] Audit all public file types, PDF text/metadata/links, and the three reachable Git commits for privacy; no additional redaction required. See evidence/SANITIZATION.md.
- [x] Review the final repository corrections and the rebuilt deposit archive before publication.
- [x] Validate CITATION.cff and relative links; update and verify both checksum manifests, including the PDF. Preserve the scientific text, PDF bytes, and experimental logs.
- [x] Build the public ZIP from the reviewed, pushed Git commit; generate its archive-specific SHA-256 manifest and verify the final package. The published record does not specify a version value.

## Reconciled evidence

- [x] Original Spark log hashes agree with the inspected copies and the reported Dell-copy hashes.
- [x] Preserved Spark working-copy revisions and Comparator-configuration equality recorded as post-execution observations.
- [x] Current Spark software identification and Lean executable hash recorded with temporal qualification.
- [x] CPUs 0–7, memory/swap ceilings, timeouts, nice priority, and recovered build flags incorporated.
- [x] Dell cache-log provenance identified; separate CACHE EXIT CODE: 0 excerpt kept distinct from the log.
- [x] Packaged Dell source reproduces the preserved-source checksum.
- [x] All seven checker acceptances and both successful run intervals traced to the logs.
- [x] Original documents, original logs, and the previous public release preserved.
- [x] No Lean, Lake build, Comparator, or reproduction script rerun.

Historical peak memory, individual checker timings, and a complete historical executable manifest remain unavailable. They are documented limits; no new hardware benchmark is required.

## Manual deposit

The [published Zenodo record](https://zenodo.org/records/24615971) contains `RH_GRH_Verification_Note.pdf` and `RH_GRH_Reproducibility_v1.0.0.zip`, with publication date 28 November 2026 and DOI `10.5281/zenodo.24615971`. The PDF remains in GitHub but is omitted from the ZIP. The archive includes public manuscript sources, evidence, reproducibility files, metadata, licenses, and Dell demonstration, with an archive-specific root `SHA256SUMS`; the GitHub manifest still includes `paper/REPORT.pdf`. [LICENSE-NOTES.md](LICENSE-NOTES.md) describes the mixed-license scope. The archive represents the earlier reviewed Git commit and does not contain this later DOI metadata update. Keep GitHub–Zenodo automatic archiving disabled.

See [OPEN_QUESTIONS.md](OPEN_QUESTIONS.md) for scientific qualifications and [paper/BUILD.md](paper/BUILD.md) for rendering status.
