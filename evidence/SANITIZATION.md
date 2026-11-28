# Public evidence sanitization

The two main logs preserve the original byte content except for two identifier fields on line 2:

- The transient systemd scope value becomes `<REDACTED_SYSTEMD_SCOPE>`.
- The invocation identifier becomes `<REDACTED_INVOCATION_ID>`.

Replacements are deterministic and restricted to those fields. No line was added, deleted, or moved. Mathematical diagnostics, theorem names, dependency pins, checker messages, timestamps, and exit codes remain unchanged. Line references therefore apply to both the inspected originals and public copies.

The cache fragment was inspected and required no content changes. Its Dell provenance is supplied by the recovered record. The separate CACHE EXIT CODE: 0 terminal excerpt has not been appended to it.

The main public logs have new SHA-256 values. [SHA256SUMS](SHA256SUMS) describes public files only; it must not be used as a manifest of private originals. Original files, original hashes, exact redaction rules, and the preservation audit are retained privately outside this package. No mapping back to private identifiers is published.

The paper and supporting documents are edited public versions: private paths and execution identifiers were removed, links made relative, and source-derived and author-supplied claims distinguished. The PDF is also subject to text, link, and metadata review.

## Public author contact

The academic contact molnar.zoltan.gabor@ttk.bme.hu is intentionally public and supplied by the author. It is an explicit exception to email-address screening; it is not a credential. The full institutional affiliation and author name are likewise intended public metadata.
