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

## Repository readiness privacy review — 28 November 2026

The review covered every public tracked file, including Markdown, LaTeX, the PDF's extracted text, metadata and link targets, all three logs, shell scripts, JSON, citation YAML, license texts, build instructions, and checksum manifests. It also inspected the file contents and commit metadata reachable through all three local Git commits, including the existing remote-tracking branch. This does not inspect inaccessible remote refs, private archives, or hosting-provider caches.

No accidental home-directory path, private hostname or IP/Tailscale address, SSH connection detail, credential, authentication token, or private infrastructure reference was identified. Apparent hostname matches were Lean module names ending in `Internal` or `Local`. The author identity and academic contact, public upstream URLs, and GitHub no-reply commit identities are intentional public attribution. No temporary editor files, private evidence originals, upstream source trees, compiled `.olean` files, or binary caches are included. The PDF contains no embedded files or JavaScript. No additional redaction or history rewrite was necessary; log bytes and existing sanitization remain unchanged.

Both checksum manifests now use repository-root-relative paths. The evidence manifest still identifies the published evidence files, not private originals. Re-run the privacy and checksum checks if further files are added or edited before the manual deposit.
