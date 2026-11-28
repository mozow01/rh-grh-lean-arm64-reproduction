# Final publication checklist

**Status: awaiting the final Overleaf-generated AMS PDF.** The manuscript source and supporting evidence are prepared for final author review. The package retains a portable repository layout. No remote, upload, DOI reservation, or publication has been created.

## Required before publication

- [x] Record Zoltán Gábor Molnár as the author in the manuscript, CITATION.cff, and Zenodo metadata, with the supplied full departmental affiliation. The intended public academic contact is molnar.zoltan.gabor@ttk.bme.hu. No ORCID was supplied.
- [x] Prepare a self-contained `amsart` manuscript for Overleaf pdfLaTeX with MSC 2020 and keywords.
- [ ] Obtain the author-compiled Overleaf PDF and its compilation log; validate the rendering and add `paper/REPORT.pdf`.
- [x] Compare and synchronize the reviewed public files into the existing local checkout; preserve its LICENSE unchanged and archive the replaced starter README. No commit, push, or publication performed.
- [x] Approve the mathematical scope, recovered-evidence attribution, and AI disclosure.
- [ ] Confirm license scopes for the author's manuscript, records, demonstration, and reconstructed scripts, taking account of the retained repository GPLv3 text; preserve third-party license and notice scope.
- [ ] Review the final public files and archive for privacy.
- [ ] After any final edits, regenerate Markdown/LaTeX/PDF as needed, both checksum manifests, and the ZIP/checksum.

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

Complete [ZENODO_METADATA.md](ZENODO_METADATA.md), assign the author-approved version and licenses, and use the final ZIP with its SHA-256 sidecar. Enter the actual publication date at deposit. Review the record before publishing. Record only a DOI actually issued by Zenodo, distinguishing version and concept identifiers where applicable.

See [OPEN_QUESTIONS.md](OPEN_QUESTIONS.md) for final review and [paper/BUILD.md](paper/BUILD.md) for rendering status.
