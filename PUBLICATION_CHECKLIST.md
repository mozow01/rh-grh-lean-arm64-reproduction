# Final publication checklist

**Status: revised five-page AMS PDF included and inspected; final author review remains.** The existing GitHub repository and remote are retained. No push, release, DOI reservation, or Zenodo upload has been performed.

## Required before publication

- [x] Record Zoltán Gábor Molnár as the author in the manuscript, CITATION.cff, and Zenodo metadata, with the supplied full departmental affiliation. The intended public academic contact is molnar.zoltan.gabor@ttk.bme.hu. No ORCID was supplied.
- [x] Prepare a self-contained `amsart` manuscript for Overleaf pdfLaTeX with MSC 2020 and keywords.
- [x] Inspect the revised five-page `paper/REPORT.pdf`, its metadata, text, fonts, links, and rendered pages against the current source; record author-supplied Overleaf provenance in BUILD.md.
- [ ] Confirm that this exact PDF is the author-approved export for deposit; retain the compilation log privately if available.
- [x] Retain the existing checkout and remote; preserve the former root GPLv3 text as LICENSE-GPL-3.0 and retain all upstream notices. Earlier valid GPL grants remain effective.
- [x] Approve the mathematical scope, recovered-evidence attribution, and AI disclosure.
- [x] Apply the approved CC BY 4.0 manuscript/documentation and Apache-2.0 two-script licensing; document generated records, upstream rights, and the retained GPLv3 Dell demonstration in LICENSE-NOTES.md.
- [x] Audit all public file types, PDF text/metadata/links, and the three reachable Git commits for privacy; no additional redaction required. See evidence/SANITIZATION.md.
- [ ] Author review of the final public files and any subsequently prepared archive.
- [x] Validate CITATION.cff and relative links; update and verify both checksum manifests, including the PDF. Preserve the scientific text, PDF bytes, and experimental logs.
- [ ] After final review, choose the fixed release version, push the reviewed commit manually, and prepare the public ZIP and its SHA-256 sidecar. Recheck the manifests after any further edits.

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

Complete [ZENODO_METADATA.md](ZENODO_METADATA.md), assign the author-approved version, and use the reviewed PDF plus a ZIP with its SHA-256 sidecar. Carry the mixed-license scope from [LICENSE-NOTES.md](LICENSE-NOTES.md) into the deposit description. Keep GitHub–Zenodo automatic archiving disabled. Enter the actual publication date at deposit. Review the record before publishing. Record only a DOI actually issued by Zenodo, distinguishing version and concept identifiers where applicable.

See [OPEN_QUESTIONS.md](OPEN_QUESTIONS.md) for final review and [paper/BUILD.md](paper/BUILD.md) for rendering status.
